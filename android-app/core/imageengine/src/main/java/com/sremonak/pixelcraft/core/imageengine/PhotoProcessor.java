package com.sremonak.pixelcraft.core.imageengine;

import android.graphics.Color;

import com.sremonak.pixelcraft.core.common.CubeLut;
import com.sremonak.pixelcraft.core.common.FastBlur;
import com.sremonak.pixelcraft.core.common.SplineCurve;
import com.sremonak.pixelcraft.core.document.LayerMask;
import com.sremonak.pixelcraft.core.document.PhotoAdjustments;

import java.io.File;
import java.io.FileInputStream;
import java.util.HashMap;
import java.util.Map;

/**
 * High-precision non-destructive Photo & Color Grading Engine:
 * - Exposure, Brightness, Contrast, Highlights, Shadows, Whites, Blacks, Fade
 * - Temperature, Tint, Vibrance, Saturation, Hue
 * - Clarity (local midtone unsharp), Dehaze, Sharpness, Noise Reduction
 * - Master & RGB Spline Curves (256-entry O(1) LUTs)
 * - 8-Band HSL Color Mixer
 * - 3-Way Color Grading Wheels + Split Balance
 * - .cube 3D LUT trilinear interpolation + 7 Studio Cinema LUT presets
 * - Selective Mask blending
 */
public final class PhotoProcessor {

    private static final Map<String, CubeLut> CUSTOM_LUT_CACHE = new HashMap<>();

    private PhotoProcessor() {}

