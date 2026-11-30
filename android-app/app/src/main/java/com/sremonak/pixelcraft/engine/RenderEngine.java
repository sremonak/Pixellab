package com.sremonak.pixelcraft.engine;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.BlurMaskFilter;
import android.graphics.Camera;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.DashPathEffect;
import android.graphics.EmbossMaskFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.Typeface;
import android.text.TextPaint;

import com.sremonak.pixelcraft.model.CanvasBackground;
import com.sremonak.pixelcraft.model.DrawingLayer;
import com.sremonak.pixelcraft.model.GradientSpec;
import com.sremonak.pixelcraft.model.ImageStickerLayer;
import com.sremonak.pixelcraft.model.LayerItem;
import com.sremonak.pixelcraft.model.PostEffects;
import com.sremonak.pixelcraft.model.ProjectDocument;
import com.sremonak.pixelcraft.model.ShapeLayer;
import com.sremonak.pixelcraft.model.TextLayer;
import com.sremonak.pixelcraft.util.FontRepository;
import com.sremonak.pixelcraft.util.StorageHelper;

import java.io.File;
import java.io.FileOutputStream;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

public class RenderEngine {

    private final Context context;
    private final Map<String, Bitmap> bgImageCache = new HashMap<>();
    private final Map<String, Bitmap> textureCache = new HashMap<>();
    private Bitmap noiseTile;

    public RenderEngine(Context context) {
        this.context = context.getApplicationContext();
    }

    public Bitmap renderExportBitmap(ProjectDocument doc, int targetWidth, int targetHeight) {
        int outW = Math.max(64, targetWidth);
        int outH = Math.max(64, targetHeight);
        Bitmap out = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(out);
        float sx = (float) outW / (float) doc.canvasWidth;
        float sy = (float) outH / (float) doc.canvasHeight;
        canvas.save();
        canvas.scale(sx, sy);
        renderScene(canvas, doc, true);
        canvas.restore();
        return out;
    }

    public void renderScene(Canvas outCanvas, ProjectDocument doc, boolean forExport) {
        int cw = doc.canvasWidth;
        int ch = doc.canvasHeight;

        boolean needColorFilter = doc.effects.hasColorAdjustments();
        Bitmap sceneBuffer = null;
        Canvas canvas = outCanvas;

        if (needColorFilter) {
            sceneBuffer = Bitmap.createBitmap(cw, ch, Bitmap.Config.ARGB_8888);
            canvas = new Canvas(sceneBuffer);
        }

        // 1. Background
        drawBackground(canvas, doc.background, cw, ch, forExport);

        // 2. Layers in bottom-to-top order
        for (LayerItem layer : doc.layers) {
            if (!layer.visible || layer.opacity <= 0) continue;
            drawLayer(canvas, layer);
        }

        // 3. Apply global ColorMatrix if active
        if (needColorFilter && sceneBuffer != null) {
            Paint cfPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
            cfPaint.setColorFilter(PostEffects.buildColorFilter(
                    doc.effects.brightness,
                    doc.effects.contrast,
                    doc.effects.saturation,
                    doc.effects.hue
            ));
            outCanvas.drawBitmap(sceneBuffer, 0f, 0f, cfPaint);
            sceneBuffer.recycle();
        }

        // 4. Post overlays: Stripes, Vignette, Film Grain
        drawPostOverlays(outCanvas, doc.effects, cw, ch);
    }

    // =========================================================================
    // Background Renderer
    // =========================================================================

    private void drawBackground(Canvas canvas, CanvasBackground bg, int w, int h, boolean forExport) {
        RectF full = new RectF(0, 0, w, h);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);

        if (bg.type == CanvasBackground.TYPE_TRANSPARENT) {
            if (!forExport) {
                int cell = Math.max(16, Math.min(w, h) / 32);
                Paint light = new Paint();
                light.setColor(0xFFCBD5E1);
                Paint dark = new Paint();
                dark.setColor(0xFF94A3B8);
                canvas.drawRect(full, light);
                for (int y = 0; y < h; y += cell) {
                    for (int x = 0; x < w; x += cell) {
                        if (((x / cell) + (y / cell)) % 2 == 1) {
                            canvas.drawRect(x, y, Math.min(w, x + cell), Math.min(h, y + cell), dark);
                        }
                    }
                }
            }
            return;
        }

        canvas.save();
        if (bg.rotationDeg != 0) {
            canvas.rotate(bg.rotationDeg, w * 0.5f, h * 0.5f);
        }

        if (bg.type == CanvasBackground.TYPE_SOLID) {
            p.setColor(bg.solidColor);
            canvas.drawRect(full, p);
        } else if (bg.type == CanvasBackground.TYPE_GRADIENT) {
            p.setShader(bg.gradient.buildShader(full));
            canvas.drawRect(full, p);
        } else if (bg.type == CanvasBackground.TYPE_IMAGE && bg.imagePath != null && !bg.imagePath.isEmpty()) {
            Bitmap bmp = getCachedBitmap(bgImageCache, bg.imagePath, 2048);
            if (bmp != null) {
                canvas.save();
                canvas.scale(bg.imageFlipH ? -1f : 1f, bg.imageFlipV ? -1f : 1f, w * 0.5f, h * 0.5f);
                float scale = Math.max((float) w / bmp.getWidth(), (float) h / bmp.getHeight());
                float dw = bmp.getWidth() * scale;
                float dh = bmp.getHeight() * scale;
                RectF dst = new RectF((w - dw) * 0.5f, (h - dh) * 0.5f, (w + dw) * 0.5f, (h + dh) * 0.5f);
                p.setFilterBitmap(true);
                canvas.drawBitmap(bmp, null, dst, p);
                canvas.restore();
            } else {
                p.setColor(0xFF1E293B);
                canvas.drawRect(full, p);
            }
        } else {
            drawProceduralBackground(canvas, bg.proceduralIndex, w, h);
        }

