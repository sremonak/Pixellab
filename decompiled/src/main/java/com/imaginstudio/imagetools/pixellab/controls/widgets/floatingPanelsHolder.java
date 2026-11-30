package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.widget.FrameLayout;

public class floatingPanelsHolder extends FrameLayout {
    public boolean onTouchEvent(MotionEvent motionEvent) {
        return false;
    }

    public floatingPanelsHolder(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        new Drawable() {
            Paint pntGradient = new Paint(1);

            public int getOpacity() {
                return -3;
            }

            public void setAlpha(int i) {
            }

            public void setColorFilter(ColorFilter colorFilter) {
            }

            public void draw(Canvas canvas) {
                int width = canvas.getWidth();
                float f = (float) width;
                float f2 = f / 2.0f;
                float height = (float) canvas.getHeight();
                this.pntGradient.setShader(new RadialGradient(f2, 0.0f, Math.max(f2, height / 2.0f), Color.parseColor("#f6f6f6"), Color.parseColor("#161616"), Shader.TileMode.CLAMP));
                this.pntGradient.setAlpha(155);
                canvas.drawRect(0.0f, 0.0f, f, height, this.pntGradient);
            }
        };
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
    }
}
