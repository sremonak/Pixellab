package com.sremonak.pixelcraft.core.document;

public enum BlendMode {
    NORMAL("Normal"),
    MULTIPLY("Multiply"),
    SCREEN("Screen"),
    OVERLAY("Overlay"),
    SOFT_LIGHT("Soft Light"),
    HARD_LIGHT("Hard Light"),
    DARKEN("Darken"),
    LIGHTEN("Lighten"),
    COLOR_DODGE("Color Dodge"),
    COLOR_BURN("Color Burn"),
    DIFFERENCE("Difference"),
    EXCLUSION("Exclusion"),
    ADD("Linear Dodge (Add)"),
    XOR("XOR");

    public final String label;

    BlendMode(String label) {
        this.label = label;
    }

    public static BlendMode fromNameSafe(String name) {
        if (name == null) return NORMAL;
        for (BlendMode m : values()) {
            if (m.name().equalsIgnoreCase(name)) return m;
        }
        return NORMAL;
    }
}