    public static void processPixelsInPlace(int[] pixels, int w, int h, PhotoAdjustments adj, LayerMask selectiveMask) {
        if (pixels == null || adj == null || w <= 0 || h <= 0) return;
        if (!adj.hasPixelAdjustments()) return;

        int total = w * h;
        int[] originalBackup = null;
        int[] maskAlpha = null;
        if (selectiveMask != null && selectiveMask.isActive()) {
            originalBackup = pixels.clone();
            maskAlpha = SelectiveMaskEvaluator.evaluateMaskAlpha(selectiveMask, originalBackup, w, h);
        }

        // Optional spatial pre-pass: Noise Reduction
        if (adj.noiseReduction > 0 && w > 4 && h > 4) {
            applyEdgePreservingNoiseReduction(pixels, w, h, adj.noiseReduction);
        }

        // Precompute Curve LUTs
        boolean hasCurves = !SplineCurve.isIdentity(adj.masterCurve)
                || !SplineCurve.isIdentity(adj.redCurve)
                || !SplineCurve.isIdentity(adj.greenCurve)
                || !SplineCurve.isIdentity(adj.blueCurve);
        int[] mLut = hasCurves ? SplineCurve.buildLut256(adj.masterCurve) : null;
        int[] rLut = hasCurves ? SplineCurve.buildLut256(adj.redCurve) : null;
        int[] gLut = hasCurves ? SplineCurve.buildLut256(adj.greenCurve) : null;
        int[] bLut = hasCurves ? SplineCurve.buildLut256(adj.blueCurve) : null;

        // Check active HSL mixer
        boolean hasHsl = false;
        for (int i = 0; i < 8; i++) {
            if (adj.hslHue[i] != 0 || adj.hslSat[i] != 0 || adj.hslLum[i] != 0) {
                hasHsl = true;
                break;
            }
        }

        // Check active 3-way color grading wheels
        boolean hasWheels = adj.shadowsWheelSat > 0.005f || adj.midtonesWheelSat > 0.005f || adj.highlightsWheelSat > 0.005f
                || adj.shadowsWheelLum != 0 || adj.midtonesWheelLum != 0 || adj.highlightsWheelLum != 0;
        float[] shRgb = wheelTintVector(adj.shadowsWheelHue, adj.shadowsWheelSat);
        float[] midRgb = wheelTintVector(adj.midtonesWheelHue, adj.midtonesWheelSat);
        float[] hiRgb = wheelTintVector(adj.highlightsWheelHue, adj.highlightsWheelSat);
        float balanceShift = adj.splitBalance / 200f; // -0.5..+0.5

        // Resolve 3D LUT if enabled
        CubeLut activeLut = resolveLut(adj);
        float lutMix = (activeLut != null) ? Math.max(0f, Math.min(1f, adj.lutIntensity / 100f)) : 0f;
        float[] lutOut = new float[3];

        // Scalar coefficients
        float evMul = (adj.exposure != 0) ? (float) Math.pow(2.0, adj.exposure / 100.0) : 1f;
        float brightOffset = (adj.brightness / 100f) * 0.45f;
        float contrastFactor = (adj.contrast >= 0)
                ? (1f + (adj.contrast / 100f) * 1.35f)
                : (1f + (adj.contrast / 100f) * 0.75f);
        float fadeLift = (adj.fade / 100f) * 0.18f;

        float tempShift = (adj.temperature / 100f) * 0.16f;
        float tintShift = (adj.tint / 100f) * 0.14f;

        float hiGain = (adj.highlights / 100f) * 0.38f;
        float shGain = (adj.shadows / 100f) * 0.42f;
        float whGain = (adj.whites / 100f) * 0.30f;
        float blGain = (adj.blacks / 100f) * 0.30f;

        float dehazeAmt = adj.dehaze / 100f;
        float satMul = 1f + (adj.saturation / 100f);
        float vibAmt = adj.vibrance / 100f;
        float hueGlobal = adj.hue;

        float[] hsvTmp = new float[3];

        for (int i = 0; i < total; i++) {
            int argb = pixels[i];
            int a = (argb >>> 24) & 0xFF;
            if (a == 0) continue;

            float r = ((argb >> 16) & 0xFF) / 255f;
            float g = ((argb >> 8) & 0xFF) / 255f;
            float b = (argb & 0xFF) / 255f;

            // 1. Exposure & White Balance
            if (evMul != 1f) {
                r *= evMul;
                g *= evMul;
                b *= evMul;
            }
            if (tempShift != 0f || tintShift != 0f) {
                r += tempShift + tintShift * 0.35f;
                g -= tintShift * 0.70f;
                b -= tempShift - tintShift * 0.35f;
            }

            // 2. Dehaze (atmospheric veil & dark channel contrast)
            if (dehazeAmt != 0f) {
                float minCh = Math.min(r, Math.min(g, b));
                if (dehazeAmt > 0f) {
                    float t = Math.max(0.18f, 1f - 0.75f * dehazeAmt * minCh);
                    r = (r - 0.85f * (1f - t)) / t;
                    g = (g - 0.85f * (1f - t)) / t;
                    b = (b - 0.85f * (1f - t)) / t;
                } else {
                    float fog = -dehazeAmt * 0.45f;
                    r = r + (0.88f - r) * fog;
                    g = g + (0.90f - g) * fog;
                    b = b + (0.94f - b) * fog;
                }
            }

            // 3. Brightness, Contrast & Tone Regions (Shadows / Highlights / Whites / Blacks / Fade)
            r += brightOffset;
            g += brightOffset;
            b += brightOffset;

            if (contrastFactor != 1f) {
                r = (r - 0.5f) * contrastFactor + 0.5f;
                g = (g - 0.5f) * contrastFactor + 0.5f;
                b = (b - 0.5f) * contrastFactor + 0.5f;
            }

            r = clamp01(r);
            g = clamp01(g);
            b = clamp01(b);

            if (hiGain != 0f || shGain != 0f || whGain != 0f || blGain != 0f) {
                float y = 0.2126f * r + 0.7152f * g + 0.0722f * b;
                float invY = 1f - y;
                float delta = shGain * (invY * invY)
                        + hiGain * (y * y)
                        + whGain * (y * y * y * y)
                        + blGain * (invY * invY * invY * invY);
                r = clamp01(r + delta);
                g = clamp01(g + delta);
                b = clamp01(b + delta);
            }

            if (fadeLift > 0f) {
                r = fadeLift + r * (1f - fadeLift);
                g = fadeLift + g * (1f - fadeLift);
                b = fadeLift + b * (1f - fadeLift);
            }

            // 4. Vibrance, Saturation & Global Hue
            if (vibAmt != 0f || satMul != 1f || hueGlobal != 0f) {
                if (hueGlobal != 0f) {
                    Color.RGBToHSV(Math.round(r * 255f), Math.round(g * 255f), Math.round(b * 255f), hsvTmp);
                    hsvTmp[0] = ((hsvTmp[0] + hueGlobal) % 360f + 360f) % 360f;
                    int hc = Color.HSVToColor(hsvTmp);
                    r = ((hc >> 16) & 0xFF) / 255f;
                    g = ((hc >> 8) & 0xFF) / 255f;
                    b = (hc & 0xFF) / 255f;
                }
                float luma = 0.2126f * r + 0.7152f * g + 0.0722f * b;
                float maxC = Math.max(r, Math.max(g, b));
                float minC = Math.min(r, Math.min(g, b));
                float curSat = maxC - minC;
                float effSat = satMul;
                if (vibAmt != 0f) {
                    effSat *= (1f + vibAmt * (1f - curSat));
                }
                r = clamp01(luma + (r - luma) * effSat);
                g = clamp01(luma + (g - luma) * effSat);
                b = clamp01(luma + (b - luma) * effSat);
            }

            // 5. 8-Band HSL Color Mixer
            if (hasHsl) {
                Color.RGBToHSV(Math.round(r * 255f), Math.round(g * 255f), Math.round(b * 255f), hsvTmp);
                float hDeg = hsvTmp[0];
                float sVal = hsvTmp[1];
                float vVal = hsvTmp[2];
                if (sVal > 0.03f) {
                    float dH = 0f, dS = 0f, dL = 0f;
                    for (int band = 0; band < 8; band++) {
                        float dist = angularDistanceDeg(hDeg, PhotoAdjustments.HSL_BAND_CENTERS_DEG[band]);
                        if (dist < 48f) {
                            float wBand = 0.5f * (1f + (float) Math.cos(Math.PI * dist / 48.0));
                            dH += (adj.hslHue[band] * 0.35f) * wBand;
                            dS += (adj.hslSat[band] / 100f) * wBand;
                            dL += (adj.hslLum[band] / 100f) * 0.45f * wBand;
                        }
                    }
                    hsvTmp[0] = ((hDeg + dH) % 360f + 360f) % 360f;
                    hsvTmp[1] = clamp01(sVal * (1f + dS));
                    hsvTmp[2] = clamp01(vVal + dL * sVal);
                    int cHsl = Color.HSVToColor(hsvTmp);
                    r = ((cHsl >> 16) & 0xFF) / 255f;
                    g = ((cHsl >> 8) & 0xFF) / 255f;
                    b = (cHsl & 0xFF) / 255f;
                }
            }

            // 6. 3-Way Color Grading Wheels & Split Balance
            if (hasWheels) {
                float y = clamp01(0.2126f * r + 0.7152f * g + 0.0722f * b + balanceShift * 0.4f);
                float wSh = (1f - y) * (1f - y);
                float wHi = y * y;
                float wMid = Math.max(0f, 1f - wSh - wHi);

                float shLum = (adj.shadowsWheelLum / 100f) * 0.22f;
                float midLum = (adj.midtonesWheelLum / 100f) * 0.22f;
                float hiLum = (adj.highlightsWheelLum / 100f) * 0.22f;

                r = clamp01(r + wSh * (shRgb[0] + shLum) + wMid * (midRgb[0] + midLum) + wHi * (hiRgb[0] + hiLum));
                g = clamp01(g + wSh * (shRgb[1] + shLum) + wMid * (midRgb[1] + midLum) + wHi * (hiRgb[1] + hiLum));
                b = clamp01(b + wSh * (shRgb[2] + shLum) + wMid * (midRgb[2] + midLum) + wHi * (hiRgb[2] + hiLum));
            }

            // 7. Spline Tone Curves (RGB + Master)
            if (hasCurves) {
                int ri = Math.round(clamp01(r) * 255f);
                int gi = Math.round(clamp01(g) * 255f);
                int bi = Math.round(clamp01(b) * 255f);
                r = mLut[rLut[ri]] / 255f;
                g = mLut[gLut[gi]] / 255f;
                b = mLut[bLut[bi]] / 255f;
            }

            // 8. 3D .cube LUT Trilinear Interpolation
            if (activeLut != null && lutMix > 0f) {
                activeLut.sampleTrilinear(r, g, b, lutOut);
                r = r + (lutOut[0] - r) * lutMix;
                g = g + (lutOut[1] - g) * lutMix;
                b = b + (lutOut[2] - b) * lutMix;
            }

            int outR = Math.round(clamp01(r) * 255f);
            int outG = Math.round(clamp01(g) * 255f);
            int outB = Math.round(clamp01(b) * 255f);
            pixels[i] = (a << 24) | (outR << 16) | (outG << 8) | outB;
        }

        // Spatial Post-Passes: Clarity (midtone local contrast) & Sharpness (unsharp mask)
        if (adj.clarity != 0 && w > 8 && h > 8) {
            applyClarityLocalContrast(pixels, w, h, adj.clarity);
        }
        if (adj.sharpness > 0 && w > 4 && h > 4) {
            applyUnsharpMask(pixels, w, h, adj.sharpness);
        }

        // Selective Mask Blending
        if (originalBackup != null && maskAlpha != null) {
            for (int i = 0; i < total; i++) {
                int mw = maskAlpha[i];
                if (mw >= 255) continue;
                if (mw <= 0) {
                    pixels[i] = originalBackup[i];
                    continue;
                }
                int orig = originalBackup[i];
                int cur = pixels[i];
                int inv = 255 - mw;
                int a = (orig >>> 24) & 0xFF;
                int r = (((orig >> 16) & 0xFF) * inv + ((cur >> 16) & 0xFF) * mw) / 255;
                int g = (((orig >> 8) & 0xFF) * inv + ((cur >> 8) & 0xFF) * mw) / 255;
                int b = ((orig & 0xFF) * inv + (cur & 0xFF) * mw) / 255;
                pixels[i] = (a << 24) | (r << 16) | (g << 8) | b;
            }
        }
    }

