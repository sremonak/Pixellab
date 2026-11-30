package com.sremonak.pixelcraft.core.document;

import org.json.JSONException;
import org.json.JSONObject;

/**
 * Coherent 3D Surface Material & Environment Lighting Specification.
 */
public class Material3DSpec {
    public static final int MAT_PLASTIC = 0;
    public static final int MAT_METALLIC = 1;
    public static final int MAT_CHROME = 2;
    public static final int MAT_LIQUID_GLASS = 3;
    public static final int MAT_WARM_GOLD = 4;
    public static final int MAT_CYBER_NEON = 5;

    public static final String[] MATERIAL_NAMES = new String[]{
            "Studio Matte Plastic",
            "Brushed Anodized Metal",
            "Mirror Chrome",
            "Frosted Liquid Glass",
            "24K Royal Gold",
            "Cyber Neon Tube"
    };

    public int materialType = MAT_PLASTIC;
    public int lightAzimuth = 135;     // 0..360 deg
    public int lightElevation = 45;    // 10..85 deg
    public int specular = 55;          // 0..100
    public int roughness = 30;         // 0..100
    public int envReflection = 40;     // 0..100
    public int rimLightColor = 0xFFFFFFFF;

    public Material3DSpec copy() {
        Material3DSpec m = new Material3DSpec();
        m.materialType = materialType;
        m.lightAzimuth = lightAzimuth;
        m.lightElevation = lightElevation;
        m.specular = specular;
        m.roughness = roughness;
        m.envReflection = envReflection;
        m.rimLightColor = rimLightColor;
        return m;
    }

    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        o.put("materialType", materialType);
        o.put("lightAzimuth", lightAzimuth);
        o.put("lightElevation", lightElevation);
        o.put("specular", specular);
        o.put("roughness", roughness);
        o.put("envReflection", envReflection);
        o.put("rimLightColor", rimLightColor);
        return o;
    }

    public static Material3DSpec fromJson(JSONObject o) {
        Material3DSpec m = new Material3DSpec();
        if (o == null) return m;
        m.materialType = o.optInt("materialType", MAT_PLASTIC);
        m.lightAzimuth = o.optInt("lightAzimuth", 135);
        m.lightElevation = o.optInt("lightElevation", 45);
        m.specular = o.optInt("specular", 55);
        m.roughness = o.optInt("roughness", 30);
        m.envReflection = o.optInt("envReflection", 40);
        m.rimLightColor = o.optInt("rimLightColor", 0xFFFFFFFF);
        return m;
    }
}
