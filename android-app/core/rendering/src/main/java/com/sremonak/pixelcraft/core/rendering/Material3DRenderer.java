package com.sremonak.pixelcraft.core.rendering;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.LightingColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.Shader;

import com.sremonak.pixelcraft.core.common.FastBlur;
import com.sremonak.pixelcraft.core.document.LayerItem;
import com.sremonak.pixelcraft.core.document.Material3DSpec;

/**
 * Coherent 3D Extrusion, Surface Bevel/Emboss Normal-Map Lighting, and Material Shader Studio.
 */
public final class Material3DRenderer {

    private Material3DRenderer() {}

    /**
     * Applies normal-map directional bevel/emboss surface lighting cleanly onto a layer bitmap.
     */
    public static void applySurfaceEmbossInPlace(Bitmap bm, LayerItem layer) {
        if (bm == null || !layer.embossEnabled) return;
        int w = bm.getWidth();
        int h = bm.getHeight();
        if (w < 4 || h < 4) return;

        int[] px = new int[w * h];
        bm.getPixels(px, 0, w, 0, 0, w, h);

        // Build smooth height map from alpha channel blurred by bevel radius
        int[] heightBuf = new int[w * h];
        for (int i = 0; i < px.length; i++) {
            int a = (px[i] >>> 24) & 0xFF;
            heightBuf[i] = 0xFF000000 | (a << 16) | (a << 8) | a;
        }
        int bevelRad = Math.max(1, Math.min(18, Math.round((layer.embossBevel / 100f) * 14f)));
        FastBlur.stackBoxBlur(heightBuf, w, h, bevelRad);

        double az = Math.toRadians(layer.embossLightAngle);
        float lx = (float) Math.cos(az);
        float ly = -(float) Math.sin(az);
        float lz = 0.55f;
        float invLen = 1f / (float) Math.sqrt(lx * lx + ly * ly + lz * lz);
        lx *= invLen;
        ly *= invLen;
        lz *= invLen;

        float intensity = (layer.embossIntensity / 100f) * 1.45f;
        float ambient = (layer.embossAmbient / 100f);

        for (int y = 1; y < h - 1; y++) {
            int row = y * w;
            for (int x = 1; x < w - 1; x++) {
                int idx = row + x;
                int c = px[idx];
                int a = (c >>> 24) & 0xFF;
                if (a < 8) continue;

                float hL = (heightBuf[idx - 1] & 0xFF) / 255f;
                float hR = (heightBuf[idx + 1] & 0xFF) / 255f;
                float hU = (heightBuf[idx - w] & 0xFF) / 255f;
                float hD = (heightBuf[idx + w] & 0xFF) / 255f;

                float nx = (hL - hR) * 3.2f;
                float ny = (hU - hD) * 3.2f;
                float nz = 1f;
                float nInv = 1f / (float) Math.sqrt(nx * nx + ny * ny + nz * nz);
                nx *= nInv;
                ny *= nInv;
                nz *= nInv;

                float ndotl = Math.max(0f, nx * lx + ny * ly + nz * lz);
                float spec = (float) Math.pow(ndotl, 12.0) * intensity * 0.65f;
                float shade = ambient + (ndotl - 0.5f) * intensity;

                int r = clamp255(Math.round(((c >> 16) & 0xFF) * shade + spec * 255f));
                int g = clamp255(Math.round(((c >> 8) & 0xFF) * shade + spec * 255f));
                int b = clamp255(Math.round((c & 0xFF) * shade + spec * 255f));
                px[idx] = (a << 24) | (r << 16) | (g << 8) | b;
            }
        }
        bm.setPixels(px, 0, w, 0, 0, w, h);
    }

