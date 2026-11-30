package com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable;

import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Animatable;
import android.os.SystemClock;

public class ThumbDrawable extends StateDrawable implements Animatable {
    public static final int DEFAULT_SIZE_DP = 12;
    /* access modifiers changed from: private */
    public boolean mOpen;
    /* access modifiers changed from: private */
    public boolean mRunning;
    private final int mSize;
    private Runnable opener = new Runnable() {
        public void run() {
            boolean unused = ThumbDrawable.this.mOpen = true;
            ThumbDrawable.this.invalidateSelf();
            boolean unused2 = ThumbDrawable.this.mRunning = false;
        }
    };

    public void start() {
    }

    public ThumbDrawable(ColorStateList colorStateList, int i) {
        super(colorStateList);
        this.mSize = i;
    }

    public int getIntrinsicWidth() {
        return this.mSize;
    }

    public int getIntrinsicHeight() {
        return this.mSize;
    }

    public void doDraw(Canvas canvas, Paint paint) {
        if (!this.mOpen) {
            Rect bounds = getBounds();
            canvas.drawCircle((float) bounds.centerX(), (float) bounds.centerY(), (float) (this.mSize / 2), paint);
        }
    }

    public void animateToPressed() {
        scheduleSelf(this.opener, SystemClock.uptimeMillis() + 100);
        this.mRunning = true;
    }

    public void animateToNormal() {
        this.mOpen = false;
        this.mRunning = false;
        unscheduleSelf(this.opener);
        invalidateSelf();
    }

    public void stop() {
        animateToNormal();
    }

    public boolean isRunning() {
        return this.mRunning;
    }
}
