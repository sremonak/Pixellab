package com.sremonak.pixelcraft.core.document;

import org.json.JSONException;
import org.json.JSONObject;

/**
 * Non-destructive Adjustment Layer (Curves, HSL, Color Wheels, LUT, Tone/Presence) with optional LayerMask.
 */
public class AdjustmentLayer extends LayerItem {
    public PhotoAdjustments adjustments = new PhotoAdjustments();

    public AdjustmentLayer() {
        this.name = "Color Grade Adjustment";
    }

    public AdjustmentLayer(String name) {
        this.name = name;
    }

    @Override
    public String getKind() {
        return KIND_ADJUSTMENT;
    }

    @Override
    public LayerItem duplicate() {
        AdjustmentLayer a = new AdjustmentLayer();
        copyBaseTo(a);
        a.adjustments = adjustments.copy();
        return a;
    }

    @Override
    public JSONObject toJson() throws JSONException {
        JSONObject o = new JSONObject();
        writeBaseJson(o);
        o.put("adjustments", adjustments.toJson());
        return o;
    }

    public static AdjustmentLayer fromJsonObject(JSONObject o) {
        AdjustmentLayer a = new AdjustmentLayer();
        a.readBaseJson(o);
        a.adjustments = PhotoAdjustments.fromJson(o.optJSONObject("adjustments"));
        return a;
    }
}
