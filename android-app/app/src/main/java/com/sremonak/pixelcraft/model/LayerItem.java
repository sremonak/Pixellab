package com.sremonak.pixelcraft.model;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.UUID;

public abstract class LayerItem {
    public static final String KIND_TEXT = "text";
    public static final String KIND_SHAPE = "shape";
    public static final String KIND_IMAGE = "image";
    public static final String KIND_DRAWING = "drawing";

    public static final int EXTRUDE_PERSPECTIVE = 0;
    public static final int EXTRUDE_OBLIQUE = 1;

    public String id = UUID.randomUUID().toString();
    public String name = "Layer";
    public float centerX = 640f;
    public float centerY = 640f;
    public float scale = 1.0f;
    public float rotationZ = 0f;
    public float rotationX = 0f;
    public float rotationY = 0f;
    public int opacity = 255; // 0..255
    public boolean visible = true;
    public boolean locked = false;

    // Outer Shadow / Neon Glow
    public boolean shadowEnabled = false;
    public float shadowRadius = 14f;
    public float shadowDx = 0f;
    public float shadowDy = 6f;
    public int shadowColor = 0xCC000000;

    // Emboss / Surface Lighting
    public boolean embossEnabled = false;
    public int embossLightAngle = 90;
    public int embossIntensity = 65;
    public int embossAmbient = 50;
    public int embossBevel = 30;

    // 3D Extrusion
    public boolean extrudeEnabled = false;
    public int extrudeMode = EXTRUDE_PERSPECTIVE;
    public int extrudeDepth = 22;        // 1..100
    public int extrudeObliqueAngle = 225; // 0..360
    public int extrudeDarken = 45;       // 0..100
    public boolean extrudeAutoColor = true;
    public int extrudeColor = 0xFF0369A1;
    public boolean shadow3dEnabled = false;
    public int shadow3dAlpha = 45;

    // 4-Corner Perspective Warp (normalized relative to local bounds [0..1])
    public boolean perspectiveEnabled = false;
    public float[] perspectiveQuad = new float[]{
            0f, 0f,
            1f, 0f,
            1f, 1f,
            0f, 1f
    };

    // Color Overlay
    public boolean colorOverlayEnabled = false;
    public int colorOverlayFillType = 0; // 0=solid, 1=gradient
    public int colorOverlayColor = 0xFF38BDF8;
    public GradientSpec colorOverlayGradient = new GradientSpec();

    // Runtime cached bounding dimensions in logical canvas coordinates
    public transient float lastHalfWidth = 140f;
    public transient float lastHalfHeight = 70f;

    public abstract String getKind();

    public abstract LayerItem duplicate();

    public void resetPerspectiveQuad() {
        perspectiveQuad = new float[]{0f, 0f, 1f, 0f, 1f, 1f, 0f, 1f};
    }

    protected void copyBaseTo(LayerItem dest) {
        dest.id = UUID.randomUUID().toString();
        dest.name = name + " Copy";
        dest.centerX = centerX + 28f;
        dest.centerY = centerY + 28f;
        dest.scale = scale;
        dest.rotationZ = rotationZ;
        dest.rotationX = rotationX;
        dest.rotationY = rotationY;
        dest.opacity = opacity;
        dest.visible = visible;
        dest.locked = false;

        dest.shadowEnabled = shadowEnabled;
        dest.shadowRadius = shadowRadius;
        dest.shadowDx = shadowDx;
        dest.shadowDy = shadowDy;
        dest.shadowColor = shadowColor;

        dest.embossEnabled = embossEnabled;
        dest.embossLightAngle = embossLightAngle;
        dest.embossIntensity = embossIntensity;
        dest.embossAmbient = embossAmbient;
        dest.embossBevel = embossBevel;

        dest.extrudeEnabled = extrudeEnabled;
        dest.extrudeMode = extrudeMode;
        dest.extrudeDepth = extrudeDepth;
        dest.extrudeObliqueAngle = extrudeObliqueAngle;
        dest.extrudeDarken = extrudeDarken;
        dest.extrudeAutoColor = extrudeAutoColor;
        dest.extrudeColor = extrudeColor;
        dest.shadow3dEnabled = shadow3dEnabled;
        dest.shadow3dAlpha = shadow3dAlpha;

        dest.perspectiveEnabled = perspectiveEnabled;
        dest.perspectiveQuad = perspectiveQuad.clone();

        dest.colorOverlayEnabled = colorOverlayEnabled;
        dest.colorOverlayFillType = colorOverlayFillType;
        dest.colorOverlayColor = colorOverlayColor;
        dest.colorOverlayGradient = colorOverlayGradient.copy();
    }

