package com.imaginstudio.imagetools.pixellab.TextObject;

import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Region;

public class superCanvas extends Canvas {
    public boolean clipRect(float f, float f2, float f3, float f4) {
        return false;
    }

    public boolean clipRect(float f, float f2, float f3, float f4, Region.Op op) {
        return false;
    }

    public boolean clipRect(int i, int i2, int i3, int i4) {
        return false;
    }

    public boolean clipRect(Rect rect) {
        return false;
    }

    public boolean clipRect(Rect rect, Region.Op op) {
        return false;
    }

    public boolean clipRect(RectF rectF) {
        return false;
    }

    public boolean clipRect(RectF rectF, Region.Op op) {
        return false;
    }

    public superCanvas(Bitmap bitmap) {
        super(bitmap);
    }

    public superCanvas() {
    }
}
