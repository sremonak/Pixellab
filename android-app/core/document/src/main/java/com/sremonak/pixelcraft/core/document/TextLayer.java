package com.sremonak.pixelcraft.core.document;

import org.json.JSONException;
import org.json.JSONObject;

public class TextLayer extends LayerItem {
    public static final int FILL_SOLID = 0;
    public static final int FILL_GRADIENT = 1;
    public static final int FILL_TEXTURE = 2;

    public static final int ALIGN_LEFT = 0;
    public static final int ALIGN_CENTER = 1;
    public static final int ALIGN_RIGHT = 2;

    public static final int WARP_NONE = 0;
    public static final int WARP_ARC = 1;
    public static final int WARP_WAVE = 2;
    public static final int WARP_ARCH = 3;
    public static final int WARP_BULGE = 4;
    public static final int WARP_FLAG = 5;

    public static final int MAT_STANDARD = 0;
    public static final int MAT_METALLIC = 1;
    public static final int MAT_WARM_GOLD = 2;
    public static final int MAT_CHROME = 3;
    public static final int MAT_LIQUID_GLASS = 4;
    public static final int MAT_NEON_TUBE = 5;

    public static final String[] TEXT_MATERIAL_NAMES = new String[]{
            "Standard Ink",
            "Brushed Silver Metal",
            "24K Warm Gold",
            "Mirror Chrome",
            "Frosted Liquid Glass",
            "Neon Tube"
    };

    public static final String[] WARP_MODE_NAMES = new String[]{
            "None (Flat)",
            "Circular Arc",
            "Sine Wave",
            "Rising Arch",
            "Lens Bulge",
            "Banner Flag"
    };

    public String text = "NEW TEXT";
    public String fontKey = "asset:BebasNeue-Regular.ttf";
    public float textSize = 96f;
    public int maxWrapWidth = 0; // 0 = auto single/explicit newline width; >0 = word-wrapped StaticLayout width
    public boolean bold = false;
    public boolean italic = false;
    public boolean underline = false;
    public boolean uppercase = false;
    public boolean verticalText = false;
    public boolean rtlForce = false;
    public int alignment = ALIGN_CENTER;

    public float letterSpacing = 0.02f;
    public float lineSpacingExtra = 0f;
    public int padLeft = 18;
    public int padRight = 18;
    public int padTop = 12;
    public int padBottom = 12;

