package com.sremonak.pixelcraft.core.document;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.UUID;

public abstract class LayerItem {
    public static final String KIND_TEXT = "text";
    public static final String KIND_SHAPE = "shape";
    public static final String KIND_IMAGE = "image";
    public static final String KIND_DRAWING = "drawing";
    public static final String KIND_GROUP = "group";
    public static final String KIND_ADJUSTMENT = "adjustment";

    public static final int EXTRUDE_PERSPECTIVE = 0;
    public static final int EXTRUDE_OBLIQUE = 1;

    public String id = UUID.randomUUID().toString();
    public String name = "Layer";
    public float centerX = 640f;
    public float centerY = 640f;
    public float scale = 1.0f;
    public float skewX = 0f;
    public float skewY = 0f;
    public float rotationZ = 0f;
    public float rotationX = 0f;
    public float rotationY = 0f;
    public int opacity = 255;
    public boolean visible = true;
    public boolean locked = false;

    // Advanced Layer Compositing (v2)
    public BlendMode blendMode = BlendMode.NORMAL;
    public boolean clippingMask = false; // Clips onto previous layer's alpha
    public LayerMask layerMask = new LayerMask();
    public Material3DSpec material3D = new Material3DSpec();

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
    public int extrudeDepth = 22;
    public int extrudeObliqueAngle = 225;
    public int extrudeDarken = 45;
    public boolean extrudeAutoColor = true;
    public int extrudeColor = 0xFF9E7E1E;
    public boolean shadow3dEnabled = false;
    public int shadow3dAlpha = 45;

    // 4-Corner Perspective Warp
    public boolean perspectiveEnabled = false;
    public float[] perspectiveQuad = new float[]{
            0f, 0f, 1f, 0f, 1f, 1f, 0f, 1f
    };

    // Color Overlay
    public boolean colorOverlayEnabled = false;
    public int colorOverlayFillType = 0;
    public int colorOverlayColor = 0xFFD4AF37;
    public GradientSpec colorOverlayGradient = new GradientSpec();

    // Dirty revision counter for zero-allocation LruCache invalidation
    private transient long contentRevision = 1L;
    public transient float lastHalfWidth = 140f;
    public transient float lastHalfHeight = 70f;

    public long getContentRevision() {
        return contentRevision;
    }

    public void markDirty() {
        contentRevision++;
    }

    public abstract String getKind();

    public abstract LayerItem duplicate();

    public void resetPerspectiveQuad() {
        perspectiveQuad = new float[]{0f, 0f, 1f, 0f, 1f, 1f, 0f, 1f};
        markDirty();
    }

    protected void copyBaseTo(LayerItem dest) {
        dest.id = UUID.randomUUID().toString();
        dest.name = name + " Copy";
        dest.centerX = centerX + 24f;
        dest.centerY = centerY + 24f;
        dest.scale = scale;
        dest.skewX = skewX;
        dest.skewY = skewY;
        dest.rotationZ = rotationZ;
        dest.rotationX = rotationX;
        dest.rotationY = rotationY;
        dest.opacity = opacity;
        dest.visible = visible;
        dest.locked = false;

        dest.blendMode = blendMode;
        dest.clippingMask = clippingMask;
        dest.layerMask = layerMask.copy();
        dest.material3D = material3D.copy();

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
        dest.markDirty();
    }

    protected void writeBaseJson(JSONObject o) throws JSONException {
        o.put("kind", getKind());
        o.put("id", id);
        o.put("name", name);
        o.put("centerX", (double) centerX);
        o.put("centerY", (double) centerY);
        o.put("scale", (double) scale);
        o.put("skewX", (double) skewX);
        o.put("skewY", (double) skewY);
        o.put("rotationZ", (double) rotationZ);
        o.put("rotationX", (double) rotationX);
        o.put("rotationY", (double) rotationY);
        o.put("opacity", opacity);
        o.put("visible", visible);
        o.put("locked", locked);

        o.put("blendMode", blendMode.name());
        o.put("clippingMask", clippingMask);
        o.put("layerMask", layerMask.toJson());
        o.put("material3D", material3D.toJson());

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
        for (float v : perspectiveQuad) pq.put((double) v);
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
        skewX = (float) o.optDouble("skewX", 0.0);
        skewY = (float) o.optDouble("skewY", 0.0);
        rotationZ = (float) o.optDouble("rotationZ", 0.0);
        rotationX = (float) o.optDouble("rotationX", 0.0);
        rotationY = (float) o.optDouble("rotationY", 0.0);
        opacity = o.optInt("opacity", 255);
        visible = o.optBoolean("visible", true);
        locked = o.optBoolean("locked", false);

        blendMode = BlendMode.fromNameSafe(o.optString("blendMode", "NORMAL"));
        clippingMask = o.optBoolean("clippingMask", false);
        layerMask = LayerMask.fromJson(o.optJSONObject("layerMask"));
        material3D = Material3DSpec.fromJson(o.optJSONObject("material3D"));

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
        extrudeColor = o.optInt("extrudeColor", 0xFF9E7E1E);
        shadow3dEnabled = o.optBoolean("shadow3dEnabled", false);
        shadow3dAlpha = o.optInt("shadow3dAlpha", 45);

        perspectiveEnabled = o.optBoolean("perspectiveEnabled", false);
        JSONArray pq = o.optJSONArray("perspectiveQuad");
        if (pq != null && pq.length() == 8) {
            for (int i = 0; i < 8; i++) perspectiveQuad[i] = (float) pq.optDouble(i, perspectiveQuad[i]);
        }

        colorOverlayEnabled = o.optBoolean("colorOverlayEnabled", false);
        colorOverlayFillType = o.optInt("colorOverlayFillType", 0);
        colorOverlayColor = o.optInt("colorOverlayColor", 0xFFD4AF37);
        colorOverlayGradient = GradientSpec.fromJson(o.optJSONObject("colorOverlayGradient"));
        markDirty();
    }

    public abstract JSONObject toJson() throws JSONException;

    public static LayerItem fromJson(JSONObject o) {
        if (o == null) return null;
        String kind = o.optString("kind", KIND_TEXT);
        if (KIND_SHAPE.equals(kind)) return ShapeLayer.fromJsonObject(o);
        if (KIND_IMAGE.equals(kind)) return ImageStickerLayer.fromJsonObject(o);
        if (KIND_DRAWING.equals(kind)) return DrawingLayer.fromJsonObject(o);
        if (KIND_GROUP.equals(kind)) return GroupLayer.fromJsonObject(o);
        if (KIND_ADJUSTMENT.equals(kind)) return AdjustmentLayer.fromJsonObject(o);
        return TextLayer.fromJsonObject(o);
    }
}
