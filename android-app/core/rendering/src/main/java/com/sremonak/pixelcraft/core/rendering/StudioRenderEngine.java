package com.sremonak.pixelcraft.core.rendering;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Camera;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;

import com.sremonak.pixelcraft.core.common.CancelToken;
import com.sremonak.pixelcraft.core.common.MemoryBudget;
import com.sremonak.pixelcraft.core.common.ProgressListener;
import com.sremonak.pixelcraft.core.document.AdjustmentLayer;
import com.sremonak.pixelcraft.core.document.BlendMode;
import com.sremonak.pixelcraft.core.document.CanvasBackground;
import com.sremonak.pixelcraft.core.document.DrawingLayer;
import com.sremonak.pixelcraft.core.document.GroupLayer;
import com.sremonak.pixelcraft.core.document.ImageStickerLayer;
import com.sremonak.pixelcraft.core.document.LayerItem;
import com.sremonak.pixelcraft.core.document.PhotoAdjustments;
import com.sremonak.pixelcraft.core.document.ProjectDocument;
import com.sremonak.pixelcraft.core.document.ShapeLayer;
import com.sremonak.pixelcraft.core.document.TextLayer;
import com.sremonak.pixelcraft.core.imageengine.CropTransformHelper;
import com.sremonak.pixelcraft.core.imageengine.PhotoProcessor;
import com.sremonak.pixelcraft.core.imageengine.RetouchProcessor;
import com.sremonak.pixelcraft.core.imageengine.SelectiveMaskEvaluator;

import java.util.List;
import java.util.Random;

/**
 * Memory-Safe Unified Studio Render Engine:
 * - Interactive Preview Proxy Compositor (LruCache-backed per-layer revision caching -> 0 allocs on pan/zoom/move!)
 * - Full-Resolution Cancelable Export Renderer (Original, 1080p, 2K, 4K with MemoryBudget safety!)
 * - Supports Group Layers, Adjustment Layers, Clipping Masks, Layer Masks, and 14 Blend Modes!
 */
public final class StudioRenderEngine {

    private final Context appContext;
    private final BitmapCachePool cachePool;
    private Bitmap reusablePreviewBitmap;

    public StudioRenderEngine(Context context) {
        this.appContext = context.getApplicationContext();
        this.cachePool = new BitmapCachePool(appContext);
    }

    public BitmapCachePool getCachePool() {
        return cachePool;
    }

    public void onTrimMemory() {
        cachePool.trimHalf();
    }

    /**
     * Renders fast proxy preview for interactive canvas viewport.
     */
    public synchronized Bitmap renderPreview(ProjectDocument doc, int maxProxyDim, boolean drawCheckerboardForAlpha) {
        if (doc == null) return null;
        int longest = Math.max(doc.canvasWidth, doc.canvasHeight);
        float scale = (maxProxyDim > 0 && longest > maxProxyDim) ? (maxProxyDim / (float) longest) : 1.0f;
        int outW = Math.max(64, Math.round(doc.canvasWidth * scale));
        int outH = Math.max(64, Math.round(doc.canvasHeight * scale));

        if (reusablePreviewBitmap == null
                || reusablePreviewBitmap.isRecycled()
                || reusablePreviewBitmap.getWidth() != outW
                || reusablePreviewBitmap.getHeight() != outH) {
            if (reusablePreviewBitmap != null && !reusablePreviewBitmap.isRecycled()) {
                reusablePreviewBitmap.recycle();
            }
            reusablePreviewBitmap = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888);
        } else {
            reusablePreviewBitmap.eraseColor(Color.TRANSPARENT);
        }

