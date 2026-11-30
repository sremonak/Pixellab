package com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable;

import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Paint;

public class TrackRectDrawable extends StateDrawable {
    public TrackRectDrawable(ColorStateList colorStateList) {
        super(colorStateList);
    }

    /* access modifiers changed from: package-private */
    public void doDraw(Canvas canvas, Paint paint) {
        canvas.drawRect(getBounds(), paint);
    }
}
