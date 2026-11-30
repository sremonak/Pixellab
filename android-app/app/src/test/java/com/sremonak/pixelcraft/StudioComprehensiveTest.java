package com.sremonak.pixelcraft;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;

import com.sremonak.pixelcraft.core.common.CancelToken;
import com.sremonak.pixelcraft.core.document.AdjustmentLayer;
import com.sremonak.pixelcraft.core.document.BlendMode;
import com.sremonak.pixelcraft.core.document.CanvasBackground;
import com.sremonak.pixelcraft.core.document.DrawingLayer;
import com.sremonak.pixelcraft.core.document.GroupLayer;
import com.sremonak.pixelcraft.core.document.ImageStickerLayer;
import com.sremonak.pixelcraft.core.document.LayerMask;
import com.sremonak.pixelcraft.core.document.Material3DSpec;
import com.sremonak.pixelcraft.core.document.ProjectDocument;
import com.sremonak.pixelcraft.core.document.ShapeLayer;
import com.sremonak.pixelcraft.core.document.TextLayer;
import com.sremonak.pixelcraft.core.document.UndoHistoryManager;
import com.sremonak.pixelcraft.core.imageengine.PhotoProcessor;
import com.sremonak.pixelcraft.core.imageengine.RetouchProcessor;
import com.sremonak.pixelcraft.core.rendering.BlendCompositor;
import com.sremonak.pixelcraft.core.rendering.StudioRenderEngine;
import com.sremonak.pixelcraft.core.rendering.TypographyRenderer;
import com.sremonak.pixelcraft.core.storage.ProjectRepository;

import org.junit.Test;
import org.junit.runner.RunWith;
import org.robolectric.RobolectricTestRunner;
import org.robolectric.RuntimeEnvironment;
import org.robolectric.annotation.Config;
import org.robolectric.annotation.GraphicsMode;

import java.io.File;
import java.io.FileOutputStream;
import java.util.Arrays;
import java.util.List;

import static org.junit.Assert.assertEquals;
import static org.junit.Assert.assertFalse;
import static org.junit.Assert.assertNotNull;
import static org.junit.Assert.assertNull;
import static org.junit.Assert.assertTrue;

@RunWith(RobolectricTestRunner.class)
@Config(sdk = 33)
@GraphicsMode(GraphicsMode.Mode.NATIVE)
public class StudioComprehensiveTest {

