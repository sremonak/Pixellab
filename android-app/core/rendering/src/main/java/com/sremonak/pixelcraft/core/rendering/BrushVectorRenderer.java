package com.sremonak.pixelcraft.core.rendering;

import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.DashPathEffect;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;

import com.sremonak.pixelcraft.core.document.DrawingLayer;

import java.util.List;
import java.util.Random;

/**
 * Custom Brush, Stylus Pressure, Symmetry & Cubic Bezier Vector Renderer.
 */
public final class BrushVectorRenderer {

    private BrushVectorRenderer() {}

    public static Bitmap renderDrawingLayer(DrawingLayer layer, int docW, int docH, float scaleFactor) {
        if (layer.isBezierMode) {
            return renderCubicBezierLayer(layer, scaleFactor);
        }
        int bmW = Math.max(32, Math.round(docW * scaleFactor));
        int bmH = Math.max(32, Math.round(docH * scaleFactor));
        Bitmap bm = Bitmap.createBitmap(bmW, bmH, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bm);

        for (DrawingLayer.BrushStroke stroke : layer.strokes) {
            if (stroke.points.isEmpty()) continue;
            renderStrokeWithSymmetry(c, bm, stroke, bmW, bmH, scaleFactor);
        }
        return bm;
    }

    private static void renderStrokeWithSymmetry(Canvas canvas, Bitmap backingBm,
                                                 DrawingLayer.BrushStroke stroke,
                                                 int w, int h, float scaleFactor) {
        int sym = stroke.symmetryMode;
        float cx = w * 0.5f;
        float cy = h * 0.5f;

        renderSingleStrokeInstance(canvas, backingBm, stroke, null, scaleFactor);

        if (sym == DrawingLayer.SYM_MIRROR_V || sym == DrawingLayer.SYM_QUAD_4) {
            Matrix mv = new Matrix();
            mv.setScale(-1f, 1f, cx, cy);
            renderSingleStrokeInstance(canvas, backingBm, stroke, mv, scaleFactor);
        }
        if (sym == DrawingLayer.SYM_MIRROR_H || sym == DrawingLayer.SYM_QUAD_4) {
            Matrix mh = new Matrix();
            mh.setScale(1f, -1f, cx, cy);
            renderSingleStrokeInstance(canvas, backingBm, stroke, mh, scaleFactor);
        }
        if (sym == DrawingLayer.SYM_QUAD_4) {
            Matrix mq = new Matrix();
            mq.setScale(-1f, -1f, cx, cy);
            renderSingleStrokeInstance(canvas, backingBm, stroke, mq, scaleFactor);
        }
        if (sym == DrawingLayer.SYM_RADIAL_6 || sym == DrawingLayer.SYM_RADIAL_12) {
            int rays = (sym == DrawingLayer.SYM_RADIAL_12) ? 12 : 6;
            for (int r = 1; r < rays; r++) {
                Matrix mr = new Matrix();
                mr.setRotate((360f * r) / rays, cx, cy);
                renderSingleStrokeInstance(canvas, backingBm, stroke, mr, scaleFactor);
            }
        }
    }

