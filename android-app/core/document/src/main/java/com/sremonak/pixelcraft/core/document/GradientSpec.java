package com.sremonak.pixelcraft.core.document;

import android.graphics.LinearGradient;
import android.graphics.RadialGradient;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.SweepGradient;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

public class GradientSpec {
    public static final int MODE_LINEAR = 0;
    public static final int MODE_RADIAL = 1;
    public static final int MODE_SWEEP = 2;

    public int mode = MODE_LINEAR;
    public int[] colors = new int[]{0xFFE8C864, 0xFF9E7E1E};
    public float angleDeg = 90f;

    public GradientSpec() {}

    public GradientSpec(int mode, int startColor, int endColor, float angleDeg) {
        this.mode = mode;
        this.colors = new int[]{startColor, endColor};
        this.angleDeg = angleDeg;
    }

    public GradientSpec(int mode, int[] colors, float angleDeg) {
        this.mode = mode;
        this.colors = (colors != null && colors.length >= 2) ? colors.clone() : new int[]{0xFFE8C864, 0xFF9E7E1E};
        this.angleDeg = angleDeg;
    }

    public int getStartColor() {
        return colors.length > 0 ? colors[0] : 0xFFFFFFFF;
    }

    public int getEndColor() {
        return colors.length > 1 ? colors[colors.length - 1] : getStartColor();
    }

    public GradientSpec copy() {
        return new GradientSpec(mode, colors.clone(), angleDeg);
    }

    public Shader buildShader(RectF bounds) {
        float w = Math.max(1f, bounds.width());
        float h = Math.max(1f, bounds.height());
        float cx = bounds.centerX();
        float cy = bounds.centerY();
        int[] safeColors = (colors != null && colors.length >= 2) ? colors : new int[]{0xFFFFFFFF, 0xFF888888};

        if (mode == MODE_RADIAL) {
            float radius = Math.max(1f, Math.max(w, h) * 0.65f);
            return new RadialGradient(cx, cy, radius, safeColors, null, Shader.TileMode.CLAMP);
        }
        if (mode == MODE_SWEEP) {
            int[] loop = new int[safeColors.length + 1];
            System.arraycopy(safeColors, 0, loop, 0, safeColors.length);
            loop[safeColors.length] = safeColors[0];
            return new SweepGradient(cx, cy, loop, null);
        }

        double rad = Math.toRadians(angleDeg);
        float dx = (float) Math.cos(rad) * (w * 0.5f);
        float dy = (float) Math.sin(rad) * (h * 0.5f);
        return new LinearGradient(cx - dx, cy - dy, cx + dx, cy + dy, safeColors, null, Shader.TileMode.CLAMP);
    }

    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        o.put("mode", mode);
        o.put("startColor", getStartColor());
        o.put("endColor", getEndColor());
        JSONArray arr = new JSONArray();
        for (int c : colors) arr.put(c);
        o.put("colors", arr);
        o.put("angleDeg", (double) angleDeg);
        return o;
    }

    public static GradientSpec fromJson(JSONObject o) {
        GradientSpec g = new GradientSpec();
        if (o == null) return g;
        g.mode = o.optInt("mode", MODE_LINEAR);
        g.angleDeg = (float) o.optDouble("angleDeg", 90.0);
        JSONArray arr = o.optJSONArray("colors");
        if (arr != null && arr.length() >= 2) {
            g.colors = new int[arr.length()];
            for (int i = 0; i < arr.length(); i++) {
                g.colors[i] = arr.optInt(i, 0xFFFFFFFF);
            }
        } else {
            int s = o.optInt("startColor", 0xFFE8C864);
            int e = o.optInt("endColor", 0xFF9E7E1E);
            g.colors = new int[]{s, e};
        }
        return g;
    }
}
