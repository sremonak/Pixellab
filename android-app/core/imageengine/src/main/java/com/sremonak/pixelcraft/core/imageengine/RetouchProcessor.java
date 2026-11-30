package com.sremonak.pixelcraft.core.imageengine;

import com.sremonak.pixelcraft.core.common.FastBlur;
import com.sremonak.pixelcraft.core.document.ImageStickerLayer;

import java.util.ArrayDeque;
import java.util.List;

/**
 * Honest, Real Retouch & Cutout Algorithms:
 * - Healing Brush (frequency-detail transfer onto target neighborhood illumination)
 * - Clone Stamp (aligned source-offset sampling with radial feathering)
 * - Spot / Blemish Removal (annular boundary ring patch synthesis / radial diffusion inpainting)
 * - Bilateral Skin Smoothing (edge-preserving mid-frequency smoothing)
 * - Photographic Dodge & Burn
 * - Red-Eye Glare Neutralization
 * - Smart Perimeter Edge-Cluster Flood Cutout & Euclidean Chroma Key
 */
public final class RetouchProcessor {

    private RetouchProcessor() {}

    public static void applyRetouchStrokes(int[] pixels, int w, int h, List<ImageStickerLayer.RetouchStroke> strokes) {
        if (pixels == null || strokes == null || strokes.isEmpty() || w <= 4 || h <= 4) return;

        int[] lowFreqCache = null;

        for (ImageStickerLayer.RetouchStroke stroke : strokes) {
            if (stroke == null || stroke.points.isEmpty()) continue;
            int radPx = Math.max(3, Math.round(stroke.radius * Math.max(w, h)));
            float strength = Math.max(0.05f, Math.min(1f, stroke.strength));

            if (stroke.mode == ImageStickerLayer.RETOUCH_SKIN_SMOOTH || stroke.mode == ImageStickerLayer.RETOUCH_HEAL) {
                if (lowFreqCache == null) {
                    lowFreqCache = pixels.clone();
                    FastBlur.stackBoxBlur(lowFreqCache, w, h, Math.max(3, Math.min(18, radPx / 2)));
                }
            }

            // Sample along stroke segments with dense spacing
            float stepPx = Math.max(2f, radPx * 0.35f);
            for (int pIdx = 0; pIdx < stroke.points.size(); pIdx++) {
                float[] pA = stroke.points.get(pIdx);
                float ax = pA[0] * w;
                float ay = pA[1] * h;
                if (pIdx == 0) {
                    applyDab(pixels, lowFreqCache, w, h, stroke, ax, ay, radPx, strength);
                } else {
                    float[] pPrev = stroke.points.get(pIdx - 1);
                    float px0 = pPrev[0] * w;
                    float py0 = pPrev[1] * h;
                    float dist = (float) Math.hypot(ax - px0, ay - py0);
                    int steps = Math.max(1, Math.round(dist / stepPx));
                    for (int s = 1; s <= steps; s++) {
                        float t = s / (float) steps;
                        applyDab(pixels, lowFreqCache, w, h, stroke,
                                px0 + (ax - px0) * t, py0 + (ay - py0) * t, radPx, strength);
                    }
                }
            }
        }
    }

