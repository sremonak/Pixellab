package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import androidx.core.view.ViewCompat;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ImportedImageList;

public class ImageShowPick extends View implements ImportedImageList.OnImageListAction {
    float ballRadius = commonFuncs.dpToPx(15);
    RectF bounds = null;
    public int currColor = ViewCompat.MEASURED_STATE_MASK;
    ImportedImageList.ResImage currResImage = null;
    float dX = 0.0f;
    float dY = 0.0f;
    OnColorChange listener = null;
    PointF pickColorPoint = new PointF(0.0f, 0.0f);
    Paint pntBall;
    Paint pntBorder;
    Paint pntImage;
    Paint pntPoint;
    float previousX = 0.0f;
    float previousY = 0.0f;

    interface OnColorChange {
        void colorChanged(int i);
    }

    public void selected(ImportedImageList.ResImage resImage) {
        post(new ImageShowPick$$ExternalSyntheticLambda0(this, resImage));
    }

    /* access modifiers changed from: package-private */
    /* renamed from: lambda$selected$0$com-imaginstudio-imagetools-pixellab-controls-widgets-ImageShowPick  reason: not valid java name */
    public /* synthetic */ void m166xd5068c39(ImportedImageList.ResImage resImage) {
        RectF rectF = this.bounds;
        if (rectF != null) {
            this.currResImage = resImage.copyForDisplay(rectF);
            this.pickColorPoint.set(this.bounds.centerX(), this.bounds.centerY());
            updateCurrColor();
            invalidate();
        }
    }

    public void setListener(OnColorChange onColorChange) {
        this.listener = onColorChange;
    }

    public ImageShowPick(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        Paint paint = new Paint(1);
        this.pntImage = paint;
        paint.setFilterBitmap(true);
        Paint paint2 = new Paint(1);
        this.pntBall = paint2;
        paint2.setColor(Color.argb(50, 0, 0, 0));
        Paint paint3 = new Paint(1);
        this.pntBorder = paint3;
        paint3.setColor(Color.argb(200, 255, 255, 255));
        this.pntBorder.setStrokeWidth(commonFuncs.dpToPx(3));
        this.pntBorder.setStyle(Paint.Style.STROKE);
        Paint paint4 = new Paint(1);
        this.pntPoint = paint4;
        paint4.setColor(ViewCompat.MEASURED_STATE_MASK);
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (isInEditMode()) {
            canvas.drawColor(Color.parseColor("#f44336"));
        } else if (this.bounds != null) {
            ImportedImageList.ResImage resImage = this.currResImage;
            if (resImage != null) {
                resImage.draw(canvas);
            }
            canvas.drawCircle(this.pickColorPoint.x, this.pickColorPoint.y, this.ballRadius, this.pntBall);
            canvas.drawCircle(this.pickColorPoint.x, this.pickColorPoint.y, this.ballRadius, this.pntBorder);
            canvas.drawPoint(this.pickColorPoint.x, this.pickColorPoint.y, this.pntPoint);
        }
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        RectF rectF = new RectF(0.0f, 0.0f, (float) i, (float) i2);
        this.bounds = rectF;
        rectF.inset((float) commonFuncs.dpToPxInt(5), (float) commonFuncs.dpToPxInt(5));
    }

    private void updateCurrColor() {
        ImportedImageList.ResImage resImage = this.currResImage;
        if (resImage != null) {
            int colorAt = resImage.getColorAt(this.pickColorPoint.x, this.pickColorPoint.y);
            this.currColor = colorAt;
            OnColorChange onColorChange = this.listener;
            if (onColorChange != null) {
                onColorChange.colorChanged(colorAt);
            }
        }
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        ImportedImageList.ResImage resImage = this.currResImage;
        if (resImage == null || resImage.getImgArea() == null) {
            return false;
        }
        float max = Math.max(Math.min(motionEvent.getX(), (float) this.currResImage.getImgArea().right), (float) this.currResImage.getImgArea().left);
        float max2 = Math.max(Math.min(motionEvent.getY(), (float) this.currResImage.getImgArea().bottom), (float) this.currResImage.getImgArea().top);
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            this.pickColorPoint.x = max;
            this.pickColorPoint.y = max2;
            updateCurrColor();
            invalidate();
            this.dX = 0.0f;
            this.dY = 0.0f;
            this.previousX = max;
            this.previousY = max2;
            return true;
        } else if (actionMasked != 2) {
            return true;
        } else {
            float f = max - this.previousX;
            this.dX = f;
            float f2 = max2 - this.previousY;
            this.dY = f2;
            this.previousX = max;
            this.previousY = max2;
            this.pickColorPoint.offset(f, f2);
            updateCurrColor();
            invalidate();
            return true;
        }
    }
}
