package com.sremonak.pixelcraft.model;

import org.json.JSONException;
import org.json.JSONObject;

public class CanvasBackground {
    public static final int TYPE_SOLID = 0;
    public static final int TYPE_GRADIENT = 1;
    public static final int TYPE_TRANSPARENT = 2;
    public static final int TYPE_PROCEDURAL = 3;
    public static final int TYPE_IMAGE = 4;

    public static final String[] PROCEDURAL_NAMES = new String[]{
            "Dark Studio Glow",
            "Cyber Neon Grid",
            "Golden Bokeh",
            "Sunburst Rays",
            "Carbon Weave",
            "Tech Blueprint",
            "Warm Paper Grain",
            "Aurora Mesh",
            "Halftone Pop",
            "Royal Crimson"
    };

    public int type = TYPE_GRADIENT;
    public int solidColor = 0xFF1E293B;
    public GradientSpec gradient = new GradientSpec(GradientSpec.MODE_RADIAL, 0xFF1E3A5F, 0xFF0B1320, 0f);
    public int proceduralIndex = 0;
    public String imagePath = "";
    public boolean imageFlipH = false;
    public boolean imageFlipV = false;
    public int rotationDeg = 0;

    public CanvasBackground copy() {
        CanvasBackground b = new CanvasBackground();
        b.type = type;
        b.solidColor = solidColor;
        b.gradient = gradient.copy();
        b.proceduralIndex = proceduralIndex;
        b.imagePath = imagePath;
        b.imageFlipH = imageFlipH;
        b.imageFlipV = imageFlipV;
        b.rotationDeg = rotationDeg;
        return b;
    }

    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        o.put("type", type);
        o.put("solidColor", solidColor);
        o.put("gradient", gradient.toJson());
        o.put("proceduralIndex", proceduralIndex);
        o.put("imagePath", imagePath);
        o.put("imageFlipH", imageFlipH);
        o.put("imageFlipV", imageFlipV);
        o.put("rotationDeg", rotationDeg);
        return o;
    }

    public static CanvasBackground fromJson(JSONObject o) {
        CanvasBackground b = new CanvasBackground();
        if (o == null) return b;
        b.type = o.optInt("type", TYPE_GRADIENT);
        b.solidColor = o.optInt("solidColor", 0xFF1E293B);
        b.gradient = GradientSpec.fromJson(o.optJSONObject("gradient"));
        b.proceduralIndex = o.optInt("proceduralIndex", 0);
        b.imagePath = o.optString("imagePath", "");
        b.imageFlipH = o.optBoolean("imageFlipH", false);
        b.imageFlipV = o.optBoolean("imageFlipV", false);
        b.rotationDeg = o.optInt("rotationDeg", 0);
        return b;
    }
}
