package com.sremonak.pixelcraft.core.document;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

/**
 * Advanced Drawing & Vector Bezier Layer supporting:
 * - Pressure-sensitive stylus strokes (Pencil, Ink Pen, Airbrush, Texture Grain, Smudge, Clone, Eraser)
 * - Hardness, Spacing, Opacity, and Mandala/Mirror Symmetry Modes
 * - Full Cubic Bezier nodes (inCtrl, anchor, outCtrl) with backward compatibility for v1 quadratic nodes
 */
public class DrawingLayer extends LayerItem {

    public static final int BRUSH_INK_PEN = 0;
    public static final int BRUSH_PENCIL = 1;
    public static final int BRUSH_AIRBRUSH = 2;
    public static final int BRUSH_TEXTURE_GRAIN = 3;
    public static final int BRUSH_SMUDGE = 4;
    public static final int BRUSH_CLONE = 5;
    public static final int BRUSH_ERASER = 6;

    public static final String[] BRUSH_NAMES = new String[]{
            "Studio Ink Pen",
            "Graphite Pencil",
            "Soft Airbrush",
            "Chalk Texture",
            "Smudge Blender",
            "Clone Brush",
            "Eraser Brush"
    };

    public static final int SYM_NONE = 0;
    public static final int SYM_MIRROR_V = 1;
    public static final int SYM_MIRROR_H = 2;
    public static final int SYM_QUAD_4 = 3;
    public static final int SYM_RADIAL_6 = 4;
    public static final int SYM_RADIAL_12 = 5;

    public static final String[] SYMMETRY_NAMES = new String[]{
            "Off",
            "Vertical Mirror",
            "Horizontal Mirror",
            "4-Way Quad",
            "6-Ray Mandala",
            "12-Ray Mandala"
    };

    public static class BrushStroke {
        public int brushType = BRUSH_INK_PEN;
        public int color = 0xFFD4AF37;
        public float strokeWidth = 12f;
        public int opacity = 255;       // 1..255
        public int hardness = 85;       // 0..100
        public int spacing = 18;        // 5..100 (% of diameter)
        public float neonBlur = 0f;
        public boolean dashed = false;
        public int symmetryMode = SYM_NONE;
        public List<float[]> points = new ArrayList<>(); // [x, y, pressure]

        public BrushStroke copy() {
            BrushStroke b = new BrushStroke();
            b.brushType = brushType;
            b.color = color;
            b.strokeWidth = strokeWidth;
            b.opacity = opacity;
            b.hardness = hardness;
            b.spacing = spacing;
            b.neonBlur = neonBlur;
            b.dashed = dashed;
            b.symmetryMode = symmetryMode;
            for (float[] p : points) {
                float pr = p.length >= 3 ? p[2] : 1f;
                b.points.add(new float[]{p[0], p[1], pr});
            }
            return b;
        }

        public JSONObject toJson() throws JSONException {
            JSONObject o = new JSONObject();
            o.put("brushType", brushType);
            o.put("color", color);
            o.put("strokeWidth", (double) strokeWidth);
            o.put("opacity", opacity);
            o.put("hardness", hardness);
            o.put("spacing", spacing);
            o.put("neonBlur", (double) neonBlur);
            o.put("dashed", dashed);
            o.put("symmetryMode", symmetryMode);
            JSONArray pts = new JSONArray();
            for (float[] p : points) {
                JSONArray t = new JSONArray();
                t.put((double) p[0]);
                t.put((double) p[1]);
                t.put((double) (p.length >= 3 ? p[2] : 1f));
                pts.put(t);
            }
            o.put("points", pts);
            return o;
        }

        public static BrushStroke fromJson(JSONObject o) {
            BrushStroke b = new BrushStroke();
            if (o == null) return b;
            b.brushType = o.optInt("brushType", BRUSH_INK_PEN);
            b.color = o.optInt("color", 0xFFD4AF37);
            b.strokeWidth = (float) o.optDouble("strokeWidth", 12.0);
            b.opacity = o.optInt("opacity", 255);
            b.hardness = o.optInt("hardness", 85);
            b.spacing = o.optInt("spacing", 18);
            b.neonBlur = (float) o.optDouble("neonBlur", 0.0);
            b.dashed = o.optBoolean("dashed", false);
            b.symmetryMode = o.optInt("symmetryMode", SYM_NONE);
            JSONArray pts = o.optJSONArray("points");
            if (pts != null) {
                for (int i = 0; i < pts.length(); i++) {
                    JSONArray t = pts.optJSONArray(i);
                    if (t != null && t.length() >= 2) {
                        float pr = t.length() >= 3 ? (float) t.optDouble(2, 1.0) : 1f;
                        b.points.add(new float[]{(float) t.optDouble(0), (float) t.optDouble(1), pr});
                    }
                }
            }
            return b;
        }
    }

    public static class BezierNode {
        public float x, y;
        public float inX, inY;
        public float outX, outY;

        public BezierNode(float x, float y, float inX, float inY, float outX, float outY) {
            this.x = x;
            this.y = y;
            this.inX = inX;
            this.inY = inY;
            this.outX = outX;
            this.outY = outY;
        }

