package com.sremonak.pixelcraft.core.imageengine;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Shader;

import com.sremonak.pixelcraft.core.common.FastBlur;
import com.sremonak.pixelcraft.core.document.LayerMask;

/**
 * Evaluates non-destructive LayerMask (Brush, Linear Gradient, Radial Spotlight, Luminance/Subject)
 * into a 0..255 per-pixel weight buffer with Feathering, Invert, and Opacity.
 */
public final class SelectiveMaskEvaluator {

    private SelectiveMaskEvaluator() {}

    public static int[] evaluateMaskAlpha(LayerMask mask, int[] sourcePixels, int w, int h) {
        int total = w * h;
        int[] alpha = new int[total];
        if (mask == null || !mask.isActive()) {
            for (int i = 0; i < total; i++) alpha[i] = 255;
            return alpha;
        }

        if (mask.mode == LayerMask.MODE_LINEAR_GRADIENT) {
            Bitmap bm = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(bm);
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            float sx = mask.startX * w;
            float sy = mask.startY * h;
            float ex = mask.endX * w;
            float ey = mask.endY * h;
            if (Math.hypot(ex - sx, ey - sy) < 2f) ey = sy + 4f;
            p.setShader(new LinearGradient(sx, sy, ex, ey, 0xFFFFFFFF, 0x00FFFFFF, Shader.TileMode.CLAMP));
            c.drawRect(0, 0, w, h, p);
            int[] tmp = new int[total];
            bm.getPixels(tmp, 0, w, 0, 0, w, h);
            bm.recycle();
            for (int i = 0; i < total; i++) alpha[i] = (tmp[i] >>> 24) & 0xFF;
        } else if (mask.mode == LayerMask.MODE_RADIAL_GRADIENT) {
            Bitmap bm = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(bm);
            float cx = mask.startX * w;
            float cy = mask.startY * h;
            float rad = (float) Math.max(8.0, Math.hypot((mask.endX - mask.startX) * w, (mask.endY - mask.startY) * h));
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
            p.setShader(new RadialGradient(cx, cy, rad,
                    new int[]{0xFFFFFFFF, 0xCCFFFFFF, 0x00FFFFFF},
                    new float[]{0f, 0.55f, 1f}, Shader.TileMode.CLAMP));
            c.drawRect(0, 0, w, h, p);
            int[] tmp = new int[total];
            bm.getPixels(tmp, 0, w, 0, 0, w, h);
            bm.recycle();
            for (int i = 0; i < total; i++) alpha[i] = (tmp[i] >>> 24) & 0xFF;
        } else if (mask.mode == LayerMask.MODE_LUMINANCE_SUBJECT && sourcePixels != null) {
            float lo = Math.min(mask.lumaMin, mask.lumaMax);
            float hi = Math.max(lo + 0.02f, Math.max(mask.lumaMin, mask.lumaMax));
            float soft = Math.max(0.03f, mask.featherRadius / 150f);
            for (int i = 0; i < total; i++) {
                int c = sourcePixels[i];
                int r = (c >> 16) & 0xFF;
                int g = (c >> 8) & 0xFF;
                int b = c & 0xFF;
                float y = (0.2126f * r + 0.7152f * g + 0.0722f * b) / 255f;
                float wLo = smoothstep(lo - soft, lo + soft, y);
                float wHi = 1f - smoothstep(hi - soft, hi + soft, y);
                alpha[i] = Math.round(Math.max(0f, Math.min(1f, wLo * wHi)) * 255f);
            }
        } else if (mask.mode == LayerMask.MODE_BRUSH) {
            Bitmap bm = Bitmap.createBitmap(w, h, Bitmap.Config.ARGB_8888);
            Canvas c = new Canvas(bm);
            c.drawColor(0xFFFFFFFF); // Start fully revealed; conceal strokes paint black, reveal strokes paint white
            Paint sp = new Paint(Paint.ANTI_ALIAS_FLAG);
            sp.setStyle(Paint.Style.STROKE);
            sp.setStrokeCap(Paint.Cap.ROUND);
            sp.setStrokeJoin(Paint.Join.ROUND);
            float basis = Math.max(w, h) / 1000f;

            for (LayerMask.MaskStroke s : mask.strokes) {
                if (s.points.isEmpty()) continue;
                sp.setColor(s.reveal ? 0xFFFFFFFF : 0xFF000000);
                sp.setStrokeWidth(Math.max(2f, s.radius * 2f * basis));
                Path path = new Path();
                float[] p0 = s.points.get(0);
                path.moveTo(p0[0] * w, p0[1] * h);
                if (s.points.size() == 1) {
                    path.lineTo(p0[0] * w + 0.5f, p0[1] * h + 0.5f);
                } else {
                    for (int i = 1; i < s.points.size(); i++) {
                        float[] pt = s.points.get(i);
                        path.lineTo(pt[0] * w, pt[1] * h);
                    }
                }
                c.drawPath(path, sp);
            }
            int[] tmp = new int[total];
            bm.getPixels(tmp, 0, w, 0, 0, w, h);
            bm.recycle();
            for (int i = 0; i < total; i++) {
                alpha[i] = tmp[i] & 0xFF;
            }
        } else {
            for (int i = 0; i < total; i++) alpha[i] = 255;
        }

        // Feathering via separable FastBlur on grayscale packed as ARGB
        if (mask.featherRadius > 0 && w > 4 && h > 4) {
            int rad = Math.max(1, Math.min(48, Math.round(mask.featherRadius * Math.max(w, h) / 1000f)));
            int[] packed = new int[total];
            for (int i = 0; i < total; i++) {
                int v = alpha[i];
                packed[i] = 0xFF000000 | (v << 16) | (v << 8) | v;
            }
            FastBlur.stackBoxBlur(packed, w, h, rad);
            for (int i = 0; i < total; i++) alpha[i] = packed[i] & 0xFF;
        }

        float opScale = Math.max(0f, Math.min(1f, mask.opacity / 100f));
        for (int i = 0; i < total; i++) {
            int v = mask.inverted ? (255 - alpha[i]) : alpha[i];
            alpha[i] = Math.round(v * opScale);
        }
        return alpha;
    }

    public static void applyMaskToPixelsAlpha(int[] pixels, int w, int h, LayerMask mask) {
        if (mask == null || !mask.isActive()) return;
        int[] maskAlpha = evaluateMaskAlpha(mask, pixels, w, h);
        for (int i = 0; i < pixels.length; i++) {
            int origA = (pixels[i] >>> 24) & 0xFF;
            if (origA == 0) continue;
            int newA = (origA * maskAlpha[i]) / 255;
            pixels[i] = (pixels[i] & 0x00FFFFFF) | (newA << 24);
        }
    }

    private static float smoothstep(float edge0, float edge1, float x) {
        float t = Math.max(0f, Math.min(1f, (x - edge0) / Math.max(0.0001f, edge1 - edge0)));
        return t * t * (3f - 2f * t);
    }
}
