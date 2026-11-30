package com.sremonak.pixelcraft.core.document;

import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

import java.util.ArrayList;
import java.util.List;

/**
 * Non-destructive hierarchical Layer Group supporting group opacity, blend mode, mask, and child transforms.
 */
public class GroupLayer extends LayerItem {
    public List<LayerItem> children = new ArrayList<>();
    public boolean expanded = true;

    public GroupLayer() {
        this.name = "Layer Group";
    }

    public GroupLayer(String name) {
        this.name = name;
    }

    @Override
    public String getKind() {
        return KIND_GROUP;
    }

    @Override
    public LayerItem duplicate() {
        GroupLayer g = new GroupLayer();
        copyBaseTo(g);
        g.expanded = expanded;
        for (LayerItem child : children) {
            LayerItem cc = child.duplicate();
            cc.centerX -= 24f;
            cc.centerY -= 24f;
            g.children.add(cc);
        }
        return g;
    }

    @Override
    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        writeBaseJson(o);
        o.put("expanded", expanded);
        JSONArray arr = new JSONArray();
        for (LayerItem c : children) {
            arr.put(c.toJson());
        }
        o.put("children", arr);
        return o;
    }

    public static GroupLayer fromJsonObject(JSONObject o) {
        GroupLayer g = new GroupLayer();
        g.readBaseJson(o);
        g.expanded = o.optBoolean("expanded", true);
        JSONArray arr = o.optJSONArray("children");
        if (arr != null) {
            for (int i = 0; i < arr.length(); i++) {
                LayerItem c = LayerItem.fromJson(arr.optJSONObject(i));
                if (c != null) g.children.add(c);
            }
        }
        return g;
    }
}
