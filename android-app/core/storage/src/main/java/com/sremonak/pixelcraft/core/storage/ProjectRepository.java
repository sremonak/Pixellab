package com.sremonak.pixelcraft.core.storage;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.net.Uri;

import com.sremonak.pixelcraft.core.document.CanvasBackground;
import com.sremonak.pixelcraft.core.document.ImageStickerLayer;
import com.sremonak.pixelcraft.core.document.LayerItem;
import com.sremonak.pixelcraft.core.document.ProjectDocument;
import com.sremonak.pixelcraft.core.document.TextLayer;
import com.sremonak.pixelcraft.core.rendering.StudioRenderEngine;

import org.json.JSONObject;

import java.io.ByteArrayOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.InputStream;
import java.io.OutputStream;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;
import java.util.zip.ZipOutputStream;

/**
 * Versioned Non-Destructive Project System:
 * - Portable .pxc ZIP Bundles (manifest.json + document.json + thumbnail.png + embedded assets/*)
 * - 100% Backward-compatible importer for v1 .pcs JSON projects
 * - Rename, Duplicate, Delete, SAF Import/Export, Missing Source Relinking
 * - Atomic Autosave & Crash Recovery
 */
public final class ProjectRepository {

    public static class ProjectSummary {
        public String projectId;
        public String title;
        public long updatedAtMs;
        public int canvasWidth;
        public int canvasHeight;
        public int layerCount;
        public File file;
        public File thumbnailFile;
        public boolean isLegacyPcs;
    }

    private final Context appContext;

    public ProjectRepository(Context context) {
        this.appContext = context.getApplicationContext();
    }

    public File getProjectsDir() {
        File dir = new File(appContext.getFilesDir(), "studio_projects");
        if (!dir.exists()) dir.mkdirs();
        return dir;
    }

    public File getThumbnailsDir() {
        File dir = new File(appContext.getFilesDir(), "project_thumbnails");
        if (!dir.exists()) dir.mkdirs();
        return dir;
    }

    public File getImportedMediaDir() {
        File dir = new File(appContext.getFilesDir(), "imported_media");
        if (!dir.exists()) dir.mkdirs();
        return dir;
    }

    /**
     * Copies any external Uri photo/asset into managed offline app workspace storage.
     */
    public File importMediaUri(Uri uri, String prefix) {
        try {
            File out = new File(getImportedMediaDir(), prefix + "_" + System.currentTimeMillis() + ".png");
            try (InputStream in = appContext.getContentResolver().openInputStream(uri);
                 FileOutputStream fos = new FileOutputStream(out)) {
                if (in == null) return null;
                byte[] buf = new byte[16384];
                int n;
                while ((n = in.read(buf)) > 0) fos.write(buf, 0, n);
            }
            return out;
        } catch (Exception e) {
            return null;
        }
    }

    /**
     * Saves a portable .pxc ZIP bundle + cached preview thumbnail.
     */
    public File saveProjectBundle(ProjectDocument doc, StudioRenderEngine renderEngine) throws Exception {
        if (doc.projectId == null || doc.projectId.isEmpty()) {
            doc.projectId = UUID.randomUUID().toString();
        }
        doc.updatedAtMs = System.currentTimeMillis();

        File targetZip = new File(getProjectsDir(), doc.projectId + ".pxc");
        File tempZip = new File(getProjectsDir(), doc.projectId + ".pxc.tmp");
        File thumbFile = new File(getThumbnailsDir(), doc.projectId + ".png");

        // Render 360px studio thumbnail
        Bitmap thumb = null;
        if (renderEngine != null) {
            Bitmap rendered = renderEngine.renderPreview(doc, 360, true);
            if (rendered != null) {
                thumb = rendered.copy(Bitmap.Config.ARGB_8888, false);
            }
        }
        if (thumb != null) {
            try (FileOutputStream tfos = new FileOutputStream(thumbFile)) {
                thumb.compress(Bitmap.CompressFormat.PNG, 90, tfos);
            }
        }

        // Collect external media files to embed inside assets/ of the .pxc archive
        ProjectDocument bundleCopy = ProjectDocument.fromJsonString(doc.toJsonString());
        Map<String, File> assetsToEmbed = new HashMap<>();
        remapAssetsForBundle(bundleCopy, assetsToEmbed);

        JSONObject manifest = new JSONObject();
        manifest.put("formatVersion", ProjectDocument.FORMAT_VERSION);
        manifest.put("projectId", bundleCopy.projectId);
        manifest.put("title", bundleCopy.projectTitle);
        manifest.put("updatedAtMs", bundleCopy.updatedAtMs);
        manifest.put("canvasWidth", bundleCopy.canvasWidth);
        manifest.put("canvasHeight", bundleCopy.canvasHeight);
        manifest.put("layerCount", bundleCopy.getFlattenedLayerList().size());

        try (ZipOutputStream zos = new ZipOutputStream(new FileOutputStream(tempZip))) {
            writeZipBytes(zos, "manifest.json", manifest.toString(2).getBytes(StandardCharsets.UTF_8));
            writeZipBytes(zos, "document.json", bundleCopy.toJsonString().getBytes(StandardCharsets.UTF_8));
            if (thumb != null) {
                ByteArrayOutputStream baos = new ByteArrayOutputStream();
                thumb.compress(Bitmap.CompressFormat.PNG, 90, baos);
                writeZipBytes(zos, "thumbnail.png", baos.toByteArray());
                thumb.recycle();
            }
            for (Map.Entry<String, File> entry : assetsToEmbed.entrySet()) {
                File src = entry.getValue();
                if (src.exists() && src.isFile()) {
                    zos.putNextEntry(new ZipEntry(entry.getKey()));
                    try (FileInputStream fis = new FileInputStream(src)) {
                        byte[] buf = new byte[16384];
                        int n;
                        while ((n = fis.read(buf)) > 0) zos.write(buf, 0, n);
                    }
                    zos.closeEntry();
                }
            }
        }

        if (targetZip.exists()) targetZip.delete();
        tempZip.renameTo(targetZip);
        clearCrashRecovery();
        return targetZip;
    }

