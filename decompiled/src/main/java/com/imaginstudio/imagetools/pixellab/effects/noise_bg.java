package com.imaginstudio.imagetools.pixellab.effects;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Shader;
import android.util.AttributeSet;
import android.view.View;
import java.io.IOException;
import java.io.InputStream;

public class noise_bg extends View {
    int effectAlpha = 50;
    int numberToRepeat = 7;
    Bitmap originalRes;

    public noise_bg(Context context) {
        super(context);
        init();
    }

    public noise_bg(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }

    /* access modifiers changed from: package-private */
    public void init() {
        this.originalRes = getBitmapFromAsset(getContext(), "effects/noise.png");
    }

    public int getEffectAlpha() {
        return this.effectAlpha;
    }

    public void setEffectAlpha(int i) {
        this.effectAlpha = i;
        invalidate();
    }

    public int getNumberToRepeat() {
        return this.numberToRepeat;
    }

    public void setNumberToRepeat(int i) {
        this.numberToRepeat = i;
        invalidate();
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        float[] fArr = new float[9];
        canvas.getMatrix().getValues(fArr);
        Math.max(1.0f, fArr[0]);
        Math.max(1.0f, fArr[4]);
        float max = (Math.max((float) getWidth(), (float) getHeight()) / ((float) this.numberToRepeat)) / ((float) this.originalRes.getWidth());
        Paint paint = new Paint(2);
        paint.setAlpha((int) (((float) this.effectAlpha) * 1.5f));
        Canvas canvas2 = canvas;
        canvas2.drawRect(0.0f, 0.0f, (float) getWidth(), (float) getHeight(), paint);
        BitmapShader bitmapShader = new BitmapShader(this.originalRes, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
        Matrix matrix = new Matrix();
        matrix.setScale(max, max);
        bitmapShader.setLocalMatrix(matrix);
        paint.setShader(bitmapShader);
        paint.setAlpha(this.effectAlpha);
        canvas2.drawRect(0.0f, 0.0f, (float) getWidth(), (float) getHeight(), paint);
    }

    private static Bitmap getBitmapFromAsset(Context context, String str) {
        try {
            InputStream open = context.getAssets().open(str);
            new BitmapFactory.Options().inDither = true;
            return BitmapFactory.decodeStream(open);
        } catch (IOException unused) {
            return null;
        }
    }
}