    private static void renderSingleStrokeInstance(Canvas canvas, Bitmap backingBm,
                                                   DrawingLayer.BrushStroke stroke,
                                                   Matrix symMatrix, float scaleFactor) {
        List<float[]> pts = stroke.points;
        if (pts.isEmpty()) return;

        float baseRadius = Math.max(1f, stroke.strokeWidth * 0.5f * scaleFactor);
        float stepDist = Math.max(1.5f, baseRadius * 2f * (Math.max(6, stroke.spacing) / 100f));

        // Fast smooth path for crisp Ink Pen / Eraser / Dashed strokes with uniform pressure
        if ((stroke.brushType == DrawingLayer.BRUSH_INK_PEN || stroke.brushType == DrawingLayer.BRUSH_ERASER) && stroke.dashed) {
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            p.setStyle(Paint.Style.STROKE);
            p.setStrokeCap(Paint.Cap.ROUND);
            p.setStrokeJoin(Paint.Join.ROUND);
            p.setStrokeWidth(baseRadius * 2f);
            p.setColor(stroke.color);
            p.setAlpha(stroke.opacity);
            p.setPathEffect(new DashPathEffect(new float[]{baseRadius * 4f, baseRadius * 3f}, 0f));
            if (stroke.brushType == DrawingLayer.BRUSH_ERASER) {
                p.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
            }
            Path path = new Path();
            float[] mapped = new float[2];
            for (int i = 0; i < pts.size(); i++) {
                mapped[0] = pts.get(i)[0] * scaleFactor;
                mapped[1] = pts.get(i)[1] * scaleFactor;
                if (symMatrix != null) symMatrix.mapPoints(mapped);
                if (i == 0) path.moveTo(mapped[0], mapped[1]);
                else path.lineTo(mapped[0], mapped[1]);
            }
            canvas.drawPath(path, p);
            return;
        }

        // Dab-based pressure-sensitive brush engine (Ink, Pencil, Airbrush, Texture Grain, Smudge, Clone, Eraser)
        Paint dabPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
        if (stroke.brushType == DrawingLayer.BRUSH_ERASER) {
            dabPaint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
        } else if (stroke.neonBlur > 0.5f) {
            dabPaint.setMaskFilter(new BlurMaskFilter(stroke.neonBlur * scaleFactor, BlurMaskFilter.Blur.NORMAL));
        }

        Random grainRng = new Random(1337L);
        int carrySmudgeColor = stroke.color;
        float[] ptCur = new float[2];
        float[] ptPrev = new float[2];

        for (int i = 0; i < pts.size(); i++) {
            float[] rawCur = pts.get(i);
            ptCur[0] = rawCur[0] * scaleFactor;
            ptCur[1] = rawCur[1] * scaleFactor;
            float presCur = rawCur.length >= 3 ? Math.max(0.15f, Math.min(1.5f, rawCur[2])) : 1f;
            if (symMatrix != null) symMatrix.mapPoints(ptCur);

            if (i == 0) {
                carrySmudgeColor = sampleSafe(backingBm, ptCur[0], ptCur[1], stroke.color);
                stampDab(canvas, backingBm, dabPaint, stroke, ptCur[0], ptCur[1], baseRadius * presCur, carrySmudgeColor, grainRng);
            } else {
                float[] rawPrev = pts.get(i - 1);
                ptPrev[0] = rawPrev[0] * scaleFactor;
                ptPrev[1] = rawPrev[1] * scaleFactor;
                float presPrev = rawPrev.length >= 3 ? Math.max(0.15f, Math.min(1.5f, rawPrev[2])) : 1f;
                if (symMatrix != null) symMatrix.mapPoints(ptPrev);

                float dist = (float) Math.hypot(ptCur[0] - ptPrev[0], ptCur[1] - ptPrev[1]);
                int steps = Math.max(1, Math.round(dist / stepDist));
                for (int s = 1; s <= steps; s++) {
                    float t = s / (float) steps;
                    float sx = ptPrev[0] + (ptCur[0] - ptPrev[0]) * t;
                    float sy = ptPrev[1] + (ptCur[1] - ptPrev[1]) * t;
                    float sp = presPrev + (presCur - presPrev) * t;
                    if (stroke.brushType == DrawingLayer.BRUSH_SMUDGE) {
                        int under = sampleSafe(backingBm, sx, sy, carrySmudgeColor);
                        carrySmudgeColor = blendArgb(carrySmudgeColor, under, 0.25f);
                    }
                    stampDab(canvas, backingBm, dabPaint, stroke, sx, sy, baseRadius * sp, carrySmudgeColor, grainRng);
                }
            }
        }
    }

