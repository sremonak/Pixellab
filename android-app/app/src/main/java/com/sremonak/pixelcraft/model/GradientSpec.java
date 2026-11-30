package com.sremonak.pixelcraft.model;

import android.graphics.LinearGradient;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;

import org.json.JSONException;
import org.json.JSONObject;

public class GradientSpec {
    public static final int MODE_LINEAR = 0;
    public static final int MODE_RADIAL = 1;
    public static final int MODE_SWEEP = 2;

    public int mode = MODE_LINEAR;
    public int startColor = 0xFF38BDF8;
    public int endColor = 0xFF1D4ED8;
    public float angleDeg = 90f;

    public GradientSpec() {
    }

    public GradientSpec(int mode, int startColor, int endColor, float angleDeg) {
        this.mode = mode;
        this.startColor = startColor;
        this.endColor = endColor;
        this.angleDeg = angleDeg;
    }

    public GradientSpec copy() {
        return new GradientSpec(mode, startColor, endColor, angleDeg);
    }

    public Shader buildShader(RectF bounds) {
        float w = Math.max(1f, bounds.width());
        float h = Math.max(1f, bounds.height());
        float cx = bounds.centerX();
        float cy = bounds.centerY();

        if (mode == MODE_RADIAL) {
            float radius = Math.max(w, h) * 0.65f;
            return new RadialGradient(cx, cy, Math.max(1f, radius), startColor, endColor, Shader.TileMode.CLAMP);
        }
        if (mode == MODE_SWEEP) {
            return new SweepGradient(cx, cy, new int[]{startColor, endColor, startColor}, null);
        }

        double rad = Math.toRadians(angleDeg);
        float dx = (float) Math.cos(rad) * (w * 0.5f);
        float dy = (float) Math.sin(rad) * (h * 0.5f);
        return new LinearGradient(cx - dx, cy - dy, cx + dx, cy + dy, startColor, endColor, Shader.TileMode.CLAMP);
    }

    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        o.put("mode", mode);
        o.put("startColor", startColor);
        o.put("endColor", endColor);
        o.put("angleDeg", (double) angleDeg);
        return o;
    }

    public static GradientSpec fromJson(JSONObject o) {
        GradientSpec g = new GradientSpec();
        if (o == null) return g;
        g.mode = o.optInt("mode", MODE_LINEAR);
        g.startColor = o.optInt("startColor", 0xFF38BDF8);
        g.endColor = o.optInt("endColor", 0xFF1D4ED8);
        g.angleDeg = (float) o.optDouble("angleDeg", 90.0);
        return g;
    }

    public static GradientSpec[] getPresets() {
        return new GradientSpec[]{
                new GradientSpec(MODE_LINEAR, 0xFF38BDF8, 0xFF1E3A8A, 90f),
                new GradientSpec(MODE_LINEAR, 0xFFFDE047, 0xFFD97706, 90f),
                new GradientSpec(MODE_LINEAR, 0xFFF472B6, 0xFF7C3AED, 45f),
                new GradientSpec(MODE_LINEAR, 0xFF34D399, 0xFF065F46, 90f),
                new GradientSpec(MODE_LINEAR, 0xFFFB7185, 0xFF9F1239, 90f),
                new GradientSpec(MODE_LINEAR, 0xFFFFFFFF, 0xFF94A3B8, 90f),
                new GradientSpec(MODE_LINEAR, 0xFF22D3EE, 0xFFA855F7, 35f),
                new GradientSpec(MODE_LINEAR, 0xFFFBBF24, 0xFFEF4444, 45f),
                new GradientSpec(MODE_RADIAL, 0xFF1E293B, 0xFF020617, 0f),
                new GradientSpec(MODE_RADIAL, 0xFF0EA5E9, 0xFF0F172A, 0f),
                new GradientSpec(MODE_RADIAL, 0xFFF59E0B, 0xFF451A03, 0f),
                new GradientSpec(MODE_SWEEP, 0xFF06B6D4, 0xFFEC4899, 0f)
        };
    }
}
