package com.sremonak.pixelcraft.core.storage;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.graphics.Bitmap;
import android.media.ExifInterface;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;

import com.sremonak.pixelcraft.core.common.AppExecutors;
import com.sremonak.pixelcraft.core.common.CancelToken;
import com.sremonak.pixelcraft.core.common.ProgressListener;
import com.sremonak.pixelcraft.core.document.ProjectDocument;
import com.sremonak.pixelcraft.core.rendering.StudioRenderEngine;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.OutputStream;
import java.text.SimpleDateFormat;
import java.util.Date;
import java.util.List;
import java.util.Locale;

/**
 * Full-Resolution Asynchronous & Cancelable Export Pipeline:
 * - Formats: PNG, Transparent PNG, JPEG, WebP
 * - Presets: Original, Custom, 1080p, 2K (2560px), 4K (3840px)
 * - Optional EXIF Studio Metadata vs Clean Privacy Strip
 * - MediaStore Gallery, SAF Uri, Share Cache, and Batch Multi-Preset Export
 */
public final class StudioExportManager {

    public static final int FORMAT_PNG = 0;
    public static final int FORMAT_TRANSPARENT_PNG = 1;
    public static final int FORMAT_JPEG = 2;
    public static final int FORMAT_WEBP = 3;

    public static final int RES_ORIGINAL = 0;
    public static final int RES_1080P = 1;
    public static final int RES_2K = 2;
    public static final int RES_4K = 3;
    public static final int RES_CUSTOM = 4;

    public static class ExportSpec {
        public int format = FORMAT_PNG;
        public int resolutionPreset = RES_ORIGINAL;
        public int customWidth = 1920;
        public int customHeight = 1920;
        public int quality = 95; // 1..100
        public boolean writeStudioExif = false;
        public Uri safDestinationUri = null; // null = save to MediaStore Gallery
    }

    public interface ExportCallback {
        void onProgress(int percent, String stage);
        void onSuccess(String displayLocation, File cachedShareFile, int finalW, int finalH);
        void onCancelled();
        void onError(String message);
    }

    private StudioExportManager() {}

    public static int[] resolvePresetDimensions(ProjectDocument doc, ExportSpec spec) {
        int baseW = Math.max(64, doc.canvasWidth);
        int baseH = Math.max(64, doc.canvasHeight);
        if (spec.resolutionPreset == RES_CUSTOM) {
            return new int[]{Math.max(64, Math.min(4096, spec.customWidth)),
                    Math.max(64, Math.min(4096, spec.customHeight))};
        }
        int targetLongest;
        switch (spec.resolutionPreset) {
            case RES_1080P: targetLongest = 1920; break;
            case RES_2K:    targetLongest = 2560; break;
            case RES_4K:    targetLongest = 3840; break;
            default:        return new int[]{baseW, baseH};
        }
        float scale = targetLongest / (float) Math.max(baseW, baseH);
        return new int[]{
                Math.max(64, Math.round(baseW * scale)),
                Math.max(64, Math.round(baseH * scale))
        };
    }

