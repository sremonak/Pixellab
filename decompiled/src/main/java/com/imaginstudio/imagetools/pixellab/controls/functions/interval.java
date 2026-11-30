package com.imaginstudio.imagetools.pixellab.controls.functions;

import com.imaginstudio.imagetools.pixellab.font.customTypeface;

public class interval {
    private baseInterval base;
    private int color = 0;
    private customTypeface font;

    public interval(int i, int i2) {
        this.base = new baseInterval(i, i2);
    }

    public interval(int i, int i2, int i3) {
        this.base = new baseInterval(i, i2);
        this.color = i3;
    }

    public interval(int i, int i2, customTypeface customtypeface) {
        this.base = new baseInterval(i, i2);
        this.font = customtypeface;
    }

    public int getEnd() {
        return this.base.getEnd();
    }

    public int getStart() {
        return this.base.getStart();
    }

    public baseInterval getBase() {
        return this.base;
    }

    public int getColor() {
        return this.color;
    }

    public void setBase(baseInterval baseinterval) {
        this.base = baseinterval;
    }

    public void setColor(int i) {
        this.color = i;
    }

    public customTypeface getFont() {
        return this.font;
    }

    public void setFont(customTypeface customtypeface) {
        this.font = customtypeface;
    }

    public void setStart(int i) {
        this.base.setStart(i);
    }

    /* access modifiers changed from: package-private */
    public interval copy() {
        interval interval = new interval(getStart(), getEnd());
        interval.setColor(getColor());
        interval.setFont(getFont());
        return interval;
    }
}