    @Test
    public void testDocumentV2SerializationAndV1BackwardCompatibility() throws Exception {
        ProjectDocument doc = new ProjectDocument();
        doc.projectTitle = "Bangla & 3D Master";
        doc.canvasWidth = 1920;
        doc.canvasHeight = 1080;

        TextLayer bn = new TextLayer("স্বপ্ন ও সৌন্দর্য");
        bn.fontKey = "asset:HindSiliguri-Bold.ttf";
        bn.textMaterial = TextLayer.MAT_WARM_GOLD;
        bn.warpMode = TextLayer.WARP_ARCH;
        bn.warpIntensity = 35;
        bn.blendMode = BlendMode.SCREEN;
        doc.addLayer(bn);

        ShapeLayer boolShape = new ShapeLayer(ShapeLayer.SHAPE_HEXAGON);
        boolShape.booleanOp = ShapeLayer.BOOL_DIFFERENCE;
        boolShape.secondaryShapeType = ShapeLayer.SHAPE_CIRCLE;
        boolShape.extrudeEnabled = true;
        boolShape.material3D.materialType = Material3DSpec.MAT_CHROME;
        doc.addLayer(boolShape);

        DrawingLayer bez = DrawingLayer.createDefaultBezier(600f, 500f);
        doc.addLayer(bez);

        AdjustmentLayer grade = new AdjustmentLayer("Cinema LUT");
        grade.adjustments.exposure = 35;
        grade.adjustments.clarity = 28;
        grade.adjustments.builtInLutIndex = 1;
        grade.layerMask.mode = LayerMask.MODE_RADIAL_GRADIENT;
        doc.addLayer(grade);

        doc.multiSelectedIds.add(bn.id);
        doc.multiSelectedIds.add(boolShape.id);
        GroupLayer grp = doc.groupSelectedLayers("Hero Group");
        assertNotNull(grp);
        assertEquals(2, grp.children.size());

        String json = doc.toJsonString();
        ProjectDocument restored = ProjectDocument.fromJsonString(json);
        assertEquals("Bangla & 3D Master", restored.projectTitle);
        assertEquals(1920, restored.canvasWidth);
        assertEquals(3, restored.layers.size()); // Group + Bezier + Adjustment
        assertTrue(restored.layers.get(0) instanceof GroupLayer);
        assertEquals(2, ((GroupLayer) restored.layers.get(0)).children.size());

        // Legacy v1 .pcs JSON compatibility test
        String legacyV1Json = "{\"formatVersion\":1,\"canvasWidth\":1280,\"canvasHeight\":1280,"
                + "\"background\":{\"type\":0,\"solidColor\":-15724262},"
                + "\"effects\":{\"vignetteEnabled\":true,\"vignetteIntensity\":60},"
                + "\"layers\":[{\"kind\":\"image\",\"id\":\"v1-img\",\"name\":\"Legacy Photo\","
                + "\"brightness\":25,\"contrast\":15,\"saturation\":-10,\"hue\":12}]}";
        ProjectDocument fromV1 = ProjectDocument.fromJsonString(legacyV1Json);
        assertEquals(1, fromV1.layers.size());
        ImageStickerLayer migratedImg = (ImageStickerLayer) fromV1.layers.get(0);
        assertEquals(25, migratedImg.adjustments.brightness);
        assertEquals(15, migratedImg.adjustments.contrast);
        assertEquals(-10, migratedImg.adjustments.saturation);
        assertEquals(12, migratedImg.adjustments.hue);
    }

    @Test
    public void testUndoRedoHistoryManager() {
        UndoHistoryManager history = new UndoHistoryManager();
        ProjectDocument doc = new ProjectDocument();
        history.resetWith(doc);
        assertFalse(history.canUndo());

        doc.addLayer(new TextLayer("Step 1"));
        history.recordSnapshot(doc);
        assertTrue(history.canUndo());

        doc.addLayer(new ShapeLayer(ShapeLayer.SHAPE_STAR_5));
        history.recordSnapshot(doc);
        assertEquals(2, history.getUndoDepth());

        ProjectDocument afterUndo = history.undo();
        assertNotNull(afterUndo);
        assertEquals(1, afterUndo.layers.size());
        assertTrue(history.canRedo());

        ProjectDocument afterRedo = history.redo();
        assertNotNull(afterRedo);
        assertEquals(2, afterRedo.layers.size());
    }

    @Test
    public void testLayerAlignmentDistributionAndAllBlendModes() {
        ProjectDocument doc = new ProjectDocument();
        TextLayer l1 = new TextLayer("A"); l1.centerX = 100f;
        TextLayer l2 = new TextLayer("B"); l2.centerX = 220f;
        TextLayer l3 = new TextLayer("C"); l3.centerX = 700f;
        doc.addLayer(l1);
        doc.addLayer(l2);
        doc.addLayer(l3);

        doc.multiSelectedIds.addAll(Arrays.asList(l1.id, l2.id, l3.id));
        doc.alignOrDistribute(6); // Equal horizontal distribution
        assertEquals(400f, l2.centerX, 0.5f);

        // Verify all 14 blend modes produce valid bounded [0..1] channels & ARGB pixels
        for (BlendMode mode : BlendMode.values()) {
            int[] dst = new int[]{0xFF806040};
            int[] src = new int[]{0xCC40A0E0};
            BlendCompositor.blendPixelBuffers(dst, src, mode);
            int a = (dst[0] >>> 24) & 0xFF;
            assertTrue("Alpha must remain opaque/valid for mode " + mode, a >= 200 && a <= 255);
        }
    }

