package com.sremonak.pixelcraft.model;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

public class ProjectDocument {
    public int canvasWidth = 1280;
    public int canvasHeight = 1280;
    public CanvasBackground background = new CanvasBackground();
    public PostEffects effects = new PostEffects();
    public List<LayerItem> layers = new ArrayList<>();
    public String selectedLayerId = null;

    public LayerItem getSelectedLayer() {
        if (selectedLayerId == null) return null;
        for (LayerItem item : layers) {
            if (selectedLayerId.equals(item.id)) {
                return item;
            }
        }
        return null;
    }

    public void addLayer(LayerItem item) {
        layers.add(item);
        selectedLayerId = item.id;
    }

    public void removeLayer(String id) {
        for (int i = 0; i < layers.size(); i++) {
            if (layers.get(i).id.equals(id)) {
                layers.remove(i);
                break;
            }
        }
        if (id != null && id.equals(selectedLayerId)) {
            selectedLayerId = layers.isEmpty() ? null : layers.get(layers.size() - 1).id;
        }
    }

    public void bringToFront(String id) {
        for (int i = 0; i < layers.size(); i++) {
            if (layers.get(i).id.equals(id)) {
                LayerItem item = layers.remove(i);
                layers.add(item);
                return;
            }
        }
    }

    public void sendToBack(String id) {
        for (int i = 0; i < layers.size(); i++) {
            if (layers.get(i).id.equals(id)) {
                LayerItem item = layers.remove(i);
                layers.add(0, item);
                return;
            }
        }
    }

    public void moveLayerStep(String id, int delta) {
        for (int i = 0; i < layers.size(); i++) {
            if (layers.get(i).id.equals(id)) {
                int target = Math.max(0, Math.min(layers.size() - 1, i + delta));
                if (target != i) {
                    LayerItem item = layers.remove(i);
                    layers.add(target, item);
                }
                return;
            }
        }
    }

    public String toJsonString() {
        try {
            JSONObject root = new JSONObject();
            root.put("formatVersion", 1);
            root.put("canvasWidth", canvasWidth);
            root.put("canvasHeight", canvasHeight);
            root.put("background", background.toJson());
            root.put("effects", effects.toJson());
            root.put("selectedLayerId", selectedLayerId != null ? selectedLayerId : "");
            JSONArray arr = new JSONArray();
            for (LayerItem item : layers) {
                arr.put(item.toJson());
            }
            root.put("layers", arr);
            return root.toString();
        } catch (JSONException e) {
            return "{}";
        }
    }

    public static ProjectDocument fromJsonString(String json) throws JSONException {
        JSONObject root = new JSONObject(json);
        ProjectDocument doc = new ProjectDocument();
        doc.canvasWidth = Math.max(64, root.optInt("canvasWidth", 1280));
        doc.canvasHeight = Math.max(64, root.optInt("canvasHeight", 1280));
        doc.background = CanvasBackground.fromJson(root.optJSONObject("background"));
        doc.effects = PostEffects.fromJson(root.optJSONObject("effects"));
        JSONArray arr = root.optJSONArray("layers");
        if (arr != null) {
            for (int i = 0; i < arr.length(); i++) {
                LayerItem item = LayerItem.fromJson(arr.optJSONObject(i));
                if (item != null) {
                    doc.layers.add(item);
                }
            }
        }
        String sel = root.optString("selectedLayerId", "");
        doc.selectedLayerId = sel.isEmpty() ? null : sel;
        return doc;
    }

    // =========================================================================
    // Built-in Starter Scene Presets & One-Tap Text Styles
    // =========================================================================

    public static class ScenePreset {
        public final String title;
        public final String subtitle;
        public final int accentColor;
        public final int presetId;

        public ScenePreset(int presetId, String title, String subtitle, int accentColor) {
            this.presetId = presetId;
            this.title = title;
            this.subtitle = subtitle;
            this.accentColor = accentColor;
        }
    }

