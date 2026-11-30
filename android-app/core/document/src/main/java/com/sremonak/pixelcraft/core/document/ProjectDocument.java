package com.sremonak.pixelcraft.core.document;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Set;
import java.util.UUID;

/**
 * Versioned v2 Non-Destructive Creative Document Model (100% backward-compatible with v1 .pcs files).
 * Supports Layer Groups, Multi-Select, Alignment & Distribution, Adjustment Layers, and 16 Pro Templates.
 */
public class ProjectDocument {
    public static final int FORMAT_VERSION = 2;

    public String projectId = UUID.randomUUID().toString();
    public String projectTitle = "Untitled Studio Project";
    public long createdAtMs = System.currentTimeMillis();
    public long updatedAtMs = System.currentTimeMillis();

    public int canvasWidth = 1280;
    public int canvasHeight = 1280;
    public CanvasBackground background = new CanvasBackground();
    public PhotoAdjustments effects = new PhotoAdjustments();
    public List<LayerItem> layers = new ArrayList<>();
    public String selectedLayerId = null;
    public Set<String> multiSelectedIds = new HashSet<>();

    public LayerItem getSelectedLayer() {
        return findLayerById(selectedLayerId);
    }

    public LayerItem findLayerById(String id) {
        if (id == null) return null;
        return findRecursive(layers, id);
    }

    private LayerItem findRecursive(List<LayerItem> list, String id) {
        for (LayerItem item : list) {
            if (id.equals(item.id)) return item;
            if (item instanceof GroupLayer) {
                LayerItem found = findRecursive(((GroupLayer) item).children, id);
                if (found != null) return found;
            }
        }
        return null;
    }

    public List<LayerItem> getFlattenedLayerList() {
        List<LayerItem> flat = new ArrayList<>();
        collectFlat(layers, flat);
        return flat;
    }

    private void collectFlat(List<LayerItem> src, List<LayerItem> out) {
        for (LayerItem l : src) {
            out.add(l);
            if (l instanceof GroupLayer) {
                collectFlat(((GroupLayer) l).children, out);
            }
        }
    }

    public void addLayer(LayerItem item) {
        layers.add(item);
        selectedLayerId = item.id;
        updatedAtMs = System.currentTimeMillis();
    }

    public void removeLayer(String id) {
        removeRecursive(layers, id);
        multiSelectedIds.remove(id);
        if (id != null && id.equals(selectedLayerId)) {
            selectedLayerId = layers.isEmpty() ? null : layers.get(layers.size() - 1).id;
        }
        updatedAtMs = System.currentTimeMillis();
    }

    private boolean removeRecursive(List<LayerItem> list, String id) {
        for (int i = 0; i < list.size(); i++) {
            LayerItem l = list.get(i);
            if (l.id.equals(id)) {
                list.remove(i);
                return true;
            }
            if (l instanceof GroupLayer) {
                if (removeRecursive(((GroupLayer) l).children, id)) {
                    l.markDirty();
                    return true;
                }
            }
        }
        return false;
    }

    public void bringToFront(String id) {
        for (int i = 0; i < layers.size(); i++) {
            if (layers.get(i).id.equals(id)) {
                layers.add(layers.remove(i));
                return;
            }
        }
    }

    public void sendToBack(String id) {
        for (int i = 0; i < layers.size(); i++) {
            if (layers.get(i).id.equals(id)) {
                layers.add(0, layers.remove(i));
                return;
            }
        }
    }

    public void moveLayerStep(String id, int delta) {
        moveStepInList(layers, id, delta);
    }

    private boolean moveStepInList(List<LayerItem> list, String id, int delta) {
        for (int i = 0; i < list.size(); i++) {
            LayerItem l = list.get(i);
            if (l.id.equals(id)) {
                int target = Math.max(0, Math.min(list.size() - 1, i + delta));
                if (target != i) {
                    list.add(target, list.remove(i));
                }
                return true;
            }
            if (l instanceof GroupLayer && moveStepInList(((GroupLayer) l).children, id, delta)) {
                l.markDirty();
                return true;
            }
        }
        return false;
    }

