package com.sremonak.pixelcraft.model;

import org.json.JSONException;
import org.json.JSONObject;

public class TextLayer extends LayerItem {
    public static final int FILL_SOLID = 0;
    public static final int FILL_GRADIENT = 1;
    public static final int FILL_TEXTURE = 2;

    public static final int ALIGN_LEFT = 0;
    public static final int ALIGN_CENTER = 1;
    public static final int ALIGN_RIGHT = 2;

    public String text = "NEW TEXT";
    public String fontKey = "asset:BebasNeue-Regular.ttf";
    public float textSize = 96f;
    public boolean bold = false;
    public boolean italic = false;
    public boolean underline = false;
    public boolean uppercase = false;
    public int alignment = ALIGN_CENTER;

    public float letterSpacing = 0.02f;
    public float lineSpacingExtra = 0f;
    public int padLeft = 18;
    public int padRight = 18;
    public int padTop = 12;
    public int padBottom = 12;

    // Fill
    public int fillType = FILL_SOLID;
    public int textColor = 0xFFFFFFFF;
    public GradientSpec fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFFDE047, 0xFFF59E0B, 90f);
    public String texturePath = "";
    public int textureScale = 100; // 20..300%

    // Stroke (Outline)
    public boolean strokeEnabled = false;
    public float strokeWidth = 6f;
    public int strokeFillType = FILL_SOLID;
    public int strokeColor = 0xFF0F172A;
    public GradientSpec strokeGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFF38BDF8, 0xFF1E3A8A, 90f);

    // Background Pill / Box
    public boolean boxEnabled = false;
    public int boxFillType = FILL_SOLID;
    public int boxColor = 0xAA0F172A;
    public GradientSpec boxGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xDD0EA5E9, 0xDD1E3A8A, 0f);
    public float boxPadH = 24f;
    public float boxPadV = 14f;
    public float boxCornerRadius = 18f;

    // Curved Text (-360..360, 0 = flat)
    public int curveAngle = 0;

    // Mirror Reflection
    public boolean reflectionEnabled = false;
    public float reflectionGap = 8f;
    public int reflectionAlpha = 110; // 0..255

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
        return oneLine.length() > 18 ? oneLine.substring(0, 18) + "…" : oneLine;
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
        TextLayer copy = new TextLayer();
        copyBaseTo(copy);
        copy.text = text;
        copy.name = summarizeName(text) + " Copy";
        copy.fontKey = fontKey;
        copy.textSize = textSize;
        copy.bold = bold;
        copy.italic = italic;
        copy.underline = underline;
        copy.uppercase = uppercase;
        copy.alignment = alignment;
        copy.letterSpacing = letterSpacing;
        copy.lineSpacingExtra = lineSpacingExtra;
        copy.padLeft = padLeft;
        copy.padRight = padRight;
        copy.padTop = padTop;
        copy.padBottom = padBottom;
        copy.fillType = fillType;
        copy.textColor = textColor;
        copy.fillGradient = fillGradient.copy();
        copy.texturePath = texturePath;
        copy.textureScale = textureScale;
        copy.strokeEnabled = strokeEnabled;
        copy.strokeWidth = strokeWidth;
        copy.strokeFillType = strokeFillType;
        copy.strokeColor = strokeColor;
        copy.strokeGradient = strokeGradient.copy();
        copy.boxEnabled = boxEnabled;
        copy.boxFillType = boxFillType;
        copy.boxColor = boxColor;
        copy.boxGradient = boxGradient.copy();
        copy.boxPadH = boxPadH;
        copy.boxPadV = boxPadV;
        copy.boxCornerRadius = boxCornerRadius;
        copy.curveAngle = curveAngle;
        copy.reflectionEnabled = reflectionEnabled;
        copy.reflectionGap = reflectionGap;
        copy.reflectionAlpha = reflectionAlpha;
        return copy;
    }

    @Override
    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        writeBaseJson(o);
        o.put("text", text);
        o.put("fontKey", fontKey);
        o.put("textSize", (double) textSize);
        o.put("bold", bold);
        o.put("italic", italic);
        o.put("underline", underline);
        o.put("uppercase", uppercase);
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
        t.bold = o.optBoolean("bold", false);
        t.italic = o.optBoolean("italic", false);
        t.underline = o.optBoolean("underline", false);
        t.uppercase = o.optBoolean("uppercase", false);
        t.alignment = o.optInt("alignment", ALIGN_CENTER);
        t.letterSpacing = (float) o.optDouble("letterSpacing", 0.02);
        t.lineSpacingExtra = (float) o.optDouble("lineSpacingExtra", 0.0);
        t.padLeft = o.optInt("padLeft", 18);
        t.padRight = o.optInt("padRight", 18);
        t.padTop = o.optInt("padTop", 12);
        t.padBottom = o.optInt("padBottom", 12);
        t.fillType = o.optInt("fillType", FILL_SOLID);
        t.textColor = o.optInt("textColor", 0xFFFFFFFF);
        t.fillGradient = GradientSpec.fromJson(o.optJSONObject("fillGradient"));
        t.texturePath = o.optString("texturePath", "");
        t.textureScale = o.optInt("textureScale", 100);
        t.strokeEnabled = o.optBoolean("strokeEnabled", false);
        t.strokeWidth = (float) o.optDouble("strokeWidth", 6.0);
        t.strokeFillType = o.optInt("strokeFillType", FILL_SOLID);
        t.strokeColor = o.optInt("strokeColor", 0xFF0F172A);
        t.strokeGradient = GradientSpec.fromJson(o.optJSONObject("strokeGradient"));
        t.boxEnabled = o.optBoolean("boxEnabled", false);
        t.boxFillType = o.optInt("boxFillType", FILL_SOLID);
        t.boxColor = o.optInt("boxColor", 0xAA0F172A);
        t.boxGradient = GradientSpec.fromJson(o.optJSONObject("boxGradient"));
        t.boxPadH = (float) o.optDouble("boxPadH", 24.0);
        t.boxPadV = (float) o.optDouble("boxPadV", 14.0);
        t.boxCornerRadius = (float) o.optDouble("boxCornerRadius", 18.0);
        t.curveAngle = o.optInt("curveAngle", 0);
        t.reflectionEnabled = o.optBoolean("reflectionEnabled", false);
        t.reflectionGap = (float) o.optDouble("reflectionGap", 8.0);
        t.reflectionAlpha = o.optInt("reflectionAlpha", 110);
        return t;
    }
}
