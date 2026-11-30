package com.sremonak.pixelcraft.core.document;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

/**
 * Non-destructive Layer & Selective Adjustment Mask supporting:
 * - Brush strokes (reveal/conceal)
 * - Linear gradient falloff
 * - Radial spotlight falloff
 * - Luminance / Subject color-salience range mask
 * - Invert, Opacity, and Soft Feathering
 */
public class LayerMask {
    public static final int MODE_NONE = 0;
    public static final int MODE_BRUSH = 1;
    public static final int MODE_LINEAR_GRADIENT = 2;
    public static final int MODE_RADIAL_GRADIENT = 3;
    public static final int MODE_LUMINANCE_SUBJECT = 4;

    public static class MaskStroke {
        public boolean reveal = false; // false = conceal/erase, true = reveal/restore
        public float radius = 28f;     // normalized to 1000px basis
        public float feather = 8f;
        public List<float[]> points = new ArrayList<>(); // normalized [0..1]

        public MaskStroke copy() {
            MaskStroke m = new MaskStroke();
            m.reveal = reveal;
            m.radius = radius;
            m.feather = feather;
            for (float[] p : points) {
                m.points.add(new float[]{p[0], p[1]});
            }
            return m;
        }

        public JSONObject toJson() throws JSONException {
            JSONObject o = new JSONObject();
            o.put("reveal", reveal);
            o.put("radius", (double) radius);
            o.put("feather", (double) feather);
            JSONArray pts = new JSONArray();
            for (float[] p : points) {
                JSONArray pair = new JSONArray();
                pair.put((double) p[0]);
                pair.put((double) p[1]);
                pts.put(pair);
            }
            o.put("points", pts);
            return o;
        }

        public static MaskStroke fromJson(JSONObject o) {
            MaskStroke m = new MaskStroke();
            if (o == null) return m;
            m.reveal = o.optBoolean("reveal", false);
            m.radius = (float) o.optDouble("radius", 28.0);
            m.feather = (float) o.optDouble("feather", 8.0);
            JSONArray pts = o.optJSONArray("points");
            if (pts != null) {
                for (int i = 0; i < pts.length(); i++) {
                    JSONArray pair = pts.optJSONArray(i);
                    if (pair != null && pair.length() >= 2) {
                        m.points.add(new float[]{(float) pair.optDouble(0), (float) pair.optDouble(1)});
                    }
                }
            }
            return m;
        }
    }

    public int mode = MODE_NONE;
    public boolean inverted = false;
    public int opacity = 100;         // 0..100
    public int featherRadius = 12;    // 0..60

    // Gradient mask endpoints in normalized [0..1] coordinates
    public float startX = 0.5f, startY = 0.2f;
    public float endX = 0.5f, endY = 0.85f;

    // Luminance / Subject range [0..1]
    public float lumaMin = 0.25f;
    public float lumaMax = 0.95f;

    public List<MaskStroke> strokes = new ArrayList<>();

    public boolean isActive() {
        if (mode == MODE_NONE || opacity <= 0) return false;
        if (mode == MODE_BRUSH) return !strokes.isEmpty() || inverted;
        return true;
    }

    public LayerMask copy() {
        LayerMask c = new LayerMask();
        c.mode = mode;
        c.inverted = inverted;
        c.opacity = opacity;
        c.featherRadius = featherRadius;
        c.startX = startX;
        c.startY = startY;
        c.endX = endX;
        c.endY = endY;
        c.lumaMin = lumaMin;
        c.lumaMax = lumaMax;
        for (MaskStroke s : strokes) c.strokes.add(s.copy());
        return c;
    }

    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        o.put("mode", mode);
        o.put("inverted", inverted);
        o.put("opacity", opacity);
        o.put("featherRadius", featherRadius);
        o.put("startX", (double) startX);
        o.put("startY", (double) startY);
        o.put("endX", (double) endX);
        o.put("endY", (double) endY);
        o.put("lumaMin", (double) lumaMin);
        o.put("lumaMax", (double) lumaMax);
        JSONArray arr = new JSONArray();
        for (MaskStroke s : strokes) arr.put(s.toJson());
        o.put("strokes", arr);
        return o;
    }

    public static LayerMask fromJson(JSONObject o) {
        LayerMask m = new LayerMask();
        if (o == null) return m;
        m.mode = o.optInt("mode", MODE_NONE);
        m.inverted = o.optBoolean("inverted", false);
        m.opacity = o.optInt("opacity", 100);
        m.featherRadius = o.optInt("featherRadius", 12);
        m.startX = (float) o.optDouble("startX", 0.5);
        m.startY = (float) o.optDouble("startY", 0.2);
        m.endX = (float) o.optDouble("endX", 0.5);
        m.endY = (float) o.optDouble("endY", 0.85);
        m.lumaMin = (float) o.optDouble("lumaMin", 0.25);
        m.lumaMax = (float) o.optDouble("lumaMax", 0.95);
        JSONArray arr = o.optJSONArray("strokes");
        if (arr != null) {
            for (int i = 0; i < arr.length(); i++) {
                m.strokes.add(MaskStroke.fromJson(arr.optJSONObject(i)));
            }
        }
        return m;
    }
}
