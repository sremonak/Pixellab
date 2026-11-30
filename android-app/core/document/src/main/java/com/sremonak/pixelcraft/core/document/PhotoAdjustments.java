package com.sremonak.pixelcraft.core.document;

import com.sremonak.pixelcraft.core.common.SplineCurve;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/**
 * Full Non-Destructive Professional Photo & Color Grading Parameters.
 * Supports 18 Basic/Tone/Presence sliders, RGB & Master Spline Curves,
 * 8-Band HSL Color Mixer, 3-Way Color Grading Wheels + Split Toning, and .cube 3D LUTs.
 */
public class PhotoAdjustments {

    public static final String[] HSL_BAND_NAMES = new String[]{
            "Red", "Orange", "Yellow", "Green", "Aqua", "Blue", "Purple", "Magenta"
    };

    public static final float[] HSL_BAND_CENTERS_DEG = new float[]{
            0f, 30f, 60f, 120f, 180f, 240f, 275f, 315f
    };

    // 1. Light & Tone
    public int exposure = 0;          // -200..200 (-2.0..+2.0 EV)
    public int brightness = 0;        // -100..100
    public int contrast = 0;          // -100..100
    public int highlights = 0;        // -100..100
    public int shadows = 0;           // -100..100
    public int whites = 0;            // -100..100
    public int blacks = 0;            // -100..100
    public int fade = 0;              // 0..100

    // 2. White Balance & Color
    public int temperature = 0;       // -100..100 (Cool <-> Warm)
    public int tint = 0;              // -100..100 (Green <-> Magenta)
    public int vibrance = 0;          // -100..100
    public int saturation = 0;        // -100..100
    public int hue = 0;               // -180..180

    // 3. Presence & Detail
    public int clarity = 0;           // -100..100 (Midtone local contrast)
    public int dehaze = 0;            // -100..100 (Atmospheric haze removal/addition)
    public int sharpness = 0;         // 0..100 (Unsharp mask)
    public int noiseReduction = 0;    // 0..100 (Luminance/chroma smoothing)

    // 4. Cinematic Post Overlays (backward-compatible with v1 PostEffects)
    public boolean vignetteEnabled = false;
    public int vignetteColor = 0xFF000000;
    public int vignetteIntensity = 50;
    public int vignetteFeather = 60;

    public boolean noiseEnabled = false;
    public int noiseAlpha = 25;       // Film grain

    public boolean stripesEnabled = false;
    public int stripesAlpha = 30;
    public int stripesSpacing = 8;

    // 5. Spline Tone Curves (Master, R, G, B)
    public List<float[]> masterCurve = defaultCurve();
    public List<float[]> redCurve = defaultCurve();
    public List<float[]> greenCurve = defaultCurve();
    public List<float[]> blueCurve = defaultCurve();

    // 6. 8-Band HSL Color Mixer (-100..100 per band)
    public int[] hslHue = new int[8];
    public int[] hslSat = new int[8];
    public int[] hslLum = new int[8];

    // 7. 3-Way Color Grading Wheels & Split Toning
    public float shadowsWheelHue = 210f;
    public float shadowsWheelSat = 0f;     // 0..1
    public int shadowsWheelLum = 0;        // -100..100

    public float midtonesWheelHue = 40f;
    public float midtonesWheelSat = 0f;
    public int midtonesWheelLum = 0;

    public float highlightsWheelHue = 45f;
    public float highlightsWheelSat = 0f;
    public int highlightsWheelLum = 0;

    public int splitBalance = 0;           // -100..100

    // 8. 3D LUT (.cube)
    public int builtInLutIndex = 0;        // 0 = None, 1..7 = Studio LUTs
    public String customCubeLutPath = "";
    public int lutIntensity = 85;          // 0..100

    public static List<float[]> defaultCurve() {
        List<float[]> list = new ArrayList<>();
        list.add(new float[]{0f, 0f});
        list.add(new float[]{1f, 1f});
        return list;
    }

    public boolean hasPixelAdjustments() {
        if (exposure != 0 || brightness != 0 || contrast != 0 || highlights != 0
                || shadows != 0 || whites != 0 || blacks != 0 || fade != 0
                || temperature != 0 || tint != 0 || vibrance != 0 || saturation != 0 || hue != 0
                || clarity != 0 || dehaze != 0 || sharpness != 0 || noiseReduction != 0) {
            return true;
        }
        if (!SplineCurve.isIdentity(masterCurve) || !SplineCurve.isIdentity(redCurve)
                || !SplineCurve.isIdentity(greenCurve) || !SplineCurve.isIdentity(blueCurve)) {
            return true;
        }
        for (int i = 0; i < 8; i++) {
            if (hslHue[i] != 0 || hslSat[i] != 0 || hslLum[i] != 0) return true;
        }
        if (shadowsWheelSat > 0.005f || midtonesWheelSat > 0.005f || highlightsWheelSat > 0.005f
                || shadowsWheelLum != 0 || midtonesWheelLum != 0 || highlightsWheelLum != 0) {
            return true;
        }
        return (builtInLutIndex > 0 || (customCubeLutPath != null && !customCubeLutPath.isEmpty())) && lutIntensity > 0;
    }

