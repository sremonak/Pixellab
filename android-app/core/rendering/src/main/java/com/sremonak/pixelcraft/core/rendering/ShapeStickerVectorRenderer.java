package com.sremonak.pixelcraft.core.rendering;

import android.graphics.Bitmap;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RectF;

import com.sremonak.pixelcraft.core.document.ShapeLayer;

/**
 * Crisp Geometric Shape + Path.Op Vector Boolean Compound Engine + 12 Studio Vector Stickers.
 */
public final class ShapeStickerVectorRenderer {

    private ShapeStickerVectorRenderer() {}

    public static Bitmap renderShapeLayer(ShapeLayer layer, float scaleFactor) {
        float w = Math.max(24f, layer.width * scaleFactor);
        float h = Math.max(24f, layer.height * scaleFactor);
        float pad = Math.max(16f, (layer.strokeWidth + layer.strokeBlur + Math.abs(layer.secondaryOffsetX) * 0.4f) * scaleFactor + 18f);

        int bmW = Math.max(32, Math.round(w + pad * 2f));
        int bmH = Math.max(32, Math.round(h + pad * 2f));
        Bitmap bm = Bitmap.createBitmap(bmW, bmH, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bm);

        RectF primaryRect = new RectF(pad, pad, pad + w, pad + h);
        Path path = buildSingleShapePath(layer.shapeType, primaryRect, layer.cornerRadius * scaleFactor);

        // Apply Vector Boolean Compound Operation if enabled!
        if (layer.booleanOp != ShapeLayer.BOOL_NONE) {
            float sw = w * layer.secondaryScale;
            float sh = h * layer.secondaryScale;
            float scx = primaryRect.centerX() + layer.secondaryOffsetX * scaleFactor;
            float scy = primaryRect.centerY() + layer.secondaryOffsetY * scaleFactor;
            RectF secRect = new RectF(scx - sw * 0.5f, scy - sh * 0.5f, scx + sw * 0.5f, scy + sh * 0.5f);
            Path secPath = buildSingleShapePath(layer.secondaryShapeType, secRect, layer.cornerRadius * scaleFactor * 0.7f);

            Path.Op op = Path.Op.UNION;
            if (layer.booleanOp == ShapeLayer.BOOL_DIFFERENCE) op = Path.Op.DIFFERENCE;
            else if (layer.booleanOp == ShapeLayer.BOOL_INTERSECT) op = Path.Op.INTERSECT;
            else if (layer.booleanOp == ShapeLayer.BOOL_XOR) op = Path.Op.XOR;
            path.op(secPath, op);
        }

        if (layer.fillAlpha > 0) {
            Paint fillPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            fillPaint.setStyle(Paint.Style.FILL);
            if (layer.fillType == 1) {
                fillPaint.setShader(layer.fillGradient.buildShader(primaryRect));
                fillPaint.setAlpha(layer.fillAlpha);
            } else {
                int rgb = layer.fillColor & 0x00FFFFFF;
                fillPaint.setColor((Math.min(255, layer.fillAlpha) << 24) | rgb);
            }
            c.drawPath(path, fillPaint);
        }

        if (layer.strokeWidth > 0.2f) {
            Paint sp = new Paint(Paint.ANTI_ALIAS_FLAG);
            sp.setStyle(Paint.Style.STROKE);
            sp.setStrokeJoin(Paint.Join.ROUND);
            sp.setStrokeCap(Paint.Cap.ROUND);
            sp.setStrokeWidth(layer.strokeWidth * scaleFactor);
            if (layer.strokeFillType == 1) {
                sp.setShader(layer.strokeGradient.buildShader(primaryRect));
            } else {
                sp.setColor(layer.strokeColor);
            }
            if (layer.strokeBlur > 0.3f) {
                sp.setMaskFilter(new BlurMaskFilter(layer.strokeBlur * scaleFactor, BlurMaskFilter.Blur.NORMAL));
            }
            c.drawPath(path, sp);
        }
        return bm;
    }