    // Fill & Procedural Typography Material
    public int fillType = FILL_SOLID;
    public int textColor = 0xFFF4F1EA;
    public GradientSpec fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFE8C864, 0xFF9E7E1E, 90f);
    public String texturePath = "";
    public int textureScale = 100;
    public int textMaterial = MAT_STANDARD;

    // Stroke (Outline)
    public boolean strokeEnabled = false;
    public float strokeWidth = 6f;
    public int strokeFillType = FILL_SOLID;
    public int strokeColor = 0xFF101114;
    public GradientSpec strokeGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFD4AF37, 0xFF5C480E, 90f);

    // Background Pill / Box
    public boolean boxEnabled = false;
    public int boxFillType = FILL_SOLID;
    public int boxColor = 0xCC1B1D22;
    public GradientSpec boxGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xDD22252C, 0xDD101114, 0f);
    public float boxPadH = 24f;
    public float boxPadV = 14f;
    public float boxCornerRadius = 18f;

    // Curved & Mesh Text Warp
    public int curveAngle = 0;       // Legacy/Arc angle (-350..350)
    public int warpMode = WARP_NONE; // Wave, Arch, Bulge, Flag
    public int warpIntensity = 45;   // -100..100

    // Mirror Reflection
    public boolean reflectionEnabled = false;
    public float reflectionGap = 8f;
    public int reflectionAlpha = 110;

    public TextLayer() {
        this.name = "Text";
    }

    public TextLayer(String text) {
        this.text = text;
        this.name = summarizeName(text);
    }

    public static String summarizeName(String s) {
        if (s == null || s.trim().isEmpty()) return "Text";
        String oneLine = s.replace('\n', ' ').trim();
        return oneLine.length() > 20 ? oneLine.substring(0, 20) + "…" : oneLine;
    }

    public String getDisplayString() {
        if (text == null) return "";
        return uppercase ? text.toUpperCase() : text;
    }

    @Override
    public String getKind() {
        return KIND_TEXT;
    }

    @Override
    public LayerItem duplicate() {
        try {
            TextLayer copy = fromJsonObject(toJson());
            copyBaseTo(copy);
            copy.name = summarizeName(text) + " Copy";
            return copy;
        } catch (JSONException e) {
            return new TextLayer(text);
        }
    }

    @Override
    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        writeBaseJson(o);
        o.put("text", text);
        o.put("fontKey", fontKey);
        o.put("textSize", (double) textSize);
        o.put("maxWrapWidth", maxWrapWidth);
        o.put("bold", bold);
        o.put("italic", italic);
        o.put("underline", underline);
        o.put("uppercase", uppercase);
        o.put("verticalText", verticalText);
        o.put("rtlForce", rtlForce);
        o.put("alignment", alignment);
        o.put("letterSpacing", (double) letterSpacing);
        o.put("lineSpacingExtra", (double) lineSpacingExtra);
        o.put("padLeft", padLeft);
        o.put("padRight", padRight);
        o.put("padTop", padTop);
        o.put("padBottom", padBottom);
        o.put("fillType", fillType);
        o.put("textColor", textColor);
        o.put("fillGradient", fillGradient.toJson());
        o.put("texturePath", texturePath);
        o.put("textureScale", textureScale);
        o.put("textMaterial", textMaterial);
        o.put("strokeEnabled", strokeEnabled);
        o.put("strokeWidth", (double) strokeWidth);
        o.put("strokeFillType", strokeFillType);
        o.put("strokeColor", strokeColor);
        o.put("strokeGradient", strokeGradient.toJson());
        o.put("boxEnabled", boxEnabled);
        o.put("boxFillType", boxFillType);
        o.put("boxColor", boxColor);
        o.put("boxGradient", boxGradient.toJson());
        o.put("boxPadH", (double) boxPadH);
        o.put("boxPadV", (double) boxPadV);
        o.put("boxCornerRadius", (double) boxCornerRadius);
        o.put("curveAngle", curveAngle);
        o.put("warpMode", warpMode);
        o.put("warpIntensity", warpIntensity);
        o.put("reflectionEnabled", reflectionEnabled);
        o.put("reflectionGap", (double) reflectionGap);
        o.put("reflectionAlpha", reflectionAlpha);
        return o;
    }

    public static TextLayer fromJsonObject(JSONObject o) {
        TextLayer t = new TextLayer();
        t.readBaseJson(o);
        t.text = o.optString("text", "NEW TEXT");
        t.fontKey = o.optString("fontKey", "asset:BebasNeue-Regular.ttf");
        t.textSize = (float) o.optDouble("textSize", 96.0);
        t.maxWrapWidth = o.optInt("maxWrapWidth", 0);
        t.bold = o.optBoolean("bold", false);
        t.italic = o.optBoolean("italic", false);
        t.underline = o.optBoolean("underline", false);
        t.uppercase = o.optBoolean("uppercase", false);
        t.verticalText = o.optBoolean("verticalText", false);
        t.rtlForce = o.optBoolean("rtlForce", false);
        t.alignment = o.optInt("alignment", ALIGN_CENTER);
        t.letterSpacing = (float) o.optDouble("letterSpacing", 0.02);
        t.lineSpacingExtra = (float) o.optDouble("lineSpacingExtra", 0.0);
        t.padLeft = o.optInt("padLeft", 18);
        t.padRight = o.optInt("padRight", 18);
        t.padTop = o.optInt("padTop", 12);
        t.padBottom = o.optInt("padBottom", 12);
        t.fillType = o.optInt("fillType", FILL_SOLID);
        t.textColor = o.optInt("textColor", 0xFFF4F1EA);
        t.fillGradient = GradientSpec.fromJson(o.optJSONObject("fillGradient"));
        t.texturePath = o.optString("texturePath", "");
        t.textureScale = o.optInt("textureScale", 100);
        t.textMaterial = o.optInt("textMaterial", MAT_STANDARD);
        t.strokeEnabled = o.optBoolean("strokeEnabled", false);
        t.strokeWidth = (float) o.optDouble("strokeWidth", 6.0);
        t.strokeFillType = o.optInt("strokeFillType", FILL_SOLID);
        t.strokeColor = o.optInt("strokeColor", 0xFF101114);
        t.strokeGradient = GradientSpec.fromJson(o.optJSONObject("strokeGradient"));
        t.boxEnabled = o.optBoolean("boxEnabled", false);
        t.boxFillType = o.optInt("boxFillType", FILL_SOLID);
        t.boxColor = o.optInt("boxColor", 0xCC1B1D22);
        t.boxGradient = GradientSpec.fromJson(o.optJSONObject("boxGradient"));
        t.boxPadH = (float) o.optDouble("boxPadH", 24.0);
        t.boxPadV = (float) o.optDouble("boxPadV", 14.0);
        t.boxCornerRadius = (float) o.optDouble("boxCornerRadius", 18.0);
        t.curveAngle = o.optInt("curveAngle", 0);
        t.warpMode = o.optInt("warpMode", WARP_NONE);
        t.warpIntensity = o.optInt("warpIntensity", 45);
        t.reflectionEnabled = o.optBoolean("reflectionEnabled", false);
        t.reflectionGap = (float) o.optDouble("reflectionGap", 8.0);
        t.reflectionAlpha = o.optInt("reflectionAlpha", 110);
        t.markDirty();
        return t;
    }
}