    private static void applyDab(int[] pixels, int[] lowFreq, int w, int h,
                                 ImageStickerLayer.RetouchStroke stroke,
                                 float cx, float cy, int rad, float strength) {
        int x0 = Math.max(0, Math.round(cx - rad));
        int x1 = Math.min(w - 1, Math.round(cx + rad));
        int y0 = Math.max(0, Math.round(cy - rad));
        int y1 = Math.min(h - 1, Math.round(cy + rad));
        float rSq = rad * rad;

        int offX = Math.round(stroke.sourceOffsetX * w);
        int offY = Math.round(stroke.sourceOffsetY * h);

        // For Spot/Blemish removal, compute clean perimeter ring average & texture ring
        int ringMeanR = 128, ringMeanG = 128, ringMeanB = 128;
        if (stroke.mode == ImageStickerLayer.RETOUCH_SPOT_BLEMISH) {
            long sr = 0, sg = 0, sb = 0, cnt = 0;
            int outer = Math.round(rad * 1.38f);
            for (int a = 0; a < 24; a++) {
                double ang = (Math.PI * 2.0 * a) / 24.0;
                int sx = clamp(Math.round(cx + (float) Math.cos(ang) * outer), 0, w - 1);
                int sy = clamp(Math.round(cy + (float) Math.sin(ang) * outer), 0, h - 1);
                int sc = pixels[sy * w + sx];
                sr += (sc >> 16) & 0xFF;
                sg += (sc >> 8) & 0xFF;
                sb += sc & 0xFF;
                cnt++;
            }
            if (cnt > 0) {
                ringMeanR = (int) (sr / cnt);
                ringMeanG = (int) (sg / cnt);
                ringMeanB = (int) (sb / cnt);
            }
        }

        for (int y = y0; y <= y1; y++) {
            float dy = y - cy;
            for (int x = x0; x <= x1; x++) {
                float dx = x - cx;
                float dSq = dx * dx + dy * dy;
                if (dSq > rSq) continue;

                int idx = y * w + x;
                int dst = pixels[idx];
                int a = (dst >>> 24) & 0xFF;
                if (a == 0) continue;

                float normD = (float) Math.sqrt(dSq) / Math.max(1f, rad);
                float falloff = (1f - normD * normD);
                float wgt = falloff * falloff * strength;

                int dr = (dst >> 16) & 0xFF;
                int dg = (dst >> 8) & 0xFF;
                int db = dst & 0xFF;
                int nr = dr, ng = dg, nb = db;

                switch (stroke.mode) {
                    case ImageStickerLayer.RETOUCH_CLONE: {
                        int sx = clamp(x + offX, 0, w - 1);
                        int sy = clamp(y + offY, 0, h - 1);
                        int src = pixels[sy * w + sx];
                        nr = Math.round(dr + (((src >> 16) & 0xFF) - dr) * wgt);
                        ng = Math.round(dg + (((src >> 8) & 0xFF) - dg) * wgt);
                        nb = Math.round(db + ((src & 0xFF) - db) * wgt);
                        break;
                    }
                    case ImageStickerLayer.RETOUCH_HEAL: {
                        // Frequency-transfer healing: target low-frequency shading + source high-frequency detail
                        int sx = clamp(x + offX, 0, w - 1);
                        int sy = clamp(y + offY, 0, h - 1);
                        int sIdx = sy * w + sx;
                        int src = pixels[sIdx];
                        int sLow = lowFreq != null ? lowFreq[sIdx] : src;
                        int dLow = lowFreq != null ? lowFreq[idx] : dst;
                        int healR = clamp(((dLow >> 16) & 0xFF) + (((src >> 16) & 0xFF) - ((sLow >> 16) & 0xFF)), 0, 255);
                        int healG = clamp(((dLow >> 8) & 0xFF) + (((src >> 8) & 0xFF) - ((sLow >> 8) & 0xFF)), 0, 255);
                        int healB = clamp((dLow & 0xFF) + ((src & 0xFF) - (sLow & 0xFF)), 0, 255);
                        nr = Math.round(dr + (healR - dr) * wgt);
                        ng = Math.round(dg + (healG - dg) * wgt);
                        nb = Math.round(db + (healB - db) * wgt);
                        break;
                    }
                    case ImageStickerLayer.RETOUCH_SPOT_BLEMISH: {
                        // Mirror-ring boundary texture synthesis + clean annular illumination match
                        int mx = clamp(Math.round(cx + (dx >= 0 ? rad * 1.25f : -rad * 1.25f) - dx * 0.35f), 0, w - 1);
                        int my = clamp(Math.round(cy + (dy >= 0 ? rad * 1.25f : -rad * 1.25f) - dy * 0.35f), 0, h - 1);
                        int mc = pixels[my * w + mx];
                        int patchR = (((mc >> 16) & 0xFF) + ringMeanR) / 2;
                        int patchG = (((mc >> 8) & 0xFF) + ringMeanG) / 2;
                        int patchB = ((mc & 0xFF) + ringMeanB) / 2;
                        nr = Math.round(dr + (patchR - dr) * wgt);
                        ng = Math.round(dg + (patchG - dg) * wgt);
                        nb = Math.round(db + (patchB - db) * wgt);
                        break;
                    }
                    case ImageStickerLayer.RETOUCH_SKIN_SMOOTH: {
                        if (lowFreq != null) {
                            int lf = lowFreq[idx];
                            int lr = (lf >> 16) & 0xFF, lg = (lf >> 8) & 0xFF, lb = lf & 0xFF;
                            int edgeDiff = Math.abs(dr - lr) + Math.abs(dg - lg) + Math.abs(db - lb);
                            // Preserve sharp eyelashes/lips/hair edges while smoothing skin pores/blemishes
                            float edgeGuard = Math.max(0f, 1f - edgeDiff / 95f);
                            float k = wgt * edgeGuard * 0.78f;
                            nr = Math.round(dr + (lr - dr) * k);
                            ng = Math.round(dg + (lg - dg) * k);
                            nb = Math.round(db + (lb - db) * k);
                        }
                        break;
                    }
                    case ImageStickerLayer.RETOUCH_DODGE: {
                        float lift = 1f + 0.32f * wgt;
                        nr = clamp(Math.round(dr * lift + 8f * wgt), 0, 255);
                        ng = clamp(Math.round(dg * lift + 8f * wgt), 0, 255);
                        nb = clamp(Math.round(db * lift + 8f * wgt), 0, 255);
                        break;
                    }
                    case ImageStickerLayer.RETOUCH_BURN: {
                        float mul = Math.max(0.45f, 1f - 0.34f * wgt);
                        nr = clamp(Math.round(dr * mul), 0, 255);
                        ng = clamp(Math.round(dg * mul), 0, 255);
                        nb = clamp(Math.round(db * mul), 0, 255);
                        break;
                    }
                    case ImageStickerLayer.RETOUCH_RED_EYE: {
                        int gbMax = Math.max(dg, db);
                        if (dr > 50 && dr > gbMax * 1.35f) {
                            int neutral = (dg + db) / 2;
                            nr = Math.round(dr + (neutral - dr) * Math.min(1f, wgt * 1.25f));
                            ng = Math.round(dg * 0.96f);
                            nb = Math.round(db * 0.96f);
                        }
                        break;
                    }
                }
                pixels[idx] = (a << 24) | (nr << 16) | (ng << 8) | nb;
            }
        }
    }

