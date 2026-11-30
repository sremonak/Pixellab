package com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable;

import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.drawable.Drawable;

public abstract class StateDrawable extends Drawable {
    private int mAlpha = 255;
    private int mCurrentColor;
    private final Paint mPaint;
    private ColorStateList mTintStateList;

    /* access modifiers changed from: package-private */
    public abstract void doDraw(Canvas canvas, Paint paint);

    public int getOpacity() {
        return -3;
    }

    public StateDrawable(ColorStateList colorStateList) {
        this.mTintStateList = colorStateList;
        this.mCurrentColor = colorStateList.getDefaultColor();
        this.mPaint = new Paint(1);
    }

    public boolean isStateful() {
        return this.mTintStateList.isStateful() || super.isStateful();
    }

    public boolean setState(int[] iArr) {
        return updateTint(iArr) || super.setState(iArr);
    }

    private boolean updateTint(int[] iArr) {
        int colorForState = this.mTintStateList.getColorForState(iArr, this.mCurrentColor);
        if (colorForState == this.mCurrentColor) {
            return false;
        }
        this.mCurrentColor = colorForState;
        invalidateSelf();
        return true;
    }

    public void draw(Canvas canvas) {
        this.mPaint.setColor(this.mCurrentColor);
        this.mPaint.setAlpha(modulateAlpha(Color.alpha(this.mCurrentColor)));
        doDraw(canvas, this.mPaint);
    }

    public void setColorStateList(ColorStateList colorStateList) {
        this.mTintStateList = colorStateList;
    }

    public void setAlpha(int i) {
        this.mAlpha = i;
        invalidateSelf();
    }

    /* access modifiers changed from: package-private */
    public int modulateAlpha(int i) {
        int i2 = this.mAlpha;
        return (i * (i2 + (i2 >> 7))) >> 8;
    }

    public int getAlpha() {
        return this.mAlpha;
    }

    public void setColorFilter(ColorFilter colorFilter) {
        this.mPaint.setColorFilter(colorFilter);
    }
}