    protected void writeBaseJson(JSONObject o) throws JSONException {
        o.put("kind", getKind());
        o.put("id", id);
        o.put("name", name);
        o.put("centerX", (double) centerX);
        o.put("centerY", (double) centerY);
        o.put("scale", (double) scale);
        o.put("rotationZ", (double) rotationZ);
        o.put("rotationX", (double) rotationX);
        o.put("rotationY", (double) rotationY);
        o.put("opacity", opacity);
        o.put("visible", visible);
        o.put("locked", locked);

        o.put("shadowEnabled", shadowEnabled);
        o.put("shadowRadius", (double) shadowRadius);
        o.put("shadowDx", (double) shadowDx);
        o.put("shadowDy", (double) shadowDy);
        o.put("shadowColor", shadowColor);

        o.put("embossEnabled", embossEnabled);
        o.put("embossLightAngle", embossLightAngle);
        o.put("embossIntensity", embossIntensity);
        o.put("embossAmbient", embossAmbient);
        o.put("embossBevel", embossBevel);

        o.put("extrudeEnabled", extrudeEnabled);
        o.put("extrudeMode", extrudeMode);
        o.put("extrudeDepth", extrudeDepth);
        o.put("extrudeObliqueAngle", extrudeObliqueAngle);
        o.put("extrudeDarken", extrudeDarken);
        o.put("extrudeAutoColor", extrudeAutoColor);
        o.put("extrudeColor", extrudeColor);
        o.put("shadow3dEnabled", shadow3dEnabled);
        o.put("shadow3dAlpha", shadow3dAlpha);

        o.put("perspectiveEnabled", perspectiveEnabled);
        JSONArray pq = new JSONArray();
        for (float v : perspectiveQuad) {
            pq.put((double) v);
        }
        o.put("perspectiveQuad", pq);

        o.put("colorOverlayEnabled", colorOverlayEnabled);
        o.put("colorOverlayFillType", colorOverlayFillType);
        o.put("colorOverlayColor", colorOverlayColor);
        o.put("colorOverlayGradient", colorOverlayGradient.toJson());
    }

    protected void readBaseJson(JSONObject o) {
        id = o.optString("id", UUID.randomUUID().toString());
        name = o.optString("name", "Layer");
        centerX = (float) o.optDouble("centerX", 640.0);
        centerY = (float) o.optDouble("centerY", 640.0);
        scale = (float) o.optDouble("scale", 1.0);
        rotationZ = (float) o.optDouble("rotationZ", 0.0);
        rotationX = (float) o.optDouble("rotationX", 0.0);
        rotationY = (float) o.optDouble("rotationY", 0.0);
        opacity = o.optInt("opacity", 255);
        visible = o.optBoolean("visible", true);
        locked = o.optBoolean("locked", false);

        shadowEnabled = o.optBoolean("shadowEnabled", false);
        shadowRadius = (float) o.optDouble("shadowRadius", 14.0);
        shadowDx = (float) o.optDouble("shadowDx", 0.0);
        shadowDy = (float) o.optDouble("shadowDy", 6.0);
        shadowColor = o.optInt("shadowColor", 0xCC000000);

        embossEnabled = o.optBoolean("embossEnabled", false);
        embossLightAngle = o.optInt("embossLightAngle", 90);
        embossIntensity = o.optInt("embossIntensity", 65);
        embossAmbient = o.optInt("embossAmbient", 50);
        embossBevel = o.optInt("embossBevel", 30);

        extrudeEnabled = o.optBoolean("extrudeEnabled", false);
        extrudeMode = o.optInt("extrudeMode", EXTRUDE_PERSPECTIVE);
        extrudeDepth = o.optInt("extrudeDepth", 22);
        extrudeObliqueAngle = o.optInt("extrudeObliqueAngle", 225);
        extrudeDarken = o.optInt("extrudeDarken", 45);
        extrudeAutoColor = o.optBoolean("extrudeAutoColor", true);
        extrudeColor = o.optInt("extrudeColor", 0xFF0369A1);
        shadow3dEnabled = o.optBoolean("shadow3dEnabled", false);
        shadow3dAlpha = o.optInt("shadow3dAlpha", 45);

        perspectiveEnabled = o.optBoolean("perspectiveEnabled", false);
        JSONArray pq = o.optJSONArray("perspectiveQuad");
        if (pq != null && pq.length() == 8) {
            for (int i = 0; i < 8; i++) {
                perspectiveQuad[i] = (float) pq.optDouble(i, perspectiveQuad[i]);
            }
        }

        colorOverlayEnabled = o.optBoolean("colorOverlayEnabled", false);
        colorOverlayFillType = o.optInt("colorOverlayFillType", 0);
        colorOverlayColor = o.optInt("colorOverlayColor", 0xFF38BDF8);
        colorOverlayGradient = GradientSpec.fromJson(o.optJSONObject("colorOverlayGradient"));
    }

    public abstract JSONObject toJson() throws JSONException;

    public static LayerItem fromJson(JSONObject o) {
        if (o == null) return null;
        String kind = o.optString("kind", KIND_TEXT);
        if (KIND_SHAPE.equals(kind)) {
            return ShapeLayer.fromJsonObject(o);
        } else if (KIND_IMAGE.equals(kind)) {
            return ImageStickerLayer.fromJsonObject(o);
        } else if (KIND_DRAWING.equals(kind)) {
            return DrawingLayer.fromJsonObject(o);
        } else {
            return TextLayer.fromJsonObject(o);
        }
    }
}