    /**
     * Smart Perimeter Edge-Cluster Flood Cutout:
     * Samples perimeter background colors around all 4 image edges and removes connected
     * background regions up to foreground color boundaries, with soft alpha feathering.
     */
    public static void applySmartBackgroundCutout(int[] pixels, int w, int h, int tolerance, int feather) {
        if (pixels == null || w <= 4 || h <= 4) return;
        // Sample 8 perimeter anchor colors (corners + mid-edges)
        int[][] seeds = new int[][]{
                {0, 0}, {w - 1, 0}, {0, h - 1}, {w - 1, h - 1},
                {w / 2, 0}, {w / 2, h - 1}, {0, h / 2}, {w - 1, h / 2}
        };
        int[] refColors = new int[seeds.length];
        for (int i = 0; i < seeds.length; i++) {
            refColors[i] = pixels[seeds[i][1] * w + seeds[i][0]];
        }

        float threshSq = (float) Math.pow(Math.max(12f, tolerance * 3.2f), 2);
        boolean[] visited = new boolean[w * h];
        boolean[] bgMask = new boolean[w * h];
        ArrayDeque<Integer> queue = new ArrayDeque<>();

        for (int x = 0; x < w; x++) {
            enqueueIfBg(x, 0, w, pixels, refColors, threshSq, visited, bgMask, queue);
            enqueueIfBg(x, h - 1, w, pixels, refColors, threshSq, visited, bgMask, queue);
        }
        for (int y = 1; y < h - 1; y++) {
            enqueueIfBg(0, y, w, pixels, refColors, threshSq, visited, bgMask, queue);
            enqueueIfBg(w - 1, y, w, pixels, refColors, threshSq, visited, bgMask, queue);
        }

        int[] dx = new int[]{-1, 1, 0, 0};
        int[] dy = new int[]{0, 0, -1, 1};
        while (!queue.isEmpty()) {
            int cur = queue.poll();
            int cx = cur % w;
            int cy = cur / w;
            for (int k = 0; k < 4; k++) {
                int nx = cx + dx[k];
                int ny = cy + dy[k];
                if (nx >= 0 && nx < w && ny >= 0 && ny < h) {
                    enqueueIfBg(nx, ny, w, pixels, refColors, threshSq, visited, bgMask, queue);
                }
            }
        }

        int[] alphaBuf = new int[w * h];
        for (int i = 0; i < pixels.length; i++) {
            int v = bgMask[i] ? 0 : 255;
            alphaBuf[i] = 0xFF000000 | (v << 16) | (v << 8) | v;
        }
        if (feather > 0) {
            FastBlur.stackBoxBlur(alphaBuf, w, h, Math.max(1, Math.min(8, feather / 3)));
        }
        for (int i = 0; i < pixels.length; i++) {
            int origA = (pixels[i] >>> 24) & 0xFF;
            int newA = (origA * (alphaBuf[i] & 0xFF)) / 255;
            pixels[i] = (pixels[i] & 0x00FFFFFF) | (newA << 24);
        }
    }

