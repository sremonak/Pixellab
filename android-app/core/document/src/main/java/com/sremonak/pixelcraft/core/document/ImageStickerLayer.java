package com.sremonak.pixelcraft.core.document;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

public class ImageStickerLayer extends LayerItem {
    public static final int SOURCE_FILE = 0;
    public static final int SOURCE_STICKER = 1;

    public static final int RETOUCH_HEAL = 0;
    public static final int RETOUCH_CLONE = 1;
    public static final int RETOUCH_SPOT_BLEMISH = 2;
    public static final int RETOUCH_SKIN_SMOOTH = 3;
    public static final int RETOUCH_DODGE = 4;
    public static final int RETOUCH_BURN = 5;
    public static final int RETOUCH_RED_EYE = 6;

    public static final String[] STICKER_LABELS = new String[]{
            "Royal Crown",
            "Verified Seal",
            "Solar Flame",
            "Golden Trophy",
            "Sparkle Constellation",
            "Thunder Bolt",
            "Studio Shades",
            "Velvet Heart",
            "Starburst Badge",
            "Orbital Rocket",
            "Cinema Frame",
            "Harmonic Note"
    };

    public static class EraserStroke {
        public float radius = 24f;
        public float feather = 6f;
        public List<float[]> points = new ArrayList<>();

        public EraserStroke copy() {
            EraserStroke es = new EraserStroke();
            es.radius = radius;
            es.feather = feather;
            for (float[] pt : points) es.points.add(new float[]{pt[0], pt[1]});
            return es;
        }

        public JSONObject toJson() throws JSONException {
            JSONObject o = new JSONObject();
            o.put("radius", (double) radius);
            o.put("feather", (double) feather);
            JSONArray arr = new JSONArray();
            for (float[] pt : points) {
                JSONArray p = new JSONArray();
                p.put((double) pt[0]);
                p.put((double) pt[1]);
                arr.put(p);
            }
            o.put("points", arr);
            return o;
        }

        public static EraserStroke fromJson(JSONObject o) {
            EraserStroke es = new EraserStroke();
            if (o == null) return es;
            es.radius = (float) o.optDouble("radius", 24.0);
            es.feather = (float) o.optDouble("feather", 6.0);
            JSONArray arr = o.optJSONArray("points");
            if (arr != null) {
                for (int i = 0; i < arr.length(); i++) {
                    JSONArray p = arr.optJSONArray(i);
                    if (p != null && p.length() >= 2) {
                        es.points.add(new float[]{(float) p.optDouble(0), (float) p.optDouble(1)});
                    }
                }
            }
            return es;
        }
    }

    public static class RetouchStroke {
        public int mode = RETOUCH_HEAL;
        public float radius = 0.045f;   // normalized [0..1] of image width
        public float strength = 0.75f;  // [0..1]
        public float sourceOffsetX = -0.12f;
        public float sourceOffsetY = 0f;
        public List<float[]> points = new ArrayList<>(); // normalized [0..1]

        public RetouchStroke copy() {
            RetouchStroke r = new RetouchStroke();
            r.mode = mode;
            r.radius = radius;
            r.strength = strength;
            r.sourceOffsetX = sourceOffsetX;
            r.sourceOffsetY = sourceOffsetY;
            for (float[] p : points) r.points.add(new float[]{p[0], p[1]});
            return r;
        }

        public JSONObject toJson() throws JSONException {
            JSONObject o = new JSONObject();
            o.put("mode", mode);
            o.put("radius", (double) radius);
            o.put("strength", (double) strength);
            o.put("sourceOffsetX", (double) sourceOffsetX);
            o.put("sourceOffsetY", (double) sourceOffsetY);
            JSONArray arr = new JSONArray();
            for (float[] p : points) {
                JSONArray pt = new JSONArray();
                pt.put((double) p[0]);
                pt.put((double) p[1]);
                arr.put(pt);
            }
            o.put("points", arr);
            return o;
        }

        public static RetouchStroke fromJson(JSONObject o) {
            RetouchStroke r = new RetouchStroke();
            if (o == null) return r;
            r.mode = o.optInt("mode", RETOUCH_HEAL);
            r.radius = (float) o.optDouble("radius", 0.045);
            r.strength = (float) o.optDouble("strength", 0.75);
            r.sourceOffsetX = (float) o.optDouble("sourceOffsetX", -0.12);
            r.sourceOffsetY = (float) o.optDouble("sourceOffsetY", 0.0);
            JSONArray arr = o.optJSONArray("points");
            if (arr != null) {
                for (int i = 0; i < arr.length(); i++) {
                    JSONArray pt = arr.optJSONArray(i);
                    if (pt != null && pt.length() >= 2) {
                        r.points.add(new float[]{(float) pt.optDouble(0), (float) pt.optDouble(1)});
                    }
                }
            }
            return r;
        }
    }

    public int sourceType = SOURCE_STICKER;
    public String imagePath = "";
    public int stickerId = 0;

    public float width = 300f;
    public float height = 300f;
    public boolean circularCrop = false;
    public float cropLeft = 0f;
    public float cropTop = 0f;
    public float cropRight = 1f;
    public float cropBottom = 1f;
    public float straightenDeg = 0f; // -45..+45 deg crop straighten
    public boolean flipH = false;
    public boolean flipV = false;

    public boolean strokeEnabled = false;
    public float strokeWidth = 6f;
    public int strokeColor = 0xFFF4F1EA;

    // Chroma Key & Smart Background Removal
    public boolean chromaEnabled = false;
    public int chromaColor = 0xFFFFFFFF;
    public int chromaTolerance = 25;
    public int chromaFeather = 10;
    public boolean smartBgCutout = false;