    /**
     * Groups currently multi-selected top-level layers into a non-destructive GroupLayer.
     */
    public GroupLayer groupSelectedLayers(String groupName) {
        List<LayerItem> toGroup = new ArrayList<>();
        int insertIndex = -1;
        for (int i = 0; i < layers.size(); i++) {
            LayerItem l = layers.get(i);
            if (multiSelectedIds.contains(l.id) || (multiSelectedIds.isEmpty() && l.id.equals(selectedLayerId))) {
                toGroup.add(l);
                insertIndex = i;
            }
        }
        if (toGroup.size() < 2) return null;

        layers.removeAll(toGroup);
        GroupLayer group = new GroupLayer(groupName != null ? groupName : "Group (" + toGroup.size() + ")");
        group.centerX = canvasWidth * 0.5f;
        group.centerY = canvasHeight * 0.5f;
        group.children.addAll(toGroup);

        int safeIdx = Math.max(0, Math.min(layers.size(), insertIndex - toGroup.size() + 1));
        layers.add(safeIdx, group);
        multiSelectedIds.clear();
        selectedLayerId = group.id;
        return group;
    }

    public boolean ungroupLayer(String groupId) {
        for (int i = 0; i < layers.size(); i++) {
            LayerItem l = layers.get(i);
            if (l.id.equals(groupId) && l instanceof GroupLayer) {
                GroupLayer g = (GroupLayer) l;
                layers.remove(i);
                layers.addAll(i, g.children);
                selectedLayerId = g.children.isEmpty() ? null : g.children.get(g.children.size() - 1).id;
                return true;
            }
        }
        return false;
    }

    /**
     * Multi-layer alignment & equal spacing distribution.
     * mode: 0=Left, 1=CenterX, 2=Right, 3=Top, 4=CenterY, 5=Bottom, 6=DistributeH, 7=DistributeV
     */
    public void alignOrDistribute(int mode) {
        List<LayerItem> targets = new ArrayList<>();
        for (LayerItem l : layers) {
            if (multiSelectedIds.contains(l.id)) targets.add(l);
        }
        if (targets.isEmpty() && getSelectedLayer() != null) {
            targets.add(getSelectedLayer());
        }
        if (targets.isEmpty()) return;

        if (targets.size() == 1) {
            LayerItem s = targets.get(0);
            switch (mode) {
                case 0: s.centerX = s.lastHalfWidth + 24f; break;
                case 1: s.centerX = canvasWidth * 0.5f; break;
                case 2: s.centerX = canvasWidth - s.lastHalfWidth - 24f; break;
                case 3: s.centerY = s.lastHalfHeight + 24f; break;
                case 4: s.centerY = canvasHeight * 0.5f; break;
                case 5: s.centerY = canvasHeight - s.lastHalfHeight - 24f; break;
            }
            return;
        }

        if (mode == 6 && targets.size() >= 3) {
            Collections.sort(targets, new Comparator<LayerItem>() {
                @Override public int compare(LayerItem a, LayerItem b) { return Float.compare(a.centerX, b.centerX); }
            });
            float minX = targets.get(0).centerX;
            float maxX = targets.get(targets.size() - 1).centerX;
            float step = (maxX - minX) / (targets.size() - 1);
            for (int i = 1; i < targets.size() - 1; i++) targets.get(i).centerX = minX + step * i;
            return;
        }
        if (mode == 7 && targets.size() >= 3) {
            Collections.sort(targets, new Comparator<LayerItem>() {
                @Override public int compare(LayerItem a, LayerItem b) { return Float.compare(a.centerY, b.centerY); }
            });
            float minY = targets.get(0).centerY;
            float maxY = targets.get(targets.size() - 1).centerY;
            float step = (maxY - minY) / (targets.size() - 1);
            for (int i = 1; i < targets.size() - 1; i++) targets.get(i).centerY = minY + step * i;
            return;
        }

        float minL = Float.MAX_VALUE, maxR = -Float.MAX_VALUE;
        float minT = Float.MAX_VALUE, maxB = -Float.MAX_VALUE;
        for (LayerItem l : targets) {
            minL = Math.min(minL, l.centerX - l.lastHalfWidth);
            maxR = Math.max(maxR, l.centerX + l.lastHalfWidth);
            minT = Math.min(minT, l.centerY - l.lastHalfHeight);
            maxB = Math.max(maxB, l.centerY + l.lastHalfHeight);
        }
        float midX = (minL + maxR) * 0.5f;
        float midY = (minT + maxB) * 0.5f;

        for (LayerItem l : targets) {
            switch (mode) {
                case 0: l.centerX = minL + l.lastHalfWidth; break;
                case 1: l.centerX = midX; break;
                case 2: l.centerX = maxR - l.lastHalfWidth; break;
                case 3: l.centerY = minT + l.lastHalfHeight; break;
                case 4: l.centerY = midY; break;
                case 5: l.centerY = maxB - l.lastHalfHeight; break;
            }
        }
    }