    private static void applyClarityLocalContrast(int[] pixels, int w, int h, int clarity) {
        int[] lowFreq = pixels.clone();
        int rad = Math.max(3, Math.min(28, Math.max(w, h) / 48));
        FastBlur.stackBoxBlur(lowFreq, w, h, rad);
        float amt = (clarity / 100f) * 0.85f;
        for (int i = 0; i < pixels.length; i++) {
            int c = pixels[i];
            int a = (c >>> 24) & 0xFF;
            if (a == 0) continue;
            int r = (c >> 16) & 0xFF;
            int g = (c >> 8) & 0xFF;
            int b = c & 0xFF;
            float y = (0.2126f * r + 0.7152f * g + 0.0722f * b) / 255f;
            float midWeight = 4f * y * (1f - y); // Peaks at midtones 0.5, zero at pure 0/1
            float k = amt * midWeight;

            int lc = lowFreq[i];
            int nr = clamp255(Math.round(r + (r - ((lc >> 16) & 0xFF)) * k));
            int ng = clamp255(Math.round(g + (g - ((lc >> 8) & 0xFF)) * k));
            int nb = clamp255(Math.round(b + (b - (lc & 0xFF)) * k));
            pixels[i] = (a << 24) | (nr << 16) | (ng << 8) | nb;
        }
    }