    public ProjectDocument openProjectFile(File file) throws Exception {
        if (file == null || !file.exists()) throw new IllegalArgumentException("Project file missing");
        if (file.getName().endsWith(".pcs") || file.getName().endsWith(".json")) {
            byte[] raw = readAllBytes(new FileInputStream(file));
            ProjectDocument doc = ProjectDocument.fromJsonString(new String(raw, StandardCharsets.UTF_8));
            if ("Untitled Studio Project".equals(doc.projectTitle)) {
                doc.projectTitle = file.getName().replace(".pcs", "");
            }
            return doc;
        }

        String docJson = null;
        File unpackDir = new File(getImportedMediaDir(), "bundle_" + file.getName().replace(".pxc", ""));
        if (!unpackDir.exists()) unpackDir.mkdirs();

        try (ZipInputStream zis = new ZipInputStream(new FileInputStream(file))) {
            ZipEntry entry;
            while ((entry = zis.getNextEntry()) != null) {
                String name = entry.getName();
                if ("document.json".equals(name)) {
                    docJson = new String(readEntryBytes(zis), StandardCharsets.UTF_8);
                } else if (name.startsWith("assets/") && !entry.isDirectory()) {
                    String leaf = new File(name).getName();
                    File out = new File(unpackDir, leaf);
                    try (FileOutputStream fos = new FileOutputStream(out)) {
                        byte[] buf = new byte[16384];
                        int n;
                        while ((n = zis.read(buf)) > 0) fos.write(buf, 0, n);
                    }
                }
                zis.closeEntry();
            }
        }

        if (docJson == null) throw new IllegalStateException("Invalid .pxc bundle: missing document.json");
        ProjectDocument doc = ProjectDocument.fromJsonString(docJson);
        resolveUnpackedBundleAssets(doc, unpackDir);
        return doc;
    }

    public List<ProjectSummary> listSavedProjects() {
        List<ProjectSummary> out = new ArrayList<>();

        // 1. v2 .pxc Studio Bundles
        File[] pxcFiles = getProjectsDir().listFiles();
        if (pxcFiles != null) {
            for (File f : pxcFiles) {
                if (!f.getName().endsWith(".pxc")) continue;
                ProjectSummary s = readBundleSummary(f);
                if (s != null) out.add(s);
            }
        }

        // 2. Legacy v1 .pcs files from saved_projects/ (preserving 100% user projects!)
        File legacyDir = new File(appContext.getFilesDir(), "saved_projects");
        if (legacyDir.exists()) {
            File[] pcsFiles = legacyDir.listFiles();
            if (pcsFiles != null) {
                for (File f : pcsFiles) {
                    if (!f.getName().endsWith(".pcs")) continue;
                    try {
                        String raw = new String(readAllBytes(new FileInputStream(f)), StandardCharsets.UTF_8);
                        ProjectDocument d = ProjectDocument.fromJsonString(raw);
                        ProjectSummary s = new ProjectSummary();
                        s.projectId = d.projectId;
                        s.title = f.getName().replace(".pcs", "");
                        s.updatedAtMs = f.lastModified();
                        s.canvasWidth = d.canvasWidth;
                        s.canvasHeight = d.canvasHeight;
                        s.layerCount = d.layers.size();
                        s.file = f;
                        s.isLegacyPcs = true;
                        out.add(s);
                    } catch (Exception ignored) {}
                }
            }
        }

        Collections.sort(out, new Comparator<ProjectSummary>() {
            @Override
            public int compare(ProjectSummary a, ProjectSummary b) {
                return Long.compare(b.updatedAtMs, a.updatedAtMs);
            }
        });
        return out;
    }

