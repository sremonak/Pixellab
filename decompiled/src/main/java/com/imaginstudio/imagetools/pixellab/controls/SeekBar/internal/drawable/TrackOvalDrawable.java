package com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable;

import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;

public class TrackOvalDrawable extends StateDrawable {
    private RectF mRectF = new RectF();

    public TrackOvalDrawable(ColorStateList colorStateList) {
        super(colorStateList);
    }

    /* access modifiers changed from: package-private */
    public void doDraw(Canvas canvas, Paint paint) {
        this.mRectF.set(getBounds());
        canvas.drawOval(this.mRectF, paint);
    }
}