    public PhotoAdjustments copy() {
        try {
            return fromJson(toJson());
        } catch (JSONException e) {
            return new PhotoAdjustments();
        }
    }

    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        o.put("exposure", exposure);
        o.put("brightness", brightness);
        o.put("contrast", contrast);
        o.put("highlights", highlights);
        o.put("shadows", shadows);
        o.put("whites", whites);
        o.put("blacks", blacks);
        o.put("fade", fade);

        o.put("temperature", temperature);
        o.put("tint", tint);
        o.put("vibrance", vibrance);
        o.put("saturation", saturation);
        o.put("hue", hue);

        o.put("clarity", clarity);
        o.put("dehaze", dehaze);
        o.put("sharpness", sharpness);
        o.put("noiseReduction", noiseReduction);

        o.put("vignetteEnabled", vignetteEnabled);
        o.put("vignetteColor", vignetteColor);
        o.put("vignetteIntensity", vignetteIntensity);
        o.put("vignetteFeather", vignetteFeather);
        o.put("noiseEnabled", noiseEnabled);
        o.put("noiseAlpha", noiseAlpha);
        o.put("stripesEnabled", stripesEnabled);
        o.put("stripesAlpha", stripesAlpha);
        o.put("stripesSpacing", stripesSpacing);

        o.put("masterCurve", curveToJson(masterCurve));
        o.put("redCurve", curveToJson(redCurve));
        o.put("greenCurve", curveToJson(greenCurve));
        o.put("blueCurve", curveToJson(blueCurve));

        o.put("hslHue", intArrayToJson(hslHue));
        o.put("hslSat", intArrayToJson(hslSat));
        o.put("hslLum", intArrayToJson(hslLum));

        o.put("shadowsWheelHue", (double) shadowsWheelHue);
        o.put("shadowsWheelSat", (double) shadowsWheelSat);
        o.put("shadowsWheelLum", shadowsWheelLum);
        o.put("midtonesWheelHue", (double) midtonesWheelHue);
        o.put("midtonesWheelSat", (double) midtonesWheelSat);
        o.put("midtonesWheelLum", midtonesWheelLum);
        o.put("highlightsWheelHue", (double) highlightsWheelHue);
        o.put("highlightsWheelSat", (double) highlightsWheelSat);
        o.put("highlightsWheelLum", highlightsWheelLum);
        o.put("splitBalance", splitBalance);