    @Test
    public void testPhotoEngineAndRetouchAlgorithms() {
        int w = 48, h = 48;
        int[] px = new int[w * h];
        for (int y = 0; y < h; y++) {
            for (int x = 0; x < w; x++) {
                // White studio perimeter, dark red pupil spot at center
                boolean centerSpot = Math.hypot(x - 24, y - 24) <= 4;
                px[y * w + x] = centerSpot ? 0xFFE01818 : 0xFFF4F4F4;
            }
        }

        // 1. Red-Eye neutralization on center pupil
        ImageStickerLayer.RetouchStroke redEye = new ImageStickerLayer.RetouchStroke();
        redEye.mode = ImageStickerLayer.RETOUCH_RED_EYE;
        redEye.radius = 0.15f;
        redEye.strength = 1.0f;
        redEye.points.add(new float[]{0.5f, 0.5f});
        RetouchProcessor.applyRetouchStrokes(px, w, h, Arrays.asList(redEye));
        int fixedCenter = px[24 * w + 24];
        assertTrue("Red-eye glare must be reduced significantly", ((fixedCenter >> 16) & 0xFF) < 120);

        // 2. Smart Perimeter Edge-Cluster Cutout removes white studio background while keeping center subject
        RetouchProcessor.applySmartBackgroundCutout(px, w, h, 25, 0);
        assertEquals("Corner background pixel should become transparent", 0, (px[0] >>> 24) & 0xFF);
        assertEquals("Foreground center subject should stay opaque", 255, (px[24 * w + 24] >>> 24) & 0xFF);

        // 3. PhotoProcessor Exposure + LUT + Selective Mask
        int[] gradePx = new int[32 * 32];
        Arrays.fill(gradePx, 0xFF607080);
        com.sremonak.pixelcraft.core.document.PhotoAdjustments adj = new com.sremonak.pixelcraft.core.document.PhotoAdjustments();
        adj.exposure = 60;
        adj.temperature = 30;
        adj.clarity = 25;
        adj.builtInLutIndex = 2; // Warm Golden Hour
        PhotoProcessor.processPixelsInPlace(gradePx, 32, 32, adj, null);
        assertTrue("Exposure +60 should brighten mid-gray pixel", ((gradePx[16 * 32 + 16] >> 16) & 0xFF) > 0x60);
    }

    @Test
    public void testBanglaComplexScriptAndMultilingualTypography() {
        Context ctx = RuntimeEnvironment.getApplication();
        StudioRenderEngine engine = new StudioRenderEngine(ctx);

        String[] bengaliFonts = new String[]{
                "asset:HindSiliguri-Bold.ttf",
                "asset:Galada-Regular.ttf",
                "asset:Atma-Bold.ttf"
        };

        for (String fk : bengaliFonts) {
            TextLayer bn = new TextLayer("সৃজনশীল বাংলা — ক্ষ জ্ঞ শ্র স্বপ্ন ও সৌন্দর্য 2026");
            bn.fontKey = fk;
            bn.textSize = 72f;
            bn.textMaterial = TextLayer.MAT_WARM_GOLD;
            Bitmap bm = TypographyRenderer.renderTextLayer(ctx, bn, engine.getCachePool(), 1.0f);
            assertNotNull(bm);
            assertTrue(bm.getWidth() > 100 && bm.getHeight() > 50);

            // Verify non-empty rendered ink pixels
            int[] px = new int[bm.getWidth() * bm.getHeight()];
            bm.getPixels(px, 0, bm.getWidth(), 0, 0, bm.getWidth(), bm.getHeight());
            int nonZero = 0;
            for (int c : px) if (((c >>> 24) & 0xFF) > 16) nonZero++;
            assertTrue("Rendered Bangla bitmap must contain visible shaped glyphs for " + fk, nonZero > 100);
            bm.recycle();
        }

        // Verify Grapheme + Indic Akshara Vertical Stacking keeps Bangla matras & Juktakkhor conjuncts intact!
        String stackedMatra = TypographyRenderer.toGraphemeVerticalString("কী");
        assertFalse("Bangla base consonant ক and matra ী must NOT be split by newline", stackedMatra.contains("\n"));
        String stackedConjunct = TypographyRenderer.toGraphemeVerticalString("স্ত্রী");
        assertFalse("Bangla Juktakkhor conjunct স্ত্রী must stay intact as one orthographic syllable", stackedConjunct.contains("\n"));
        String stackedWord = TypographyRenderer.toGraphemeVerticalString("বাংলা");
        assertEquals("বাং\nলা", stackedWord);
    }