    private static void stampDab(Canvas canvas, Bitmap backingBm, Paint dabPaint,
                                 DrawingLayer.BrushStroke stroke, float x, float y,
                                 float radius, int smudgeColor, Random rng) {
        if (radius <= 0.4f) return;
        int baseColor = stroke.color;
        if (stroke.brushType == DrawingLayer.BRUSH_SMUDGE) {
            baseColor = smudgeColor;
        } else if (stroke.brushType == DrawingLayer.BRUSH_CLONE && backingBm != null) {
            baseColor = sampleSafe(backingBm, x - radius * 4f, y - radius * 2f, stroke.color);
        }

        int rgb = baseColor & 0x00FFFFFF;
        int alpha = Math.max(1, Math.min(255, stroke.opacity));

        if (stroke.brushType == DrawingLayer.BRUSH_PENCIL) {
            // Graphite pencil micro-scatter
            dabPaint.setShader(null);
            dabPaint.setColor(((alpha * 3 / 4) << 24) | rgb);
            for (int k = 0; k < 4; k++) {
                float jx = (rng.nextFloat() - 0.5f) * radius * 0.7f;
                float jy = (rng.nextFloat() - 0.5f) * radius * 0.7f;
                canvas.drawCircle(x + jx, y + jy, Math.max(0.8f, radius * 0.48f), dabPaint);
            }
            return;
        }

        if (stroke.brushType == DrawingLayer.BRUSH_TEXTURE_GRAIN) {
            dabPaint.setShader(null);
            for (int k = 0; k < 7; k++) {
                double ang = rng.nextDouble() * Math.PI * 2.0;
                float r = rng.nextFloat() * radius;
                dabPaint.setColor(((alpha / 2 + rng.nextInt(Math.max(1, alpha / 2))) << 24) | rgb);
                canvas.drawCircle(x + (float) Math.cos(ang) * r, y + (float) Math.sin(ang) * r,
                        Math.max(0.9f, radius * 0.26f), dabPaint);
            }
            return;
        }

        float hard01 = (stroke.brushType == DrawingLayer.BRUSH_AIRBRUSH)
                ? Math.min(0.25f, stroke.hardness / 200f)
                : Math.max(0.05f, Math.min(0.98f, stroke.hardness / 100f));

        if (stroke.brushType == DrawingLayer.BRUSH_ERASER) {
            dabPaint.setShader(null);
            dabPaint.setColor(Color.BLACK);
            canvas.drawCircle(x, y, radius, dabPaint);
            return;
        }

        if (hard01 >= 0.92f) {
            dabPaint.setShader(null);
            dabPaint.setColor((alpha << 24) | rgb);
            canvas.drawCircle(x, y, radius, dabPaint);
        } else {
            int centerCol = (alpha << 24) | rgb;
            int edgeCol = rgb; // 0 alpha
            dabPaint.setShader(new RadialGradient(x, y, Math.max(1f, radius),
                    new int[]{centerCol, centerCol, edgeCol},
                    new float[]{0f, hard01, 1f},
                    Shader.TileMode.CLAMP));
            canvas.drawCircle(x, y, radius, dabPaint);
        }
    }

