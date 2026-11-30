package com.imaginstudio.imagetools.pixellab;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;

public class ColorPickerSlider extends View {
    static final int COMPONENT_ALPHA = 3;
    static final int COMPONENT_SATURATION = 1;
    static final int COMPONENT_VALUE = 2;
    float HandlePos = 50.0f;
    private float _xDelta;
    Drawable backgroundCheckers = getResources().getDrawable(R.drawable.checkered_bg);
    private int colorAlpha;
    private float colorHue;
    colorSliderEvent colorListener = null;
    private float colorSaturation;
    private float colorValue;
    int controlledComponent = 1;
    int handleRad = 0;

    public interface colorSliderEvent {
        void onColorChanged(float f);
    }

    public ColorPickerSlider(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
    }

    public void setColorListener(colorSliderEvent colorsliderevent) {
        this.colorListener = colorsliderevent;
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        float rawX = motionEvent.getRawX();
        int action = motionEvent.getAction() & 255;
        if (action == 0) {
            float convertToRelativePosition = convertToRelativePosition(motionEvent.getX() - ((float) this.handleRad));
            this.HandlePos = convertToRelativePosition;
            colorSliderEvent colorsliderevent = this.colorListener;
            if (colorsliderevent != null) {
                colorsliderevent.onColorChanged(convertToRelativePosition / 100.0f);
            }
            invalidate();
            this._xDelta = rawX - (motionEvent.getX() - ((float) this.handleRad));
            return true;
        } else if (action != 2) {
            return true;
        } else {
            float convertToRelativePosition2 = convertToRelativePosition(Math.max(Math.min(rawX - this._xDelta, ((float) getWidth()) - (((float) this.handleRad) * 2.0f)), 0.0f));
            this.HandlePos = convertToRelativePosition2;
            colorSliderEvent colorsliderevent2 = this.colorListener;
            if (colorsliderevent2 != null) {
                colorsliderevent2.onColorChanged(convertToRelativePosition2 / 100.0f);
            }
            invalidate();
            return true;
        }
    }

    public void setValue(float f) {
        this.HandlePos = f;
        invalidate();
    }

    public void setColor(int i, float[] fArr) {
        this.colorHue = fArr[0];
        float f = fArr[1];
        this.colorSaturation = f;
        float f2 = fArr[2];
        this.colorValue = f2;
        this.colorAlpha = i;
        int i2 = this.controlledComponent;
        if (i2 == 1) {
            setValue(f * 100.0f);
        } else if (i2 == 2) {
            setValue(f2 * 100.0f);
        } else if (i2 == 3) {
            setValue((((float) i) / 255.0f) * 100.0f);
        }
    }

    public void setColor(int i) {
        float[] fArr = new float[3];
        Color.colorToHSV(i, fArr);
        setColor(Color.alpha(i), fArr);
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        RectF rectF = new RectF(0.0f, 0.0f, (float) (getWidth() - (this.handleRad * 2)), (float) getHeight());
        Paint paint = new Paint(1);
        paint.setShader(getDisplayGradient(rectF.width()));
        canvas.translate((float) this.handleRad, 0.0f);
        Paint paint2 = new Paint(1);
        paint2.setColor(-7829368);
        canvas.drawRect(rectF, paint2);
        rectF.inset((float) dpToPixels(1), (float) dpToPixels(1));
        paint2.setColor(-3355444);
        canvas.drawRect(rectF, paint2);
        rectF.inset((float) dpToPixels(1), (float) dpToPixels(1));
        if (this.controlledComponent == 3) {
            this.backgroundCheckers.setBounds((int) rectF.left, (int) rectF.top, (int) rectF.right, (int) rectF.bottom);
            this.backgroundCheckers.draw(canvas);
        }
        canvas.drawRect(rectF, paint);
        float convertToAbsolutePosition = convertToAbsolutePosition(this.HandlePos);
        Paint paint3 = new Paint(1);
        paint3.setColor(-12303292);
        canvas.drawCircle(convertToAbsolutePosition, rectF.centerY(), (float) this.handleRad, paint3);
        paint3.setColor(-1);
        canvas.drawCircle(convertToAbsolutePosition, rectF.centerY(), (float) (this.handleRad - dpToPixels(1)), paint3);
    }

    /* access modifiers changed from: package-private */
    public LinearGradient getDisplayGradient(float f) {
        int i;
        int i2;
        int i3;
        int i4;
        int i5 = this.controlledComponent;
        if (i5 == 1) {
            i4 = Color.HSVToColor(new float[]{this.colorHue, 0.0f, this.colorValue});
            i3 = Color.HSVToColor(new float[]{this.colorHue, 1.0f, this.colorValue});
        } else if (i5 == 2) {
            i4 = Color.HSVToColor(new float[]{this.colorHue, this.colorSaturation, 0.0f});
            i3 = Color.HSVToColor(new float[]{this.colorHue, this.colorSaturation, 1.0f});
        } else if (i5 != 3) {
            i2 = 0;
            i = 0;
            return new LinearGradient(0.0f, 0.0f, f, 0.0f, i2, i, Shader.TileMode.CLAMP);
        } else {
            i4 = Color.HSVToColor(0, new float[]{this.colorHue, this.colorSaturation, this.colorValue});
            i3 = Color.HSVToColor(255, new float[]{this.colorHue, this.colorSaturation, this.colorValue});
        }
        i2 = i4;
        i = i3;
        return new LinearGradient(0.0f, 0.0f, f, 0.0f, i2, i, Shader.TileMode.CLAMP);
    }

    /* access modifiers changed from: package-private */
    public float convertToAbsolutePosition(float f) {
        return (f / 100.0f) * (((float) getWidth()) - (((float) this.handleRad) * 2.0f));
    }

    /* access modifiers changed from: package-private */
    public float clipVal(float f, float f2, float f3) {
        return Math.max(f2, Math.min(f, f3));
    }

    /* access modifiers changed from: package-private */
    public float convertToRelativePosition(float f) {
        return clipVal((f / (((float) getWidth()) - (((float) this.handleRad) * 2.0f))) * 100.0f, 0.0f, 100.0f);
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        this.handleRad = Math.min(i, i2) / 3;
    }

    public void initialize(int i, int i2) {
        this.controlledComponent = i2;
        setColor(i);
    }
}