    @Test
    public void testPortablePxcProjectBundleAndCrashRecovery() throws Exception {
        Context ctx = RuntimeEnvironment.getApplication();
        ProjectRepository repo = new ProjectRepository(ctx);
        StudioRenderEngine engine = new StudioRenderEngine(ctx);

        // Create external test photo asset
        File samplePhoto = new File(ctx.getCacheDir(), "unit_photo.png");
        Bitmap pbm = Bitmap.createBitmap(120, 90, Bitmap.Config.ARGB_8888);
        new Canvas(pbm).drawColor(Color.rgb(40, 120, 200));
        try (FileOutputStream fos = new FileOutputStream(samplePhoto)) {
            pbm.compress(Bitmap.CompressFormat.PNG, 100, fos);
        }
        pbm.recycle();

        ProjectDocument doc = new ProjectDocument();
        doc.projectTitle = "Portable Bundle Test";
        ImageStickerLayer photoLayer = ImageStickerLayer.createFromFile(samplePhoto.getAbsolutePath(), 400f, 300f);
        doc.addLayer(photoLayer);

        // Save .pxc bundle, then delete original cache file to prove bundle self-containment!
        File pxc = repo.saveProjectBundle(doc, engine);
        assertTrue(pxc.exists() && pxc.length() > 200);
        samplePhoto.delete();

        ProjectDocument reopened = repo.openProjectFile(pxc);
        assertEquals("Portable Bundle Test", reopened.projectTitle);
        ImageStickerLayer reopenedPhoto = (ImageStickerLayer) reopened.layers.get(0);
        assertTrue("Unpacked embedded asset must exist on disk", new File(reopenedPhoto.imagePath).exists());

        List<ProjectRepository.ProjectSummary> list = repo.listSavedProjects();
        assertFalse(list.isEmpty());

        // Autosave & Crash Recovery
        repo.writeAutosave(reopened);
        assertTrue(repo.hasCrashRecovery());
        ProjectDocument recovered = repo.loadCrashRecovery();
        assertNotNull(recovered);
        assertEquals("Portable Bundle Test", recovered.projectTitle);
        repo.clearCrashRecovery();
        assertFalse(repo.hasCrashRecovery());
    }

    @Test
    public void testExportPipelineTransparentPng4KAndCancelToken() {
        Context ctx = RuntimeEnvironment.getApplication();
        StudioRenderEngine engine = new StudioRenderEngine(ctx);

        ProjectDocument doc = ProjectDocument.buildTemplate(11); // Transparent Brand Mark
        doc.background.type = CanvasBackground.TYPE_TRANSPARENT;

        // 1. Transparent PNG verification
        Bitmap alphaExport = engine.renderExport(doc, 640, 640, true, new CancelToken(), null);
        assertNotNull(alphaExport);
        assertEquals("Corner of transparent PNG export must have 0 alpha", 0, Color.alpha(alphaExport.getPixel(2, 2)));
        alphaExport.recycle();

        // 2. 4K UHD safe export verification
        Bitmap uhd = engine.renderExport(doc, 3840, 2160, false, new CancelToken(), null);
        assertNotNull(uhd);
        assertTrue(uhd.getWidth() >= 1080 && uhd.getHeight() >= 600);
        uhd.recycle();

        // 3. Pre-cancelled token aborts cleanly and returns null
        CancelToken preCancelled = new CancelToken();
        preCancelled.cancel();
        Bitmap aborted = engine.renderExport(doc, 1920, 1080, false, preCancelled, null);
        assertNull(aborted);
    }
}
