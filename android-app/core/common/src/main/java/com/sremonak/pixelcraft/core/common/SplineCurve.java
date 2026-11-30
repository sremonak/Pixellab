package com.sremonak.pixelcraft.core.common;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.List;

/**
 * Monotone Cubic Hermite Spline (Fritsch-Carlson) for overshoot-free RGB & Luminance Tone Curves.
 */
public final class SplineCurve {

    private SplineCurve() {}

    public static boolean isIdentity(List<float[]> points) {
        if (points == null || points.size() < 2) return true;
        if (points.size() == 2) {
            float[] p0 = points.get(0);
            float[] p1 = points.get(1);
            return Math.abs(p0[0]) < 0.005f && Math.abs(p0[1]) < 0.005f
                    && Math.abs(p1[0] - 1f) < 0.005f && Math.abs(p1[1] - 1f) < 0.005f;
        }
        return false;
    }

    public static int[] buildLut256(List<float[]> rawPoints) {
        int[] lut = new int[256];
        if (rawPoints == null || rawPoints.isEmpty()) {
            for (int i = 0; i < 256; i++) lut[i] = i;
            return lut;
        }

        List<float[]> pts = new ArrayList<>();
        for (float[] p : rawPoints) {
            if (p != null && p.length >= 2) {
                pts.add(new float[]{clamp01(p[0]), clamp01(p[1])});
            }
        }
        Collections.sort(pts, new Comparator<float[]>() {
            @Override
            public int compare(float[] a, float[] b) {
                return Float.compare(a[0], b[0]);
            }
        });

        // Deduplicate nearly identical X coordinates
        List<float[]> clean = new ArrayList<>();
        for (float[] p : pts) {
            if (clean.isEmpty() || p[0] - clean.get(clean.size() - 1)[0] > 0.002f) {
                clean.add(p);
            } else {
                clean.set(clean.size() - 1, p);
            }
        }

        int n = clean.size();
        if (n == 1) {
            int v = Math.round(clean.get(0)[1] * 255f);
            for (int i = 0; i < 256; i++) lut[i] = v;
            return lut;
        }

        float[] xs = new float[n];
        float[] ys = new float[n];
        for (int i = 0; i < n; i++) {
            xs[i] = clean.get(i)[0];
            ys[i] = clean.get(i)[1];
        }

        float[] dys = new float[n - 1];
        float[] dxs = new float[n - 1];
        float[] ms = new float[n - 1];
        for (int i = 0; i < n - 1; i++) {
            dxs[i] = Math.max(1e-5f, xs[i + 1] - xs[i]);
            dys[i] = ys[i + 1] - ys[i];
            ms[i] = dys[i] / dxs[i];
        }

        float[] c1s = new float[n];
        c1s[0] = ms[0];
        for (int i = 0; i < n - 2; i++) {
            float m = ms[i];
            float mNext = ms[i + 1];
            if (m * mNext <= 0f) {
                c1s[i + 1] = 0f;
            } else {
                float dx = dxs[i];
                float dxNext = dxs[i + 1];
                float common = dx + dxNext;
                c1s[i + 1] = 3f * common / ((common + dxNext) / m + (common + dx) / mNext);
            }
        }
        c1s[n - 1] = ms[n - 2];

        float[] c2s = new float[n - 1];
        float[] c3s = new float[n - 1];
        for (int i = 0; i < n - 1; i++) {
            float c1 = c1s[i];
            float m = ms[i];
            float invDx = 1f / dxs[i];
            float common = c1 + c1s[i + 1] - m - m;
            c2s[i] = (m - c1 - common) * invDx;
            c3s[i] = common * invDx * invDx;
        }

        for (int i = 0; i < 256; i++) {
            float x = i / 255f;
            float y;
            if (x <= xs[0]) {
                y = ys[0];
            } else if (x >= xs[n - 1]) {
                y = ys[n - 1];
            } else {
                int seg = n - 2;
                for (int k = 0; k < n - 1; k++) {
                    if (x >= xs[k] && x <= xs[k + 1]) {
                        seg = k;
                        break;
                    }
                }
                float diff = x - xs[seg];
                y = ys[seg] + c1s[seg] * diff + c2s[seg] * diff * diff + c3s[seg] * diff * diff * diff;
            }
            lut[i] = Math.max(0, Math.min(255, Math.round(y * 255f)));
        }
        return lut;
    }

    private static float clamp01(float v) {
        return Math.max(0f, Math.min(1f, v));
    }
}
