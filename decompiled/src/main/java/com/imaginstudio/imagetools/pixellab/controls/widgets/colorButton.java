package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.util.TypedValue;
import androidx.appcompat.widget.AppCompatImageButton;
import androidx.core.view.ViewCompat;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.commonFuncs;

public class colorButton extends AppCompatImageButton {
    public static final int TYPE_COLOR = 1;
    public static final int TYPE_GRADIENT = 2;
    Drawable backgroundCheckers;
    Bitmap backgroundCheckersBitmap;
    int displayColor;
    GradientMaker.GradientFill displayGradient;
    public boolean isSquare = false;
    public colorChangeNotify mColorChangeNotify;
    String numberToViewStr = "1";
    boolean numberView = false;
    Paint pntCheckers = null;
    Paint pntText = new Paint(1);
    private boolean strokeEnabled = true;
    int strokeWidth = dpToPixels(1);
    Rect textArea = new Rect();
    private Rect textBounds = new Rect();
    int type;

    public interface colorChangeNotify {
        void colorDisplayChanged(int i);
    }

    public void disableStroke() {
        this.strokeEnabled = false;
    }

    public void setOnColorNotifyChange(colorChangeNotify colorchangenotify) {
        this.mColorChangeNotify = colorchangenotify;
    }

    public void toggleNumberView(boolean z) {
        this.numberView = z;
        invalidate();
    }

    public void setNumberToView(int i) {
        this.numberToViewStr = String.valueOf(i);
        invalidate();
    }

    public colorButton(Context context, int i, int i2, GradientMaker.GradientFill gradientFill, boolean z) {
        super(context);
        this.type = i;
        this.displayColor = i2;
        this.displayGradient = gradientFill != null ? gradientFill.copy() : null;
        setBackgroundDrawable((Drawable) null);
        this.isSquare = z;
        if (z) {
            this.backgroundCheckers = getResources().getDrawable(R.drawable.checkered_bg);
        } else {
            this.backgroundCheckersBitmap = BitmapFactory.decodeResource(context.getResources(), R.drawable.checkered);
            Paint paint = new Paint(1);
            this.pntCheckers = paint;
            paint.setFilterBitmap(true);
            this.pntCheckers.setDither(true);
            this.pntCheckers.setShader(new BitmapShader(this.backgroundCheckersBitmap, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT));
        }
        this.pntText.setTextAlign(Paint.Align.CENTER);
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        Rect rect = new Rect(0, 0, getWidth(), getHeight());
        Paint paint = new Paint(1);
        paint.setAlpha(255);
        if (!this.isSquare) {
            int i = this.type;
            if (i == 1) {
                paint.setColor(!this.numberView ? this.displayColor : commonFuncs.stripAlpha(this.displayColor));
            } else if (i == 2) {
                paint.setShader(this.displayGradient.getShader(rect));
            }
            if (!(this.backgroundCheckersBitmap == null || this.pntCheckers == null || !this.strokeEnabled)) {
                canvas.drawCircle(((float) getWidth()) / 2.0f, ((float) getHeight()) / 2.0f, (float) (rect.centerX() - (dpToPixels(2) * 2)), this.pntCheckers);
            }
            Paint paint2 = new Paint(1);
            paint2.setDither(true);
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setStrokeWidth((float) dpToPixels(2));
            paint2.setColor(ViewCompat.MEASURED_STATE_MASK);
            paint2.setAlpha(100);
            if (this.strokeEnabled) {
                canvas.drawCircle(((float) getWidth()) / 2.0f, ((float) getHeight()) / 2.0f, (float) (rect.centerX() - dpToPixels(2)), paint2);
            }
            canvas.drawCircle(((float) getWidth()) / 2.0f, ((float) getHeight()) / 2.0f, (float) (rect.centerX() - dpToPixels(2)), paint);
        } else {
            Rect rect2 = new Rect(rect);
            Paint paint3 = new Paint(1);
            paint3.setColor(-7829368);
            canvas.drawRect(rect, paint3);
            int i2 = this.strokeWidth;
            rect.inset(i2, i2);
            paint3.setColor(-3355444);
            canvas.drawRect(rect, paint3);
            int i3 = this.strokeWidth;
            rect.inset(i3, i3);
            int i4 = this.type;
            if (i4 == 1) {
                paint.setColor(!this.numberView ? this.displayColor : commonFuncs.stripAlpha(this.displayColor));
            } else if (i4 == 2) {
                paint.setShader(this.displayGradient.getShader(rect2));
            }
            this.backgroundCheckers.setBounds(rect);
            this.backgroundCheckers.draw(canvas);
            canvas.drawRect(rect, paint);
        }
        if (this.numberView) {
            this.pntText.setColor(commonFuncs.getContrastColor(this.displayColor));
            this.textBounds = commonFuncs.fitTextInRect(this.numberToViewStr, this.pntText, this.textArea);
            canvas.drawText(this.numberToViewStr, ((float) getWidth()) * 0.5f, this.textArea.exactCenterY() - this.textBounds.exactCenterY(), this.pntText);
        }
    }

    public int getType() {
        return this.type;
    }

    public void setType(int i) {
        this.type = i;
    }

    public GradientMaker.GradientFill getDisplayGradient() {
        return this.displayGradient;
    }

    public void setDisplayGradient(GradientMaker.GradientFill gradientFill) {
        this.displayGradient = gradientFill != null ? gradientFill.copy() : null;
    }

    public int getDisplayColor() {
        return this.displayColor;
    }

    public void setDisplayColor(int i) {
        this.displayColor = i;
        invalidate();
        colorChangeNotify colorchangenotify = this.mColorChangeNotify;
        if (colorchangenotify != null) {
            colorchangenotify.colorDisplayChanged(i);
        }
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        Rect rect = new Rect(0, 0, i, i2);
        this.textArea = rect;
        rect.inset((int) (((float) rect.width()) * 0.3f), (int) (((float) this.textArea.height()) * 0.3f));
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }
}
