package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;

public class RadiusIndicator extends View {
    Rect bounds = null;
    Paint pnt;
    float radius = 5.0f;

    public RadiusIndicator(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        Paint paint = new Paint(1);
        this.pnt = paint;
        paint.setColor(Color.argb(230, 255, 255, 255));
        setOnTouchListener(new View.OnTouchListener() {
            public boolean onTouch(View view, MotionEvent motionEvent) {
                return true;
            }
        });
        setLayerType(1, (Paint) null);
    }

    /* access modifiers changed from: package-private */
    public void setRadius(float f) {
        this.radius = f;
        invalidate();
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.bounds = new Rect(0, 0, i, i2);
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.bounds != null) {
            canvas.drawCircle(((float) getWidth()) * 0.5f, ((float) getHeight()) * 0.5f, this.radius, this.pnt);
        }
    }

    public void setBlur(int i) {
        this.pnt.setMaskFilter(i != 0 ? new BlurMaskFilter((float) i, BlurMaskFilter.Blur.NORMAL) : null);
        invalidate();
    }
}
