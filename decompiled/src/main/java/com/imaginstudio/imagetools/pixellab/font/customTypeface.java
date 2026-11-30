package com.imaginstudio.imagetools.pixellab.font;

import android.graphics.Typeface;

public class customTypeface {
    String path;
    Typeface typeface;

    public customTypeface(String str, Typeface typeface2) {
        Typeface typeface3 = Typeface.DEFAULT;
        this.path = str;
        this.typeface = typeface2;
    }

    public String getPath() {
        return this.path;
    }

    public Typeface getTypeface() {
        return this.typeface;
    }
}