        renderInternal(doc, reusablePreviewBitmap, scale, drawCheckerboardForAlpha, true, null, null);
        return reusablePreviewBitmap;
    }

    /**
     * Renders memory-safe offscreen export bitmap (Original / Custom / 1080p / 2K / 4K).
     */
    public Bitmap renderExport(ProjectDocument doc, int targetWidth, int targetHeight,
                               boolean forceTransparentBg, CancelToken cancelToken,
                               ProgressListener progress) {
        if (doc == null) return null;
        int[] safeDims = MemoryBudget.clampSafeExportDimensions(appContext, targetWidth, targetHeight);
        int outW = safeDims[0];
        int outH = safeDims[1];
        float scale = outW / (float) Math.max(1, doc.canvasWidth);

        if (progress != null) progress.onProgress(5, "Allocating " + outW + "×" + outH + " export buffer…");
        Bitmap exportBm = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888);

        CanvasBackground savedBg = doc.background;
        if (forceTransparentBg) {
            CanvasBackground trans = savedBg.copy();
            trans.type = CanvasBackground.TYPE_TRANSPARENT;
            doc.background = trans;
        }
        try {
            renderInternal(doc, exportBm, scale, false, false, cancelToken, progress);
        } finally {
            doc.background = savedBg;
        }
        if (cancelToken != null && cancelToken.isCancelled()) {
            exportBm.recycle();
            return null;
        }
        return exportBm;
    }

    /**
     * Merges a subset of layers into a single transparent ImageStickerLayer file.
     */
    public Bitmap renderMergedLayersSubset(ProjectDocument doc, List<LayerItem> subset) {
        Bitmap merged = Bitmap.createBitmap(doc.canvasWidth, doc.canvasHeight, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(merged);
        compositeLayerList(c, merged, doc, subset, 1.0f, false, null, null, 0, subset.size());
        return merged;
    }

    private void renderInternal(ProjectDocument doc, Bitmap targetBm, float scaleFactor,
                                boolean drawCheckerIfTransparent, boolean useCache,
                                CancelToken cancelToken, ProgressListener progress) {
        Canvas canvas = new Canvas(targetBm);
        int outW = targetBm.getWidth();
        int outH = targetBm.getHeight();

        // 1. Render Canvas Background
        drawBackground(canvas, doc.background, outW, outH, drawCheckerIfTransparent);

        if (cancelToken != null && cancelToken.isCancelled()) return;

        // 2. Composite Hierarchical Layer Tree
        int totalLayers = Math.max(1, doc.layers.size());
        compositeLayerList(canvas, targetBm, doc, doc.layers, scaleFactor, useCache, cancelToken, progress, 10, totalLayers);

        if (cancelToken != null && cancelToken.isCancelled()) return;

        // 3. Apply Global Document Photo Adjustments & Post Overlays
        if (progress != null) progress.onProgress(85, "Applying master color grade & cinema finish…");
        applyDocumentEffects(canvas, targetBm, doc.effects);
    }

    private void compositeLayerList(Canvas canvas, Bitmap backingBm, ProjectDocument doc,
                                    List<LayerItem> list, float scaleFactor, boolean useCache,
                                    CancelToken cancelToken, ProgressListener progress,
                                    int basePct, int totalCount) {
        Bitmap prevRenderedAlphaRef = null;
        Matrix prevTransformRef = null;

        for (int i = 0; i < list.size(); i++) {
            if (cancelToken != null && cancelToken.isCancelled()) break;
            LayerItem layer = list.get(i);
            if (!layer.visible || layer.opacity <= 0) continue;

            if (progress != null) {
                int pct = basePct + Math.round((70f * (i + 1)) / Math.max(1, totalCount));
                progress.onProgress(Math.min(84, pct), "Rendering layer: " + layer.name);
            }

            // Case A: Non-Destructive Adjustment Layer (modifies composite underneath!)
            if (layer instanceof AdjustmentLayer) {
                AdjustmentLayer adjLayer = (AdjustmentLayer) layer;
                int w = backingBm.getWidth();
                int h = backingBm.getHeight();
                int[] px = new int[w * h];
                backingBm.getPixels(px, 0, w, 0, 0, w, h);
                int[] orig = (adjLayer.opacity < 255 || adjLayer.blendMode != BlendMode.NORMAL) ? px.clone() : null;
                PhotoProcessor.processPixelsInPlace(px, w, h, adjLayer.adjustments, adjLayer.layerMask);
                if (orig != null) {
                    if (adjLayer.opacity < 255) {
                        for (int k = 0; k < px.length; k++) {
                            int a = (((px[k] >>> 24) & 0xFF) * adjLayer.opacity) / 255;
                            px[k] = (px[k] & 0x00FFFFFF) | (a << 24);
                        }
                    }
                    BlendCompositor.blendPixelBuffers(orig, px, adjLayer.blendMode);
                    backingBm.setPixels(orig, 0, w, 0, 0, w, h);
                } else {
                    backingBm.setPixels(px, 0, w, 0, 0, w, h);
                }
                continue;
            }

            // Case B: Non-Destructive Group Layer
            if (layer instanceof GroupLayer) {
                GroupLayer group = (GroupLayer) layer;
                if (group.children.isEmpty()) continue;
                Bitmap groupBm = Bitmap.createBitmap(backingBm.getWidth(), backingBm.getHeight(), Bitmap.Config.ARGB_8888);
                Canvas gc = new Canvas(groupBm);
                compositeLayerList(gc, groupBm, doc, group.children, scaleFactor, useCache, cancelToken, null, basePct, group.children.size());

                if (group.layerMask != null && group.layerMask.isActive()) {
                    int gw = groupBm.getWidth(), gh = groupBm.getHeight();
                    int[] gpx = new int[gw * gh];
                    groupBm.getPixels(gpx, 0, gw, 0, 0, gw, gh);
                    SelectiveMaskEvaluator.applyMaskToPixelsAlpha(gpx, gw, gh, group.layerMask);
                    groupBm.setPixels(gpx, 0, gw, 0, 0, gw, gh);
                }

                Matrix gm = new Matrix();
                float gcx = group.centerX * scaleFactor;
                float gcy = group.centerY * scaleFactor;
                if (group.scale != 1f) gm.postScale(group.scale, group.scale, gcx, gcy);
                if (group.rotationZ != 0f) gm.postRotate(group.rotationZ, gcx, gcy);

                BlendCompositor.compositeLayerBitmap(canvas, backingBm, groupBm, gm, group.opacity, group.blendMode);
                groupBm.recycle();
                continue;
            }

            // Case C: Content Layer (Text, Shape, Photo/Sticker, Drawing/Bezier)
            boolean cachedOwner = false;
            Bitmap layerBm = null;
            String cacheKey = layer.id + ":" + layer.getContentRevision() + ":" + Math.round(scaleFactor * 1000f);
            if (useCache) {
                layerBm = cachePool.get(cacheKey);
                if (layerBm != null) cachedOwner = true;
            }
            if (layerBm == null) {
                layerBm = renderStyledContentLayer(doc, layer, scaleFactor);
                if (layerBm != null && useCache) {
                    cachePool.put(cacheKey, layerBm);
                    cachedOwner = true;
                }
            }
            if (layerBm == null) continue;

            // Record half-extents in document coordinates for accurate hit-testing & bounding gizmos
            if (layer instanceof DrawingLayer && !((DrawingLayer) layer).isBezierMode) {
                layer.lastHalfWidth = doc.canvasWidth * 0.45f * layer.scale;
                layer.lastHalfHeight = doc.canvasHeight * 0.45f * layer.scale;
            } else {
                layer.lastHalfWidth = (layerBm.getWidth() / scaleFactor) * 0.5f * layer.scale;
                layer.lastHalfHeight = (layerBm.getHeight() / scaleFactor) * 0.5f * layer.scale;
            }

            Matrix xform = buildLayerCanvasTransform(doc, layer, layerBm.getWidth(), layerBm.getHeight(), scaleFactor);

            // Clipping Mask support: clips current layer onto previous content layer's alpha silhouette!
            if (layer.clippingMask && prevRenderedAlphaRef != null && prevTransformRef != null) {
                Bitmap clipped = Bitmap.createBitmap(backingBm.getWidth(), backingBm.getHeight(), Bitmap.Config.ARGB_8888);
                Canvas cc = new Canvas(clipped);
                Paint cp = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
                cc.drawBitmap(layerBm, xform, cp);
                cp.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
                cc.drawBitmap(prevRenderedAlphaRef, prevTransformRef, cp);
                BlendCompositor.compositeLayerBitmap(canvas, backingBm, clipped, new Matrix(), layer.opacity, layer.blendMode);
                clipped.recycle();
            } else if (layer.perspectiveEnabled) {
                drawPerspectiveMeshLayer(canvas, layerBm, layer, scaleFactor);
            } else {
                BlendCompositor.compositeLayerBitmap(canvas, backingBm, layerBm, xform, layer.opacity, layer.blendMode);
            }

            if (!layer.clippingMask) {
                prevRenderedAlphaRef = layerBm;
                prevTransformRef = xform;
            }
            if (!cachedOwner && prevRenderedAlphaRef != layerBm) {
                layerBm.recycle();
            }
        }
    }

    private Bitmap renderStyledContentLayer(ProjectDocument doc, LayerItem layer, float scaleFactor) {
        Bitmap base;
        if (layer instanceof TextLayer) {
            base = TypographyRenderer.renderTextLayer(appContext, (TextLayer) layer, cachePool, scaleFactor);
        } else if (layer instanceof ShapeLayer) {
            base = ShapeStickerVectorRenderer.renderShapeLayer((ShapeLayer) layer, scaleFactor);
        } else if (layer instanceof ImageStickerLayer) {
            base = renderImageStickerLayer((ImageStickerLayer) layer, scaleFactor);
        } else if (layer instanceof DrawingLayer) {
            base = BrushVectorRenderer.renderDrawingLayer((DrawingLayer) layer, doc.canvasWidth, doc.canvasHeight, scaleFactor);
        } else {
            return null;
        }
        if (base == null) return null;

        // 1. Optional Color Overlay
        if (layer.colorOverlayEnabled) {
            Canvas oc = new Canvas(base);
            Paint op = new Paint(Paint.ANTI_ALIAS_FLAG);
            op.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_ATOP));
            if (layer.colorOverlayFillType == 1) {
                op.setShader(layer.colorOverlayGradient.buildShader(new RectF(0, 0, base.getWidth(), base.getHeight())));
            } else {
                op.setColor(layer.colorOverlayColor);
            }
            oc.drawRect(0, 0, base.getWidth(), base.getHeight(), op);
        }

        // 2. Surface Emboss / Normal-Map Bevel
        if (layer.embossEnabled) {
            Material3DRenderer.applySurfaceEmbossInPlace(base, layer);
        }

        // 3. Coherent 3D Extrusion & Material Lighting
        if (layer.extrudeEnabled || layer.shadow3dEnabled) {
            Bitmap extruded = Material3DRenderer.apply3DExtrusionAndMaterial(base, layer, scaleFactor);
            if (extruded != base) {
                base.recycle();
                base = extruded;
            }
        }

        // 4. Outer Drop Shadow / Neon Glow
        if (layer.shadowEnabled && layer.shadowRadius > 0.3f) {
            Bitmap shadowed = applyDropShadow(base, layer, scaleFactor);
            if (shadowed != base) {
                base.recycle();
                base = shadowed;
            }
        }

        // 5. Non-Destructive Layer Mask (Brush / Linear / Radial / Luminance)
        if (layer.layerMask != null && layer.layerMask.isActive()) {
            int w = base.getWidth();
            int h = base.getHeight();
            int[] px = new int[w * h];
            base.getPixels(px, 0, w, 0, 0, w, h);
            SelectiveMaskEvaluator.applyMaskToPixelsAlpha(px, w, h, layer.layerMask);
            base.setPixels(px, 0, w, 0, 0, w, h);
        }

        return base;
    }

    private Bitmap renderImageStickerLayer(ImageStickerLayer layer, float scaleFactor) {
        int targetW = Math.max(32, Math.round(layer.width * scaleFactor));
        int targetH = Math.max(32, Math.round(layer.height * scaleFactor));

        Bitmap raw;
        boolean ownsRaw = false;
        if (layer.sourceType == ImageStickerLayer.SOURCE_FILE && layer.imagePath != null && !layer.imagePath.isEmpty()) {
            int decodeCap = Math.max(targetW, targetH) * 2;
            raw = cachePool.decodeSampledFile(layer.imagePath, Math.max(512, decodeCap), true);
            if (raw == null) {
                raw = ShapeStickerVectorRenderer.renderVectorSticker(0, targetW, targetH);
                ownsRaw = true;
            }
        } else {
            raw = ShapeStickerVectorRenderer.renderVectorSticker(layer.stickerId, targetW, targetH);
            ownsRaw = true;
        }

        // Crop + Straighten + Flip
        Bitmap cropped = CropTransformHelper.applyCropAndStraighten(
                raw, layer.cropLeft, layer.cropTop, layer.cropRight, layer.cropBottom,
                layer.straightenDeg, layer.flipH, layer.flipV
        );
        if (ownsRaw && raw != cropped) raw.recycle();

        Bitmap sized = Bitmap.createScaledBitmap(cropped, targetW, targetH, true);
        if (sized != cropped) cropped.recycle();

        int w = sized.getWidth();
        int h = sized.getHeight();

        // Pixel pipeline: Retouch -> Smart Cutout / Chroma Key -> Photo Adjustments
        boolean needsPixels = !layer.retouchStrokes.isEmpty()
                || layer.smartBgCutout
                || layer.chromaEnabled
                || layer.adjustments.hasPixelAdjustments();

        if (needsPixels) {
            int[] px = new int[w * h];
            sized.getPixels(px, 0, w, 0, 0, w, h);

            if (!layer.retouchStrokes.isEmpty()) {
                RetouchProcessor.applyRetouchStrokes(px, w, h, layer.retouchStrokes);
            }
            if (layer.smartBgCutout) {
                RetouchProcessor.applySmartBackgroundCutout(px, w, h, layer.chromaTolerance, layer.chromaFeather);
            }
            if (layer.chromaEnabled) {
                RetouchProcessor.applyChromaKey(px, layer.chromaColor, layer.chromaTolerance, layer.chromaFeather);
            }
            if (layer.adjustments.hasPixelAdjustments()) {
                PhotoProcessor.processPixelsInPlace(px, w, h, layer.adjustments, null);
            }
            sized.setPixels(px, 0, w, 0, 0, w, h);
        }

        // Eraser strokes
        if (!layer.eraserStrokes.isEmpty()) {
            Canvas ec = new Canvas(sized);
            Paint ep = new Paint(Paint.ANTI_ALIAS_FLAG);
            ep.setStyle(Paint.Style.STROKE);
            ep.setStrokeCap(Paint.Cap.ROUND);
            ep.setStrokeJoin(Paint.Join.ROUND);
            ep.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
            for (ImageStickerLayer.EraserStroke es : layer.eraserStrokes) {
                if (es.points.isEmpty()) continue;
                ep.setStrokeWidth(Math.max(2f, es.radius * 2f * scaleFactor));
                if (es.feather > 0.5f) {
                    ep.setMaskFilter(new BlurMaskFilter(es.feather * scaleFactor, BlurMaskFilter.Blur.NORMAL));
                } else {
                    ep.setMaskFilter(null);
                }
                Path path = new Path();
                float[] p0 = es.points.get(0);
                path.moveTo(p0[0] * w, p0[1] * h);
                for (int i = 1; i < es.points.size(); i++) {
                    float[] pt = es.points.get(i);
                    path.lineTo(pt[0] * w, pt[1] * h);
                }
                ec.drawPath(path, ep);
            }
        }

        // Circular mask & optional border stroke
        if (layer.circularCrop || (layer.strokeEnabled && layer.strokeWidth > 0.3f)) {
            int pad = layer.strokeEnabled ? Math.round(layer.strokeWidth * scaleFactor + 6f) : 0;
            Bitmap framed = Bitmap.createBitmap(w + pad * 2, h + pad * 2, Bitmap.Config.ARGB_8888);
            Canvas fc = new Canvas(framed);
            RectF rect = new RectF(pad, pad, pad + w, pad + h);
            if (layer.circularCrop) {
                Path oval = new Path();
                oval.addOval(rect, Path.Direction.CW);
                fc.save();
                fc.clipPath(oval);
                fc.drawBitmap(sized, pad, pad, null);
                fc.restore();
                if (layer.strokeEnabled) {
                    Paint sp = new Paint(Paint.ANTI_ALIAS_FLAG);
                    sp.setStyle(Paint.Style.STROKE);
                    sp.setStrokeWidth(layer.strokeWidth * scaleFactor);
                    sp.setColor(layer.strokeColor);
                    fc.drawOval(rect, sp);
                }
            } else {
                fc.drawBitmap(sized, pad, pad, null);
                if (layer.strokeEnabled) {
                    Paint sp = new Paint(Paint.ANTI_ALIAS_FLAG);
                    sp.setStyle(Paint.Style.STROKE);
                    sp.setStrokeWidth(layer.strokeWidth * scaleFactor);
                    sp.setColor(layer.strokeColor);
                    fc.drawRect(rect, sp);
                }
            }
            sized.recycle();
            sized = framed;
        }
        return sized;
    }

    private static Bitmap applyDropShadow(Bitmap src, LayerItem layer, float scaleFactor) {
        float rad = Math.max(1f, layer.shadowRadius * scaleFactor);
        float dx = layer.shadowDx * scaleFactor;
        float dy = layer.shadowDy * scaleFactor;
        int pad = Math.round(rad * 1.8f + Math.max(Math.abs(dx), Math.abs(dy)) + 8f);

        Bitmap out = Bitmap.createBitmap(src.getWidth() + pad * 2, src.getHeight() + pad * 2, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(out);

        Bitmap alpha = src.extractAlpha();
        Paint sp = new Paint(Paint.ANTI_ALIAS_FLAG);
        sp.setColor(layer.shadowColor);
        sp.setMaskFilter(new BlurMaskFilter(rad, BlurMaskFilter.Blur.NORMAL));
        c.drawBitmap(alpha, pad + dx, pad + dy, sp);
        alpha.recycle();

        c.drawBitmap(src, pad, pad, null);
        return out;
    }

    private Matrix buildLayerCanvasTransform(ProjectDocument doc, LayerItem layer, int bmW, int bmH, float scaleFactor) {
        boolean fullCanvasBrush = (layer instanceof DrawingLayer) && !((DrawingLayer) layer).isBezierMode;
        float cx = fullCanvasBrush ? (doc.canvasWidth * 0.5f * scaleFactor) : (layer.centerX * scaleFactor);
        float cy = fullCanvasBrush ? (doc.canvasHeight * 0.5f * scaleFactor) : (layer.centerY * scaleFactor);

        Matrix m = new Matrix();
        if (Math.abs(layer.rotationX) > 0.2f || Math.abs(layer.rotationY) > 0.2f) {
            Camera cam = new Camera();
            cam.save();
            cam.setLocation(0f, 0f, -14f);
            cam.rotateX(layer.rotationX);
            cam.rotateY(layer.rotationY);
            cam.getMatrix(m);
            cam.restore();
            m.preTranslate(-bmW * 0.5f, -bmH * 0.5f);
            m.postTranslate(bmW * 0.5f, bmH * 0.5f);
        }

        m.postTranslate(-bmW * 0.5f, -bmH * 0.5f);
        if (layer.skewX != 0f || layer.skewY != 0f) {
            m.postSkew(layer.skewX, layer.skewY);
        }
        if (layer.scale != 1f) {
            m.postScale(layer.scale, layer.scale);
        }
        if (layer.rotationZ != 0f) {
            m.postRotate(layer.rotationZ);
        }
        m.postTranslate(cx, cy);
        return m;
    }

    private void drawPerspectiveMeshLayer(Canvas canvas, Bitmap bm, LayerItem layer, float scaleFactor) {
        float hw = bm.getWidth() * 0.5f * layer.scale;
        float hh = bm.getHeight() * 0.5f * layer.scale;
        float cx = layer.centerX * scaleFactor;
        float cy = layer.centerY * scaleFactor;
        float left = cx - hw, top = cy - hh, w = hw * 2f, h = hh * 2f;

        float[] q = layer.perspectiveQuad;
        float x0 = left + q[0] * w, y0 = top + q[1] * h;
        float x1 = left + q[2] * w, y1 = top + q[3] * h;
        float x2 = left + q[4] * w, y2 = top + q[5] * h;
        float x3 = left + q[6] * w, y3 = top + q[7] * h;

        int grid = 8;
        float[] verts = new float[(grid + 1) * (grid + 1) * 2];
        int k = 0;
        for (int r = 0; r <= grid; r++) {
            float v = r / (float) grid;
            for (int c = 0; c <= grid; c++) {
                float u = c / (float) grid;
                float tx = (1 - u) * (1 - v) * x0 + u * (1 - v) * x1 + u * v * x2 + (1 - u) * v * x3;
                float ty = (1 - u) * (1 - v) * y0 + u * (1 - v) * y1 + u * v * y2 + (1 - u) * v * y3;
                verts[k++] = tx;
                verts[k++] = ty;
            }
        }
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        p.setAlpha(layer.opacity);
        canvas.drawBitmapMesh(bm, grid, grid, verts, 0, null, 0, p);
    }

    private void drawBackground(Canvas canvas, CanvasBackground bg, int w, int h, boolean drawChecker) {
        RectF bounds = new RectF(0, 0, w, h);
        if (bg.type == CanvasBackground.TYPE_TRANSPARENT) {
            if (drawChecker) {
                int cell = Math.max(12, Math.min(w, h) / 36);
                Paint dark = new Paint();
                dark.setColor(0xFF1F2229);
                Paint light = new Paint();
                light.setColor(0xFF2B2F38);
                canvas.drawRect(bounds, dark);
                for (int y = 0; y < h; y += cell) {
                    for (int x = ((y / cell) % 2 == 0 ? 0 : cell); x < w; x += cell * 2) {
                        canvas.drawRect(x, y, Math.min(w, x + cell), Math.min(h, y + cell), light);
                    }
                }
            }
            return;
        }
        if (bg.type == CanvasBackground.TYPE_SOLID) {
            canvas.drawColor(bg.solidColor);
            return;
        }
        if (bg.type == CanvasBackground.TYPE_GRADIENT) {
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            p.setShader(bg.gradient.buildShader(bounds));
            canvas.drawRect(bounds, p);
            return;
        }
        if (bg.type == CanvasBackground.TYPE_IMAGE && bg.imagePath != null && !bg.imagePath.isEmpty()) {
            Bitmap img = cachePool.decodeSampledFile(bg.imagePath, Math.max(w, h), true);
            if (img != null) {
                Matrix m = new Matrix();
                float sx = w / (float) img.getWidth();
                float sy = h / (float) img.getHeight();
                float sc = Math.max(sx, sy);
                m.postTranslate(-img.getWidth() * 0.5f, -img.getHeight() * 0.5f);
                m.postScale(bg.imageFlipH ? -sc : sc, bg.imageFlipV ? -sc : sc);
                if (bg.rotationDeg != 0) m.postRotate(bg.rotationDeg);
                m.postTranslate(w * 0.5f, h * 0.5f);
                canvas.drawBitmap(img, m, new Paint(Paint.FILTER_BITMAP_FLAG));
                return;
            }
        }
        drawProceduralStudioBackground(canvas, bg.proceduralIndex, w, h);
    }

    private void drawProceduralStudioBackground(Canvas canvas, int preset, int w, int h) {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        RectF r = new RectF(0, 0, w, h);
        switch (preset % 10) {
            case 0: // Graphite Studio Glow
                p.setShader(new RadialGradient(w * 0.5f, h * 0.42f, Math.max(w, h) * 0.72f,
                        new int[]{0xFF282C37, 0xFF15171D, 0xFF0B0C0F}, null, Shader.TileMode.CLAMP));
                canvas.drawRect(r, p);
                break;
            case 1: { // Cyber Neon Grid
                p.setShader(new LinearGradient(0, 0, 0, h, 0xFF0B0719, 0xFF1E0B36, Shader.TileMode.CLAMP));
                canvas.drawRect(r, p);
                Paint gp = new Paint(Paint.ANTI_ALIAS_FLAG);
                gp.setColor(0x33EC4899);
                gp.setStrokeWidth(Math.max(1f, w / 520f));
                int step = Math.max(24, w / 18);
                for (int x = 0; x < w; x += step) canvas.drawLine(x, 0, x, h, gp);
                for (int y = 0; y < h; y += step) canvas.drawLine(0, y, w, y, gp);
                break;
            }
            case 2: { // Warm Gold Bokeh
                p.setShader(new RadialGradient(w * 0.5f, h * 0.5f, Math.max(w, h) * 0.75f,
                        0xFF2A2112, 0xFF101114, Shader.TileMode.CLAMP));
                canvas.drawRect(r, p);
                Random rng = new Random(42L);
                Paint bp = new Paint(Paint.ANTI_ALIAS_FLAG);
                for (int i = 0; i < 24; i++) {
                    float bx = rng.nextFloat() * w;
                    float by = rng.nextFloat() * h;
                    float br = (0.03f + rng.nextFloat() * 0.11f) * Math.min(w, h);
                    bp.setColor(((16 + rng.nextInt(32)) << 24) | 0x00E8C864);
                    canvas.drawCircle(bx, by, br, bp);
                }
                break;
            }
            case 3: { // Editorial Sunburst
                canvas.drawColor(0xFF171920);
                Paint ray = new Paint(Paint.ANTI_ALIAS_FLAG);
                ray.setColor(0x14D4AF37);
                float cx = w * 0.5f, cy = h * 0.5f;
                float rad = Math.max(w, h) * 1.2f;
                for (int i = 0; i < 24; i += 2) {
                    Path sp = new Path();
                    double a0 = Math.toRadians(i * 15);
                    double a1 = Math.toRadians((i + 1) * 15);
                    sp.moveTo(cx, cy);
                    sp.lineTo(cx + (float) Math.cos(a0) * rad, cy + (float) Math.sin(a0) * rad);
                    sp.lineTo(cx + (float) Math.cos(a1) * rad, cy + (float) Math.sin(a1) * rad);
                    sp.close();
                    canvas.drawPath(sp, ray);
                }
                break;
            }
            case 6: // Fine Archival Paper
                p.setShader(new RadialGradient(w * 0.5f, h * 0.5f, Math.max(w, h) * 0.8f,
                        0xFFF8F5EC, 0xFFE6DFCE, Shader.TileMode.CLAMP));
                canvas.drawRect(r, p);
                break;
            case 7: // Liquid Aurora Mesh
                p.setShader(new LinearGradient(0, 0, w, h,
                        new int[]{0xFF0F172A, 0xFF1E3A8A, 0xFF312E81, 0xFF0F172A},
                        null, Shader.TileMode.CLAMP));
                canvas.drawRect(r, p);
                break;
            default:
                p.setShader(new LinearGradient(0, 0, w, h, 0xFF1B1D22, 0xFF101114, Shader.TileMode.CLAMP));
                canvas.drawRect(r, p);
                break;
        }
    }

    private void applyDocumentEffects(Canvas canvas, Bitmap targetBm, PhotoAdjustments fx) {
        if (fx == null) return;
        int w = targetBm.getWidth();
        int h = targetBm.getHeight();

        if (fx.hasPixelAdjustments()) {
            int[] px = new int[w * h];
            targetBm.getPixels(px, 0, w, 0, 0, w, h);
            PhotoProcessor.processPixelsInPlace(px, w, h, fx, null);
            targetBm.setPixels(px, 0, w, 0, 0, w, h);
        }

        if (fx.vignetteEnabled && fx.vignetteIntensity > 0) {
            Paint vp = new Paint(Paint.ANTI_ALIAS_FLAG);
            int maxAlpha = Math.min(245, Math.round((fx.vignetteIntensity / 100f) * 235f));
            int rgb = fx.vignetteColor & 0x00FFFFFF;
            float innerStop = Math.max(0.12f, 1f - (fx.vignetteFeather / 100f) * 0.78f);
            vp.setShader(new RadialGradient(w * 0.5f, h * 0.5f, Math.max(w, h) * 0.72f,
                    new int[]{rgb, (maxAlpha << 24) | rgb},
                    new float[]{innerStop, 1f}, Shader.TileMode.CLAMP));
            canvas.drawRect(0, 0, w, h, vp);
        }

        if (fx.stripesEnabled && fx.stripesAlpha > 0) {
            Paint sp = new Paint();
            sp.setColor((Math.min(200, fx.stripesAlpha * 2) << 24));
            int step = Math.max(4, fx.stripesSpacing);
            for (int y = 0; y < h; y += step) {
                canvas.drawRect(0, y, w, y + 1.5f, sp);
            }
        }

        if (fx.noiseEnabled && fx.noiseAlpha > 0) {
            Random rng = new Random(9001L);
            Paint np = new Paint();
            int count = Math.min(18000, (w * h) / 48);
            int a = Math.min(140, fx.noiseAlpha);
            for (int i = 0; i < count; i++) {
                int x = rng.nextInt(w);
                int y = rng.nextInt(h);
                np.setColor((a << 24) | (rng.nextBoolean() ? 0x00FFFFFF : 0x00000000));
                canvas.drawPoint(x, y, np);
            }
        }
    }
}