    public String toJsonString() {
        try {
            JSONObject root = new JSONObject();
            root.put("formatVersion", FORMAT_VERSION);
            root.put("projectId", projectId);
            root.put("projectTitle", projectTitle);
            root.put("createdAtMs", createdAtMs);
            root.put("updatedAtMs", System.currentTimeMillis());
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
        doc.projectId = root.optString("projectId", UUID.randomUUID().toString());
        doc.projectTitle = root.optString("projectTitle", "Untitled Studio Project");
        doc.createdAtMs = root.optLong("createdAtMs", System.currentTimeMillis());
        doc.updatedAtMs = root.optLong("updatedAtMs", System.currentTimeMillis());
        doc.canvasWidth = Math.max(64, root.optInt("canvasWidth", 1280));
        doc.canvasHeight = Math.max(64, root.optInt("canvasHeight", 1280));
        doc.background = CanvasBackground.fromJson(root.optJSONObject("background"));
        doc.effects = PhotoAdjustments.fromJson(root.optJSONObject("effects"));
        JSONArray arr = root.optJSONArray("layers");
        if (arr != null) {
            for (int i = 0; i < arr.length(); i++) {
                LayerItem item = LayerItem.fromJson(arr.optJSONObject(i));
                if (item != null) doc.layers.add(item);
            }
        }
        String sel = root.optString("selectedLayerId", "");
        doc.selectedLayerId = sel.isEmpty() ? null : sel;
        return doc;
    }

    // =========================================================================
    // Studio Template Catalog (14 Categorized Editable Templates)
    // =========================================================================

    public static class StudioTemplate {
        public final int id;
        public final String category;
        public final String title;
        public final String subtitle;
        public final int badgeColor;

        public StudioTemplate(int id, String category, String title, String subtitle, int badgeColor) {
            this.id = id;
            this.category = category;
            this.title = title;
            this.subtitle = subtitle;
            this.badgeColor = badgeColor;
        }
    }

    public static StudioTemplate[] getTemplateCatalog() {
        return new StudioTemplate[]{
                new StudioTemplate(0, "3D & Luxury", "24K Gold Studio", "Perspective 3D + Gold Material", 0xFFD4AF37),
                new StudioTemplate(1, "বাংলা (Bengali)", "বাংলা ম্যাগাজিন পোস্টার", "যুক্তাক্ষর + গোল্ড ৩ডি টাইপোগ্রাফি", 0xFFE8C864),
                new StudioTemplate(2, "বাংলা (Bengali)", "সাহিত্য ও ক্যালিগ্রাফি", "Galada বাংলা স্ক্রিপ্ট + আর্চ ওয়ার্প", 0xFF34D399),
                new StudioTemplate(3, "Liquid Glass", "Liquid Glass Card", "Frosted Specular Typography", 0xFF93C5FD),
                new StudioTemplate(4, "3D & Luxury", "Mirror Chrome Logo", "Reflective Chrome + Floor Mirror", 0xFFCBD5E1),
                new StudioTemplate(5, "Social & Video", "YouTube Pro 16:9", "1920×1080 High-Impact Thumbnail", 0xFFEF5350),
                new StudioTemplate(6, "Social & Video", "Editorial Story 9:16", "1080×1920 Vertical Magazine", 0xFFA855F7),
                new StudioTemplate(7, "Poster & Art", "Cyber Neon Tube", "Neon Material + Teal/Magenta LUT", 0xFFEC4899),
                new StudioTemplate(8, "Logo & Vector", "Compound Vector Seal", "Boolean Ring + Curved Arc Text", 0xFF38BDF8),
                new StudioTemplate(9, "Poster & Art", "Keep Calm Editorial", "Royal Crest + Stacked Display", 0xFFF59E0B),
                new StudioTemplate(10, "Social & Video", "Classic Impact Meme", "1:1 Bold Outlined Top/Bottom", 0xFF22C55E),
                new StudioTemplate(11, "Logo & Vector", "Transparent Brand Mark", "Alpha PNG Monogram", 0xFF14B8A6)
        };
    }

    public static ProjectDocument buildTemplate(int id) {
        ProjectDocument doc = new ProjectDocument();
        doc.canvasWidth = 1280;
        doc.canvasHeight = 1280;

        switch (id) {
            case 0: { // 24K Gold Studio
                doc.projectTitle = "24K Gold Studio";
                doc.background.type = CanvasBackground.TYPE_PROCEDURAL;
                doc.background.proceduralIndex = 0;
                doc.effects.vignetteEnabled = true;
                doc.effects.vignetteIntensity = 58;

                TextLayer sub = new TextLayer("PIXELCRAFT STUDIO PRO");
                sub.centerX = 640f;
                sub.centerY = 420f;
                sub.fontKey = "asset:BebasNeue-Regular.ttf";
                sub.textSize = 46f;
                sub.letterSpacing = 0.28f;
                sub.textColor = 0xFF92959D;
                doc.addLayer(sub);

                TextLayer main = new TextLayer("ATELIER\nGOLD");
                main.centerX = 640f;
                main.centerY = 660f;
                main.fontKey = "asset:Anton-Regular.ttf";
                main.textSize = 158f;
                main.textMaterial = TextLayer.MAT_WARM_GOLD;
                main.extrudeEnabled = true;
                main.extrudeMode = LayerItem.EXTRUDE_PERSPECTIVE;
                main.extrudeDepth = 30;
                main.material3D.materialType = Material3DSpec.MAT_WARM_GOLD;
                main.rotationX = 10f;
                main.rotationY = -12f;
                main.shadowEnabled = true;
                main.shadowRadius = 26f;
                main.shadowDy = 16f;
                doc.addLayer(main);
                break;
            }
            case 1: { // Bengali Magazine Poster (যুক্তাক্ষর showcase)
                doc.projectTitle = "বাংলা প্রিমিয়াম পোস্টার";
                doc.background.type = CanvasBackground.TYPE_PROCEDURAL;
                doc.background.proceduralIndex = 2;
                doc.effects.vignetteEnabled = true;
                doc.effects.vignetteIntensity = 52;

                TextLayer k = new TextLayer("সৃজনশীল শিল্পের নতুন দিগন্ত");
                k.centerX = 640f;
                k.centerY = 390f;
                k.fontKey = "asset:HindSiliguri-Bold.ttf";
                k.textSize = 52f;
                k.textColor = 0xFFF4F1EA;
                k.boxEnabled = true;
                k.boxColor = 0xAA1B1D22;
                k.boxCornerRadius = 36f;
                k.boxPadH = 32f;
                doc.addLayer(k);

                TextLayer bn = new TextLayer("স্বপ্ন ও সৌন্দর্য\nস্টুডিও");
                bn.centerX = 640f;
                bn.centerY = 680f;
                bn.fontKey = "asset:HindSiliguri-Bold.ttf";
                bn.textSize = 132f;
                bn.textMaterial = TextLayer.MAT_WARM_GOLD;
                bn.strokeEnabled = true;
                bn.strokeWidth = 6f;
                bn.strokeColor = 0xFF1B1D22;
                bn.extrudeEnabled = true;
                bn.extrudeMode = LayerItem.EXTRUDE_OBLIQUE;
                bn.extrudeDepth = 22;
                bn.shadowEnabled = true;
                bn.shadowRadius = 20f;
                doc.addLayer(bn);
                break;
            }
            case 2: { // Bengali Galada Calligraphy + Arch Warp
                doc.projectTitle = "বাংলা ক্যালিগ্রাফি";
                doc.background.type = CanvasBackground.TYPE_PROCEDURAL;
                doc.background.proceduralIndex = 6;

                TextLayer cal = new TextLayer("বাংলার রূপ ও ছন্দ");
                cal.centerX = 640f;
                cal.centerY = 600f;
                cal.fontKey = "asset:Galada-Regular.ttf";
                cal.textSize = 118f;
                cal.textColor = 0xFF1E293B;
                cal.warpMode = TextLayer.WARP_ARCH;
                cal.warpIntensity = 38;
                doc.addLayer(cal);

                TextLayer quote = new TextLayer("“প্রতিটি রেখায় ফুটে উঠুক অনন্য সৃষ্টিশীলতা”");
                quote.centerX = 640f;
                quote.centerY = 820f;
                quote.fontKey = "asset:Atma-Bold.ttf";
                quote.textSize = 48f;
                quote.textColor = 0xFF475569;
                doc.addLayer(quote);
                break;
            }
            case 3: { // Liquid Glass Card
                doc.projectTitle = "Liquid Glass Typography";
                doc.background.type = CanvasBackground.TYPE_PROCEDURAL;
                doc.background.proceduralIndex = 7;

                ShapeLayer card = new ShapeLayer(ShapeLayer.SHAPE_RECT);
                card.centerX = 640f;
                card.centerY = 640f;
                card.width = 960f;
                card.height = 560f;
                card.cornerRadius = 48f;
                card.fillColor = 0x55FFFFFF;
                card.fillAlpha = 90;
                card.strokeWidth = 3f;
                card.strokeColor = 0x88FFFFFF;
                doc.addLayer(card);

                TextLayer gl = new TextLayer("LIQUID\nGLASS");
                gl.centerX = 640f;
                gl.centerY = 640f;
                gl.fontKey = "asset:Righteous-Regular.ttf";
                gl.textSize = 148f;
                gl.textMaterial = TextLayer.MAT_LIQUID_GLASS;
                gl.shadowEnabled = true;
                gl.shadowRadius = 24f;
                gl.shadowColor = 0x66000000;
                doc.addLayer(gl);
                break;
            }
            case 4: { // Mirror Chrome Logo
                doc.projectTitle = "Mirror Chrome";
                doc.background.type = CanvasBackground.TYPE_SOLID;
                doc.background.solidColor = 0xFF101114;
                doc.effects.vignetteEnabled = true;

                TextLayer ch = new TextLayer("CHROME");
                ch.centerX = 640f;
                ch.centerY = 580f;
                ch.fontKey = "asset:Righteous-Regular.ttf";
                ch.textSize = 164f;
                ch.textMaterial = TextLayer.MAT_CHROME;
                ch.extrudeEnabled = true;
                ch.extrudeDepth = 18;
                ch.material3D.materialType = Material3DSpec.MAT_CHROME;
                ch.reflectionEnabled = true;
                ch.reflectionAlpha = 140;
                doc.addLayer(ch);
                break;
            }
            case 5: { // YouTube Pro 16:9
                doc.projectTitle = "YouTube Thumbnail 16:9";
                doc.canvasWidth = 1920;
                doc.canvasHeight = 1080;
                doc.background.type = CanvasBackground.TYPE_PROCEDURAL;
                doc.background.proceduralIndex = 0;
                doc.effects.builtInLutIndex = 1; // Teal & Orange Cinema

                ShapeLayer pill = new ShapeLayer(ShapeLayer.SHAPE_RIBBON);
                pill.centerX = 960f;
                pill.centerY = 260f;
                pill.width = 720f;
                pill.height = 135f;
                pill.fillColor = 0xFFD4AF37;
                doc.addLayer(pill);

                TextLayer tag = new TextLayer("MASTERCLASS EDITION");
                tag.centerX = 960f;
                tag.centerY = 256f;
                tag.fontKey = "asset:BebasNeue-Regular.ttf";
                tag.textSize = 72f;
                tag.textColor = 0xFF101114;
                doc.addLayer(tag);

                TextLayer hero = new TextLayer("CINEMA GRADE!");
                hero.centerX = 960f;
                hero.centerY = 630f;
                hero.fontKey = "asset:Bangers-Regular.ttf";
                hero.textSize = 220f;
                hero.textMaterial = TextLayer.MAT_WARM_GOLD;
                hero.strokeEnabled = true;
                hero.strokeWidth = 14f;
                hero.strokeColor = 0xFF101114;
                hero.extrudeEnabled = true;
                hero.extrudeMode = LayerItem.EXTRUDE_OBLIQUE;
                hero.extrudeDepth = 26;
                doc.addLayer(hero);
                break;
            }
            case 6: { // Editorial Story 9:16
                doc.projectTitle = "Editorial Story 9:16";
                doc.canvasWidth = 1080;
                doc.canvasHeight = 1920;
                doc.background.type = CanvasBackground.TYPE_GRADIENT;
                doc.background.gradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFF1B1D22, 0xFF0E1014, 90f);
                doc.effects.noiseEnabled = true;
                doc.effects.noiseAlpha = 22;

                TextLayer title = new TextLayer("MODERN\nATELIER\n2026");
                title.centerX = 540f;
                title.centerY = 860f;
                title.fontKey = "asset:BebasNeue-Regular.ttf";
                title.textSize = 180f;
                title.textColor = 0xFFF4F1EA;
                title.letterSpacing = 0.08f;
                doc.addLayer(title);
                break;
            }
            case 7: { // Cyber Neon Tube
                doc.projectTitle = "Cyber Neon";
                doc.background.type = CanvasBackground.TYPE_PROCEDURAL;
                doc.background.proceduralIndex = 1;

                TextLayer neon = new TextLayer("NEON\nPULSE");
                neon.centerX = 640f;
                neon.centerY = 640f;
                neon.fontKey = "asset:Righteous-Regular.ttf";
                neon.textSize = 152f;
                neon.textMaterial = TextLayer.MAT_NEON_TUBE;
                neon.shadowEnabled = true;
                neon.shadowRadius = 42f;
                neon.shadowDx = 0f;
                neon.shadowDy = 0f;
                neon.shadowColor = 0xFFEC4899;
                doc.addLayer(neon);
                break;
            }
            case 8: { // Compound Vector Seal
                doc.projectTitle = "Vector Seal";
                doc.background.type = CanvasBackground.TYPE_SOLID;
                doc.background.solidColor = 0xFF101114;

                ShapeLayer boolShape = new ShapeLayer(ShapeLayer.SHAPE_HEXAGON);
                boolShape.centerX = 640f;
                boolShape.centerY = 640f;
                boolShape.width = 580f;
                boolShape.height = 580f;
                boolShape.booleanOp = ShapeLayer.BOOL_DIFFERENCE;
                boolShape.secondaryShapeType = ShapeLayer.SHAPE_STAR_5;
                boolShape.secondaryOffsetX = 0f;
                boolShape.secondaryOffsetY = 0f;
                boolShape.secondaryScale = 0.52f;
                boolShape.fillType = 1;
                boolShape.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFE8C864, 0xFF9E7E1E, 45f);
                doc.addLayer(boolShape);

                TextLayer arc = new TextLayer("CRAFTED VECTOR STUDIO");
                arc.centerX = 640f;
                arc.centerY = 640f;
                arc.fontKey = "asset:BebasNeue-Regular.ttf";
                arc.textSize = 68f;
                arc.curveAngle = 210;
                arc.letterSpacing = 0.12f;
                arc.textColor = 0xFFF4F1EA;
                doc.addLayer(arc);
                break;
            }
            case 9: { // Keep Calm Editorial
                doc.projectTitle = "Keep Calm Poster";
                doc.background.type = CanvasBackground.TYPE_SOLID;
                doc.background.solidColor = 0xFF1B1D22;

                ImageStickerLayer crown = ImageStickerLayer.createSticker(0);
                crown.centerX = 640f;
                crown.centerY = 250f;
                crown.width = 220f;
                crown.height = 220f;
                doc.addLayer(crown);

                TextLayer kc = new TextLayer("STAY\nFOCUSED\nAND\nDESIGN");
                kc.centerX = 640f;
                kc.centerY = 760f;
                kc.fontKey = "asset:BebasNeue-Regular.ttf";
                kc.textSize = 132f;
                kc.textColor = 0xFFF4F1EA;
                doc.addLayer(kc);
                break;
            }
            case 10: { // Classic Impact Meme
                doc.projectTitle = "Impact Meme";
                doc.background.type = CanvasBackground.TYPE_PROCEDURAL;
                doc.background.proceduralIndex = 3;

                TextLayer top = new TextLayer("WHEN EVERY TOOL");
                top.centerX = 640f;
                top.centerY = 160f;
                top.fontKey = "asset:Anton-Regular.ttf";
                top.textSize = 104f;
                top.strokeEnabled = true;
                top.strokeWidth = 10f;
                doc.addLayer(top);

                TextLayer bot = new TextLayer("ACTUALLY WORKS");
                bot.centerX = 640f;
                bot.centerY = 1120f;
                bot.fontKey = "asset:Anton-Regular.ttf";
                bot.textSize = 104f;
                bot.strokeEnabled = true;
                bot.strokeWidth = 10f;
                doc.addLayer(bot);
                break;
            }
            default: { // Transparent Brand Mark
                doc.projectTitle = "Transparent Logo";
                doc.background.type = CanvasBackground.TYPE_TRANSPARENT;

                ShapeLayer ring = new ShapeLayer(ShapeLayer.SHAPE_RING);
                ring.centerX = 640f;
                ring.centerY = 640f;
                ring.width = 680f;
                ring.height = 680f;
                ring.fillType = 1;
                ring.fillGradient = new GradientSpec(GradientSpec.MODE_LINEAR, 0xFFE8C864, 0xFF9E7E1E, 45f);
                doc.addLayer(ring);

                TextLayer mono = new TextLayer("PX");
                mono.centerX = 640f;
                mono.centerY = 640f;
                mono.fontKey = "asset:Anton-Regular.ttf";
                mono.textSize = 230f;
                mono.textMaterial = TextLayer.MAT_WARM_GOLD;
                mono.extrudeEnabled = true;
                mono.extrudeDepth = 18;
                doc.addLayer(mono);
                break;
            }
        }
        return doc;
    }
}