    // Full Non-Destructive Photo Adjustments per Image Layer (v2)
    public PhotoAdjustments adjustments = new PhotoAdjustments();

    // Non-destructive Retouch & Eraser strokes
    public List<EraserStroke> eraserStrokes = new ArrayList<>();
    public List<RetouchStroke> retouchStrokes = new ArrayList<>();

    public ImageStickerLayer() {
        this.name = "Sticker";
    }

    public static ImageStickerLayer createSticker(int stickerId) {
        ImageStickerLayer l = new ImageStickerLayer();
        l.sourceType = SOURCE_STICKER;
        l.stickerId = stickerId;
        l.name = (stickerId >= 0 && stickerId < STICKER_LABELS.length) ? STICKER_LABELS[stickerId] : "Sticker";
        return l;
    }

    public static ImageStickerLayer createFromFile(String path, float w, float h) {
        ImageStickerLayer l = new ImageStickerLayer();
        l.sourceType = SOURCE_FILE;
        l.imagePath = path;
        l.width = w;
        l.height = h;
        l.name = "Photo Layer";
        return l;
    }

    @Override
    public String getKind() {
        return KIND_IMAGE;
    }

    @Override
    public LayerItem duplicate() {
        try {
            ImageStickerLayer copy = fromJsonObject(toJson());
            copyBaseTo(copy);
            return copy;
        } catch (JSONException e) {
            return new ImageStickerLayer();
        }
    }

    @Override
    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        writeBaseJson(o);
        o.put("sourceType", sourceType);
        o.put("imagePath", imagePath);
        o.put("stickerId", stickerId);
        o.put("width", (double) width);
        o.put("height", (double) height);
        o.put("circularCrop", circularCrop);
        o.put("cropLeft", (double) cropLeft);
        o.put("cropTop", (double) cropTop);
        o.put("cropRight", (double) cropRight);
        o.put("cropBottom", (double) cropBottom);
        o.put("straightenDeg", (double) straightenDeg);
        o.put("flipH", flipH);
        o.put("flipV", flipV);
        o.put("strokeEnabled", strokeEnabled);
        o.put("strokeWidth", (double) strokeWidth);
        o.put("strokeColor", strokeColor);
        o.put("chromaEnabled", chromaEnabled);
        o.put("chromaColor", chromaColor);
        o.put("chromaTolerance", chromaTolerance);
        o.put("chromaFeather", chromaFeather);
        o.put("smartBgCutout", smartBgCutout);
        o.put("adjustments", adjustments.toJson());

        JSONArray esArr = new JSONArray();
        for (EraserStroke es : eraserStrokes) esArr.put(es.toJson());
        o.put("eraserStrokes", esArr);

        JSONArray rtArr = new JSONArray();
        for (RetouchStroke rs : retouchStrokes) rtArr.put(rs.toJson());
        o.put("retouchStrokes", rtArr);
        return o;
    }

    public static ImageStickerLayer fromJsonObject(JSONObject o) {
        ImageStickerLayer l = new ImageStickerLayer();
        l.readBaseJson(o);
        l.sourceType = o.optInt("sourceType", SOURCE_STICKER);
        l.imagePath = o.optString("imagePath", "");
        l.stickerId = o.optInt("stickerId", 0);
        l.width = (float) o.optDouble("width", 300.0);
        l.height = (float) o.optDouble("height", 300.0);
        l.circularCrop = o.optBoolean("circularCrop", false);
        l.cropLeft = (float) o.optDouble("cropLeft", 0.0);
        l.cropTop = (float) o.optDouble("cropTop", 0.0);
        l.cropRight = (float) o.optDouble("cropRight", 1.0);
        l.cropBottom = (float) o.optDouble("cropBottom", 1.0);
        l.straightenDeg = (float) o.optDouble("straightenDeg", 0.0);
        l.flipH = o.optBoolean("flipH", false);
        l.flipV = o.optBoolean("flipV", false);
        l.strokeEnabled = o.optBoolean("strokeEnabled", false);
        l.strokeWidth = (float) o.optDouble("strokeWidth", 6.0);
        l.strokeColor = o.optInt("strokeColor", 0xFFF4F1EA);
        l.chromaEnabled = o.optBoolean("chromaEnabled", false);
        l.chromaColor = o.optInt("chromaColor", 0xFFFFFFFF);
        l.chromaTolerance = o.optInt("chromaTolerance", 25);
        l.chromaFeather = o.optInt("chromaFeather", 10);
        l.smartBgCutout = o.optBoolean("smartBgCutout", false);

        if (o.has("adjustments")) {
            l.adjustments = PhotoAdjustments.fromJson(o.optJSONObject("adjustments"));
        } else {
            // Migrate legacy v1 brightness/contrast/saturation/hue fields seamlessly!
            l.adjustments.brightness = o.optInt("brightness", 0);
            l.adjustments.contrast = o.optInt("contrast", 0);
            l.adjustments.saturation = o.optInt("saturation", 0);
            l.adjustments.hue = o.optInt("hue", 0);
        }

        JSONArray esArr = o.optJSONArray("eraserStrokes");
        if (esArr != null) {
            for (int i = 0; i < esArr.length(); i++) {
                l.eraserStrokes.add(EraserStroke.fromJson(esArr.optJSONObject(i)));
            }
        }
        JSONArray rtArr = o.optJSONArray("retouchStrokes");
        if (rtArr != null) {
            for (int i = 0; i < rtArr.length(); i++) {
                l.retouchStrokes.add(RetouchStroke.fromJson(rtArr.optJSONObject(i)));
            }
        }
        l.markDirty();
        return l;
    }
}
