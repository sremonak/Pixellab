package com.sremonak.pixelcraft.core.common;

import android.graphics.Bitmap;

/**
 * Fast separable O(W*H) multi-pass box-Gaussian blur for API 24-30 Liquid Glass surfaces,
 * Clarity high-pass masks, and non-destructive mask feathering.
 */
public final class FastBlur {

    private FastBlur() {}

    public static Bitmap blurBitmap(Bitmap src, int radius, float downscaleFactor) {
        if (src == null || src.isRecycled()) return null;
        float scale = Math.max(0.08f, Math.min(1f, downscaleFactor));
        int sw = Math.max(4, Math.round(src.getWidth() * scale));
        int sh = Math.max(4, Math.round(src.getHeight() * scale));
        Bitmap working = Bitmap.createScaledBitmap(src, sw, sh, true);
        if (working == src) {
            working = src.copy(Bitmap.Config.ARGB_8888, true);
        } else if (!working.isMutable()) {
            Bitmap mut = working.copy(Bitmap.Config.ARGB_8888, true);
            working.recycle();
            working = mut;
        }
        int[] px = new int[sw * sh];
        working.getPixels(px, 0, sw, 0, 0, sw, sh);
        blurArgbInPlace(px, sw, sh, Math.max(1, Math.min(48, radius)));
        working.setPixels(px, 0, sw, 0, 0, sw, sh);
        return working;
    }

    public static void stackBoxBlur(int[] pixels, int w, int h, int radius) {
        blurArgbInPlace(pixels, w, h, radius);
    }

    public static void blurArgbInPlace(int[] pixels, int w, int h, int radius) {
        if (radius < 1 || w < 2 || h < 2) return;
        int[] tmp = new int[w * h];
        // Two separable box passes closely approximate Gaussian blur in O(W*H)
        for (int pass = 0; pass < 2; pass++) {
            boxBlurHorizontal(pixels, tmp, w, h, radius);
            boxBlurVertical(tmp, pixels, w, h, radius);
        }
    }

    private static void boxBlurHorizontal(int[] src, int[] dst, int w, int h, int r) {
        int diam = r * 2 + 1;
        for (int y = 0; y < h; y++) {
            int row = y * w;
            int sa = 0, sr = 0, sg = 0, sb = 0;
            for (int i = -r; i <= r; i++) {
                int c = src[row + clamp(i, 0, w - 1)];
                sa += (c >>> 24);
                sr += (c >> 16) & 0xFF;
                sg += (c >> 8) & 0xFF;
                sb += c & 0xFF;
            }
            for (int x = 0; x < w; x++) {
                dst[row + x] = ((sa / diam) << 24) | ((sr / diam) << 16) | ((sg / diam) << 8) | (sb / diam);
                int outC = src[row + clamp(x - r, 0, w - 1)];
                int inC = src[row + clamp(x + r + 1, 0, w - 1)];
                sa += (inC >>> 24) - (outC >>> 24);
                sr += ((inC >> 16) & 0xFF) - ((outC >> 16) & 0xFF);
                sg += ((inC >> 8) & 0xFF) - ((outC >> 8) & 0xFF);
                sb += (inC & 0xFF) - (outC & 0xFF);
            }
        }
    }

    private static void boxBlurVertical(int[] src, int[] dst, int w, int h, int r) {
        int diam = r * 2 + 1;
        for (int x = 0; x < w; x++) {
            int sa = 0, sr = 0, sg = 0, sb = 0;
            for (int i = -r; i <= r; i++) {
                int c = src[clamp(i, 0, h - 1) * w + x];
                sa += (c >>> 24);
                sr += (c >> 16) & 0xFF;
                sg += (c >> 8) & 0xFF;
                sb += c & 0xFF;
            }
            for (int y = 0; y < h; y++) {
                dst[y * w + x] = ((sa / diam) << 24) | ((sr / diam) << 16) | ((sg / diam) << 8) | (sb / diam);
                int outC = src[clamp(y - r, 0, h - 1) * w + x];
                int inC = src[clamp(y + r + 1, 0, h - 1) * w + x];
                sa += (inC >>> 24) - (outC >>> 24);
                sr += ((inC >> 16) & 0xFF) - ((outC >> 16) & 0xFF);
                sg += ((inC >> 8) & 0xFF) - ((outC >> 8) & 0xFF);
                sb += (inC & 0xFF) - (outC & 0xFF);
            }
        }
    }

    private static int clamp(int v, int min, int max) {
        return Math.max(min, Math.min(max, v));
    }
}