    public static void exportDocumentAsync(final Context context, final StudioRenderEngine engine,
                                           final ProjectDocument docSnapshot, final ExportSpec spec,
                                           final CancelToken cancelToken, final ExportCallback callback) {
        final Context appCtx = context.getApplicationContext();
        AppExecutors.io().execute(new Runnable() {
            @Override
            public void run() {
                try {
                    ProgressListener pl = new ProgressListener() {
                        @Override
                        public void onProgress(final int percent, final String message) {
                            AppExecutors.runOnMain(new Runnable() {
                                @Override
                                public void run() {
                                    callback.onProgress(percent, message);
                                }
                            });
                        }
                    };

                    int[] dims = resolvePresetDimensions(docSnapshot, spec);
                    boolean forceAlpha = (spec.format == FORMAT_TRANSPARENT_PNG);

                    Bitmap rendered = engine.renderExport(docSnapshot, dims[0], dims[1], forceAlpha, cancelToken, pl);
                    if (cancelToken != null && cancelToken.isCancelled()) {
                        if (rendered != null && !rendered.isRecycled()) rendered.recycle();
                        postCancel(callback);
                        return;
                    }
                    if (rendered == null) {
                        postError(callback, "Unable to allocate export frame.");
                        return;
                    }

                    final int finalW = rendered.getWidth();
                    final int finalH = rendered.getHeight();
                    pl.onProgress(90, "Encoding " + formatExtension(spec.format).toUpperCase(Locale.US) + "…");

                    // Always write a clean local cache copy first (supports EXIF + instant Share)
                    File shareDir = new File(appCtx.getCacheDir(), "shared_exports");
                    if (!shareDir.exists()) shareDir.mkdirs();
                    String stamp = new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date());
                    String ext = formatExtension(spec.format);
                    String fileName = "PixelCraft_" + stamp + "." + ext;
                    final File cacheFile = new File(shareDir, fileName);

                    try (FileOutputStream fos = new FileOutputStream(cacheFile)) {
                        compressBitmap(rendered, spec.format, spec.quality, fos);
                    }
                    rendered.recycle();

                    if (spec.format == FORMAT_JPEG && spec.writeStudioExif && Build.VERSION.SDK_INT >= 24) {
                        try {
                            ExifInterface exif = new ExifInterface(cacheFile.getAbsolutePath());
                            exif.setAttribute(ExifInterface.TAG_SOFTWARE, "PixelCraft Studio 2.0.0");
                            exif.setAttribute(ExifInterface.TAG_ARTIST, "PixelCraft Studio");
                            exif.saveAttributes();
                        } catch (Exception ignored) {}
                    }

                    if (cancelToken != null && cancelToken.isCancelled()) {
                        postCancel(callback);
                        return;
                    }

                    pl.onProgress(96, "Writing to destination…");
                    final String location;
                    if (spec.safDestinationUri != null) {
                        try (FileInputStream fis = new FileInputStream(cacheFile);
                             OutputStream out = appCtx.getContentResolver().openOutputStream(spec.safDestinationUri)) {
                            if (out == null) throw new IllegalStateException("Cannot write to selected folder");
                            copyStream(fis, out);
                        }
                        location = spec.safDestinationUri.getLastPathSegment();
                    } else {
                        location = saveFileToGallery(appCtx, cacheFile, fileName, mimeType(spec.format));
                    }

                    AppExecutors.runOnMain(new Runnable() {
                        @Override
                        public void run() {
                            callback.onSuccess(location, cacheFile, finalW, finalH);
                        }
                    });
                } catch (final Exception e) {
                    postError(callback, e.getMessage() != null ? e.getMessage() : "Export failed");
                }
            }
        });
    }

    /**
     * Batch Social Pack Export: Exports 1:1, 1080p, and 2K/4K variants in a single background run.
     */
    public static void exportBatchPackAsync(final Context context, final StudioRenderEngine engine,
                                            final ProjectDocument docSnapshot, final List<Integer> resPresets,
                                            final int format, final int quality,
                                            final CancelToken cancelToken, final ExportCallback callback) {
        final Context appCtx = context.getApplicationContext();
        AppExecutors.io().execute(new Runnable() {
            @Override
            public void run() {
                try {
                    File lastShare = null;
                    int lw = docSnapshot.canvasWidth, lh = docSnapshot.canvasHeight;
                    for (int i = 0; i < resPresets.size(); i++) {
                        if (cancelToken != null && cancelToken.isCancelled()) {
                            postCancel(callback);
                            return;
                        }
                        final int idx = i;
                        AppExecutors.runOnMain(new Runnable() {
                            @Override
                            public void run() {
                                int pct = Math.round((100f * idx) / Math.max(1, resPresets.size()));
                                callback.onProgress(pct, "Batch exporting preset " + (idx + 1) + " of " + resPresets.size() + "…");
                            }
                        });
                        ExportSpec s = new ExportSpec();
                        s.format = format;
                        s.quality = quality;
                        s.resolutionPreset = resPresets.get(i);
                        int[] dims = resolvePresetDimensions(docSnapshot, s);
                        Bitmap bm = engine.renderExport(docSnapshot, dims[0], dims[1], format == FORMAT_TRANSPARENT_PNG, cancelToken, null);
                        if (bm == null) continue;
                        lw = bm.getWidth();
                        lh = bm.getHeight();
                        File shareDir = new File(appCtx.getCacheDir(), "shared_exports");
                        if (!shareDir.exists()) shareDir.mkdirs();
                        String ext = formatExtension(format);
                        String fn = "PixelCraft_Batch_" + lw + "x" + lh + "_" + System.currentTimeMillis() + "." + ext;
                        File cf = new File(shareDir, fn);
                        try (FileOutputStream fos = new FileOutputStream(cf)) {
                            compressBitmap(bm, format, quality, fos);
                        }
                        bm.recycle();
                        saveFileToGallery(appCtx, cf, fn, mimeType(format));
                        lastShare = cf;
                    }
                    final File finalShare = lastShare;
                    final int fw = lw, fh = lh;
                    AppExecutors.runOnMain(new Runnable() {
                        @Override
                        public void run() {
                            callback.onSuccess("Gallery / Pictures/PixelCraftStudio (" + resPresets.size() + " files)", finalShare, fw, fh);
                        }
                    });
                } catch (Exception e) {
                    postError(callback, "Batch export error: " + e.getMessage());
                }
            }
        });
    }

    private static void compressBitmap(Bitmap bm, int format, int quality, OutputStream out) {
        int q = Math.max(10, Math.min(100, quality));
        if (format == FORMAT_JPEG) {
            // Composite onto dark studio matte if source has transparency before JPEG encoding
            Bitmap opaque = Bitmap.createBitmap(bm.getWidth(), bm.getHeight(), Bitmap.Config.RGB_565);
            android.graphics.Canvas c = new android.graphics.Canvas(opaque);
            c.drawColor(0xFF101114);
            c.drawBitmap(bm, 0, 0, null);
            opaque.compress(Bitmap.CompressFormat.JPEG, q, out);
            opaque.recycle();
        } else if (format == FORMAT_WEBP) {
            if (Build.VERSION.SDK_INT >= 30) {
                Api30WebpHelper.compress(bm, q, out);
            } else {
                bm.compress(Bitmap.CompressFormat.WEBP, q, out);
            }
        } else {
            bm.compress(Bitmap.CompressFormat.PNG, 100, out);
        }
    }

    private static final class Api30WebpHelper {
        static void compress(Bitmap bm, int q, OutputStream out) {
            if (Build.VERSION.SDK_INT >= 30) {
                bm.compress(q >= 100 ? Bitmap.CompressFormat.WEBP_LOSSLESS : Bitmap.CompressFormat.WEBP_LOSSY, q, out);
            }
        }
    }

    private static String saveFileToGallery(Context ctx, File srcFile, String fileName, String mime) throws Exception {
        if (Build.VERSION.SDK_INT >= 29) {
            ContentResolver cr = ctx.getContentResolver();
            ContentValues cv = new ContentValues();
            cv.put(MediaStore.Images.Media.DISPLAY_NAME, fileName);
            cv.put(MediaStore.Images.Media.MIME_TYPE, mime);
            cv.put(MediaStore.Images.Media.RELATIVE_PATH, Environment.DIRECTORY_PICTURES + "/PixelCraftStudio");
            cv.put(MediaStore.Images.Media.IS_PENDING, 1);
            Uri uri = cr.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, cv);
            if (uri == null) throw new IllegalStateException("MediaStore gallery insert failed");
            try (FileInputStream fis = new FileInputStream(srcFile);
                 OutputStream out = cr.openOutputStream(uri)) {
                if (out != null) copyStream(fis, out);
            }
            cv.clear();
            cv.put(MediaStore.Images.Media.IS_PENDING, 0);
            cr.update(uri, cv, null, null);
            return "Pictures/PixelCraftStudio/" + fileName;
        } else {
            File dir = ctx.getExternalFilesDir(Environment.DIRECTORY_PICTURES);
            if (dir == null) dir = ctx.getFilesDir();
            if (!dir.exists()) dir.mkdirs();
            File dst = new File(dir, fileName);
            try (FileInputStream fis = new FileInputStream(srcFile);
                 FileOutputStream fos = new FileOutputStream(dst)) {
                copyStream(fis, fos);
            }
            return dst.getAbsolutePath();
        }
    }

    public static String formatExtension(int format) {
        if (format == FORMAT_JPEG) return "jpg";
        if (format == FORMAT_WEBP) return "webp";
        return "png";
    }

    public static String mimeType(int format) {
        if (format == FORMAT_JPEG) return "image/jpeg";
        if (format == FORMAT_WEBP) return "image/webp";
        return "image/png";
    }

    private static void copyStream(FileInputStream in, OutputStream out) throws Exception {
        byte[] buf = new byte[16384];
        int n;
        while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
    }

    private static void postCancel(final ExportCallback cb) {
        AppExecutors.runOnMain(new Runnable() {
            @Override public void run() { cb.onCancelled(); }
        });
    }

    private static void postError(final ExportCallback cb, final String msg) {
        AppExecutors.runOnMain(new Runnable() {
            @Override public void run() { cb.onError(msg); }
        });
    }
}