    private static void applyUnsharpMask(int[] pixels, int w, int h, int sharpness) {
        int[] blurred = pixels.clone();
        FastBlur.stackBoxBlur(blurred, w, h, 2);
        float amt = (sharpness / 100f) * 1.45f;
        for (int i = 0; i < pixels.length; i++) {
            int c = pixels[i];
            int a = (c >>> 24) & 0xFF;
            if (a == 0) continue;
            int r = (c >> 16) & 0xFF;
            int g = (c >> 8) & 0xFF;
            int b = c & 0xFF;
            int bc = blurred[i];
            int nr = clamp255(Math.round(r + (r - ((bc >> 16) & 0xFF)) * amt));
            int ng = clamp255(Math.round(g + (g - ((bc >> 8) & 0xFF)) * amt));
            int nb = clamp255(Math.round(b + (b - (bc & 0xFF)) * amt));
            pixels[i] = (a << 24) | (nr << 16) | (ng << 8) | nb;
        }
    }

    private static void applyEdgePreservingNoiseReduction(int[] pixels, int w, int h, int nrAmount) {
        int[] smooth = pixels.clone();
        int rad = Math.max(1, Math.min(5, 1 + nrAmount / 30));
        FastBlur.stackBoxBlur(smooth, w, h, rad);
        float thresh = 14f + (nrAmount * 0.45f);
        float maxBlend = Math.min(0.85f, nrAmount / 100f);
        for (int i = 0; i < pixels.length; i++) {
            int c = pixels[i];
            int a = (c >>> 24) & 0xFF;
            if (a == 0) continue;
            int r = (c >> 16) & 0xFF, g = (c >> 8) & 0xFF, b = c & 0xFF;
            int sc = smooth[i];
            int sr = (sc >> 16) & 0xFF, sg = (sc >> 8) & 0xFF, sb = sc & 0xFF;
            int diff = Math.abs(r - sr) + Math.abs(g - sg) + Math.abs(b - sb);
            if (diff < thresh * 3f) {
                float edgeFactor = 1f - (diff / (thresh * 3f));
                float k = maxBlend * edgeFactor;
                int nr = Math.round(r + (sr - r) * k);
                int ng = Math.round(g + (sg - g) * k);
                int nb = Math.round(b + (sb - b) * k);
                pixels[i] = (a << 24) | (nr << 16) | (ng << 8) | nb;
            }
        }
    }

