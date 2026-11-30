package com.sremonak.pixelcraft.model;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

public class DrawingLayer extends LayerItem {

    public static class BrushStroke {
        public int color = 0xFF38BDF8;
        public float strokeWidth = 10f;
        public float neonBlur = 0f;
        public boolean dashed = false;
        public List<float[]> points = new ArrayList<>(); // local coords relative to center

        public BrushStroke copy() {
            BrushStroke b = new BrushStroke();
            b.color = color;
            b.strokeWidth = strokeWidth;
            b.neonBlur = neonBlur;
            b.dashed = dashed;
            for (float[] p : points) {
                b.points.add(new float[]{p[0], p[1]});
            }
            return b;
        }

        public JSONObject toJson() throws JSONException {
            JSONObject o = new JSONObject();
            o.put("color", color);
            o.put("strokeWidth", (double) strokeWidth);
            o.put("neonBlur", (double) neonBlur);
            o.put("dashed", dashed);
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

        public static BrushStroke fromJson(JSONObject o) {
            BrushStroke b = new BrushStroke();
            if (o == null) return b;
            b.color = o.optInt("color", 0xFF38BDF8);
            b.strokeWidth = (float) o.optDouble("strokeWidth", 10.0);
            b.neonBlur = (float) o.optDouble("neonBlur", 0.0);
            b.dashed = o.optBoolean("dashed", false);
            JSONArray pts = o.optJSONArray("points");
            if (pts != null) {
                for (int i = 0; i < pts.length(); i++) {
                    JSONArray pair = pts.optJSONArray(i);
                    if (pair != null && pair.length() >= 2) {
                        b.points.add(new float[]{(float) pair.optDouble(0), (float) pair.optDouble(1)});
                    }
                }
            }
            return b;
        }
    }

    public static class BezierNode {
        public float x, y;
        public float ctrlX, ctrlY;

        public BezierNode(float x, float y, float ctrlX, float ctrlY) {
            this.x = x;
            this.y = y;
            this.ctrlX = ctrlX;
            this.ctrlY = ctrlY;
        }

        public BezierNode copy() {
            return new BezierNode(x, y, ctrlX, ctrlY);
        }

        public JSONObject toJson() throws JSONException {
            JSONObject o = new JSONObject();
            o.put("x", (double) x);
            o.put("y", (double) y);
            o.put("cx", (double) ctrlX);
            o.put("cy", (double) ctrlY);
            return o;
        }

        public static BezierNode fromJson(JSONObject o) {
            if (o == null) return new BezierNode(0, 0, 0, 0);
            return new BezierNode(
                    (float) o.optDouble("x"),
                    (float) o.optDouble("y"),
                    (float) o.optDouble("cx"),
                    (float) o.optDouble("cy")
            );
        }
    }

    public boolean isBezierMode = false;
    public List<BrushStroke> strokes = new ArrayList<>();

    // Bezier properties
    public List<BezierNode> bezierNodes = new ArrayList<>();
    public boolean bezierClosed = true;
    public boolean bezierFillEnabled = true;
    public int bezierFillColor = 0xAA38BDF8;
    public int bezierStrokeColor = 0xFFFFFFFF;
    public float bezierStrokeWidth = 6f;

    public DrawingLayer() {
        this.name = "Drawing";
    }

    public static DrawingLayer createDefaultBezier(float cx, float cy) {
        DrawingLayer d = new DrawingLayer();
        d.name = "Bezier Shape";
        d.isBezierMode = true;
        d.centerX = cx;
        d.centerY = cy;
        d.bezierNodes.add(new BezierNode(-140f, 0f, -140f, -120f));
        d.bezierNodes.add(new BezierNode(0f, -130f, 120f, -130f));
        d.bezierNodes.add(new BezierNode(140f, 0f, 140f, 120f));
        d.bezierNodes.add(new BezierNode(0f, 130f, -120f, 130f));
        return d;
    }

    @Override
    public String getKind() {
        return KIND_DRAWING;
    }

    @Override
    public LayerItem duplicate() {
        DrawingLayer copy = new DrawingLayer();
        copyBaseTo(copy);
        copy.isBezierMode = isBezierMode;
        for (BrushStroke s : strokes) {
            copy.strokes.add(s.copy());
        }
        for (BezierNode n : bezierNodes) {
            copy.bezierNodes.add(n.copy());
        }
        copy.bezierClosed = bezierClosed;
        copy.bezierFillEnabled = bezierFillEnabled;
        copy.bezierFillColor = bezierFillColor;
        copy.bezierStrokeColor = bezierStrokeColor;
        copy.bezierStrokeWidth = bezierStrokeWidth;
        return copy;
    }

    @Override
    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        writeBaseJson(o);
        o.put("isBezierMode", isBezierMode);
        JSONArray sArr = new JSONArray();
        for (BrushStroke s : strokes) {
            sArr.put(s.toJson());
        }
        o.put("strokes", sArr);

        JSONArray bArr = new JSONArray();
        for (BezierNode n : bezierNodes) {
            bArr.put(n.toJson());
        }
        o.put("bezierNodes", bArr);
        o.put("bezierClosed", bezierClosed);
        o.put("bezierFillEnabled", bezierFillEnabled);
        o.put("bezierFillColor", bezierFillColor);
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
            for (int i = 0; i < sArr.length(); i++) {
                d.strokes.add(BrushStroke.fromJson(sArr.optJSONObject(i)));
            }
        }
        JSONArray bArr = o.optJSONArray("bezierNodes");
        if (bArr != null) {
            for (int i = 0; i < bArr.length(); i++) {
                d.bezierNodes.add(BezierNode.fromJson(bArr.optJSONObject(i)));
            }
        }
        d.bezierClosed = o.optBoolean("bezierClosed", true);
        d.bezierFillEnabled = o.optBoolean("bezierFillEnabled", true);
        d.bezierFillColor = o.optInt("bezierFillColor", 0xAA38BDF8);
        d.bezierStrokeColor = o.optInt("bezierStrokeColor", 0xFFFFFFFF);
        d.bezierStrokeWidth = (float) o.optDouble("bezierStrokeWidth", 6.0);
        return d;
    }
}
