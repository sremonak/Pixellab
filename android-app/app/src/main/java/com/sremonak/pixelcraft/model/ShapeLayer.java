package com.sremonak.pixelcraft.model;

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

    public int fillType = 0; // 0=solid, 1=gradient
    public int fillColor = 0xFF38BDF8;
    public int fillAlpha = 255; // 0..255
    public GradientSpec fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFF38BDF8, 0xFF2563EB, 45f);

    public float strokeWidth = 0f;
    public int strokeFillType = 0;
    public int strokeColor = 0xFFFFFFFF;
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
        ShapeLayer copy = new ShapeLayer();
        copyBaseTo(copy);
        copy.shapeType = shapeType;
        copy.width = width;
        copy.height = height;
        copy.cornerRadius = cornerRadius;
        copy.fillType = fillType;
        copy.fillColor = fillColor;
        copy.fillAlpha = fillAlpha;
        copy.fillGradient = fillGradient.copy();
        copy.strokeWidth = strokeWidth;
        copy.strokeFillType = strokeFillType;
        copy.strokeColor = strokeColor;
        copy.strokeGradient = strokeGradient.copy();
        copy.strokeBlur = strokeBlur;
        return copy;
    }

    @Override
    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        writeBaseJson(o);
        o.put("shapeType", shapeType);
        o.put("width", (double) width);
        o.put("height", (double) height);
        o.put("cornerRadius", (double) cornerRadius);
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
        s.fillType = o.optInt("fillType", 0);
        s.fillColor = o.optInt("fillColor", 0xFF38BDF8);
        s.fillAlpha = o.optInt("fillAlpha", 255);
        s.fillGradient = GradientSpec.fromJson(o.optJSONObject("fillGradient"));
        s.strokeWidth = (float) o.optDouble("strokeWidth", 0.0);
        s.strokeFillType = o.optInt("strokeFillType", 0);
        s.strokeColor = o.optInt("strokeColor", 0xFFFFFFFF);
        s.strokeGradient = GradientSpec.fromJson(o.optJSONObject("strokeGradient"));
        s.strokeBlur = (float) o.optDouble("strokeBlur", 0.0);
        return s;
    }
}