    public static ScenePreset[] getBuiltInPresets() {
        return new ScenePreset[]{
                new ScenePreset(0, "3D Studio Hero", "Perspective 3D + Vignette", 0xFF38BDF8),
                new ScenePreset(1, "বাংলা ৩ডি পোস্টার", "Hind Siliguri + Gold 3D", 0xFFF59E0B),
                new ScenePreset(2, "Keep Calm Poster", "Crown + Stacked Typography", 0xFFEF4444),
                new ScenePreset(3, "Classic Meme", "Top & Bottom Heavy Stroke", 0xFF22C55E),
                new ScenePreset(4, "Cyber Neon Glow", "Neon Grid + Outer Glow", 0xFFA855F7),
                new ScenePreset(5, "Gold Emboss Luxury", "Metallic Gradient + Bevel", 0xFFEAB308),
                new ScenePreset(6, "Curved Seal Badge", "Circular Arc Text + Star", 0xFF06B6D4),
                new ScenePreset(7, "Mirror Reflection", "Glossy Floor Reflection", 0xFF60A5FA),
                new ScenePreset(8, "YouTube Thumbnail", "16:9 1920x1080 Bold", 0xFFF43F5E),
                new ScenePreset(9, "Minimal Quote", "Warm Paper + Serif", 0xFF94A3B8),
                new ScenePreset(10, "Transparent Logo", "Alpha PNG Sticker/Logo", 0xFF10B981),
                new ScenePreset(11, "Blank Canvas", "Clean Empty Studio", 0xFF64748B)
        };
    }