    public void renameProject(ProjectSummary summary, String newTitle, StudioRenderEngine engine) throws Exception {
        ProjectDocument doc = openProjectFile(summary.file);
        doc.projectTitle = newTitle;
        saveProjectBundle(doc, engine);
        if (summary.isLegacyPcs && summary.file.exists()) {
            summary.file.delete();
        }
    }

    public File duplicateProject(ProjectSummary summary, StudioRenderEngine engine) throws Exception {
        ProjectDocument doc = openProjectFile(summary.file);
        doc.projectId = UUID.randomUUID().toString();
        doc.projectTitle = doc.projectTitle + " Copy";
        return saveProjectBundle(doc, engine);
    }

    public void deleteProject(ProjectSummary summary) {
        if (summary.file != null && summary.file.exists()) summary.file.delete();
        if (summary.thumbnailFile != null && summary.thumbnailFile.exists()) summary.thumbnailFile.delete();
    }

    public void exportBundleToSafUri(File pxcFile, Uri destUri) throws Exception {
        try (InputStream in = new FileInputStream(pxcFile);
             OutputStream out = appContext.getContentResolver().openOutputStream(destUri)) {
            if (out == null) throw new IllegalStateException("Cannot open destination URI");
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) out.write(buf, 0, n);
        }
    }

    public ProjectDocument importBundleFromSafUri(Uri srcUri, StudioRenderEngine engine) throws Exception {
        File tmp = new File(getProjectsDir(), "import_" + System.currentTimeMillis() + ".pxc");
        try (InputStream in = appContext.getContentResolver().openInputStream(srcUri);
             FileOutputStream fos = new FileOutputStream(tmp)) {
            if (in == null) throw new IllegalStateException("Cannot read selected project bundle");
            byte[] buf = new byte[16384];
            int n;
            while ((n = in.read(buf)) > 0) fos.write(buf, 0, n);
        }
        ProjectDocument doc = openProjectFile(tmp);
        tmp.delete();
        doc.projectId = UUID.randomUUID().toString();
        saveProjectBundle(doc, engine);
        return doc;
    }

    /**
     * Detects any layers whose source file was moved/deleted so the user can relink them.
     */
    public List<ImageStickerLayer> findMissingSourceLayers(ProjectDocument doc) {
        List<ImageStickerLayer> missing = new ArrayList<>();
        if (doc == null) return missing;
        for (LayerItem item : doc.getFlattenedLayerList()) {
            if (item instanceof ImageStickerLayer) {
                ImageStickerLayer il = (ImageStickerLayer) item;
                if (il.sourceType == ImageStickerLayer.SOURCE_FILE && il.imagePath != null && !il.imagePath.isEmpty()) {
                    File f = new File(il.imagePath);
                    if (!f.exists()) missing.add(il);
                }
            }
        }
        return missing;
    }

    public boolean relinkLayerToUri(ImageStickerLayer layer, Uri uri) {
        File imported = importMediaUri(uri, "relinked");
        if (imported == null) return false;
        BitmapFactory.Options opts = new BitmapFactory.Options();
        opts.inJustDecodeBounds = true;
        BitmapFactory.decodeFile(imported.getAbsolutePath(), opts);
        layer.imagePath = imported.getAbsolutePath();
        layer.markDirty();
        return true;
    }

    // =========================================================================
    // Atomic Autosave & Crash Recovery
    // =========================================================================

    private File getAutosaveFile() {
        return new File(appContext.getFilesDir(), "autosave_recovery_v2.json");
    }

    public synchronized void writeAutosave(ProjectDocument doc) {
        if (doc == null) return;
        try {
            File tmp = new File(appContext.getFilesDir(), "autosave_recovery_v2.json.tmp");
            try (FileOutputStream fos = new FileOutputStream(tmp)) {
                fos.write(doc.toJsonString().getBytes(StandardCharsets.UTF_8));
            }
            File dest = getAutosaveFile();
            if (dest.exists()) dest.delete();
            tmp.renameTo(dest);
        } catch (Exception ignored) {}
    }

    public boolean hasCrashRecovery() {
        File f = getAutosaveFile();
        return f.exists() && f.length() > 16;
    }

    public ProjectDocument loadCrashRecovery() {
        try {
            File f = getAutosaveFile();
            if (!f.exists()) return null;
            String raw = new String(readAllBytes(new FileInputStream(f)), StandardCharsets.UTF_8);
            return ProjectDocument.fromJsonString(raw);
        } catch (Exception e) {
            return null;
        }
    }

    public void clearCrashRecovery() {
        File f = getAutosaveFile();
        if (f.exists()) f.delete();
    }

    // =========================================================================
    // Internal Bundle Helpers
    // =========================================================================

    private ProjectSummary readBundleSummary(File pxcFile) {
        try (ZipInputStream zis = new ZipInputStream(new FileInputStream(pxcFile))) {
            ZipEntry entry;
            while ((entry = zis.getNextEntry()) != null) {
                if ("manifest.json".equals(entry.getName())) {
                    JSONObject m = new JSONObject(new String(readEntryBytes(zis), StandardCharsets.UTF_8));
                    ProjectSummary s = new ProjectSummary();
                    s.projectId = m.optString("projectId", pxcFile.getName().replace(".pxc", ""));
                    s.title = m.optString("title", "Studio Project");
                    s.updatedAtMs = m.optLong("updatedAtMs", pxcFile.lastModified());
                    s.canvasWidth = m.optInt("canvasWidth", 1280);
                    s.canvasHeight = m.optInt("canvasHeight", 1280);
                    s.layerCount = m.optInt("layerCount", 1);
                    s.file = pxcFile;
                    File tf = new File(getThumbnailsDir(), s.projectId + ".png");
                    if (tf.exists()) s.thumbnailFile = tf;
                    return s;
                }
                zis.closeEntry();
            }
        } catch (Exception ignored) {}
        return null;
    }

    private void remapAssetsForBundle(ProjectDocument doc, Map<String, File> assets) {
        if (doc.background.type == CanvasBackground.TYPE_IMAGE && !doc.background.imagePath.isEmpty()) {
            doc.background.imagePath = registerBundleAsset(doc.background.imagePath, assets);
        }
        for (LayerItem item : doc.getFlattenedLayerList()) {
            if (item instanceof ImageStickerLayer) {
                ImageStickerLayer il = (ImageStickerLayer) item;
                if (il.sourceType == ImageStickerLayer.SOURCE_FILE && !il.imagePath.isEmpty()) {
                    il.imagePath = registerBundleAsset(il.imagePath, assets);
                }
            } else if (item instanceof TextLayer) {
                TextLayer tl = (TextLayer) item;
                if (tl.texturePath != null && !tl.texturePath.isEmpty()) {
                    tl.texturePath = registerBundleAsset(tl.texturePath, assets);
                }
            }
        }
    }

    private String registerBundleAsset(String origPath, Map<String, File> assets) {
        File f = new File(origPath);
        if (!f.exists() || !f.isFile()) return origPath;
        String entryName = "assets/" + f.length() + "_" + f.getName();
        assets.put(entryName, f);
        return "bundle://" + f.length() + "_" + f.getName();
    }

    private void resolveUnpackedBundleAssets(ProjectDocument doc, File unpackDir) {
        if (doc.background.imagePath != null && doc.background.imagePath.startsWith("bundle://")) {
            doc.background.imagePath = new File(unpackDir, doc.background.imagePath.substring("bundle://".length())).getAbsolutePath();
        }
        for (LayerItem item : doc.getFlattenedLayerList()) {
            if (item instanceof ImageStickerLayer) {
                ImageStickerLayer il = (ImageStickerLayer) item;
                if (il.imagePath != null && il.imagePath.startsWith("bundle://")) {
                    il.imagePath = new File(unpackDir, il.imagePath.substring("bundle://".length())).getAbsolutePath();
                }
            } else if (item instanceof TextLayer) {
                TextLayer tl = (TextLayer) item;
                if (tl.texturePath != null && tl.texturePath.startsWith("bundle://")) {
                    tl.texturePath = new File(unpackDir, tl.texturePath.substring("bundle://".length())).getAbsolutePath();
                }
            }
        }
    }

    private static void writeZipBytes(ZipOutputStream zos, String name, byte[] data) throws Exception {
        zos.putNextEntry(new ZipEntry(name));
        zos.write(data);
        zos.closeEntry();
    }

    private static byte[] readEntryBytes(InputStream in) throws Exception {
        ByteArrayOutputStream baos = new ByteArrayOutputStream();
        byte[] buf = new byte[8192];
        int n;
        while ((n = in.read(buf)) > 0) baos.write(buf, 0, n);
        return baos.toByteArray();
    }

    private static byte[] readAllBytes(InputStream in) throws Exception {
        try {
            return readEntryBytes(in);
        } finally {
            in.close();
        }
    }
}
