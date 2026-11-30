package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.graphics.Paint;
import android.os.Bundle;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.appStateConstants;

public class FillInfo {
    private int fill_color;
    private GradientMaker.GradientFill fill_gradient;
    private int fill_type;
    private Paint.Cap stroke_cap;
    private int stroke_color;
    private GradientMaker.GradientFill stroke_gradient;
    private int stroke_type;
    private int stroke_width;

    public FillInfo(int i, int i2, GradientMaker.GradientFill gradientFill, int i3, int i4, GradientMaker.GradientFill gradientFill2, int i5, Paint.Cap cap) {
        this.fill_type = i;
        this.fill_color = i2;
        this.fill_gradient = gradientFill;
        this.stroke_type = i3;
        this.stroke_color = i4;
        this.stroke_gradient = gradientFill2;
        this.stroke_width = i5;
        this.stroke_cap = cap;
    }

    @Deprecated
    public FillInfo() {
    }

    /* JADX WARNING: Illegal instructions before constructor call */
    public FillInfo(FillInfo fillInfo) {
        this(r1, r2, r3, r4, r5, r3, fillInfo.getStroke_width(), fillInfo.getStroke_cap());
        int fill_type2 = fillInfo.getFill_type();
        int fill_color2 = fillInfo.getFill_color();
        GradientMaker.GradientFill gradientFill = null;
        GradientMaker.GradientFill copy = fillInfo.getFill_gradient() != null ? fillInfo.getFill_gradient().copy() : null;
        int stroke_type2 = fillInfo.getStroke_type();
        int stroke_color2 = fillInfo.getStroke_color();
        gradientFill = fillInfo.getStroke_gradient() != null ? fillInfo.getStroke_gradient().copy() : gradientFill;
        GradientMaker.GradientFill gradientFill2 = copy;
    }

    /* access modifiers changed from: package-private */
    public Bundle toBundle() {
        Bundle bundle = new Bundle();
        bundle.putInt(appStateConstants.FILL_INFO_FILL_TYPE, this.fill_type);
        bundle.putInt(appStateConstants.FILL_INFO_FILL_COLOR, this.fill_color);
        bundle.putString(appStateConstants.FILL_INFO_FILL_GRADIENT, this.fill_gradient.convertToStringV2());
        bundle.putInt(appStateConstants.FILL_INFO_STROKE_TYPE, this.stroke_type);
        bundle.putInt(appStateConstants.FILL_INFO_STROKE_COLOR, this.stroke_color);
        bundle.putString(appStateConstants.FILL_INFO_STROKE_GRADIENT, this.stroke_gradient.convertToStringV2());
        bundle.putInt(appStateConstants.FILL_INFO_STROKE_WIDTH, this.stroke_width);
        bundle.putInt(appStateConstants.FILL_INFO_STROKE_CAP, this.stroke_cap == Paint.Cap.ROUND ? 0 : this.stroke_cap == Paint.Cap.BUTT ? 1 : 2);
        return bundle;
    }

    /* access modifiers changed from: package-private */
    public void fromBundle(Bundle bundle) {
        if (bundle != null) {
            int i = bundle.getInt(appStateConstants.FILL_INFO_STROKE_CAP, 0);
            this.stroke_cap = i == 0 ? Paint.Cap.ROUND : i == 1 ? Paint.Cap.BUTT : Paint.Cap.SQUARE;
            this.fill_type = bundle.getInt(appStateConstants.FILL_INFO_FILL_TYPE);
            this.fill_color = bundle.getInt(appStateConstants.FILL_INFO_FILL_COLOR);
            this.fill_gradient = new GradientMaker.GradientFill(bundle.getString(appStateConstants.FILL_INFO_FILL_GRADIENT));
            this.stroke_type = bundle.getInt(appStateConstants.FILL_INFO_STROKE_TYPE);
            this.stroke_color = bundle.getInt(appStateConstants.FILL_INFO_STROKE_COLOR);
            this.stroke_gradient = new GradientMaker.GradientFill(bundle.getString(appStateConstants.FILL_INFO_STROKE_GRADIENT));
            this.stroke_width = bundle.getInt(appStateConstants.FILL_INFO_STROKE_WIDTH);
        }
    }

    public int getFill_type() {
        return this.fill_type;
    }

    public void setFill_type(int i) {
        this.fill_type = i;
    }

    public int getFill_color() {
        return this.fill_color;
    }

    public void setFill_color(int i) {
        this.fill_color = i;
    }

    public GradientMaker.GradientFill getFill_gradient() {
        return this.fill_gradient;
    }

    public void setFill_gradient(GradientMaker.GradientFill gradientFill) {
        this.fill_gradient = gradientFill != null ? gradientFill.copy() : null;
    }

    public int getStroke_type() {
        return this.stroke_type;
    }

    public void setStroke_type(int i) {
        this.stroke_type = i;
    }

    public int getStroke_color() {
        return this.stroke_color;
    }

    public void setStroke_color(int i) {
        this.stroke_color = i;
    }

    public GradientMaker.GradientFill getStroke_gradient() {
        return this.stroke_gradient;
    }

    public void setStroke_gradient(GradientMaker.GradientFill gradientFill) {
        this.stroke_gradient = gradientFill != null ? gradientFill.copy() : null;
    }

    public int getStroke_width() {
        return this.stroke_width;
    }

    public void setStroke_width(int i) {
        this.stroke_width = i;
    }

    public Paint.Cap getStroke_cap() {
        return this.stroke_cap;
    }

    public void setStroke_cap(Paint.Cap cap) {
        this.stroke_cap = cap;
    }

    /* access modifiers changed from: package-private */
    public void applyCapOnPaint(Paint paint) {
        paint.setStrokeCap(this.stroke_cap);
        paint.setStrokeJoin(this.stroke_cap == Paint.Cap.ROUND ? Paint.Join.ROUND : this.stroke_cap == Paint.Cap.BUTT ? Paint.Join.BEVEL : Paint.Join.MITER);
    }

    /* access modifiers changed from: package-private */
    public FillInfo copy() {
        return new FillInfo(this);
    }
}
