package com.sremonak.pixelcraft.core.imageengine;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RectF;

/**
 * Non-destructive Crop, Aspect Ratio Lock, Auto-Zoom Straighten & Perspective Helper.
 */
public final class CropTransformHelper {

    public static final String[] ASPECT_LABELS = new String[]{
            "Free", "1:1 Square", "4:5 Portrait", "3:4 Photo", "16:9 Wide", "9:16 Story"
    };

    public static final float[] ASPECT_RATIOS = new float[]{
            0f, 1f, 4f / 5f, 3f / 4f, 16f / 9f, 9f / 16f
    };

    private CropTransformHelper() {}

    /**
     * Computes normalized [left, top, right, bottom] centered crop bounds matching targetAspect.
     */
    public static float[] computeAspectCropNormalized(int srcW, int srcH, float targetAspect) {
        if (targetAspect <= 0f || srcW <= 0 || srcH <= 0) {
            return new float[]{0f, 0f, 1f, 1f};
        }
        float curAspect = srcW / (float) srcH;
        if (curAspect > targetAspect) {
            float normW = targetAspect / curAspect;
            float pad = (1f - normW) * 0.5f;
            return new float[]{pad, 0f, 1f - pad, 1f};
        } else {
            float normH = curAspect / targetAspect;
            float pad = (1f - normH) * 0.5f;
            return new float[]{0f, pad, 1f, 1f - pad};
        }
    }

    /**
     * Applies normalized crop + straighten rotation (with automatic corner-safe scale!) + H/V flips.
     */
    public static Bitmap applyCropAndStraighten(Bitmap src, float left, float top, float right, float bottom,
                                                float straightenDeg, boolean flipH, boolean flipV) {
        if (src == null) return null;
        int sw = src.getWidth();
        int sh = src.getHeight();
        int cl = Math.max(0, Math.min(sw - 2, Math.round(left * sw)));
        int ct = Math.max(0, Math.min(sh - 2, Math.round(top * sh)));
        int cr = Math.max(cl + 2, Math.min(sw, Math.round(right * sw)));
        int cb = Math.max(ct + 2, Math.min(sh, Math.round(bottom * sh)));

        int outW = cr - cl;
        int outH = cb - ct;
        Bitmap out = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(out);
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);

        Matrix m = new Matrix();
        m.postTranslate(-cl - outW * 0.5f, -ct - outH * 0.5f);

        if (flipH || flipV) {
            m.postScale(flipH ? -1f : 1f, flipV ? -1f : 1f);
        }

        if (Math.abs(straightenDeg) > 0.05f) {
            double rad = Math.toRadians(Math.abs(straightenDeg));
            float aspect = Math.max(outW / (float) outH, outH / (float) outW);
            float safeZoom = (float) (Math.cos(rad) + aspect * Math.sin(rad));
            m.postRotate(straightenDeg);
            m.postScale(safeZoom, safeZoom);
        }

        m.postTranslate(outW * 0.5f, outH * 0.5f);
        c.drawBitmap(src, m, p);
        return out;
    }

    public static RectF toPixelRect(int w, int h, float l, float t, float r, float b) {
        return new RectF(l * w, t * h, r * w, b * h);
    }
}
