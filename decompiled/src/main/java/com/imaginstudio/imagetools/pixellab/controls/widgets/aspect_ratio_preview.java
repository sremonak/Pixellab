package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.View;

public class aspect_ratio_preview extends View {
    RectF bounds;
    int height = 1;
    int width = 1;

    public aspect_ratio_preview(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float min = Math.min(((float) getMeasuredWidth()) / ((float) this.width), ((float) getMeasuredHeight()) / ((float) this.height));
        this.bounds = new RectF(0.0f, 0.0f, min * ((float) this.width), ((float) this.height) * min);
        Rect rect = new Rect(0, 0, getMeasuredWidth(), getMeasuredHeight());
        this.bounds.offset(((float) rect.centerX()) - this.bounds.centerX(), ((float) rect.centerY()) - this.bounds.centerY());
        Paint paint = new Paint(1);
        paint.setColor(Color.parseColor("#ffc107"));
        canvas.drawRect(this.bounds, paint);
        paint.setStyle(Paint.Style.STROKE);
        paint.setStrokeWidth(dpToPixels(2));
        paint.setColor(Color.parseColor("#e91e63"));
        this.bounds.inset(dpToPixels(2) / 2.0f, dpToPixels(2) / 2.0f);
        canvas.drawRect(this.bounds, paint);
        paint.setStyle(Paint.Style.FILL);
    }

    /* access modifiers changed from: package-private */
    public float dpToPixels(int i) {
        return TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }

    public void setAspectX(int i) {
        this.width = i;
        invalidate();
    }

    public void setAspectY(int i) {
        this.height = i;
        invalidate();
    }

    public int getAspectX() {
        return this.width;
    }

    public int getAspectY() {
        return this.height;
    }
}