        o.put("builtInLutIndex", builtInLutIndex);
        o.put("customCubeLutPath", customCubeLutPath);
        o.put("lutIntensity", lutIntensity);
        return o;
    }

    public static PhotoAdjustments fromJson(JSONObject o) {
        PhotoAdjustments p = new PhotoAdjustments();
        if (o == null) return p;
        p.exposure = o.optInt("exposure", 0);
        p.brightness = o.optInt("brightness", 0);
        p.contrast = o.optInt("contrast", 0);
        p.highlights = o.optInt("highlights", 0);
        p.shadows = o.optInt("shadows", 0);
        p.whites = o.optInt("whites", 0);
        p.blacks = o.optInt("blacks", 0);
        p.fade = o.optInt("fade", 0);

        p.temperature = o.optInt("temperature", 0);
        p.tint = o.optInt("tint", 0);
        p.vibrance = o.optInt("vibrance", 0);
        p.saturation = o.optInt("saturation", 0);
        p.hue = o.optInt("hue", 0);

        p.clarity = o.optInt("clarity", 0);
        p.dehaze = o.optInt("dehaze", 0);
        p.sharpness = o.optInt("sharpness", 0);
        p.noiseReduction = o.optInt("noiseReduction", 0);

        p.vignetteEnabled = o.optBoolean("vignetteEnabled", false);
        p.vignetteColor = o.optInt("vignetteColor", 0xFF000000);
        p.vignetteIntensity = o.optInt("vignetteIntensity", 50);
        p.vignetteFeather = o.optInt("vignetteFeather", 60);
        p.noiseEnabled = o.optBoolean("noiseEnabled", false);
        p.noiseAlpha = o.optInt("noiseAlpha", 25);
        p.stripesEnabled = o.optBoolean("stripesEnabled", false);
        p.stripesAlpha = o.optInt("stripesAlpha", 30);
        p.stripesSpacing = o.optInt("stripesSpacing", 8);

        p.masterCurve = jsonToCurve(o.optJSONArray("masterCurve"));
        p.redCurve = jsonToCurve(o.optJSONArray("redCurve"));
        p.greenCurve = jsonToCurve(o.optJSONArray("greenCurve"));
        p.blueCurve = jsonToCurve(o.optJSONArray("blueCurve"));

        readIntArray(o.optJSONArray("hslHue"), p.hslHue);
        readIntArray(o.optJSONArray("hslSat"), p.hslSat);
        readIntArray(o.optJSONArray("hslLum"), p.hslLum);

        p.shadowsWheelHue = (float) o.optDouble("shadowsWheelHue", 210.0);
        p.shadowsWheelSat = (float) o.optDouble("shadowsWheelSat", 0.0);
        p.shadowsWheelLum = o.optInt("shadowsWheelLum", 0);
        p.midtonesWheelHue = (float) o.optDouble("midtonesWheelHue", 40.0);
        p.midtonesWheelSat = (float) o.optDouble("midtonesWheelSat", 0.0);
        p.midtonesWheelLum = o.optInt("midtonesWheelLum", 0);
        p.highlightsWheelHue = (float) o.optDouble("highlightsWheelHue", 45.0);
        p.highlightsWheelSat = (float) o.optDouble("highlightsWheelSat", 0.0);
        p.highlightsWheelLum = o.optInt("highlightsWheelLum", 0);
        p.splitBalance = o.optInt("splitBalance", 0);

        p.builtInLutIndex = o.optInt("builtInLutIndex", 0);
        p.customCubeLutPath = o.optString("customCubeLutPath", "");
        p.lutIntensity = o.optInt("lutIntensity", 85);
        return p;
    }

    public int computeParameterHash() {
        int h = 17;
        h = 31 * h + exposure;
        h = 31 * h + brightness;
        h = 31 * h + contrast;
        h = 31 * h + highlights;
        h = 31 * h + shadows;
        h = 31 * h + whites;
        h = 31 * h + blacks;
        h = 31 * h + fade;
        h = 31 * h + temperature;
        h = 31 * h + tint;
        h = 31 * h + vibrance;
        h = 31 * h + saturation;
        h = 31 * h + hue;
        h = 31 * h + clarity;
        h = 31 * h + dehaze;
        h = 31 * h + sharpness;
        h = 31 * h + noiseReduction;
        h = 31 * h + Arrays.hashCode(hslHue);
        h = 31 * h + Arrays.hashCode(hslSat);
        h = 31 * h + Arrays.hashCode(hslLum);
        h = 31 * h + Float.floatToIntBits(shadowsWheelHue) + Float.floatToIntBits(shadowsWheelSat) + shadowsWheelLum;
        h = 31 * h + Float.floatToIntBits(midtonesWheelHue) + Float.floatToIntBits(midtonesWheelSat) + midtonesWheelLum;
        h = 31 * h + Float.floatToIntBits(highlightsWheelHue) + Float.floatToIntBits(highlightsWheelSat) + highlightsWheelLum;
        h = 31 * h + splitBalance + builtInLutIndex + lutIntensity;
        h = 31 * h + (customCubeLutPath != null ? customCubeLutPath.hashCode() : 0);
        h = 31 * h + curveHash(masterCurve) + curveHash(redCurve) + curveHash(greenCurve) + curveHash(blueCurve);
        return h;
    }

    private static int curveHash(List<float[]> c) {
        int h = 1;
        if (c != null) {
            for (float[] p : c) {
                h = 31 * h + Float.floatToIntBits(p[0]);
                h = 31 * h + Float.floatToIntBits(p[1]);
            }
        }
        return h;
    }

    private static JSONArray curveToJson(List<float[]> curve) throws JSONException {
        JSONArray arr = new JSONArray();
        if (curve != null) {
            for (float[] pt : curve) {
                JSONArray p = new JSONArray();
                p.put((double) pt[0]);
                p.put((double) pt[1]);
                arr.put(p);
            }
        }
        return arr;
    }

    private static List<float[]> jsonToCurve(JSONArray arr) {
        if (arr == null || arr.length() < 2) return defaultCurve();
        List<float[]> list = new ArrayList<>();
        for (int i = 0; i < arr.length(); i++) {
            JSONArray p = arr.optJSONArray(i);
            if (p != null && p.length() >= 2) {
                list.add(new float[]{(float) p.optDouble(0), (float) p.optDouble(1)});
            }
        }
        return list.size() >= 2 ? list : defaultCurve();
    }

    private static JSONArray intArrayToJson(int[] vals) {
        JSONArray a = new JSONArray();
        for (int v : vals) a.put(v);
        return a;
    }

    private static void readIntArray(JSONArray arr, int[] dst) {
        if (arr == null) return;
        for (int i = 0; i < Math.min(dst.length, arr.length()); i++) {
            dst[i] = arr.optInt(i, 0);
        }
    }
}