        public BezierNode copy() {
            return new BezierNode(x, y, inX, inY, outX, outY);
        }

        public JSONObject toJson() throws JSONException {
            JSONObject o = new JSONObject();
            o.put("x", (double) x);
            o.put("y", (double) y);
            o.put("inX", (double) inX);
            o.put("inY", (double) inY);
            o.put("outX", (double) outX);
            o.put("outY", (double) outY);
            // Keep cx/cy alias for backward-compatibility
            o.put("cx", (double) outX);
            o.put("cy", (double) outY);
            return o;
        }

        public static BezierNode fromJson(JSONObject o) {
            if (o == null) return new BezierNode(0, 0, 0, 0, 0, 0);
            float x = (float) o.optDouble("x", 0.0);
            float y = (float) o.optDouble("y", 0.0);
            float outX = (float) o.optDouble("outX", o.optDouble("cx", x));
            float outY = (float) o.optDouble("outY", o.optDouble("cy", y));
            float inX = (float) o.optDouble("inX", x - (outX - x));
            float inY = (float) o.optDouble("inY", y - (outY - y));
            return new BezierNode(x, y, inX, inY, outX, outY);
        }
    }

    public boolean isBezierMode = false;
    public List<BrushStroke> strokes = new ArrayList<>();

    public List<BezierNode> bezierNodes = new ArrayList<>();
    public boolean bezierClosed = true;
    public boolean bezierFillEnabled = true;
    public int bezierFillType = 0; // 0=solid, 1=gradient
    public int bezierFillColor = 0xCCD4AF37;
    public GradientSpec bezierFillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFE8C864, 0xFF9E7E1E, 45f);
    public int bezierStrokeColor = 0xFFF4F1EA;
    public float bezierStrokeWidth = 5f;

    public DrawingLayer() {
        this.name = "Illustration";
    }

    public static DrawingLayer createDefaultBezier(float cx, float cy) {
        DrawingLayer d = new DrawingLayer();
        d.name = "Vector Bezier";
        d.isBezierMode = true;
        d.centerX = cx;
        d.centerY = cy;
        d.bezierNodes.add(new BezierNode(-140f, 0f, -140f, 80f, -140f, -80f));
        d.bezierNodes.add(new BezierNode(0f, -140f, -80f, -140f, 80f, -140f));
        d.bezierNodes.add(new BezierNode(140f, 0f, 140f, -80f, 140f, 80f));
        d.bezierNodes.add(new BezierNode(0f, 140f, 80f, 140f, -80f, 140f));
        return d;
    }

    @Override
    public String getKind() {
        return KIND_DRAWING;
    }

    @Override
    public LayerItem duplicate() {
        try {
            DrawingLayer c = fromJsonObject(toJson());
            copyBaseTo(c);
            return c;
        } catch (JSONException e) {
            return new DrawingLayer();
        }
    }

    @Override
    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        writeBaseJson(o);
        o.put("isBezierMode", isBezierMode);
        JSONArray sArr = new JSONArray();
        for (BrushStroke s : strokes) sArr.put(s.toJson());
        o.put("strokes", sArr);

        JSONArray bArr = new JSONArray();
        for (BezierNode n : bezierNodes) bArr.put(n.toJson());
        o.put("bezierNodes", bArr);
        o.put("bezierClosed", bezierClosed);
        o.put("bezierFillEnabled", bezierFillEnabled);
        o.put("bezierFillType", bezierFillType);
        o.put("bezierFillColor", bezierFillColor);
        o.put("bezierFillGradient", bezierFillGradient.toJson());
        o.put("bezierStrokeColor", bezierStrokeColor);
        o.put("bezierStrokeWidth", (double) bezierStrokeWidth);
        return o;
    }

    public static DrawingLayer fromJsonObject(JSONObject o) {
        DrawingLayer d = new DrawingLayer();
        d.readBaseJson(o);
        d.isBezierMode = o.optBoolean("isBezierMode", false);
        JSONArray sArr = o.optJSONArray("strokes");
        if (sArr != null) {
            for (int i = 0; i < sArr.length(); i++) d.strokes.add(BrushStroke.fromJson(sArr.optJSONObject(i)));
        }
        JSONArray bArr = o.optJSONArray("bezierNodes");
        if (bArr != null) {
            for (int i = 0; i < bArr.length(); i++) d.bezierNodes.add(BezierNode.fromJson(bArr.optJSONObject(i)));
        }
        d.bezierClosed = o.optBoolean("bezierClosed", true);
        d.bezierFillEnabled = o.optBoolean("bezierFillEnabled", true);
        d.bezierFillType = o.optInt("bezierFillType", 0);
        d.bezierFillColor = o.optInt("bezierFillColor", 0xCCD4AF37);
        d.bezierFillGradient = GradientSpec.fromJson(o.optJSONObject("bezierFillGradient"));
        d.bezierStrokeColor = o.optInt("bezierStrokeColor", 0xFFF4F1EA);
        d.bezierStrokeWidth = (float) o.optDouble("bezierStrokeWidth", 5.0);
        d.markDirty();
        return d;
    }
}
