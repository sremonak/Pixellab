package com.sremonak.pixelcraft.core.rendering;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;

import com.sremonak.pixelcraft.core.document.BlendMode;

/**
 * Cross-API (Android 7.0 API 24 -> Android 15 API 35+) 14-Mode Layer Blend Compositor.
 * Uses hardware PorterDuff modes where natively identical, and exact bounded software scanline
 * math for Soft Light, Hard Light, Color Dodge, Color Burn, Difference, and Exclusion.
 */
public final class BlendCompositor {

    private BlendCompositor() {}

    public static void compositeLayerBitmap(Canvas targetCanvas, Bitmap targetBackingBitmap,
                                            Bitmap layerBitmap, Matrix transform,
                                            int layerOpacity255, BlendMode mode) {
        if (layerBitmap == null || layerBitmap.isRecycled() || layerOpacity255 <= 0) return;
        BlendMode safeMode = (mode != null) ? mode : BlendMode.NORMAL;

        PorterDuff.Mode pd = toNativePorterDuff(safeMode);
        if (pd != null || targetBackingBitmap == null) {
            Paint p = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
            p.setAlpha(Math.max(0, Math.min(255, layerOpacity255)));
            if (pd != null && pd != PorterDuff.Mode.SRC_OVER) {
                p.setXfermode(new PorterDuffXfermode(pd));
            }
            targetCanvas.drawBitmap(layerBitmap, transform, p);
            return;
        }

        // Software exact blend within transformed bounding rect on targetBackingBitmap
        RectF mapped = new RectF(0, 0, layerBitmap.getWidth(), layerBitmap.getHeight());
        transform.mapRect(mapped);

        int cw = targetBackingBitmap.getWidth();
        int ch = targetBackingBitmap.getHeight();
        Rect clip = new Rect(
                Math.max(0, (int) Math.floor(mapped.left) - 2),
                Math.max(0, (int) Math.floor(mapped.top) - 2),
                Math.min(cw, (int) Math.ceil(mapped.right) + 2),
                Math.min(ch, (int) Math.ceil(mapped.bottom) + 2)
        );
        int rw = clip.width();
        int rh = clip.height();
        if (rw <= 0 || rh <= 0) return;

        Bitmap subSrc = Bitmap.createBitmap(rw, rh, Bitmap.Config.ARGB_8888);
        Canvas sc = new Canvas(subSrc);
        Matrix shifted = new Matrix(transform);
        shifted.postTranslate(-clip.left, -clip.top);
        Paint sp = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
        sp.setAlpha(Math.max(0, Math.min(255, layerOpacity255)));
        sc.drawBitmap(layerBitmap, shifted, sp);

        int[] srcPx = new int[rw * rh];
        int[] dstPx = new int[rw * rh];
        subSrc.getPixels(srcPx, 0, rw, 0, 0, rw, rh);
        subSrc.recycle();
        targetBackingBitmap.getPixels(dstPx, 0, rw, clip.left, clip.top, rw, rh);

        blendPixelBuffers(dstPx, srcPx, safeMode);
        targetBackingBitmap.setPixels(dstPx, 0, rw, clip.left, clip.top, rw, rh);
    }

    public static void blendPixelBuffers(int[] dstPx, int[] srcPx, BlendMode mode) {
        int len = Math.min(dstPx.length, srcPx.length);
        for (int i = 0; i < len; i++) {
            int s = srcPx[i];
            int sa = (s >>> 24) & 0xFF;
            if (sa == 0) continue;

            int d = dstPx[i];
            int da = (d >>> 24) & 0xFF;
            if (da == 0) {
                dstPx[i] = s;
                continue;
            }

            float sr = ((s >> 16) & 0xFF) / 255f;
            float sg = ((s >> 8) & 0xFF) / 255f;
            float sb = (s & 0xFF) / 255f;

            float dr = ((d >> 16) & 0xFF) / 255f;
            float dg = ((d >> 8) & 0xFF) / 255f;
            float db = (d & 0xFF) / 255f;

            float br = blendChannel(dr, sr, mode);
            float bg = blendChannel(dg, sg, mode);
            float bb = blendChannel(db, sb, mode);

            float alphaS = sa / 255f;
            float alphaD = da / 255f;
            float outA = alphaS + alphaD * (1f - alphaS);
            if (outA <= 0.0001f) {
                dstPx[i] = 0;
                continue;
            }

            // W3C Porter-Duff + Separable Blend Mode compositing formula
            float outR = ((1f - alphaD) * alphaS * sr + (1f - alphaS) * alphaD * dr + alphaS * alphaD * br) / outA;
            float outG = ((1f - alphaD) * alphaS * sg + (1f - alphaS) * alphaD * dg + alphaS * alphaD * bg) / outA;
            float outB = ((1f - alphaD) * alphaS * sb + (1f - alphaS) * alphaD * db + alphaS * alphaD * bb) / outA;

            int ia = Math.round(clamp01(outA) * 255f);
            int ir = Math.round(clamp01(outR) * 255f);
            int ig = Math.round(clamp01(outG) * 255f);
            int ib = Math.round(clamp01(outB) * 255f);
            dstPx[i] = (ia << 24) | (ir << 16) | (ig << 8) | ib;
        }
    }

    public static float blendChannel(float d, float s, BlendMode mode) {
        switch (mode) {
            case MULTIPLY:
                return d * s;
            case SCREEN:
                return d + s - d * s;
            case OVERLAY:
                return d < 0.5f ? (2f * d * s) : (1f - 2f * (1f - d) * (1f - s));
            case HARD_LIGHT:
                return s < 0.5f ? (2f * d * s) : (1f - 2f * (1f - d) * (1f - s));
            case SOFT_LIGHT: {
                if (s <= 0.5f) {
                    return d - (1f - 2f * s) * d * (1f - d);
                } else {
                    float g = (d <= 0.25f) ? (((16f * d - 12f) * d + 4f) * d) : (float) Math.sqrt(d);
                    return d + (2f * s - 1f) * (g - d);
                }
            }
            case DARKEN:
                return Math.min(d, s);
            case LIGHTEN:
                return Math.max(d, s);
            case COLOR_DODGE:
                if (d <= 0.0001f) return 0f;
                if (s >= 0.999f) return 1f;
                return Math.min(1f, d / (1f - s));
            case COLOR_BURN:
                if (d >= 0.999f) return 1f;
                if (s <= 0.0001f) return 0f;
                return 1f - Math.min(1f, (1f - d) / s);
            case DIFFERENCE:
                return Math.abs(d - s);
            case EXCLUSION:
                return d + s - 2f * d * s;
            case ADD:
                return Math.min(1f, d + s);
            default:
                return s;
        }
    }

    private static PorterDuff.Mode toNativePorterDuff(BlendMode mode) {
        switch (mode) {
            case NORMAL: return PorterDuff.Mode.SRC_OVER;
            case MULTIPLY: return PorterDuff.Mode.MULTIPLY;
            case SCREEN: return PorterDuff.Mode.SCREEN;
            case OVERLAY: return PorterDuff.Mode.OVERLAY;
            case DARKEN: return PorterDuff.Mode.DARKEN;
            case LIGHTEN: return PorterDuff.Mode.LIGHTEN;
            case ADD: return PorterDuff.Mode.ADD;
            case XOR: return PorterDuff.Mode.XOR;
            default: return null; // Use exact software scanline compositor
        }
    }

    private static float clamp01(float v) {
        return v < 0f ? 0f : (v > 1f ? 1f : v);
    }
}
