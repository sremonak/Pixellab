package com.sremonak.pixelcraft.core.document;

import org.json.JSONException;
import org.json.JSONObject;

public class CanvasBackground {
    public static final int TYPE_SOLID = 0;
    public static final int TYPE_GRADIENT = 1;
    public static final int TYPE_TRANSPARENT = 2;
    public static final int TYPE_PROCEDURAL = 3;
    public static final int TYPE_IMAGE = 4;

    public static final String[] PROCEDURAL_NAMES = new String[]{
            "Graphite Studio Glow",
            "Cyber Neon Grid",
            "Warm Gold Bokeh",
            "Editorial Sunburst",
            "Carbon Weave",
            "Architectural Blueprint",
            "Fine Archival Paper",
            "Liquid Aurora Mesh",
            "Halftone Studio",
            "Velvet Noir"
    };

    public int type = TYPE_PROCEDURAL;
    public int solidColor = 0xFF14161B;
    public GradientSpec gradient = new GradientSpec(GradientSpec.MODE_RADIAL, 0xFF23262F, 0xFF0E1014, 0f);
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
        b.type = o.optInt("type", TYPE_PROCEDURAL);
        b.solidColor = o.optInt("solidColor", 0xFF14161B);
        b.gradient = GradientSpec.fromJson(o.optJSONObject("gradient"));
        b.proceduralIndex = o.optInt("proceduralIndex", 0);
        b.imagePath = o.optString("imagePath", "");
        b.imageFlipH = o.optBoolean("imageFlipH", false);
        b.imageFlipV = o.optBoolean("imageFlipV", false);
        b.rotationDeg = o.optInt("rotationDeg", 0);
        return b;
    }
}
