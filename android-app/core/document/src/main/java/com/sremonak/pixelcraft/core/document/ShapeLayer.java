package com.sremonak.pixelcraft.core.document;

import org.json.JSONException;
import org.json.JSONObject;

public class ShapeLayer extends LayerItem {
    public static final int SHAPE_RECT = 0;
    public static final int SHAPE_CIRCLE = 1;
    public static final int SHAPE_TRIANGLE = 2;
    public static final int SHAPE_STAR_5 = 3;
    public static final int SHAPE_STAR_8 = 4;
    public static final int SHAPE_HEXAGON = 5;
    public static final int SHAPE_HEART = 6;
    public static final int SHAPE_ARROW = 7;
    public static final int SHAPE_BUBBLE = 8;
    public static final int SHAPE_BADGE = 9;
    public static final int SHAPE_DIAMOND = 10;
    public static final int SHAPE_CROSS = 11;
    public static final int SHAPE_RING = 12;
    public static final int SHAPE_RIBBON = 13;

    public static final int BOOL_NONE = 0;
    public static final int BOOL_UNION = 1;
    public static final int BOOL_DIFFERENCE = 2;
    public static final int BOOL_INTERSECT = 3;
    public static final int BOOL_XOR = 4;

    public static final String[] BOOLEAN_OP_NAMES = new String[]{
            "None (Single Shape)",
            "Union (Combine)",
            "Subtract (Cutout)",
            "Intersect (Overlap)",
            "Exclude (XOR)"
    };

    public static final String[] SHAPE_LABELS = new String[]{
            "Rectangle",
            "Circle / Oval",
            "Triangle",
            "5-Point Star",
            "8-Point Burst",
            "Hexagon",
            "Heart",
            "Right Arrow",
            "Speech Bubble",
            "Seal Badge",
            "Diamond",
            "Plus Cross",
            "Hollow Ring",
            "Banner Ribbon"
    };

    public int shapeType = SHAPE_RECT;
    public float width = 320f;
    public float height = 320f;
    public float cornerRadius = 24f;

    // Vector Boolean Compound Shape (v2)
    public int booleanOp = BOOL_NONE;
    public int secondaryShapeType = SHAPE_CIRCLE;
    public float secondaryOffsetX = 75f;
    public float secondaryOffsetY = 0f;
    public float secondaryScale = 0.72f;

    public int fillType = 0; // 0=solid, 1=gradient
    public int fillColor = 0xFFD4AF37;
    public int fillAlpha = 255;
    public GradientSpec fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFE8C864, 0xFF9E7E1E, 45f);

    public float strokeWidth = 0f;
    public int strokeFillType = 0;
    public int strokeColor = 0xFFF4F1EA;
    public GradientSpec strokeGradient = new GradientSpec();
    public float strokeBlur = 0f;

    public ShapeLayer() {
        this.name = "Shape";
    }

    public ShapeLayer(int shapeType) {
        this.shapeType = shapeType;
        this.name = (shapeType >= 0 && shapeType < SHAPE_LABELS.length) ? SHAPE_LABELS[shapeType] : "Shape";
    }

    @Override
    public String getKind() {
        return KIND_SHAPE;
    }

    @Override
    public LayerItem duplicate() {
        try {
            ShapeLayer c = fromJsonObject(toJson());
            copyBaseTo(c);
            return c;
        } catch (JSONException e) {
            return new ShapeLayer(shapeType);
        }
    }

    @Override
    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        writeBaseJson(o);
        o.put("shapeType", shapeType);
        o.put("width", (double) width);
        o.put("height", (double) height);
        o.put("cornerRadius", (double) cornerRadius);
        o.put("booleanOp", booleanOp);
        o.put("secondaryShapeType", secondaryShapeType);
        o.put("secondaryOffsetX", (double) secondaryOffsetX);
        o.put("secondaryOffsetY", (double) secondaryOffsetY);
        o.put("secondaryScale", (double) secondaryScale);
        o.put("fillType", fillType);
        o.put("fillColor", fillColor);
        o.put("fillAlpha", fillAlpha);
        o.put("fillGradient", fillGradient.toJson());
        o.put("strokeWidth", (double) strokeWidth);
        o.put("strokeFillType", strokeFillType);
        o.put("strokeColor", strokeColor);
        o.put("strokeGradient", strokeGradient.toJson());
        o.put("strokeBlur", (double) strokeBlur);
        return o;
    }

    public static ShapeLayer fromJsonObject(JSONObject o) {
        ShapeLayer s = new ShapeLayer();
        s.readBaseJson(o);
        s.shapeType = o.optInt("shapeType", SHAPE_RECT);
        s.width = (float) o.optDouble("width", 320.0);
        s.height = (float) o.optDouble("height", 320.0);
        s.cornerRadius = (float) o.optDouble("cornerRadius", 24.0);
        s.booleanOp = o.optInt("booleanOp", BOOL_NONE);
        s.secondaryShapeType = o.optInt("secondaryShapeType", SHAPE_CIRCLE);
        s.secondaryOffsetX = (float) o.optDouble("secondaryOffsetX", 75.0);
        s.secondaryOffsetY = (float) o.optDouble("secondaryOffsetY", 0.0);
        s.secondaryScale = (float) o.optDouble("secondaryScale", 0.72);
        s.fillType = o.optInt("fillType", 0);
        s.fillColor = o.optInt("fillColor", 0xFFD4AF37);
        s.fillAlpha = o.optInt("fillAlpha", 255);
        s.fillGradient = GradientSpec.fromJson(o.optJSONObject("fillGradient"));
        s.strokeWidth = (float) o.optDouble("strokeWidth", 0.0);
        s.strokeFillType = o.optInt("strokeFillType", 0);
        s.strokeColor = o.optInt("strokeColor", 0xFFF4F1EA);
        s.strokeGradient = GradientSpec.fromJson(o.optJSONObject("strokeGradient"));
        s.strokeBlur = (float) o.optDouble("strokeBlur", 0.0);
        s.markDirty();
        return s;
    }
}
