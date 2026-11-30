package com.sremonak.pixelcraft.model;

import android.graphics.Bitmap;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

public class ImageStickerLayer extends LayerItem {
    public static final int SOURCE_FILE = 0;
    public static final int SOURCE_STICKER = 1;

    public static final String[] STICKER_LABELS = new String[]{
            "Royal Crown",
            "Verified Badge",
            "Hot Flame",
            "Golden Trophy",
            "Sparkle Stars",
            "Thunder Bolt",
            "Cool Shades",
            "Neon Heart",
            "Sale Burst",
            "Space Rocket",
            "Polaroid Frame",
            "Music Note"
    };

    public static class EraserStroke {
        public float radius = 24f;
        public float feather = 6f;
        public List<float[]> points = new ArrayList<>(); // normalized [0..1] in image box

        public EraserStroke copy() {
            EraserStroke es = new EraserStroke();
            es.radius = radius;
            es.feather = feather;
            for (float[] pt : points) {
                es.points.add(new float[]{pt[0], pt[1]});
            }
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
    public boolean flipH = false;
    public boolean flipV = false;

    // Stroke border around image/sticker
    public boolean strokeEnabled = false;
    public float strokeWidth = 6f;
    public int strokeColor = 0xFFFFFFFF;

    // Erase Color (Chroma Key)
    public boolean chromaEnabled = false;
    public int chromaColor = 0xFFFFFFFF;
    public int chromaTolerance = 25; // 1..100
    public int chromaFeather = 10;   // 0..50

    // Per-layer color filters
    public int brightness = 0;
    public int contrast = 0;
    public int saturation = 0;
    public int hue = 0;

    // Touch eraser mask strokes
    public List<EraserStroke> eraserStrokes = new ArrayList<>();

    // Transient bitmap cache
    public transient Bitmap cachedRawBitmap;
    public transient Bitmap cachedProcessedBitmap;
    public transient int cachedProcessHash = 0;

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
        l.name = "Image";
        return l;
    }

    public void invalidateCache() {
        cachedProcessedBitmap = null;
        cachedProcessHash = 0;
    }

    @Override
    public String getKind() {
        return KIND_IMAGE;
    }

    @Override
    public LayerItem duplicate() {
        ImageStickerLayer copy = new ImageStickerLayer();
        copyBaseTo(copy);
        copy.sourceType = sourceType;
        copy.imagePath = imagePath;
        copy.stickerId = stickerId;
        copy.width = width;
        copy.height = height;
        copy.circularCrop = circularCrop;
        copy.cropLeft = cropLeft;
        copy.cropTop = cropTop;
        copy.cropRight = cropRight;
        copy.cropBottom = cropBottom;
        copy.flipH = flipH;
        copy.flipV = flipV;
        copy.strokeEnabled = strokeEnabled;
        copy.strokeWidth = strokeWidth;
        copy.strokeColor = strokeColor;
        copy.chromaEnabled = chromaEnabled;
        copy.chromaColor = chromaColor;
        copy.chromaTolerance = chromaTolerance;
        copy.chromaFeather = chromaFeather;
        copy.brightness = brightness;
        copy.contrast = contrast;
        copy.saturation = saturation;
        copy.hue = hue;
        for (EraserStroke es : eraserStrokes) {
            copy.eraserStrokes.add(es.copy());
        }
        return copy;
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
        o.put("flipH", flipH);
        o.put("flipV", flipV);
        o.put("strokeEnabled", strokeEnabled);
        o.put("strokeWidth", (double) strokeWidth);
        o.put("strokeColor", strokeColor);
        o.put("chromaEnabled", chromaEnabled);
        o.put("chromaColor", chromaColor);
        o.put("chromaTolerance", chromaTolerance);
        o.put("chromaFeather", chromaFeather);
        o.put("brightness", brightness);
        o.put("contrast", contrast);
        o.put("saturation", saturation);
        o.put("hue", hue);
        JSONArray esArr = new JSONArray();
        for (EraserStroke es : eraserStrokes) {
            esArr.put(es.toJson());
        }
        o.put("eraserStrokes", esArr);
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
        l.flipH = o.optBoolean("flipH", false);
        l.flipV = o.optBoolean("flipV", false);
        l.strokeEnabled = o.optBoolean("strokeEnabled", false);
        l.strokeWidth = (float) o.optDouble("strokeWidth", 6.0);
        l.strokeColor = o.optInt("strokeColor", 0xFFFFFFFF);
        l.chromaEnabled = o.optBoolean("chromaEnabled", false);
        l.chromaColor = o.optInt("chromaColor", 0xFFFFFFFF);
        l.chromaTolerance = o.optInt("chromaTolerance", 25);
        l.chromaFeather = o.optInt("chromaFeather", 10);
        l.brightness = o.optInt("brightness", 0);
        l.contrast = o.optInt("contrast", 0);
        l.saturation = o.optInt("saturation", 0);
        l.hue = o.optInt("hue", 0);
        JSONArray esArr = o.optJSONArray("eraserStrokes");
        if (esArr != null) {
            for (int i = 0; i < esArr.length(); i++) {
                l.eraserStrokes.add(EraserStroke.fromJson(esArr.optJSONObject(i)));
            }
        }
        return l;
    }
}