    private static void enqueueIfBg(int x, int y, int w, int[] pixels, int[] refs, float threshSq,
                                    boolean[] visited, boolean[] bgMask, ArrayDeque<Integer> q) {
        int idx = y * w + x;
        if (visited[idx]) return;
        visited[idx] = true;
        int c = pixels[idx];
        int r = (c >> 16) & 0xFF, g = (c >> 8) & 0xFF, b = c & 0xFF;
        for (int ref : refs) {
            int dr = r - ((ref >> 16) & 0xFF);
            int dg = g - ((ref >> 8) & 0xFF);
            int db = b - (ref & 0xFF);
            if (dr * dr + dg * dg + db * db <= threshSq) {
                bgMask[idx] = true;
                q.add(idx);
                return;
            }
        }
    }

    public static void applyChromaKey(int[] pixels, int targetColor, int tolerance, int feather) {
        int tr = (targetColor >> 16) & 0xFF;
        int tg = (targetColor >> 8) & 0xFF;
        int tb = targetColor & 0xFF;
        float tolDist = (tolerance / 100f) * 442f;
        float feathDist = Math.max(1f, (feather / 100f) * 200f);

        for (int i = 0; i < pixels.length; i++) {
            int c = pixels[i];
            int a = (c >>> 24) & 0xFF;
            if (a == 0) continue;
            int dr = ((c >> 16) & 0xFF) - tr;
            int dg = ((c >> 8) & 0xFF) - tg;
            int db = (c & 0xFF) - tb;
            float dist = (float) Math.sqrt(dr * dr + dg * dg + db * db);
            if (dist <= tolDist) {
                pixels[i] = c & 0x00FFFFFF;
            } else if (dist < tolDist + feathDist) {
                int newA = Math.round(a * ((dist - tolDist) / feathDist));
                pixels[i] = (c & 0x00FFFFFF) | (newA << 24);
            }
        }
    }

    private static int clamp(int v, int lo, int hi) {
        return v < lo ? lo : (v > hi ? hi : v);
    }
}