    public static Path buildSingleShapePath(int type, RectF r, float cornerRad) {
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
                addStar(p, cx, cy, rx, ry, 5, 0.42f);
                break;
            case ShapeLayer.SHAPE_STAR_8:
                addStar(p, cx, cy, rx, ry, 8, 0.58f);
                break;
            case ShapeLayer.SHAPE_HEXAGON:
                addPolygon(p, cx, cy, rx, ry, 6, -90f);
                break;
            case ShapeLayer.SHAPE_HEART:
                p.moveTo(cx, r.bottom - ry * 0.08f);
                p.cubicTo(r.left - rx * 0.15f, cy + ry * 0.1f, r.left, r.top + ry * 0.05f, cx, r.top + ry * 0.45f);
                p.cubicTo(r.right, r.top + ry * 0.05f, r.right + rx * 0.15f, cy + ry * 0.1f, cx, r.bottom - ry * 0.08f);
                p.close();
                break;
            case ShapeLayer.SHAPE_ARROW:
                p.moveTo(r.left, cy - ry * 0.38f);
                p.lineTo(cx + rx * 0.12f, cy - ry * 0.38f);
                p.lineTo(cx + rx * 0.12f, r.top);
                p.lineTo(r.right, cy);
                p.lineTo(cx + rx * 0.12f, r.bottom);
                p.lineTo(cx + rx * 0.12f, cy + ry * 0.38f);
                p.lineTo(r.left, cy + ry * 0.38f);
                p.close();
                break;
            case ShapeLayer.SHAPE_BUBBLE: {
                RectF body = new RectF(r.left, r.top, r.right, r.bottom - ry * 0.34f);
                p.addRoundRect(body, rx * 0.25f, rx * 0.25f, Path.Direction.CW);
                Path tail = new Path();
                tail.moveTo(cx - rx * 0.28f, body.bottom - 2f);
                tail.lineTo(cx - rx * 0.48f, r.bottom);
                tail.lineTo(cx + rx * 0.08f, body.bottom - 2f);
                tail.close();
                p.op(tail, Path.Op.UNION);
                break;
            }
            case ShapeLayer.SHAPE_BADGE:
                addStar(p, cx, cy, rx, ry, 16, 0.84f);
                break;
            case ShapeLayer.SHAPE_DIAMOND:
                p.moveTo(cx, r.top);
                p.lineTo(r.right, cy);
                p.lineTo(cx, r.bottom);
                p.lineTo(r.left, cy);
                p.close();
                break;
            case ShapeLayer.SHAPE_CROSS: {
                RectF hBar = new RectF(r.left, cy - ry * 0.32f, r.right, cy + ry * 0.32f);
                RectF vBar = new RectF(cx - rx * 0.32f, r.top, cx + rx * 0.32f, r.bottom);
                p.addRoundRect(hBar, 8f, 8f, Path.Direction.CW);
                Path vp = new Path();
                vp.addRoundRect(vBar, 8f, 8f, Path.Direction.CW);
                p.op(vp, Path.Op.UNION);
                break;
            }
            case ShapeLayer.SHAPE_RING: {
                p.addOval(r, Path.Direction.CW);
                Path hole = new Path();
                RectF inner = new RectF(r);
                inner.inset(rx * 0.34f, ry * 0.34f);
                hole.addOval(inner, Path.Direction.CW);
                p.op(hole, Path.Op.DIFFERENCE);
                break;
            }
            case ShapeLayer.SHAPE_RIBBON: {
                float notch = rx * 0.22f;
                p.moveTo(r.left, r.top);
                p.lineTo(r.right, r.top);
                p.lineTo(r.right - notch, cy);
                p.lineTo(r.right, r.bottom);
                p.lineTo(r.left, r.bottom);
                p.lineTo(r.left + notch, cy);
                p.close();
                break;
            }
            default:
                p.addRoundRect(r, cornerRad, cornerRad, Path.Direction.CW);
                break;
        }
        return p;
    }

    private static void addStar(Path p, float cx, float cy, float rx, float ry, int points, float innerRatio) {
        int total = points * 2;
        for (int i = 0; i < total; i++) {
            double ang = Math.toRadians(-90.0 + (360.0 * i) / total);
            float radX = (i % 2 == 0) ? rx : rx * innerRatio;
            float radY = (i % 2 == 0) ? ry : ry * innerRatio;
            float x = cx + (float) Math.cos(ang) * radX;
            float y = cy + (float) Math.sin(ang) * radY;
            if (i == 0) p.moveTo(x, y);
            else p.lineTo(x, y);
        }
        p.close();
    }

    private static void addPolygon(Path p, float cx, float cy, float rx, float ry, int sides, float startDeg) {
        for (int i = 0; i < sides; i++) {
            double ang = Math.toRadians(startDeg + (360.0 * i) / sides);
            float x = cx + (float) Math.cos(ang) * rx;
            float y = cy + (float) Math.sin(ang) * ry;
            if (i == 0) p.moveTo(x, y);
            else p.lineTo(x, y);
        }
        p.close();
    }

    public static Bitmap renderVectorSticker(int stickerId, int w, int h) {
        int sw = Math.max(48, w);
        int sh = Math.max(48, h);
        Bitmap bm = Bitmap.createBitmap(sw, sh, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(bm);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        float cx = sw * 0.5f;
        float cy = sh * 0.5f;
        float r = Math.min(sw, sh) * 0.42f;

        switch (stickerId % 12) {
            case 0: { // Royal Crown
                Path crown = new Path();
                crown.moveTo(cx - r, cy + r * 0.65f);
                crown.lineTo(cx - r * 0.85f, cy - r * 0.35f);
                crown.lineTo(cx - r * 0.38f, cy + r * 0.12f);
                crown.lineTo(cx, cy - r * 0.72f);
                crown.lineTo(cx + r * 0.38f, cy + r * 0.12f);
                crown.lineTo(cx + r * 0.85f, cy - r * 0.35f);
                crown.lineTo(cx + r, cy + r * 0.65f);
                crown.close();
                p.setColor(0xFFD4AF37);
                c.drawPath(crown, p);
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(r * 0.07f);
                p.setColor(0xFFFDE68A);
                c.drawPath(crown, p);
                break;
            }
            case 1: { // Verified Seal
                Path seal = new Path();
                addStar(seal, cx, cy, r, r, 12, 0.84f);
                p.setColor(0xFF38BDF8);
                c.drawPath(seal, p);
                Path check = new Path();
                check.moveTo(cx - r * 0.34f, cy + r * 0.02f);
                check.lineTo(cx - r * 0.08f, cy + r * 0.28f);
                check.lineTo(cx + r * 0.38f, cy - r * 0.24f);
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeCap(Paint.Cap.ROUND);
                p.setStrokeJoin(Paint.Join.ROUND);
                p.setStrokeWidth(r * 0.18f);
                p.setColor(Color.WHITE);
                c.drawPath(check, p);
                break;
            }
            case 2: { // Solar Flame
                Path fl = new Path();
                fl.moveTo(cx, cy - r);
                fl.cubicTo(cx + r * 0.9f, cy - r * 0.2f, cx + r * 0.85f, cy + r * 0.85f, cx, cy + r);
                fl.cubicTo(cx - r * 0.85f, cy + r * 0.85f, cx - r * 0.9f, cy - r * 0.2f, cx, cy - r);
                p.setColor(0xFFF97316);
                c.drawPath(fl, p);
                Matrix m = new Matrix();
                m.setScale(0.55f, 0.55f, cx, cy + r * 0.28f);
                fl.transform(m);
                p.setColor(0xFFFACC15);
                c.drawPath(fl, p);
                break;
            }
            case 3: { // Golden Trophy
                p.setColor(0xFFD4AF37);
                c.drawRoundRect(new RectF(cx - r * 0.55f, cy - r * 0.75f, cx + r * 0.55f, cy + r * 0.15f), r * 0.25f, r * 0.25f, p);
                c.drawRect(cx - r * 0.14f, cy + r * 0.12f, cx + r * 0.14f, cy + r * 0.62f, p);
                c.drawRoundRect(new RectF(cx - r * 0.48f, cy + r * 0.58f, cx + r * 0.48f, cy + r * 0.82f), 8f, 8f, p);
                break;
            }
            case 4: { // Sparkle Constellation
                Path sp = new Path();
                addStar(sp, cx, cy, r, r, 4, 0.22f);
                p.setColor(0xFFE8C864);
                c.drawPath(sp, p);
                break;
            }
            case 5: { // Thunder Bolt
                Path bolt = new Path();
                bolt.moveTo(cx + r * 0.18f, cy - r);
                bolt.lineTo(cx - r * 0.55f, cy + r * 0.08f);
                bolt.lineTo(cx + r * 0.02f, cy + r * 0.08f);
                bolt.lineTo(cx - r * 0.22f, cy + r);
                bolt.lineTo(cx + r * 0.58f, cy - r * 0.12f);
                bolt.lineTo(cx + r * 0.02f, cy - r * 0.12f);
                bolt.close();
                p.setColor(0xFFFACC15);
                c.drawPath(bolt, p);
                break;
            }
            default: {
                Path badge = buildSingleShapePath((stickerId % 6) + 3, new RectF(cx - r, cy - r, cx + r, cy + r), 16f);
                int[] palette = new int[]{0xFFEC4899, 0xFFA855F7, 0xFF34D399, 0xFF38BDF8, 0xFFD4AF37, 0xFFEF5350};
                p.setColor(palette[stickerId % palette.length]);
                c.drawPath(badge, p);
                p.setStyle(Paint.Style.STROKE);
                p.setStrokeWidth(r * 0.08f);
                p.setColor(0xCCFFFFFF);
                c.drawPath(badge, p);
                break;
            }
        }
        return bm;
    }
}