    public static ProjectDocument buildPreset(int presetId) {
        ProjectDocument doc = new ProjectDocument();
        doc.canvasWidth = 1280;
        doc.canvasHeight = 1280;

        switch (presetId) {
            case 0: { // 3D Studio Hero
                doc.background.type = CanvasBackground.TYPE_PROCEDURAL;
                doc.background.proceduralIndex = 0;
                doc.effects.vignetteEnabled = true;
                doc.effects.vignetteIntensity = 55;
                doc.effects.stripesEnabled = true;
                doc.effects.stripesAlpha = 20;

                TextLayer t = new TextLayer("3D STUDIO");
                t.centerX = 640f;
                t.centerY = 640f;
                t.fontKey = "asset:Anton-Regular.ttf";
                t.textSize = 156f;
                t.fillType = TextLayer.FILL_GRADIENT;
                t.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFFFFFFF, 0xFF7DD3FC, 90f);
                t.strokeEnabled = true;
                t.strokeWidth = 8f;
                t.strokeColor = 0xFF0C4A6E;
                t.extrudeEnabled = true;
                t.extrudeMode = LayerItem.EXTRUDE_PERSPECTIVE;
                t.extrudeDepth = 36;
                t.extrudeDarken = 55;
                t.rotationX = 12f;
                t.rotationY = -14f;
                t.shadowEnabled = true;
                t.shadowRadius = 22f;
                t.shadowDy = 14f;
                t.shadowColor = 0xCC000000;
                doc.addLayer(t);
                break;
            }
            case 1: { // Bengali 3D Poster
                doc.background.type = CanvasBackground.TYPE_GRADIENT;
                doc.background.gradient = new GradientSpec(GradientSpec.MODE_RADIAL, 0xFF134E4A, 0xFF042F2E, 0f);
                doc.effects.vignetteEnabled = true;
                doc.effects.vignetteIntensity = 50;

                TextLayer t = new TextLayer("পিক্সেল ক্রাফট\nস্টুডিও");
                t.centerX = 640f;
                t.centerY = 620f;
                t.fontKey = "asset:HindSiliguri-Bold.ttf";
                t.textSize = 125f;
                t.fillType = TextLayer.FILL_GRADIENT;
                t.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFFDE047, 0xFFF59E0B, 90f);
                t.strokeEnabled = true;
                t.strokeWidth = 7f;
                t.strokeColor = 0xFF451A03;
                t.extrudeEnabled = true;
                t.extrudeMode = LayerItem.EXTRUDE_OBLIQUE;
                t.extrudeDepth = 24;
                t.extrudeObliqueAngle = 230;
                t.extrudeDarken = 55;
                t.shadowEnabled = true;
                t.shadowRadius = 18f;
                t.shadowDy = 10f;
                doc.addLayer(t);
                break;
            }
            case 2: { // Keep Calm Poster
                doc.background.type = CanvasBackground.TYPE_SOLID;
                doc.background.solidColor = 0xFFB91C1C;
                doc.effects.vignetteEnabled = true;
                doc.effects.vignetteIntensity = 40;

                ImageStickerLayer crown = ImageStickerLayer.createSticker(0);
                crown.centerX = 640f;
                crown.centerY = 250f;
                crown.width = 240f;
                crown.height = 240f;
                doc.addLayer(crown);

                TextLayer t = new TextLayer("KEEP\nCALM\nAND\nCREATE ART");
                t.centerX = 640f;
                t.centerY = 760f;
                t.fontKey = "asset:BebasNeue-Regular.ttf";
                t.textSize = 128f;
                t.textColor = 0xFFFFFFFF;
                t.letterSpacing = 0.06f;
                doc.addLayer(t);
                break;
            }
            case 3: { // Classic Meme
                doc.background.type = CanvasBackground.TYPE_PROCEDURAL;
                doc.background.proceduralIndex = 3;

                TextLayer top = new TextLayer("TOP MEME TEXT");
                top.centerX = 640f;
                top.centerY = 160f;
                top.fontKey = "asset:Anton-Regular.ttf";
                top.textSize = 108f;
                top.textColor = 0xFFFFFFFF;
                top.strokeEnabled = true;
                top.strokeWidth = 10f;
                top.strokeColor = 0xFF000000;
                doc.addLayer(top);

                TextLayer bot = new TextLayer("BOTTOM MEME TEXT");
                bot.centerX = 640f;
                bot.centerY = 1120f;
                bot.fontKey = "asset:Anton-Regular.ttf";
                bot.textSize = 108f;
                bot.textColor = 0xFFFFFFFF;
                bot.strokeEnabled = true;
                bot.strokeWidth = 10f;
                bot.strokeColor = 0xFF000000;
                doc.addLayer(bot);
                break;
            }
            case 4: { // Cyber Neon Glow
                doc.background.type = CanvasBackground.TYPE_PROCEDURAL;
                doc.background.proceduralIndex = 1;

                TextLayer t = new TextLayer("CYBER\nNEON");
                t.centerX = 640f;
                t.centerY = 640f;
                t.fontKey = "asset:Righteous-Regular.ttf";
                t.textSize = 148f;
                t.fillType = TextLayer.FILL_GRADIENT;
                t.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFF22D3EE, 0xFFF472B6, 45f);
                t.strokeEnabled = true;
                t.strokeWidth = 5f;
                t.strokeColor = 0xFFFFFFFF;
                t.shadowEnabled = true;
                t.shadowRadius = 38f;
                t.shadowDx = 0f;
                t.shadowDy = 0f;
                t.shadowColor = 0xFFD946EF;
                doc.addLayer(t);
                break;
            }
            case 5: { // Gold Emboss Luxury
                doc.background.type = CanvasBackground.TYPE_PROCEDURAL;
                doc.background.proceduralIndex = 4;
                doc.effects.vignetteEnabled = true;
                doc.effects.vignetteIntensity = 65;

                TextLayer t = new TextLayer("GOLD\nEDITION");
                t.centerX = 640f;
                t.centerY = 640f;
                t.fontKey = "asset:BebasNeue-Regular.ttf";
                t.textSize = 165f;
                t.fillType = TextLayer.FILL_GRADIENT;
                t.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFFEF08A, 0xFFB45309, 90f);
                t.embossEnabled = true;
                t.embossIntensity = 80;
                t.embossBevel = 38;
                t.extrudeEnabled = true;
                t.extrudeMode = LayerItem.EXTRUDE_PERSPECTIVE;
                t.extrudeDepth = 22;
                t.extrudeAutoColor = false;
                t.extrudeColor = 0xFF78350F;
                t.shadowEnabled = true;
                t.shadowRadius = 24f;
                t.shadowDy = 14f;
                doc.addLayer(t);
                break;
            }
            case 6: { // Curved Seal Badge
                doc.background.type = CanvasBackground.TYPE_GRADIENT;
                doc.background.gradient = new GradientSpec(GradientSpec.MODE_RADIAL, 0xFF1E293B, 0xFF090D16, 0f);

                ShapeLayer ring = new ShapeLayer(ShapeLayer.SHAPE_RING);
                ring.centerX = 640f;
                ring.centerY = 640f;
                ring.width = 720f;
                ring.height = 720f;
                ring.fillColor = 0xFF38BDF8;
                doc.addLayer(ring);

                TextLayer curved = new TextLayer("PREMIUM GRAPHIC STUDIO");
                curved.centerX = 640f;
                curved.centerY = 640f;
                curved.fontKey = "asset:BebasNeue-Regular.ttf";
                curved.textSize = 78f;
                curved.curveAngle = 200;
                curved.letterSpacing = 0.08f;
                curved.textColor = 0xFFFDE047;
                doc.addLayer(curved);

                ShapeLayer star = new ShapeLayer(ShapeLayer.SHAPE_STAR_5);
                star.centerX = 640f;
                star.centerY = 640f;
                star.width = 210f;
                star.height = 210f;
                star.fillType = 1;
                star.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFFDE047, 0xFFF59E0B, 90f);
                doc.addLayer(star);
                break;
            }
            case 7: { // Mirror Reflection
                doc.background.type = CanvasBackground.TYPE_GRADIENT;
                doc.background.gradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFF0F172A, 0xFF1E3A8A, 90f);

                TextLayer t = new TextLayer("REFLECT");
                t.centerX = 640f;
                t.centerY = 560f;
                t.fontKey = "asset:Righteous-Regular.ttf";
                t.textSize = 150f;
                t.fillType = TextLayer.FILL_GRADIENT;
                t.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFFFFFFF, 0xFF93C5FD, 90f);
                t.reflectionEnabled = true;
                t.reflectionGap = 10f;
                t.reflectionAlpha = 135;
                doc.addLayer(t);
                break;
            }
            case 8: { // YouTube Thumbnail 16:9
                doc.canvasWidth = 1920;
                doc.canvasHeight = 1080;
                doc.background.type = CanvasBackground.TYPE_PROCEDURAL;
                doc.background.proceduralIndex = 7;
                doc.effects.vignetteEnabled = true;

                ShapeLayer ribbon = new ShapeLayer(ShapeLayer.SHAPE_RIBBON);
                ribbon.centerX = 960f;
                ribbon.centerY = 260f;
                ribbon.width = 760f;
                ribbon.height = 150f;
                ribbon.fillColor = 0xFFEF4444;
                doc.addLayer(ribbon);

                TextLayer sub = new TextLayer("FULL TUTORIAL");
                sub.centerX = 960f;
                sub.centerY = 252f;
                sub.fontKey = "asset:BebasNeue-Regular.ttf";
                sub.textSize = 76f;
                sub.textColor = 0xFFFFFFFF;
                doc.addLayer(sub);

                TextLayer main = new TextLayer("EPIC 3D DESIGN!");
                main.centerX = 960f;
                main.centerY = 620f;
                main.fontKey = "asset:Bangers-Regular.ttf";
                main.textSize = 210f;
                main.fillType = TextLayer.FILL_GRADIENT;
                main.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFFDE047, 0xFFF97316, 90f);
                main.strokeEnabled = true;
                main.strokeWidth = 14f;
                main.strokeColor = 0xFF0F172A;
                main.extrudeEnabled = true;
                main.extrudeMode = LayerItem.EXTRUDE_OBLIQUE;
                main.extrudeDepth = 28;
                main.rotationZ = -4f;
                doc.addLayer(main);
                break;
            }
            case 9: { // Minimal Quote
                doc.background.type = CanvasBackground.TYPE_PROCEDURAL;
                doc.background.proceduralIndex = 6;

                TextLayer q = new TextLayer("“Simplicity is the\nultimate sophistication.”");
                q.centerX = 640f;
                q.centerY = 620f;
                q.fontKey = "asset:Pacifico-Regular.ttf";
                q.textSize = 84f;
                q.textColor = 0xFF1E293B;
                doc.addLayer(q);
                break;
            }
            case 10: { // Transparent Logo
                doc.background.type = CanvasBackground.TYPE_TRANSPARENT;

                ShapeLayer hex = new ShapeLayer(ShapeLayer.SHAPE_HEXAGON);
                hex.centerX = 640f;
                hex.centerY = 640f;
                hex.width = 620f;
                hex.height = 620f;
                hex.fillType = 1;
                hex.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFF0EA5E9, 0xFF6366F1, 45f);
                hex.strokeWidth = 14f;
                hex.strokeColor = 0xFFFFFFFF;
                hex.shadowEnabled = true;
                hex.shadowRadius = 24f;
                doc.addLayer(hex);

                TextLayer logo = new TextLayer("PRO");
                logo.centerX = 640f;
                logo.centerY = 640f;
                logo.fontKey = "asset:Anton-Regular.ttf";
                logo.textSize = 185f;
                logo.textColor = 0xFFFFFFFF;
                logo.extrudeEnabled = true;
                logo.extrudeDepth = 20;
                doc.addLayer(logo);
                break;
            }
            default: { // Blank Canvas
                doc.background.type = CanvasBackground.TYPE_SOLID;
                doc.background.solidColor = 0xFF1E293B;
                break;
            }
        }
        return doc;
    }

    public static void applyQuickTextStyle(TextLayer t, int styleIndex) {
        if (t == null) return;
        // Reset optional heavy flags before applying clean style
        t.boxEnabled = false;
        t.reflectionEnabled = false;
        t.embossEnabled = false;
        t.extrudeEnabled = false;
        t.shadowEnabled = false;
        t.strokeEnabled = false;

        switch (styleIndex) {
            case 0: // 3D Ice Pop
                t.fontKey = "asset:Bangers-Regular.ttf";
                t.fillType = TextLayer.FILL_GRADIENT;
                t.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFFFFFFF, 0xFF38BDF8, 90f);
                t.strokeEnabled = true;
                t.strokeWidth = 9f;
                t.strokeColor = 0xFF0C4A6E;
                t.extrudeEnabled = true;
                t.extrudeMode = LayerItem.EXTRUDE_OBLIQUE;
                t.extrudeDepth = 28;
                t.shadowEnabled = true;
                t.shadowRadius = 18f;
                break;
            case 1: // Royal Gold 3D
                t.fontKey = "asset:BebasNeue-Regular.ttf";
                t.fillType = TextLayer.FILL_GRADIENT;
                t.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFFEF08A, 0xFFD97706, 90f);
                t.embossEnabled = true;
                t.extrudeEnabled = true;
                t.extrudeMode = LayerItem.EXTRUDE_PERSPECTIVE;
                t.extrudeDepth = 26;
                t.extrudeAutoColor = false;
                t.extrudeColor = 0xFF78350F;
                t.shadowEnabled = true;
                t.shadowRadius = 22f;
                break;
            case 2: // Neon Magenta Glow
                t.fontKey = "asset:Righteous-Regular.ttf";
                t.fillType = TextLayer.FILL_SOLID;
                t.textColor = 0xFFFFFFFF;
                t.strokeEnabled = true;
                t.strokeWidth = 4f;
                t.strokeColor = 0xFFF472B6;
                t.shadowEnabled = true;
                t.shadowRadius = 36f;
                t.shadowDx = 0f;
                t.shadowDy = 0f;
                t.shadowColor = 0xFFEC4899;
                break;
            case 3: // Heavy Meme Impact
                t.fontKey = "asset:Anton-Regular.ttf";
                t.fillType = TextLayer.FILL_SOLID;
                t.textColor = 0xFFFFFFFF;
                t.strokeEnabled = true;
                t.strokeWidth = 11f;
                t.strokeColor = 0xFF000000;
                t.uppercase = true;
                break;
            case 4: // Modern Pill Badge
                t.fontKey = "asset:BebasNeue-Regular.ttf";
                t.fillType = TextLayer.FILL_SOLID;
                t.textColor = 0xFFFFFFFF;
                t.boxEnabled = true;
                t.boxFillType = TextLayer.FILL_GRADIENT;
                t.boxGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFF2563EB, 0xFF7C3AED, 0f);
                t.boxPadH = 34f;
                t.boxPadV = 18f;
                t.boxCornerRadius = 40f;
                break;
            case 5: // Glossy Mirror
                t.fontKey = "asset:Righteous-Regular.ttf";
                t.fillType = TextLayer.FILL_GRADIENT;
                t.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFFFFFFF, 0xFF60A5FA, 90f);
                t.reflectionEnabled = true;
                t.reflectionAlpha = 135;
                break;
            case 6: // Brush Script Sticker
                t.fontKey = "asset:Lobster-Regular.ttf";
                t.fillType = TextLayer.FILL_SOLID;
                t.textColor = 0xFFFB7185;
                t.strokeEnabled = true;
                t.strokeWidth = 12f;
                t.strokeColor = 0xFFFFFFFF;
                t.shadowEnabled = true;
                t.shadowRadius = 16f;
                t.shadowDy = 8f;
                break;
            case 7: // Emerald 3D Perspective
                t.fontKey = "asset:Anton-Regular.ttf";
                t.fillType = TextLayer.FILL_GRADIENT;
                t.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFF6EE7B7, 0xFF059669, 90f);
                t.extrudeEnabled = true;
                t.extrudeMode = LayerItem.EXTRUDE_PERSPECTIVE;
                t.extrudeDepth = 34;
                t.rotationY = -16f;
                t.rotationX = 8f;
                break;
        }
    }
}
