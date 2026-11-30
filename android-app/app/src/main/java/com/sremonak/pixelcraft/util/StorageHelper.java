package com.sremonak.pixelcraft.util;

import android.content.ContentResolver;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.media.MediaScannerConnection;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.MediaStore;
import android.provider.OpenableColumns;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.Date;
import java.util.List;
import java.util.Locale;

public class StorageHelper {

    public enum ExportFormat {
        PNG("PNG (Transparent)", "image/png", ".png"),
        JPEG("JPG (Compact)", "image/jpeg", ".jpg"),
        WEBP("WebP (Modern)", "image/webp", ".webp");

        public final String label;
        public final String mime;
        public final String ext;

        ExportFormat(String label, String mime, String ext) {
            this.label = label;
            this.mime = mime;
            this.ext = ext;
        }
    }

    public static String copyUriToInternal(Context context, Uri uri, String subFolder, String fallbackExt) throws IOException {
        File dir = new File(context.getFilesDir(), subFolder);
        if (!dir.exists()) {
            dir.mkdirs();
        }
        String displayName = queryDisplayName(context.getContentResolver(), uri);
        String safeName;
        if (displayName != null && !displayName.trim().isEmpty()) {
            safeName = displayName.replaceAll("[^a-zA-Z0-9._-]", "_");
        } else {
            safeName = "item_" + System.currentTimeMillis() + fallbackExt;
        }
        File target = new File(dir, System.currentTimeMillis() + "_" + safeName);
        try (InputStream in = context.getContentResolver().openInputStream(uri);
             OutputStream out = new FileOutputStream(target)) {
            if (in == null) throw new IOException("Cannot open input stream");
            byte[] buf = new byte[8192];
            int n;
            while ((n = in.read(buf)) > 0) {
                out.write(buf, 0, n);
            }
        }
        return target.getAbsolutePath();
    }

    public static String queryDisplayName(ContentResolver resolver, Uri uri) {
        try (Cursor c = resolver.query(uri, new String[]{OpenableColumns.DISPLAY_NAME}, null, null, null)) {
            if (c != null && c.moveToFirst()) {
                return c.getString(0);
            }
        } catch (Exception ignored) {
        }
        return null;
    }

    public static Bitmap loadScaledBitmap(String filePath, int maxDim) {
        if (filePath == null || filePath.isEmpty()) return null;
        File f = new File(filePath);
        if (!f.exists()) return null;
        BitmapFactory.Options bounds = new BitmapFactory.Options();
        bounds.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(filePath, bounds);
        if (bounds.outWidth <= 0 || bounds.outHeight <= 0) return null;

        int sample = 1;
        while ((bounds.outWidth / sample) > maxDim || (bounds.outHeight / sample) > maxDim) {
            sample *= 2;
        }
        BitmapFactory.Options opts = new BitmapFactory.Options();
        opts.inSampleSize = sample;
        opts.inPreferredConfig = Bitmap.Config.ARGB_8888;
        return BitmapFactory.decodeFile(filePath, opts);
    }

    public static String saveBitmapToGallery(Context context, Bitmap bitmap, ExportFormat format, int quality) throws IOException {
        String stamp = new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date());
        String fileName = "PixelCraft_" + stamp + format.ext;

