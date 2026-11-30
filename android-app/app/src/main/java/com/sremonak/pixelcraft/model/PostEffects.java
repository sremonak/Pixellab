package com.sremonak.pixelcraft.model;

import android.graphics.ColorMatrix;
import android.graphics.ColorMatrixColorFilter;

import org.json.JSONException;
import org.json.JSONObject;

public class PostEffects {
    public int brightness = 0;    // -100..100
    public int contrast = 0;      // -100..100
    public int saturation = 0;    // -100..100
    public int hue = 0;           // -180..180

    public boolean vignetteEnabled = false;
    public int vignetteColor = 0xFF000000;
    public int vignetteIntensity = 55; // 0..100

    public boolean stripesEnabled = false;
    public int stripesAlpha = 35;      // 0..100
    public int stripesSpacing = 8;     // 2..30

    public boolean noiseEnabled = false;
    public int noiseAlpha = 25;        // 0..100

    public boolean hasColorAdjustments() {
        return brightness != 0 || contrast != 0 || saturation != 0 || hue != 0;
    }

    public static ColorMatrixColorFilter buildColorFilter(int brightness, int contrast, int saturation, int hue) {
        ColorMatrix cm = new ColorMatrix();

        if (hue != 0) {
            float rad = (Math.max(-180f, Math.min(180f, hue)) / 180f) * (float) Math.PI;
            float cos = (float) Math.cos(rad);
            float sin = (float) Math.sin(rad);
            float lumR = 0.213f;
            float lumG = 0.715f;
            float lumB = 0.072f;
            ColorMatrix hueMat = new ColorMatrix(new float[]{
                    lumR + cos * (1 - lumR) + sin * (-lumR), lumG + cos * (-lumG) + sin * (-lumG), lumB + cos * (-lumB) + sin * (1 - lumB), 0, 0,
                    lumR + cos * (-lumR) + sin * 0.143f, lumG + cos * (1 - lumG) + sin * 0.140f, lumB + cos * (-lumB) + sin * (-0.283f), 0, 0,
                    lumR + cos * (-lumR) + sin * (-(1 - lumR)), lumG + cos * (-lumG) + sin * lumG, lumB + cos * (1 - lumB) + sin * lumB, 0, 0,
                    0, 0, 0, 1, 0
            });
            cm.postConcat(hueMat);
        }

        if (saturation != 0) {
            float satVal = 1f + (saturation / 100f) * (saturation > 0 ? 2.0f : 1.0f);
            ColorMatrix satMat = new ColorMatrix();
            satMat.setSaturation(Math.max(0f, satVal));
            cm.postConcat(satMat);
        }

        if (contrast != 0) {
            float scale = contrast >= 0 ? (1f + (contrast / 100f) * 2.0f) : (1f + (contrast / 100f) * 0.8f);
            float translate = (-0.5f * scale + 0.5f) * 255f;
            ColorMatrix conMat = new ColorMatrix(new float[]{
                    scale, 0, 0, 0, translate,
                    0, scale, 0, 0, translate,
                    0, 0, scale, 0, translate,
                    0, 0, 0, 1, 0
            });
            cm.postConcat(conMat);
        }

        if (brightness != 0) {
            float b = brightness * 1.8f;
            ColorMatrix brMat = new ColorMatrix(new float[]{
                    1, 0, 0, 0, b,
                    0, 1, 0, 0, b,
                    0, 0, 1, 0, b,
                    0, 0, 0, 1, 0
            });
            cm.postConcat(brMat);
        }

        return new ColorMatrixColorFilter(cm);
    }

    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        o.put("brightness", brightness);
        o.put("contrast", contrast);
        o.put("saturation", saturation);
        o.put("hue", hue);
        o.put("vignetteEnabled", vignetteEnabled);
        o.put("vignetteColor", vignetteColor);
        o.put("vignetteIntensity", vignetteIntensity);
        o.put("stripesEnabled", stripesEnabled);
        o.put("stripesAlpha", stripesAlpha);
        o.put("stripesSpacing", stripesSpacing);
        o.put("noiseEnabled", noiseEnabled);
        o.put("noiseAlpha", noiseAlpha);
        return o;
    }

    public static PostEffects fromJson(JSONObject o) {
        PostEffects p = new PostEffects();
        if (o == null) return p;
        p.brightness = o.optInt("brightness", 0);
        p.contrast = o.optInt("contrast", 0);
        p.saturation = o.optInt("saturation", 0);
        p.hue = o.optInt("hue", 0);
        p.vignetteEnabled = o.optBoolean("vignetteEnabled", false);
        p.vignetteColor = o.optInt("vignetteColor", 0xFF000000);
        p.vignetteIntensity = o.optInt("vignetteIntensity", 55);
        p.stripesEnabled = o.optBoolean("stripesEnabled", false);
        p.stripesAlpha = o.optInt("stripesAlpha", 35);
        p.stripesSpacing = o.optInt("stripesSpacing", 8);
        p.noiseEnabled = o.optBoolean("noiseEnabled", false);
        p.noiseAlpha = o.optInt("noiseAlpha", 25);
        return p;
    }
}