    private static CubeLut resolveLut(PhotoAdjustments adj) {
        if (adj.customCubeLutPath != null && !adj.customCubeLutPath.isEmpty()) {
            CubeLut cached = CUSTOM_LUT_CACHE.get(adj.customCubeLutPath);
            if (cached != null) return cached;
            File f = new File(adj.customCubeLutPath);
            if (f.exists() && f.isFile()) {
                try (FileInputStream fis = new FileInputStream(f)) {
                    CubeLut parsed = CubeLut.parseCubeStream(f.getName(), fis);
                    CUSTOM_LUT_CACHE.put(adj.customCubeLutPath, parsed);
                    return parsed;
                } catch (Exception ignored) {}
            }
        }
        if (adj.builtInLutIndex > 0) {
            return CubeLut.createBuiltInPreset(adj.builtInLutIndex);
        }
        return null;
    }

    private static float[] wheelTintVector(float hueDeg, float sat01) {
        if (sat01 <= 0.002f) return new float[]{0f, 0f, 0f};
        int c = Color.HSVToColor(new float[]{hueDeg, 1f, 1f});
        float r = (((c >> 16) & 0xFF) / 255f - 0.5f) * sat01 * 0.42f;
        float g = (((c >> 8) & 0xFF) / 255f - 0.5f) * sat01 * 0.42f;
        float b = ((c & 0xFF) / 255f - 0.5f) * sat01 * 0.42f;
        return new float[]{r, g, b};
    }

    private static float angularDistanceDeg(float a, float b) {
        float d = Math.abs(a - b) % 360f;
        return d > 180f ? 360f - d : d;
    }

    private static float clamp01(float v) {
        return v < 0f ? 0f : (v > 1f ? 1f : v);
    }

    private static int clamp255(int v) {
        return v < 0 ? 0 : (v > 255 ? 255 : v);
    }
}