        canvas.restore();
    }

    private void drawProceduralBackground(Canvas c, int idx, int w, int h) {
        RectF full = new RectF(0, 0, w, h);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);

        switch (idx % 10) {
            case 0: { // Dark Studio Glow
                p.setShader(new RadialGradient(w * 0.5f, h * 0.42f, Math.max(w, h) * 0.72f,
                        new int[]{0xFF1E3A5F, 0xFF0F172A, 0xFF050811}, null, Shader.TileMode.CLAMP));
                c.drawRect(full, p);
                break;
            }
            case 1: { // Cyber Neon Grid
                p.setShader(new LinearGradient(0, 0, 0, h, 0xFF090418, 0xFF1E0B36, Shader.TileMode.CLAMP));
                c.drawRect(full, p);
                Paint grid = new Paint(Paint.ANTI_ALIAS_FLAG);
                grid.setColor(0x4422D3EE);
                grid.setStrokeWidth(2f);
                int step = Math.max(40, w / 16);
                for (int x = 0; x <= w; x += step) {
                    c.drawLine(x, 0, x, h, grid);
                }
                grid.setColor(0x44EC4899);
                for (int y = 0; y <= h; y += step) {
                    c.drawLine(0, y, w, y, grid);
                }
                break;
            }
            case 2: { // Golden Bokeh
                p.setShader(new LinearGradient(0, 0, w, h, 0xFF271306, 0xFF0C0603, Shader.TileMode.CLAMP));
                c.drawRect(full, p);
                Random rng = new Random(4242L);
                Paint dot = new Paint(Paint.ANTI_ALIAS_FLAG);
                for (int i = 0; i < 28; i++) {
                    float bx = rng.nextFloat() * w;
                    float by = rng.nextFloat() * h;
                    float br = (0.04f + rng.nextFloat() * 0.12f) * Math.min(w, h);
                    int alpha = 18 + rng.nextInt(45);
                    dot.setColor(Color.argb(alpha, 251, 191, 36));
                    c.drawCircle(bx, by, br, dot);
                }
                break;
            }
            case 3: { // Sunburst Rays
                p.setColor(0xFF0284C7);
                c.drawRect(full, p);
                Paint ray = new Paint(Paint.ANTI_ALIAS_FLAG);
                ray.setColor(0xFF38BDF8);
                float cx = w * 0.5f, cy = h * 0.5f;
                float r = (float) Math.hypot(w, h);
                for (int deg = 0; deg < 360; deg += 24) {
                    Path path = new Path();
                    path.moveTo(cx, cy);
                    double a1 = Math.toRadians(deg);
                    double a2 = Math.toRadians(deg + 12);
                    path.lineTo(cx + (float) Math.cos(a1) * r, cy + (float) Math.sin(a1) * r);
                    path.lineTo(cx + (float) Math.cos(a2) * r, cy + (float) Math.sin(a2) * r);
                    path.close();
                    c.drawPath(path, ray);
                }
                break;
            }
            case 4: { // Carbon Weave
                p.setColor(0xFF14171F);
                c.drawRect(full, p);
                Paint cellP = new Paint();
                int step = 28;
                for (int y = 0; y < h; y += step) {
                    for (int x = 0; x < w; x += step) {
                        cellP.setColor((((x / step) + (y / step)) % 2 == 0) ? 0xFF1E2430 : 0xFF0F131A);
                        c.drawRect(x + 2, y + 2, x + step - 2, y + step - 2, cellP);
                    }
                }
                break;
            }
            case 5: { // Tech Blueprint
                p.setColor(0xFF0C4A6E);
                c.drawRect(full, p);
                Paint line = new Paint();
                int minor = 32;
                for (int x = 0; x <= w; x += minor) {
                    line.setColor((x % (minor * 4) == 0) ? 0x55FFFFFF : 0x22FFFFFF);
                    line.setStrokeWidth((x % (minor * 4) == 0) ? 2f : 1f);
                    c.drawLine(x, 0, x, h, line);
                }
                for (int y = 0; y <= h; y += minor) {
                    line.setColor((y % (minor * 4) == 0) ? 0x55FFFFFF : 0x22FFFFFF);
                    line.setStrokeWidth((y % (minor * 4) == 0) ? 2f : 1f);
                    c.drawLine(0, y, w, y, line);
                }
                break;
            }
            case 6: { // Warm Paper Grain
                p.setShader(new LinearGradient(0, 0, w, h, 0xFFFEF3C7, 0xFFFDE68A, Shader.TileMode.CLAMP));
                c.drawRect(full, p);
                Random rng = new Random(99L);
                Paint speck = new Paint();
                for (int i = 0; i < 450; i++) {
                    speck.setColor(Color.argb(20, 120, 53, 15));
                    float sx = rng.nextFloat() * w;
                    float sy = rng.nextFloat() * h;
                    c.drawRect(sx, sy, sx + 3f, sy + 3f, speck);
                }
                break;
            }
            case 7: { // Aurora Mesh
                p.setShader(new LinearGradient(0, 0, w, h, 0xFF0F172A, 0xFF311042, Shader.TileMode.CLAMP));
                c.drawRect(full, p);
                Paint glow = new Paint(Paint.ANTI_ALIAS_FLAG);
                glow.setShader(new RadialGradient(w * 0.25f, h * 0.3f, w * 0.55f, 0xAA06B6D4, 0x0006B6D4, Shader.TileMode.CLAMP));
                c.drawRect(full, glow);
                glow.setShader(new RadialGradient(w * 0.78f, h * 0.72f, w * 0.55f, 0xAAEC4899, 0x00EC4899, Shader.TileMode.CLAMP));
                c.drawRect(full, glow);
                break;
            }
            case 8: { // Halftone Pop
                p.setShader(new LinearGradient(0, 0, w, h, 0xFFFACC15, 0xFFF97316, Shader.TileMode.CLAMP));
                c.drawRect(full, p);
                Paint dot = new Paint(Paint.ANTI_ALIAS_FLAG);
                dot.setColor(0x287C2D12);
                int step = 36;
                for (int y = step / 2; y < h; y += step) {
                    for (int x = step / 2; x < w; x += step) {
                        c.drawCircle(x, y, 8f, dot);
                    }
                }
                break;
            }
            default: { // Royal Crimson
                p.setShader(new RadialGradient(w * 0.5f, h * 0.5f, Math.max(w, h) * 0.65f,
                        0xFF9F1239, 0xFF3B0718, Shader.TileMode.CLAMP));
                c.drawRect(full, p);
                break;
            }
        }
    }

    // =========================================================================
    // Layer Renderer (2D + 3D Extrusion + Emboss + Shadow + Perspective)
    // =========================================================================

    private void drawLayer(Canvas canvas, LayerItem layer) {
        Bitmap unit = renderLayerUnitBitmap(layer);
        if (unit == null) return;

        float bw = unit.getWidth();
        float bh = unit.getHeight();
        layer.lastHalfWidth = (bw * 0.5f) * layer.scale;
        layer.lastHalfHeight = (bh * 0.5f) * layer.scale;

        // Apply optional Color Overlay + Emboss on unit bitmap
        Bitmap styled = applySurfaceStyling(unit, layer);
        if (styled != unit) {
            unit.recycle();
        }

        // Compose 3D extrusion + 3D rotation + outer shadow onto composite or direct canvas
        if (layer.perspectiveEnabled) {
            int pad = 80;
            int compW = Math.max(4, Math.round(styled.getWidth() + pad * 2));
            int compH = Math.max(4, Math.round(styled.getHeight() + pad * 2));
            Bitmap comp = Bitmap.createBitmap(compW, compH, Bitmap.Config.ARGB_8888);
            Canvas cc = new Canvas(comp);
            drawExtrudedAndRotated(cc, styled, layer, compW * 0.5f, compH * 0.5f, 1.0f);

            float hw = (styled.getWidth() * 0.5f) * layer.scale;
            float hh = (styled.getHeight() * 0.5f) * layer.scale;
            float[] src = new float[]{
                    pad, pad,
                    compW - pad, pad,
                    compW - pad, compH - pad,
                    pad, compH - pad
            };
            float left = layer.centerX - hw;
            float top = layer.centerY - hh;
            float w = hw * 2f;
            float h = hh * 2f;
            float[] q = layer.perspectiveQuad;
            float[] dst = new float[]{
                    left + q[0] * w, top + q[1] * h,
                    left + q[2] * w, top + q[3] * h,
                    left + q[4] * w, top + q[5] * h,
                    left + q[6] * w, top + q[7] * h
            };
            Matrix poly = new Matrix();
            if (poly.setPolyToPoly(src, 0, dst, 0, 4)) {
                canvas.save();
                canvas.rotate(layer.rotationZ, layer.centerX, layer.centerY);
                Paint alphaPaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
                alphaPaint.setAlpha(layer.opacity);
                canvas.drawBitmap(comp, poly, alphaPaint);
                canvas.restore();
            }
            comp.recycle();
        } else {
            canvas.save();
            canvas.translate(layer.centerX, layer.centerY);
            canvas.rotate(layer.rotationZ);
            drawExtrudedAndRotated(canvas, styled, layer, 0f, 0f, layer.scale);
            canvas.restore();
        }

        styled.recycle();
    }

    private Bitmap applySurfaceStyling(Bitmap src, LayerItem layer) {
        Bitmap current = src;

        if (layer.colorOverlayEnabled) {
            Bitmap overlaid = Bitmap.createBitmap(current.getWidth(), current.getHeight(), Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(overlaid);
            c.drawBitmap(current, 0f, 0f, null);
            Paint op = new Paint(Paint.ANTI_ALIAS_FLAG);
            op.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
            if (layer.colorOverlayFillType == 1) {
                op.setShader(layer.colorOverlayGradient.buildShader(new RectF(0, 0, overlaid.getWidth(), overlaid.getHeight())));
            } else {
                op.setColor(layer.colorOverlayColor);
            }
            c.drawRect(0, 0, overlaid.getWidth(), overlaid.getHeight(), op);
            if (current != src) current.recycle();
            current = overlaid;
        }

        if (layer.embossEnabled) {
            Bitmap embossed = Bitmap.createBitmap(current.getWidth(), current.getHeight(), Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(embossed);
            double rad = Math.toRadians(layer.embossLightAngle);
            float lx = (float) Math.cos(rad);
            float ly = -(float) Math.sin(rad);
            float lz = 0.55f;
            float ambient = Math.max(0.1f, Math.min(0.95f, layer.embossAmbient / 100f));
            float specular = Math.max(1f, (layer.embossIntensity / 100f) * 14f);
            float blur = Math.max(1.5f, (layer.embossBevel / 100f) * 12f);

            Paint ep = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
            ep.setMaskFilter(new EmbossMaskFilter(new float[]{lx, ly, lz}, ambient, specular, blur));
            c.drawBitmap(current, 0f, 0f, ep);
            if (current != src) current.recycle();
            current = embossed;
        }

        return current;
    }

    private void drawExtrudedAndRotated(Canvas canvas, Bitmap face, LayerItem layer, float originX, float originY, float scale) {
        float hw = face.getWidth() * 0.5f;
        float hh = face.getHeight() * 0.5f;

        Paint paint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        paint.setAlpha(layer.opacity);

        Camera cam = new Camera();
        Matrix camMatrix = new Matrix();

        // Optional 3D floor shadow
        if (layer.extrudeEnabled && layer.shadow3dEnabled) {
            Paint floorP = new Paint(Paint.ANTI_ALIAS_FLAG);
            int sa = Math.round((layer.shadow3dAlpha / 100f) * 180f * (layer.opacity / 255f));
            floorP.setColor(Color.argb(sa, 0, 0, 0));
            floorP.setMaskFilter(new BlurMaskFilter(22f * scale, BlurMaskFilter.Blur.NORMAL));
            RectF oval = new RectF(
                    originX - hw * scale * 0.9f,
                    originY + hh * scale * 0.65f,
                    originX + hw * scale * 0.9f,
                    originY + hh * scale * 1.08f
            );
            canvas.drawOval(oval, floorP);
        }

        // Outer Drop Shadow / Neon Glow
        if (layer.shadowEnabled) {
            Bitmap alphaBmp = face.extractAlpha();
            Paint sp = new Paint(Paint.ANTI_ALIAS_FLAG);
            sp.setColor(layer.shadowColor);
            int baseAlpha = Color.alpha(layer.shadowColor);
            sp.setAlpha(Math.round(baseAlpha * (layer.opacity / 255f)));
            if (layer.shadowRadius > 0.5f) {
                sp.setMaskFilter(new BlurMaskFilter(Math.max(1f, layer.shadowRadius), BlurMaskFilter.Blur.NORMAL));
            }
            canvas.save();
            canvas.translate(originX + layer.shadowDx * scale, originY + layer.shadowDy * scale);
            apply3DCameraTransform(canvas, cam, camMatrix, layer.rotationX, layer.rotationY, 0f);
            canvas.scale(scale, scale);
            canvas.drawBitmap(alphaBmp, -hw, -hh, sp);
            canvas.restore();
            alphaBmp.recycle();
        }

        // 3D Extrusion Depth Slices (back-to-front)
        if (layer.extrudeEnabled && layer.extrudeDepth > 0) {
            int steps = Math.min(48, Math.max(4, layer.extrudeDepth));
            Paint sidePaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
            sidePaint.setAlpha(layer.opacity);

            float darkenFactor = 1f - (layer.extrudeDarken / 100f) * 0.78f;
            if (layer.extrudeAutoColor) {
                int mulChannel = Math.max(25, Math.min(255, Math.round(255 * darkenFactor)));
                int mulColor = Color.rgb(mulChannel, mulChannel, mulChannel);
                sidePaint.setColorFilter(new PorterDuffColorFilter(mulColor, PorterDuff.Mode.MULTIPLY));
            } else {
                int r = Math.round(Color.red(layer.extrudeColor) * darkenFactor);
                int g = Math.round(Color.green(layer.extrudeColor) * darkenFactor);
                int b = Math.round(Color.blue(layer.extrudeColor) * darkenFactor);
                sidePaint.setColorFilter(new PorterDuffColorFilter(Color.rgb(r, g, b), PorterDuff.Mode.SRC_IN));
            }

            if (layer.extrudeMode == LayerItem.EXTRUDE_OBLIQUE) {
                double rad = Math.toRadians(layer.extrudeObliqueAngle);
                float totalDist = layer.extrudeDepth * 1.4f * scale;
                float stepDx = (float) Math.cos(rad) * (totalDist / steps);
                float stepDy = -(float) Math.sin(rad) * (totalDist / steps);

                for (int i = steps; i >= 1; i--) {
                    canvas.save();
                    canvas.translate(originX + stepDx * i, originY + stepDy * i);
                    apply3DCameraTransform(canvas, cam, camMatrix, layer.rotationX, layer.rotationY, 0f);
                    canvas.scale(scale, scale);
                    canvas.drawBitmap(face, -hw, -hh, sidePaint);
                    canvas.restore();
                }
            } else {
                float totalZ = layer.extrudeDepth * 3.2f;
                for (int i = steps; i >= 1; i--) {
                    float z = (totalZ * i) / steps;
                    canvas.save();
                    canvas.translate(originX, originY);
                    apply3DCameraTransform(canvas, cam, camMatrix, layer.rotationX, layer.rotationY, z);
                    canvas.scale(scale, scale);
                    canvas.drawBitmap(face, -hw, -hh, sidePaint);
                    canvas.restore();
                }
            }
        }

        // Front Face
        canvas.save();
        canvas.translate(originX, originY);
        apply3DCameraTransform(canvas, cam, camMatrix, layer.rotationX, layer.rotationY, 0f);
        canvas.scale(scale, scale);
        canvas.drawBitmap(face, -hw, -hh, paint);
        canvas.restore();
    }

    private void apply3DCameraTransform(Canvas canvas, Camera cam, Matrix out, float rotX, float rotY, float translateZ) {
        if (Math.abs(rotX) < 0.01f && Math.abs(rotY) < 0.01f && Math.abs(translateZ) < 0.01f) {
            return;
        }
        cam.save();
        cam.setLocation(0f, 0f, -18f);
        if (Math.abs(translateZ) > 0.01f) {
            cam.translate(0f, 0f, translateZ);
        }
        if (Math.abs(rotX) > 0.01f) {
            cam.rotateX(rotX);
        }
        if (Math.abs(rotY) > 0.01f) {
            cam.rotateY(rotY);
        }
        cam.getMatrix(out);
        cam.restore();
        canvas.concat(out);
    }

    // =========================================================================
    // Unit Bitmap Builders per Layer Type
    // =========================================================================

    private Bitmap renderLayerUnitBitmap(LayerItem layer) {
        if (layer instanceof TextLayer) {
            return renderTextUnit((TextLayer) layer);
        } else if (layer instanceof ShapeLayer) {
            return renderShapeUnit((ShapeLayer) layer);
        } else if (layer instanceof ImageStickerLayer) {
            return renderImageUnit((ImageStickerLayer) layer);
        } else if (layer instanceof DrawingLayer) {
            return renderDrawingUnit((DrawingLayer) layer);
        }
        return null;
    }

    private Bitmap renderTextUnit(TextLayer t) {
        String content = t.getDisplayString();
        if (content.isEmpty()) content = " ";

        Typeface tf = FontRepository.resolveTypeface(context, t.fontKey, t.bold, t.italic);
        TextPaint fillPaint = new TextPaint(Paint.ANTI_ALIAS_FLAG | Paint.SUBPIXEL_TEXT_FLAG);
        fillPaint.setTypeface(tf);
        fillPaint.setTextSize(Math.max(12f, t.textSize));
        fillPaint.setLetterSpacing(t.letterSpacing);
        fillPaint.setUnderlineText(t.underline);

        TextPaint strokePaint = new TextPaint(fillPaint);
        strokePaint.setStyle(Paint.Style.STROKE);
        strokePaint.setStrokeJoin(Paint.Join.ROUND);
        strokePaint.setStrokeCap(Paint.Cap.ROUND);
        strokePaint.setStrokeWidth(t.strokeEnabled ? t.strokeWidth : 0f);

        // Curved Arc Text Mode
        if (t.curveAngle != 0) {
            return renderCurvedTextUnit(t, content, fillPaint, strokePaint);
        }

        String[] lines = content.split("\n", -1);
        Paint.FontMetrics fm = fillPaint.getFontMetrics();
        float lineHeight = (fm.descent - fm.ascent) + t.lineSpacingExtra;
        float maxLineW = 16f;
        float[] widths = new float[lines.length];
        for (int i = 0; i < lines.length; i++) {
            widths[i] = fillPaint.measureText(lines[i]);
            if (widths[i] > maxLineW) maxLineW = widths[i];
        }

        float extraStroke = t.strokeEnabled ? t.strokeWidth * 2f : 0f;
        float boxExtraW = t.boxEnabled ? t.boxPadH * 2f : 0f;
        float boxExtraH = t.boxEnabled ? t.boxPadV * 2f : 0f;

        float textBlockW = maxLineW + t.padLeft + t.padRight + extraStroke;
        float textBlockH = lineHeight * lines.length + t.padTop + t.padBottom + extraStroke;

        int mainW = Math.min(3072, Math.max(24, Math.round(textBlockW + boxExtraW)));
        int mainH = Math.min(3072, Math.max(24, Math.round(textBlockH + boxExtraH)));

        Bitmap mainBmp = Bitmap.createBitmap(mainW, mainH, Bitmap.Config.ARGB_8888);
        Canvas mc = new Canvas(mainBmp);
        RectF mainBounds = new RectF(0, 0, mainW, mainH);

        // Background Pill / Box
        if (t.boxEnabled) {
            Paint bp = new Paint(Paint.ANTI_ALIAS_FLAG);
            if (t.boxFillType == TextLayer.FILL_GRADIENT) {
                bp.setShader(t.boxGradient.buildShader(mainBounds));
            } else {
                bp.setColor(t.boxColor);
            }
            RectF pillRect = new RectF(2f, 2f, mainW - 2f, mainH - 2f);
            mc.drawRoundRect(pillRect, t.boxCornerRadius, t.boxCornerRadius, bp);
        }

        // Configure Fill Shader / Color
        applyTextFill(fillPaint, t, mainBounds);
        if (t.strokeEnabled) {
            if (t.strokeFillType == TextLayer.FILL_GRADIENT) {
                strokePaint.setShader(t.strokeGradient.buildShader(mainBounds));
            } else {
                strokePaint.setColor(t.strokeColor);
            }
        }

        float startY = (t.boxEnabled ? t.boxPadV : 0f) + t.padTop + extraStroke * 0.5f - fm.ascent;
        for (int i = 0; i < lines.length; i++) {
            float y = startY + i * lineHeight;
            float x;
            if (t.alignment == TextLayer.ALIGN_LEFT) {
                x = (t.boxEnabled ? t.boxPadH : 0f) + t.padLeft + extraStroke * 0.5f;
            } else if (t.alignment == TextLayer.ALIGN_RIGHT) {
                x = mainW - (t.boxEnabled ? t.boxPadH : 0f) - t.padRight - extraStroke * 0.5f - widths[i];
            } else {
                x = (mainW - widths[i]) * 0.5f;
            }
            if (t.strokeEnabled && t.strokeWidth > 0.5f) {
                mc.drawText(lines[i], x, y, strokePaint);
            }
            mc.drawText(lines[i], x, y, fillPaint);
        }

        if (!t.reflectionEnabled) {
            return mainBmp;
        }

        // Mirror Reflection below main text
        int reflH = Math.max(16, Math.round(mainH * 0.65f));
        int totalH = Math.min(3500, mainH + Math.round(t.reflectionGap) + reflH);
        Bitmap withRefl = Bitmap.createBitmap(mainW, totalH, Bitmap.Config.ARGB_8888);
        Canvas rc = new Canvas(withRefl);
        rc.drawBitmap(mainBmp, 0f, 0f, null);

        Bitmap flipped = Bitmap.createBitmap(mainW, reflH, Bitmap.Config.ARGB_8888);
        Canvas fc = new Canvas(flipped);
        fc.save();
        fc.translate(0f, mainH);
        fc.scale(1f, -1f);
        fc.drawBitmap(mainBmp, 0f, 0f, null);
        fc.restore();

        Paint mask = new Paint(Paint.ANTI_ALIAS_FLAG);
        mask.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        int topAlpha = Math.max(0, Math.min(255, t.reflectionAlpha));
        mask.setShader(new LinearGradient(0f, 0f, 0f, reflH,
                Color.argb(topAlpha, 0, 0, 0), Color.argb(0, 0, 0, 0), Shader.TileMode.CLAMP));
        fc.drawRect(0f, 0f, mainW, reflH, mask);

        rc.drawBitmap(flipped, 0f, mainH + t.reflectionGap, null);
        flipped.recycle();
        mainBmp.recycle();
        return withRefl;
    }

    private Bitmap renderCurvedTextUnit(TextLayer t, String content, TextPaint fillPaint, TextPaint strokePaint) {
        String singleLine = content.replace('\n', ' ');
        float textW = Math.max(40f, fillPaint.measureText(singleLine));
        float absDeg = Math.max(15f, Math.min(355f, Math.abs(t.curveAngle)));
        float sweepRad = (float) Math.toRadians(absDeg);
        float radius = Math.max(60f, textW / sweepRad);
        float pad = t.textSize * 1.4f + (t.strokeEnabled ? t.strokeWidth * 2f : 0f);
        int dim = Math.min(2500, Math.max(120, Math.round((radius + pad) * 2f)));

        Bitmap bmp = Bitmap.createBitmap(dim, dim, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bmp);
        RectF bounds = new RectF(0, 0, dim, dim);

        applyTextFill(fillPaint, t, bounds);
        fillPaint.setTextAlign(Paint.Align.CENTER);
        strokePaint.setTextAlign(Paint.Align.CENTER);
        if (t.strokeEnabled) {
            if (t.strokeFillType == TextLayer.FILL_GRADIENT) {
                strokePaint.setShader(t.strokeGradient.buildShader(bounds));
            } else {
                strokePaint.setColor(t.strokeColor);
            }
        }

        float cx = dim * 0.5f;
        float cy = dim * 0.5f;
        RectF oval = new RectF(cx - radius, cy - radius, cx + radius, cy + radius);
        Path arc = new Path();
        if (t.curveAngle > 0) {
            float startAngle = -90f - absDeg * 0.5f;
            arc.addArc(oval, startAngle, absDeg);
        } else {
            float startAngle = 90f + absDeg * 0.5f;
            arc.addArc(oval, startAngle, -absDeg);
        }

        if (t.strokeEnabled && t.strokeWidth > 0.5f) {
            c.drawTextOnPath(singleLine, arc, 0f, 0f, strokePaint);
        }
        c.drawTextOnPath(singleLine, arc, 0f, 0f, fillPaint);
        return bmp;
    }

    private void applyTextFill(TextPaint paint, TextLayer t, RectF bounds) {
        if (t.fillType == TextLayer.FILL_GRADIENT) {
            paint.setShader(t.fillGradient.buildShader(bounds));
        } else if (t.fillType == TextLayer.FILL_TEXTURE && t.texturePath != null && !t.texturePath.isEmpty()) {
            Bitmap tex = getCachedBitmap(textureCache, t.texturePath, 1024);
            if (tex != null) {
                BitmapShader bs = new BitmapShader(tex, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
                Matrix m = new Matrix();
                float s = Math.max(0.2f, t.textureScale / 100f);
                m.setScale(s, s);
                bs.setLocalMatrix(m);
                paint.setShader(bs);
                return;
            }
            paint.setColor(t.textColor);
        } else {
            paint.setShader(null);
            paint.setColor(t.textColor);
        }
    }

    private Bitmap renderShapeUnit(ShapeLayer s) {
        float margin = Math.max(16f, s.strokeWidth + s.strokeBlur * 2f + 12f);
        int bw = Math.min(2500, Math.max(32, Math.round(s.width + margin * 2f)));
        int bh = Math.min(2500, Math.max(32, Math.round(s.height + margin * 2f)));
        Bitmap bmp = Bitmap.createBitmap(bw, bh, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bmp);

        RectF box = new RectF(margin, margin, bw - margin, bh - margin);
        Path path = buildShapePath(s.shapeType, box, s.cornerRadius);

        if (s.fillAlpha > 0) {
            Paint fp = new Paint(Paint.ANTI_ALIAS_FLAG);
            fp.setStyle(Paint.Style.FILL);
            if (s.fillType == 1) {
                fp.setShader(s.fillGradient.buildShader(box));
            } else {
                fp.setColor(s.fillColor);
            }
            fp.setAlpha(Math.round((Color.alpha(s.fillType == 1 ? 0xFFFFFFFF : s.fillColor) / 255f) * s.fillAlpha));
            c.drawPath(path, fp);
        }

        if (s.strokeWidth > 0.5f) {
            Paint sp = new Paint(Paint.ANTI_ALIAS_FLAG);
            sp.setStyle(Paint.Style.STROKE);
            sp.setStrokeJoin(Paint.Join.ROUND);
            sp.setStrokeCap(Paint.Cap.ROUND);
            sp.setStrokeWidth(s.strokeWidth);
            if (s.strokeFillType == 1) {
                sp.setShader(s.strokeGradient.buildShader(box));
            } else {
                sp.setColor(s.strokeColor);
            }
            if (s.strokeBlur > 0.5f) {
                sp.setMaskFilter(new BlurMaskFilter(s.strokeBlur, BlurMaskFilter.Blur.NORMAL));
            }
            c.drawPath(path, sp);
        }
        return bmp;
    }

    public static Path buildShapePath(int type, RectF r, float cornerRadius) {
        Path p = new Path();
        float cx = r.centerX();
        float cy = r.centerY();
        float rx = r.width() * 0.5f;
        float ry = r.height() * 0.5f;

        switch (type) {
            case ShapeLayer.SHAPE_CIRCLE:
                p.addOval(r, Path.Direction.CW);
                break;
            case ShapeLayer.SHAPE_TRIANGLE:
                p.moveTo(cx, r.top);
                p.lineTo(r.right, r.bottom);
                p.lineTo(r.left, r.bottom);
                p.close();
                break;
            case ShapeLayer.SHAPE_STAR_5:
                addPolygonStar(p, cx, cy, rx, ry, 5, 0.42f);
                break;
            case ShapeLayer.SHAPE_STAR_8:
                addPolygonStar(p, cx, cy, rx, ry, 8, 0.58f);
                break;
            case ShapeLayer.SHAPE_HEXAGON:
                for (int i = 0; i < 6; i++) {
                    double a = Math.toRadians(-90 + i * 60);
                    float x = cx + (float) Math.cos(a) * rx;
                    float y = cy + (float) Math.sin(a) * ry;
                    if (i == 0) p.moveTo(x, y);
                    else p.lineTo(x, y);
                }
                p.close();
                break;
            case ShapeLayer.SHAPE_HEART:
                p.moveTo(cx, r.bottom - ry * 0.08f);
                p.cubicTo(r.left - rx * 0.15f, cy + ry * 0.1f, r.left, r.top + ry * 0.05f, cx, r.top + ry * 0.42f);
                p.cubicTo(r.right, r.top + ry * 0.05f, r.right + rx * 0.15f, cy + ry * 0.1f, cx, r.bottom - ry * 0.08f);
                p.close();
                break;
            case ShapeLayer.SHAPE_ARROW:
                p.moveTo(r.left, cy - ry * 0.38f);
                p.lineTo(cx + rx * 0.15f, cy - ry * 0.38f);
                p.lineTo(cx + rx * 0.15f, r.top);
                p.lineTo(r.right, cy);
                p.lineTo(cx + rx * 0.15f, r.bottom);
                p.lineTo(cx + rx * 0.15f, cy + ry * 0.38f);
                p.lineTo(r.left, cy + ry * 0.38f);
                p.close();
                break;
            case ShapeLayer.SHAPE_BUBBLE: {
                RectF body = new RectF(r.left, r.top, r.right, r.bottom - ry * 0.35f);
                p.addRoundRect(body, 28f, 28f, Path.Direction.CW);
                p.moveTo(cx - rx * 0.25f, body.bottom - 4f);
                p.lineTo(cx - rx * 0.45f, r.bottom);
                p.lineTo(cx + rx * 0.08f, body.bottom - 4f);
                p.close();
                break;
            }
            case ShapeLayer.SHAPE_BADGE:
                addPolygonStar(p, cx, cy, rx, ry, 16, 0.86f);
                break;
            case ShapeLayer.SHAPE_DIAMOND:
                p.moveTo(cx, r.top);
                p.lineTo(r.right, cy);
                p.lineTo(cx, r.bottom);
                p.lineTo(r.left, cy);
                p.close();
                break;
            case ShapeLayer.SHAPE_CROSS: {
                float armX = rx * 0.36f;
                float armY = ry * 0.36f;
                p.moveTo(cx - armX, r.top);
                p.lineTo(cx + armX, r.top);
                p.lineTo(cx + armX, cy - armY);
                p.lineTo(r.right, cy - armY);
                p.lineTo(r.right, cy + armY);
                p.lineTo(cx + armX, cy + armY);
                p.lineTo(cx + armX, r.bottom);
                p.lineTo(cx - armX, r.bottom);
                p.lineTo(cx - armX, cy + armY);
                p.lineTo(r.left, cy + armY);
                p.lineTo(r.left, cy - armY);
                p.lineTo(cx - armX, cy - armY);
                p.close();
                break;
            }
            case ShapeLayer.SHAPE_RING: {
                p.setFillType(Path.FillType.EVEN_ODD);
                p.addOval(r, Path.Direction.CW);
                RectF inner = new RectF(r.left + rx * 0.22f, r.top + ry * 0.22f, r.right - rx * 0.22f, r.bottom - ry * 0.22f);
                p.addOval(inner, Path.Direction.CW);
                break;
            }
            case ShapeLayer.SHAPE_RIBBON:
                p.moveTo(r.left, r.top);
                p.lineTo(r.right, r.top);
                p.lineTo(r.right - rx * 0.16f, cy);
                p.lineTo(r.right, r.bottom);
                p.lineTo(r.left, r.bottom);
                p.lineTo(r.left + rx * 0.16f, cy);
                p.close();
                break;
            default:
                p.addRoundRect(r, cornerRadius, cornerRadius, Path.Direction.CW);
                break;
        }
        return p;
    }

    private static void addPolygonStar(Path p, float cx, float cy, float rx, float ry, int points, float innerRatio) {
        int total = points * 2;
        for (int i = 0; i < total; i++) {
            double a = Math.toRadians(-90.0 + (360.0 * i) / total);
            float radX = (i % 2 == 0) ? rx : rx * innerRatio;
            float radY = (i % 2 == 0) ? ry : ry * innerRatio;
            float x = cx + (float) Math.cos(a) * radX;
            float y = cy + (float) Math.sin(a) * radY;
            if (i == 0) p.moveTo(x, y);
            else p.lineTo(x, y);
        }
        p.close();
    }

    private Bitmap renderImageUnit(ImageStickerLayer img) {
        int outW = Math.min(2048, Math.max(32, Math.round(img.width)));
        int outH = Math.min(2048, Math.max(32, Math.round(img.height)));
        int margin = img.strokeEnabled ? Math.round(img.strokeWidth * 2f + 8f) : 4;

        Bitmap srcBmp;
        if (img.sourceType == ImageStickerLayer.SOURCE_STICKER) {
            srcBmp = renderBuiltInSticker(img.stickerId, outW, outH);
        } else {
            if (img.cachedRawBitmap == null && img.imagePath != null && !img.imagePath.isEmpty()) {
                img.cachedRawBitmap = StorageHelper.loadScaledBitmap(img.imagePath, 1600);
            }
            if (img.cachedRawBitmap == null) {
                srcBmp = renderBuiltInSticker(0, outW, outH);
            } else {
                srcBmp = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888);
                Canvas sc = new Canvas(srcBmp);
                int rw = img.cachedRawBitmap.getWidth();
                int rh = img.cachedRawBitmap.getHeight();
                Rect cropSrc = new Rect(
                        Math.round(img.cropLeft * rw),
                        Math.round(img.cropTop * rh),
                        Math.max(1, Math.round(img.cropRight * rw)),
                        Math.max(1, Math.round(img.cropBottom * rh))
                );
                Paint bp = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
                if (img.brightness != 0 || img.contrast != 0 || img.saturation != 0 || img.hue != 0) {
                    bp.setColorFilter(PostEffects.buildColorFilter(img.brightness, img.contrast, img.saturation, img.hue));
                }
                sc.save();
                sc.scale(img.flipH ? -1f : 1f, img.flipV ? -1f : 1f, outW * 0.5f, outH * 0.5f);
                sc.drawBitmap(img.cachedRawBitmap, cropSrc, new RectF(0, 0, outW, outH), bp);
                sc.restore();
            }
        }

        // Chroma Key (Erase Color)
        if (img.chromaEnabled) {
            applyChromaKeyInPlace(srcBmp, img.chromaColor, img.chromaTolerance, img.chromaFeather);
        }

        // Touch Eraser Mask
        if (!img.eraserStrokes.isEmpty()) {
            Canvas ec = new Canvas(srcBmp);
            Paint clearP = new Paint(Paint.ANTI_ALIAS_FLAG);
            clearP.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
            clearP.setStyle(Paint.Style.STROKE);
            clearP.setStrokeCap(Paint.Cap.ROUND);
            clearP.setStrokeJoin(Paint.Join.ROUND);

            for (ImageStickerLayer.EraserStroke es : img.eraserStrokes) {
                if (es.points.isEmpty()) continue;
                clearP.setStrokeWidth(es.radius * 2f);
                if (es.feather > 0.5f) {
                    clearP.setMaskFilter(new BlurMaskFilter(es.feather, BlurMaskFilter.Blur.NORMAL));
                } else {
                    clearP.setMaskFilter(null);
                }
                Path ep = new Path();
                float[] first = es.points.get(0);
                ep.moveTo(first[0] * outW, first[1] * outH);
                for (int i = 1; i < es.points.size(); i++) {
                    float[] pt = es.points.get(i);
                    ep.lineTo(pt[0] * outW, pt[1] * outH);
                }
                if (es.points.size() == 1) {
                    ep.lineTo(first[0] * outW + 0.5f, first[1] * outH + 0.5f);
                }
                ec.drawPath(ep, clearP);
            }
        }

        // Circular Crop Mask
        if (img.circularCrop) {
            Bitmap circ = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888);
            Canvas cc = new Canvas(circ);
            Paint cp = new Paint(Paint.ANTI_ALIAS_FLAG);
            cc.drawOval(new RectF(0, 0, outW, outH), cp);
            cp.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
            cc.drawBitmap(srcBmp, 0f, 0f, cp);
            srcBmp.recycle();
            srcBmp = circ;
        }

        if (!img.strokeEnabled || img.strokeWidth <= 0.5f) {
            return srcBmp;
        }

        // Silhouette Border Outline around alpha shape
        Bitmap finalBmp = Bitmap.createBitmap(outW + margin * 2, outH + margin * 2, Bitmap.Config.ARGB_8888);
        Canvas fc = new Canvas(finalBmp);
        Bitmap alpha = srcBmp.extractAlpha();
        Paint sp = new Paint(Paint.ANTI_ALIAS_FLAG);
        sp.setColor(img.strokeColor);
        int dirs = 12;
        for (int i = 0; i < dirs; i++) {
            double a = (Math.PI * 2.0 * i) / dirs;
            float ox = margin + (float) Math.cos(a) * img.strokeWidth;
            float oy = margin + (float) Math.sin(a) * img.strokeWidth;
            fc.drawBitmap(alpha, ox, oy, sp);
        }
        alpha.recycle();
        fc.drawBitmap(srcBmp, margin, margin, null);
        srcBmp.recycle();
        return finalBmp;
    }

    private void applyChromaKeyInPlace(Bitmap bmp, int targetColor, int tolerance, int feather) {
        int w = bmp.getWidth();
        int h = bmp.getHeight();
        int[] pixels = new int[w * h];
        bmp.getPixels(pixels, 0, w, 0, 0, w, h);

        int tr = Color.red(targetColor);
        int tg = Color.green(targetColor);
        int tb = Color.blue(targetColor);

        float thresh = (tolerance / 100f) * 260f;
        float soft = Math.max(1f, (feather / 50f) * 90f);

        for (int i = 0; i < pixels.length; i++) {
            int px = pixels[i];
            int a = Color.alpha(px);
            if (a == 0) continue;
            int dr = Color.red(px) - tr;
            int dg = Color.green(px) - tg;
            int db = Color.blue(px) - tb;
            float dist = (float) Math.sqrt(dr * dr + dg * dg + db * db);
            if (dist <= thresh) {
                pixels[i] = 0x00000000;
            } else if (dist < thresh + soft) {
                float factor = (dist - thresh) / soft;
                int newA = Math.round(a * factor);
                pixels[i] = (px & 0x00FFFFFF) | (newA << 24);
            }
        }
        bmp.setPixels(pixels, 0, w, 0, 0, w, h);
    }

    private Bitmap renderBuiltInSticker(int stickerId, int w, int h) {
        Bitmap bmp = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bmp);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        RectF r = new RectF(w * 0.08f, h * 0.08f, w * 0.92f, h * 0.92f);
        float cx = w * 0.5f, cy = h * 0.5f;

        switch (stickerId % 12) {
            case 0: { // Royal Crown
                p.setShader(new LinearGradient(0, r.top, 0, r.bottom, 0xFFFDE047, 0xFFD97706, Shader.TileMode.CLAMP));
                Path crown = new Path();
                crown.moveTo(r.left, r.bottom - h * 0.14f);
                crown.lineTo(r.left + w * 0.05f, r.top + h * 0.18f);
                crown.lineTo(cx - w * 0.16f, cy + h * 0.05f);
                crown.lineTo(cx, r.top + h * 0.06f);
                crown.lineTo(cx + w * 0.16f, cy + h * 0.05f);
                crown.lineTo(r.right - w * 0.05f, r.top + h * 0.18f);
                crown.lineTo(r.right, r.bottom - h * 0.14f);
                crown.close();
                c.drawPath(crown, p);
                c.drawRoundRect(new RectF(r.left, r.bottom - h * 0.11f, r.right, r.bottom), 10f, 10f, p);
                break;
            }
            case 1: { // Verified Badge
                Path seal = buildShapePath(ShapeLayer.SHAPE_BADGE, r, 0f);
                p.setColor(0xFF0EA5E9);
                c.drawPath(seal, p);
                Paint check = new Paint(Paint.ANTI_ALIAS_FLAG);
                check.setStyle(Paint.Style.STROKE);
                check.setStrokeCap(Paint.Cap.ROUND);
                check.setStrokeJoin(Paint.Join.ROUND);
                check.setStrokeWidth(w * 0.09f);
                check.setColor(0xFFFFFFFF);
                Path cp = new Path();
                cp.moveTo(w * 0.30f, cy + h * 0.02f);
                cp.lineTo(w * 0.44f, cy + h * 0.16f);
                cp.lineTo(w * 0.71f, cy - h * 0.13f);
                c.drawPath(cp, check);
                break;
            }
            case 2: { // Hot Flame
                p.setShader(new LinearGradient(0, r.top, 0, r.bottom, 0xFFFACC15, 0xFFDC2626, Shader.TileMode.CLAMP));
                Path flame = new Path();
                flame.moveTo(cx, r.top);
                flame.cubicTo(r.right, cy - h * 0.1f, r.right, r.bottom, cx, r.bottom);
                flame.cubicTo(r.left, r.bottom, r.left, cy - h * 0.1f, cx, r.top);
                c.drawPath(flame, p);
                Paint inner = new Paint(Paint.ANTI_ALIAS_FLAG);
                inner.setColor(0xFFFEF08A);
                c.drawOval(new RectF(cx - w * 0.14f, cy + h * 0.04f, cx + w * 0.14f, r.bottom - h * 0.06f), inner);
                break;
            }
            case 3: { // Golden Trophy
                p.setShader(new LinearGradient(0, r.top, 0, r.bottom, 0xFFFDE047, 0xFFB45309, Shader.TileMode.CLAMP));
                c.drawRoundRect(new RectF(w * 0.25f, r.top, w * 0.75f, h * 0.56f), 20f, 20f, p);
                c.drawRect(cx - w * 0.07f, h * 0.54f, cx + w * 0.07f, h * 0.78f, p);
                c.drawRoundRect(new RectF(w * 0.28f, h * 0.76f, w * 0.72f, r.bottom), 12f, 12f, p);
                break;
            }
            case 4: { // Sparkle Stars
                p.setColor(0xFFFDE047);
                Path s1 = new Path();
                addPolygonStar(s1, cx - w * 0.1f, cy - h * 0.05f, w * 0.30f, h * 0.30f, 4, 0.26f);
                c.drawPath(s1, p);
                p.setColor(0xFF38BDF8);
                Path s2 = new Path();
                addPolygonStar(s2, cx + w * 0.24f, cy + h * 0.22f, w * 0.16f, h * 0.16f, 4, 0.26f);
                c.drawPath(s2, p);
                break;
            }
            case 5: { // Thunder Bolt
                p.setShader(new LinearGradient(0, r.top, 0, r.bottom, 0xFFFEF08A, 0xFFF97316, Shader.TileMode.CLAMP));
                Path bolt = new Path();
                bolt.moveTo(cx + w * 0.08f, r.top);
                bolt.lineTo(w * 0.24f, cy + h * 0.04f);
                bolt.lineTo(cx - w * 0.02f, cy + h * 0.04f);
                bolt.lineTo(cx - w * 0.12f, r.bottom);
                bolt.lineTo(w * 0.76f, cy - h * 0.06f);
                bolt.lineTo(cx + w * 0.02f, cy - h * 0.06f);
                bolt.close();
                c.drawPath(bolt, p);
                break;
            }
            case 6: { // Cool Shades
                p.setColor(0xFF0F172A);
                c.drawRect(r.left, cy - h * 0.14f, r.right, cy - h * 0.04f, p);
                c.drawRoundRect(new RectF(r.left + w * 0.04f, cy - h * 0.14f, cx - w * 0.04f, cy + h * 0.16f), 14f, 14f, p);
                c.drawRoundRect(new RectF(cx + w * 0.04f, cy - h * 0.14f, r.right - w * 0.04f, cy + h * 0.16f), 14f, 14f, p);
                Paint glint = new Paint(Paint.ANTI_ALIAS_FLAG);
                glint.setColor(0xAAFFFFFF);
                glint.setStrokeWidth(w * 0.03f);
                c.drawLine(r.left + w * 0.12f, cy - h * 0.08f, r.left + w * 0.24f, cy + h * 0.08f, glint);
                c.drawLine(cx + w * 0.12f, cy - h * 0.08f, cx + w * 0.24f, cy + h * 0.08f, glint);
                break;
            }
            case 7: { // Neon Heart
                Path heart = buildShapePath(ShapeLayer.SHAPE_HEART, r, 0f);
                p.setShader(new LinearGradient(0, r.top, 0, r.bottom, 0xFFFB7185, 0xFFE11D48, Shader.TileMode.CLAMP));
                c.drawPath(heart, p);
                break;
            }
            case 8: { // Sale Burst
                Path burst = buildShapePath(ShapeLayer.SHAPE_STAR_8, r, 0f);
                p.setColor(0xFFEF4444);
                c.drawPath(burst, p);
                break;
            }
            case 9: { // Space Rocket
                p.setColor(0xFFF8FAFC);
                c.drawOval(new RectF(w * 0.34f, r.top, w * 0.66f, h * 0.78f), p);
                p.setColor(0xFFEF4444);
                c.drawCircle(cx, h * 0.40f, w * 0.08f, p);
                c.drawOval(new RectF(w * 0.20f, h * 0.56f, w * 0.36f, h * 0.84f), p);
                c.drawOval(new RectF(w * 0.64f, h * 0.56f, w * 0.80f, h * 0.84f), p);
                break;
            }
            case 10: { // Polaroid Frame
                p.setColor(0xFFFFFFFF);
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(w * 0.07f);
                c.drawRect(r, p);
                p.setStyle(Paint.Style.FILL);
                c.drawRect(r.left, r.bottom - h * 0.16f, r.right, r.bottom, p);
                break;
            }
            default: { // Music Note
                p.setColor(0xFFA855F7);
                c.drawCircle(w * 0.34f, h * 0.72f, w * 0.13f, p);
                c.drawCircle(w * 0.70f, h * 0.64f, w * 0.13f, p);
                p.setStrokeWidth(w * 0.07f);
                c.drawLine(w * 0.44f, h * 0.72f, w * 0.44f, h * 0.24f, p);
                c.drawLine(w * 0.80f, h * 0.64f, w * 0.80f, h * 0.18f, p);
                c.drawLine(w * 0.44f, h * 0.24f, w * 0.80f, h * 0.18f, p);
                break;
            }
        }
        return bmp;
    }

    private Bitmap renderDrawingUnit(DrawingLayer d) {
        // Compute local bounding box around strokes or bezier nodes
        float minX = -160f, maxX = 160f, minY = -160f, maxY = 160f;
        float pad = 40f;

        if (d.isBezierMode && !d.bezierNodes.isEmpty()) {
            minX = Float.MAX_VALUE;
            minY = Float.MAX_VALUE;
            maxX = -Float.MAX_VALUE;
            maxY = -Float.MAX_VALUE;
            for (DrawingLayer.BezierNode n : d.bezierNodes) {
                minX = Math.min(minX, Math.min(n.x, n.ctrlX));
                maxX = Math.max(maxX, Math.max(n.x, n.ctrlX));
                minY = Math.min(minY, Math.min(n.y, n.ctrlY));
                maxY = Math.max(maxY, Math.max(n.y, n.ctrlY));
            }
            pad = d.bezierStrokeWidth * 2f + 24f;
        } else if (!d.strokes.isEmpty()) {
            minX = Float.MAX_VALUE;
            minY = Float.MAX_VALUE;
            maxX = -Float.MAX_VALUE;
            maxY = -Float.MAX_VALUE;
            for (DrawingLayer.BrushStroke s : d.strokes) {
                pad = Math.max(pad, s.strokeWidth + s.neonBlur * 2f + 16f);
                for (float[] pt : s.points) {
                    minX = Math.min(minX, pt[0]);
                    maxX = Math.max(maxX, pt[0]);
                    minY = Math.min(minY, pt[1]);
                    maxY = Math.max(maxY, pt[1]);
                }
            }
        }
        if (minX > maxX) {
            minX = -120f;
            maxX = 120f;
            minY = -120f;
            maxY = 120f;
        }

        float halfW = Math.max(Math.abs(minX), Math.abs(maxX)) + pad;
        float halfH = Math.max(Math.abs(minY), Math.abs(maxY)) + pad;
        int bw = Math.min(2500, Math.max(48, Math.round(halfW * 2f)));
        int bh = Math.min(2500, Math.max(48, Math.round(halfH * 2f)));

        Bitmap bmp = Bitmap.createBitmap(bw, bh, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bmp);
        c.translate(bw * 0.5f, bh * 0.5f);

        if (d.isBezierMode && d.bezierNodes.size() >= 2) {
            Path bp = new Path();
            DrawingLayer.BezierNode first = d.bezierNodes.get(0);
            bp.moveTo(first.x, first.y);
            for (int i = 1; i < d.bezierNodes.size(); i++) {
                DrawingLayer.BezierNode prev = d.bezierNodes.get(i - 1);
                DrawingLayer.BezierNode cur = d.bezierNodes.get(i);
                bp.quadTo(prev.ctrlX, prev.ctrlY, cur.x, cur.y);
            }
            if (d.bezierClosed) {
                DrawingLayer.BezierNode last = d.bezierNodes.get(d.bezierNodes.size() - 1);
                bp.quadTo(last.ctrlX, last.ctrlY, first.x, first.y);
                bp.close();
            }

            if (d.bezierFillEnabled && d.bezierClosed) {
                Paint fp = new Paint(Paint.ANTI_ALIAS_FLAG);
                fp.setStyle(Paint.Style.FILL);
                fp.setColor(d.bezierFillColor);
                c.drawPath(bp, fp);
            }
            if (d.bezierStrokeWidth > 0.5f) {
                Paint sp = new Paint(Paint.ANTI_ALIAS_FLAG);
                sp.setStyle(Paint.Style.STROKE);
                sp.setStrokeJoin(Paint.Join.ROUND);
                sp.setStrokeCap(Paint.Cap.ROUND);
                sp.setStrokeWidth(d.bezierStrokeWidth);
                sp.setColor(d.bezierStrokeColor);
                c.drawPath(bp, sp);
            }
        } else {
            Paint sp = new Paint(Paint.ANTI_ALIAS_FLAG);
            sp.setStyle(Paint.Style.STROKE);
            sp.setStrokeCap(Paint.Cap.ROUND);
            sp.setStrokeJoin(Paint.Join.ROUND);

            for (DrawingLayer.BrushStroke s : d.strokes) {
                if (s.points.isEmpty()) continue;
                sp.setColor(s.color);
                sp.setStrokeWidth(s.strokeWidth);
                sp.setPathEffect(s.dashed ? new DashPathEffect(new float[]{s.strokeWidth * 2f, s.strokeWidth * 1.5f}, 0f) : null);
                sp.setMaskFilter(s.neonBlur > 0.5f ? new BlurMaskFilter(s.neonBlur, BlurMaskFilter.Blur.NORMAL) : null);

                Path path = new Path();
                float[] p0 = s.points.get(0);
                path.moveTo(p0[0], p0[1]);
                for (int i = 1; i < s.points.size(); i++) {
                    float[] prev = s.points.get(i - 1);
                    float[] cur = s.points.get(i);
                    path.quadTo(prev[0], prev[1], (prev[0] + cur[0]) * 0.5f, (prev[1] + cur[1]) * 0.5f);
                }
                if (s.points.size() == 1) {
                    path.lineTo(p0[0] + 0.5f, p0[1] + 0.5f);
                }
                c.drawPath(path, sp);
            }
        }
        return bmp;
    }

    // =========================================================================
    // Post-Processing Overlays (Stripes, Vignette, Film Grain)
    // =========================================================================

    private void drawPostOverlays(Canvas canvas, PostEffects fx, int w, int h) {
        if (fx.stripesEnabled && fx.stripesAlpha > 0) {
            Paint sp = new Paint();
            int a = Math.round((fx.stripesAlpha / 100f) * 140f);
            sp.setColor(Color.argb(a, 0, 0, 0));
            sp.setStrokeWidth(2f);
            int step = Math.max(4, fx.stripesSpacing);
            for (int y = 0; y < h; y += step) {
                canvas.drawLine(0, y, w, y, sp);
            }
        }

        if (fx.vignetteEnabled && fx.vignetteIntensity > 0) {
            Paint vp = new Paint(Paint.ANTI_ALIAS_FLAG);
            int edgeAlpha = Math.round((fx.vignetteIntensity / 100f) * 235f);
            int vc = (fx.vignetteColor & 0x00FFFFFF) | (edgeAlpha << 24);
            float radius = Math.max(w, h) * 0.72f;
            vp.setShader(new RadialGradient(
                    w * 0.5f, h * 0.5f, radius,
                    new int[]{0x00000000, 0x00000000, vc},
                    new float[]{0f, 0.38f, 1f},
                    Shader.TileMode.CLAMP
            ));
            canvas.drawRect(0, 0, w, h, vp);
        }

        if (fx.noiseEnabled && fx.noiseAlpha > 0) {
            if (noiseTile == null) {
                noiseTile = buildNoiseTile(128);
            }
            Paint np = new Paint();
            np.setShader(new BitmapShader(noiseTile, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT));
            np.setAlpha(Math.round((fx.noiseAlpha / 100f) * 95f));
            canvas.drawRect(0, 0, w, h, np);
        }
    }

    private Bitmap buildNoiseTile(int size) {
        Bitmap bmp = Bitmap.createBitmap(size, size, Bitmap.Config.ARGB_8888);
        int[] px = new int[size * size];
        Random rng = new Random(1337L);
        for (int i = 0; i < px.length; i++) {
            int g = rng.nextInt(256);
            px[i] = Color.argb(180, g, g, g);
        }
        bmp.setPixels(px, 0, size, 0, 0, size, size);
        return bmp;
    }

    // =========================================================================
    // Layer Merge Utility
    // =========================================================================

    public ImageStickerLayer mergeLayersToImageLayer(ProjectDocument doc, List<String> targetIds) throws Exception {
        Bitmap merged = Bitmap.createBitmap(doc.canvasWidth, doc.canvasHeight, Bitmap.Config.ARGB_8888);
        Canvas mc = new Canvas(merged);
        for (LayerItem item : doc.layers) {
            if (targetIds.contains(item.id) && item.visible) {
                drawLayer(mc, item);
            }
        }
        File dir = new File(context.getFilesDir(), "merged_layers");
        if (!dir.exists()) dir.mkdirs();
        File outFile = new File(dir, "merged_" + System.currentTimeMillis() + ".png");
        try (FileOutputStream fos = new FileOutputStream(outFile)) {
            merged.compress(Bitmap.CompressFormat.PNG, 100, fos);
        }
        merged.recycle();

        ImageStickerLayer outLayer = ImageStickerLayer.createFromFile(outFile.getAbsolutePath(), doc.canvasWidth, doc.canvasHeight);
        outLayer.name = "Merged Layer";
        outLayer.centerX = doc.canvasWidth * 0.5f;
        outLayer.centerY = doc.canvasHeight * 0.5f;
        return outLayer;
    }

    private Bitmap getCachedBitmap(Map<String, Bitmap> cache, String path, int maxDim) {
        Bitmap b = cache.get(path);
        if (b != null && !b.isRecycled()) {
            return b;
        }
        Bitmap loaded = StorageHelper.loadScaledBitmap(path, maxDim);
        if (loaded != null) {
            cache.put(path, loaded);
        }
        return loaded;
    }
}