    /**
     * Renders coherent 3D Extrusion (Perspective or Oblique) with Material3DSpec shading + Floor Shadow.
     */
    public static Bitmap apply3DExtrusionAndMaterial(Bitmap faceBm, LayerItem layer, float scaleFactor) {
        if (faceBm == null || (!layer.extrudeEnabled && !layer.shadow3dEnabled)) {
            return faceBm;
        }

        int fw = faceBm.getWidth();
        int fh = faceBm.getHeight();
        int depthSteps = layer.extrudeEnabled ? Math.max(2, Math.min(96, Math.round(layer.extrudeDepth * scaleFactor))) : 0;

        double obRad = Math.toRadians(layer.extrudeObliqueAngle);
        float maxShiftX = (layer.extrudeMode == LayerItem.EXTRUDE_OBLIQUE)
                ? (float) Math.cos(obRad) * depthSteps
                : (layer.rotationY / 45f) * depthSteps * 0.9f;
        float maxShiftY = (layer.extrudeMode == LayerItem.EXTRUDE_OBLIQUE)
                ? -(float) Math.sin(obRad) * depthSteps
                : -(layer.rotationX / 45f) * depthSteps * 0.9f + depthSteps * 0.35f;

        int padX = Math.max(24, Math.round(Math.abs(maxShiftX) + 28f * scaleFactor));
        int padY = Math.max(24, Math.round(Math.abs(maxShiftY) + (layer.shadow3dEnabled ? 42f * scaleFactor : 24f * scaleFactor)));

        int outW = fw + padX * 2;
        int outH = fh + padY * 2;
        Bitmap out = Bitmap.createBitmap(outW, outH, Bitmap.Config.ARGB_8888);
        Canvas c = new Canvas(out);

        // 1. Optional Grounded 3D Floor Horizon Shadow
        if (layer.shadow3dEnabled && layer.shadow3dAlpha > 0) {
            Paint floorPaint = new Paint(Paint.ANTI_ALIAS_FLAG);
            int sa = Math.min(220, layer.shadow3dAlpha * 2);
            floorPaint.setColorFilter(new PorterDuffColorFilter((sa << 24), PorterDuff.Mode.SRC_IN));
            c.save();
            c.translate(padX + maxShiftX * 0.6f, padY + fh * 0.88f);
            c.scale(1.04f, 0.22f, fw * 0.5f, 0f);
            c.drawBitmap(faceBm, 0, 0, floorPaint);
            c.restore();
        }

        // 2. Coherent Material-Shaded Depth Slices (back -> front)
        if (layer.extrudeEnabled && depthSteps > 0) {
            Paint slicePaint = new Paint(Paint.ANTI_ALIAS_FLAG | Paint.FILTER_BITMAP_FLAG);
            Material3DSpec mat = layer.material3D;
            double lightRad = Math.toRadians(mat != null ? mat.lightAzimuth : 135);
            float lightBias = 0.5f + 0.5f * (float) Math.cos(lightRad - obRad);

            for (int s = depthSteps; s >= 1; s--) {
                float t = s / (float) depthSteps; // 1.0 = backmost, 0.0 = front face
                float sx, sy, sc = 1f;
                if (layer.extrudeMode == LayerItem.EXTRUDE_PERSPECTIVE) {
                    sc = 1f - t * 0.14f;
                    sx = padX + maxShiftX * t + (fw * (1f - sc) * 0.5f);
                    sy = padY + maxShiftY * t + (fh * (1f - sc) * 0.5f);
                } else {
                    sx = padX + maxShiftX * t;
                    sy = padY + maxShiftY * t;
                }

                slicePaint.setColorFilter(buildDepthSliceFilter(layer, t, lightBias));
                c.save();
                c.translate(sx, sy);
                if (sc != 1f) c.scale(sc, sc);
                c.drawBitmap(faceBm, 0, 0, slicePaint);
                c.restore();
            }
        }

        // 3. Draw Crisp Front Face + Optional Material Environment Reflection Sheen
        c.drawBitmap(faceBm, padX, padY, null);

        if (layer.extrudeEnabled && layer.material3D != null && layer.material3D.envReflection > 15) {
            int envAlpha = Math.round((layer.material3D.envReflection / 100f) * 95f);
            Bitmap sheen = Bitmap.createBitmap(fw, fh, Bitmap.Config.ARGB_8888);
            Canvas sc = new Canvas(sheen);
            sc.drawBitmap(faceBm, 0, 0, null);
            Paint grad = new Paint(Paint.ANTI_ALIAS_FLAG);
            int highlightCol = (layer.material3D.materialType == Material3DSpec.MAT_WARM_GOLD)
                    ? ((envAlpha << 24) | 0xFFFDE68A)
                    : ((envAlpha << 24) | 0xFFFFFFFF);
            grad.setShader(new LinearGradient(0, 0, fw * 0.5f, fh,
                    new int[]{highlightCol, 0x00FFFFFF, (envAlpha / 2 << 24) | 0xFF94A3B8},
                    new float[]{0f, 0.48f, 1f}, Shader.TileMode.CLAMP));
            grad.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_ATOP));
            sc.drawRect(0, 0, fw, fh, grad);
            c.drawBitmap(sheen, padX, padY, null);
            sheen.recycle();
        }

        return out;
    }

    private static ColorFilter buildDepthSliceFilter(LayerItem layer, float depthT, float lightBias) {
        Material3DSpec mat = layer.material3D;
        int matType = (mat != null) ? mat.materialType : Material3DSpec.MAT_PLASTIC;

        float darkenRatio = Math.max(0.18f, 1f - (layer.extrudeDarken / 100f) * (0.45f + 0.55f * depthT));
        darkenRatio *= (0.75f + 0.35f * lightBias);

        if (!layer.extrudeAutoColor) {
            int ec = layer.extrudeColor;
            int r = clamp255(Math.round(((ec >> 16) & 0xFF) * darkenRatio));
            int g = clamp255(Math.round(((ec >> 8) & 0xFF) * darkenRatio));
            int b = clamp255(Math.round((ec & 0xFF) * darkenRatio));
            return new PorterDuffColorFilter(0xFF000000 | (r << 16) | (g << 8) | b, PorterDuff.Mode.SRC_IN);
        }

        switch (matType) {
            case Material3DSpec.MAT_WARM_GOLD: {
                int band = (int) (Math.sin(depthT * Math.PI * 3.0) * 28.0);
                int r = clamp255(Math.round(182 * darkenRatio + band));
                int g = clamp255(Math.round(140 * darkenRatio + band));
                int b = clamp255(Math.round(32 * darkenRatio));
                return new PorterDuffColorFilter(0xFF000000 | (r << 16) | (g << 8) | b, PorterDuff.Mode.SRC_IN);
            }
            case Material3DSpec.MAT_CHROME: {
                float horizon = (float) Math.sin(depthT * Math.PI * 4.0);
                int v = clamp255(Math.round((horizon > 0 ? 215 : 75) * darkenRatio));
                return new PorterDuffColorFilter(Color.rgb(clamp255(v - 10), v, clamp255(v + 16)), PorterDuff.Mode.SRC_IN);
            }
            case Material3DSpec.MAT_METALLIC: {
                int m = clamp255(Math.round(165 * darkenRatio));
                return new LightingColorFilter(Color.rgb(m, m, clamp255(m + 12)), 0x0010141C);
            }
            case Material3DSpec.MAT_LIQUID_GLASS: {
                return new PorterDuffColorFilter(0x55CBD5E1, PorterDuff.Mode.SRC_ATOP);
            }
            case Material3DSpec.MAT_CYBER_NEON: {
                int r = clamp255(Math.round(236 * darkenRatio));
                int g = clamp255(Math.round(72 * darkenRatio));
                int b = clamp255(Math.round(153 * darkenRatio));
                return new PorterDuffColorFilter(0xCC000000 | (r << 16) | (g << 8) | b, PorterDuff.Mode.SRC_IN);
            }
            default: {
                int mul = clamp255(Math.round(255f * darkenRatio));
                return new LightingColorFilter(Color.rgb(mul, mul, mul), 0);
            }
        }
    }

    private static int clamp255(int v) {
        return v < 0 ? 0 : (v > 255 ? 255 : v);
    }
}