        if (Build.VERSION.SDK_INT >= 29) {
            ContentValues values = new ContentValues();
            values.put(MediaStore.Images.Media.DISPLAY_NAME, fileName);
            values.put(MediaStore.Images.Media.MIME_TYPE, format.mime);
            values.put(MediaStore.Images.Media.RELATIVE_PATH, Environment.DIRECTORY_PICTURES + "/PixelCraft");
            values.put(MediaStore.Images.Media.IS_PENDING, 1);

            ContentResolver resolver = context.getContentResolver();
            Uri itemUri = resolver.insert(MediaStore.Images.Media.EXTERNAL_CONTENT_URI, values);
            if (itemUri == null) {
                throw new IOException("MediaStore insert returned null");
            }
            try (OutputStream out = resolver.openOutputStream(itemUri)) {
                if (out == null) throw new IOException("Cannot open MediaStore stream");
                compressBitmap(bitmap, format, quality, out);
            }
            values.clear();
            values.put(MediaStore.Images.Media.IS_PENDING, 0);
            resolver.update(itemUri, values, null, null);
            return "Pictures/PixelCraft/" + fileName;
        } else {
            File pubDir = new File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PICTURES), "PixelCraft");
            if (!pubDir.exists()) pubDir.mkdirs();
            File dest = new File(pubDir, fileName);
            try (OutputStream out = new FileOutputStream(dest)) {
                compressBitmap(bitmap, format, quality, out);
            }
            MediaScannerConnection.scanFile(context, new String[]{dest.getAbsolutePath()}, new String[]{format.mime}, null);
            return dest.getAbsolutePath();
        }
    }

    public static File saveBitmapForShare(Context context, Bitmap bitmap, ExportFormat format, int quality) throws IOException {
        File dir = new File(context.getCacheDir(), "exports");
        if (!dir.exists()) dir.mkdirs();
        String fileName = "PixelCraft_Share_" + System.currentTimeMillis() + format.ext;
        File outFile = new File(dir, fileName);
        try (OutputStream out = new FileOutputStream(outFile)) {
            compressBitmap(bitmap, format, quality, out);
        }
        return outFile;
    }

    private static void compressBitmap(Bitmap bitmap, ExportFormat format, int quality, OutputStream out) {
        int q = Math.max(10, Math.min(100, quality));
        if (format == ExportFormat.JPEG) {
            Bitmap opaque = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
            android.graphics.Canvas c = new android.graphics.Canvas(opaque);
            c.drawColor(0xFFFFFFFF);
            c.drawBitmap(bitmap, 0f, 0f, null);
            opaque.compress(Bitmap.CompressFormat.JPEG, q, out);
            opaque.recycle();
        } else if (format == ExportFormat.WEBP) {
            bitmap.compress(Bitmap.CompressFormat.WEBP, q, out);
        } else {
            bitmap.compress(Bitmap.CompressFormat.PNG, 100, out);
        }
    }

    public static File getProjectsDir(Context context) {
        File dir = new File(context.getFilesDir(), "projects");
        if (!dir.exists()) dir.mkdirs();
        return dir;
    }

    public static File saveProjectJson(Context context, String projectName, String json) throws IOException {
        String clean = projectName == null ? "Project" : projectName.trim().replaceAll("[^a-zA-Z0-9 _-]", "_");
        if (clean.isEmpty()) clean = "Project_" + System.currentTimeMillis();
        File f = new File(getProjectsDir(context), clean + ".pcs");
        try (FileOutputStream fos = new FileOutputStream(f)) {
            fos.write(json.getBytes(StandardCharsets.UTF_8));
        }
        return f;
    }

    public static String readTextFile(File f) throws IOException {
        StringBuilder sb = new StringBuilder();
        try (BufferedReader br = new BufferedReader(new InputStreamReader(new FileInputStream(f), StandardCharsets.UTF_8))) {
            char[] buf = new char[4096];
            int n;
            while ((n = br.read(buf)) > 0) {
                sb.append(buf, 0, n);
            }
        }
        return sb.toString();
    }

    public static String readTextUri(Context context, Uri uri) throws IOException {
        StringBuilder sb = new StringBuilder();
        try (InputStream in = context.getContentResolver().openInputStream(uri);
             BufferedReader br = new BufferedReader(new InputStreamReader(in, StandardCharsets.UTF_8))) {
            char[] buf = new char[4096];
            int n;
            while ((n = br.read(buf)) > 0) {
                sb.append(buf, 0, n);
            }
        }
        return sb.toString();
    }

    public static List<File> listSavedProjects(Context context) {
        File[] arr = getProjectsDir(context).listFiles();
        List<File> list = new ArrayList<>();
        if (arr != null) {
            for (File f : arr) {
                if (f.isFile() && f.getName().endsWith(".pcs")) {
                    list.add(f);
                }
            }
        }
        File[] sorted = list.toArray(new File[0]);
        Arrays.sort(sorted, new Comparator<File>() {
            @Override
            public int compare(File a, File b) {
                return Long.compare(b.lastModified(), a.lastModified());
            }
        });
        return new ArrayList<>(Arrays.asList(sorted));
    }
}
