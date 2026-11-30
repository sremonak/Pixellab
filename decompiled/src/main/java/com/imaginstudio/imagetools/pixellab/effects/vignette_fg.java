package com.imaginstudio.imagetools.pixellab.effects;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Rect;
import android.graphics.Shader;
import android.util.AttributeSet;
import android.view.View;

public class vignette_fg extends View {
    int vignetteColorA = 170;
    int vignetteColorB = 0;
    int vignetteColorG = 0;
    int vignetteColorR = 0;

    /* access modifiers changed from: package-private */
    public void init() {
    }

    public vignette_fg(Context context) {
        super(context);
        init();
    }

    public vignette_fg(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        float[] fArr = new float[9];
        canvas.getMatrix().getValues(fArr);
        Math.max(1.0f, fArr[0]);
        Math.max(1.0f, fArr[4]);
        Paint paint = new Paint(1);
        int argb = Color.argb(this.vignetteColorA, this.vignetteColorR, this.vignetteColorG, this.vignetteColorB);
        int argb2 = Color.argb(0, this.vignetteColorR, this.vignetteColorG, this.vignetteColorB);
        Rect rect = new Rect(0, 0, getWidth(), getHeight());
        if (rect.width() >= 1 && rect.height() >= 1) {
            RadialGradient radialGradient = new RadialGradient((float) rect.centerX(), (float) rect.centerY(), (((float) Math.sqrt(Math.pow((double) rect.width(), 2.0d) + Math.pow((double) rect.height(), 2.0d))) / 2.0f) * 0.8f, new int[]{argb2, argb2, argb}, new float[]{0.0f, 0.7f, 1.0f}, Shader.TileMode.CLAMP);
            float max = (float) Math.max(getWidth(), getHeight());
            Matrix matrix = new Matrix();
            matrix.setScale(((float) getWidth()) / max, ((float) getHeight()) / max, (float) rect.centerX(), (float) rect.centerY());
            radialGradient.setLocalMatrix(matrix);
            paint.setShader(radialGradient);
            canvas.drawRect(0.0f, 0.0f, (float) getWidth(), (float) getHeight(), paint);
        }
    }

    public void setVignetteColor(int i) {
        this.vignetteColorB = Color.blue(i);
        this.vignetteColorR = Color.red(i);
        this.vignetteColorG = Color.green(i);
        invalidate();
    }

    public void setVignetteAlpha(int i) {
        this.vignetteColorA = i;
        invalidate();
    }

    public int getVignetteColor() {
        return Color.rgb(this.vignetteColorR, this.vignetteColorG, this.vignetteColorB);
    }

    public int getVignetteColorAlpha() {
        return this.vignetteColorA;
    }
}