    private static Bitmap renderCubicBezierLayer(DrawingLayer layer, float scaleFactor) {
        List<DrawingLayer.BezierNode> nodes = layer.bezierNodes;
        if (nodes.isEmpty()) {
            return Bitmap.createBitmap(64, 64, Bitmap.Config.ARGB_8888);
        }

        float minX = Float.MAX_VALUE, minY = Float.MAX_VALUE;
        float maxX = -Float.MAX_VALUE, maxY = -Float.MAX_VALUE;
        for (DrawingLayer.BezierNode n : nodes) {
            minX = Math.min(minX, Math.min(n.x, Math.min(n.inX, n.outX)));
            minY = Math.min(minY, Math.min(n.y, Math.min(n.inY, n.outY)));
            maxX = Math.max(maxX, Math.max(n.x, Math.max(n.inX, n.outX)));
            maxY = Math.max(maxY, Math.max(n.y, Math.max(n.inY, n.outY)));
        }
        float maxAbsX = Math.max(64f, Math.max(Math.abs(minX), Math.abs(maxX)));
        float maxAbsY = Math.max(64f, Math.max(Math.abs(minY), Math.abs(maxY)));
        float pad = (layer.bezierStrokeWidth + 24f) * scaleFactor;

        int bmW = Math.max(64, Math.round((maxAbsX * 2f) * scaleFactor + pad * 2f));
        int bmH = Math.max(64, Math.round((maxAbsY * 2f) * scaleFactor + pad * 2f));
        Bitmap bm = Bitmap.createBitmap(bmW, bmH, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bm);

        float ox = bmW * 0.5f;
        float oy = bmH * 0.5f;

        Path path = new Path();
        DrawingLayer.BezierNode first = nodes.get(0);
        path.moveTo(ox + first.x * scaleFactor, oy + first.y * scaleFactor);

        for (int i = 0; i < nodes.size() - 1; i++) {
            DrawingLayer.BezierNode a = nodes.get(i);
            DrawingLayer.BezierNode b = nodes.get(i + 1);
            path.cubicTo(
                    ox + a.outX * scaleFactor, oy + a.outY * scaleFactor,
                    ox + b.inX * scaleFactor, oy + b.inY * scaleFactor,
                    ox + b.x * scaleFactor, oy + b.y * scaleFactor
            );
        }
        if (layer.bezierClosed && nodes.size() >= 2) {
            DrawingLayer.BezierNode last = nodes.get(nodes.size() - 1);
            path.cubicTo(
                    ox + last.outX * scaleFactor, oy + last.outY * scaleFactor,
                    ox + first.inX * scaleFactor, oy + first.inY * scaleFactor,
                    ox + first.x * scaleFactor, oy + first.y * scaleFactor
            );
            path.close();
        }

        RectF bounds = new RectF(0, 0, bmW, bmH);
        if (layer.bezierFillEnabled) {
            Paint fp = new Paint(Paint.ANTI_ALIAS_FLAG);
            fp.setStyle(Paint.Style.FILL);
            if (layer.bezierFillType == 1) {
                fp.setShader(layer.bezierFillGradient.buildShader(bounds));
            } else {
                fp.setColor(layer.bezierFillColor);
            }
            c.drawPath(path, fp);
        }

        if (layer.bezierStrokeWidth > 0.2f) {
            Paint sp = new Paint(Paint.ANTI_ALIAS_FLAG);
            sp.setStyle(Paint.Style.STROKE);
            sp.setStrokeCap(Paint.Cap.ROUND);
            sp.setStrokeJoin(Paint.Join.ROUND);
            sp.setStrokeWidth(layer.bezierStrokeWidth * scaleFactor);
            sp.setColor(layer.bezierStrokeColor);
            c.drawPath(path, sp);
        }
        return bm;
    }

    private static int sampleSafe(Bitmap bm, float x, float y, int fallback) {
        if (bm == null || bm.isRecycled()) return fallback;
        int ix = Math.max(0, Math.min(bm.getWidth() - 1, Math.round(x)));
        int iy = Math.max(0, Math.min(bm.getHeight() - 1, Math.round(y)));
        int px = bm.getPixel(ix, iy);
        return ((px >>> 24) > 12) ? px : fallback;
    }

    private static int blendArgb(int a, int b, float t) {
        int ar = (a >> 16) & 0xFF, ag = (a >> 8) & 0xFF, ab = a & 0xFF;
        int br = (b >> 16) & 0xFF, bg = (b >> 8) & 0xFF, bb = b & 0xFF;
        int r = Math.round(ar + (br - ar) * t);
        int g = Math.round(ag + (bg - ag) * t);
        int bl = Math.round(ab + (bb - ab) * t);
        return 0xFF000000 | (r << 16) | (g << 8) | bl;
    }
}
