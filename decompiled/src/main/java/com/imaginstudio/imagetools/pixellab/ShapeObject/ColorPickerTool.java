package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Point;
import android.graphics.RectF;
import android.graphics.Region;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;

public class ColorPickerTool extends View {
    int currPickedColor = -1;
    Paint drawingPaint = new Paint(1);
    int handleRad = dpToPixels(10);
    int margin = dpToPixels(10);
    Point pickedColorCoordinates = new Point(0, 0);
    int previewRad = dpToPixels(25);
    RectF shapeArea;
    ShapeComponent shapeReference;

    public ColorPickerTool(Context context) {
        super(context);
        setLayerType(1, (Paint) null);
    }

    public void enable(RectF rectF, ShapeComponent shapeComponent) {
        RectF rectF2 = new RectF();
        this.shapeArea = rectF2;
        rectF2.set(rectF);
        this.shapeReference = shapeComponent;
        this.pickedColorCoordinates.set((int) rectF.centerX(), (int) rectF.centerY());
        this.currPickedColor = getPixelColor(this.pickedColorCoordinates.x, this.pickedColorCoordinates.y);
        setVisibility(0);
        ShapeComponent shapeComponent2 = this.shapeReference;
        if (shapeComponent2 != null) {
            shapeComponent2.tempDisableRotations(true, true, true);
        }
    }

    public void disable() {
        this.shapeArea = null;
        setVisibility(8);
        ShapeComponent shapeComponent = this.shapeReference;
        if (shapeComponent != null) {
            shapeComponent.restoreRotations();
        }
        this.shapeReference = null;
    }

    /* access modifiers changed from: package-private */
    public int getPixelColor(int i, int i2) {
        RectF rectF;
        ShapeComponent shapeComponent = this.shapeReference;
        if (shapeComponent == null || (rectF = this.shapeArea) == null) {
            return 0;
        }
        return shapeComponent.getColorAt(i - ((int) rectF.left), i2 - ((int) this.shapeArea.top));
    }

    public int getPickedColor() {
        return this.currPickedColor;
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        canvas.save();
        Paint paint = new Paint();
        paint.setColor(-1);
        paint.setAlpha(100);
        canvas.clipRect(this.shapeArea, Region.Op.DIFFERENCE);
        Canvas canvas2 = canvas;
        canvas2.drawRect(0.0f, 0.0f, (float) getWidth(), (float) getHeight(), paint);
        canvas2.restore();
        this.drawingPaint.setDither(true);
        if (this.shapeReference != null) {
            this.drawingPaint.setColor(Color.argb(150, 0, 0, 0));
            canvas2.drawPoint((float) this.pickedColorCoordinates.x, (float) this.pickedColorCoordinates.y, this.drawingPaint);
            this.drawingPaint.setStyle(Paint.Style.STROKE);
            this.drawingPaint.setStrokeWidth((float) dpToPixels(3));
            canvas2.drawCircle((float) this.pickedColorCoordinates.x, (float) this.pickedColorCoordinates.y, (float) this.handleRad, this.drawingPaint);
            this.drawingPaint.setColor(Color.argb(150, 255, 255, 255));
            this.drawingPaint.setStrokeWidth((float) dpToPixels(2));
            canvas2.drawCircle((float) this.pickedColorCoordinates.x, (float) this.pickedColorCoordinates.y, (float) this.handleRad, this.drawingPaint);
            this.drawingPaint.setStyle(Paint.Style.FILL);
            this.drawingPaint.setColor(Color.argb(100, 255, 255, 255));
            canvas2.drawCircle((float) this.pickedColorCoordinates.x, (float) this.pickedColorCoordinates.y, (float) this.handleRad, this.drawingPaint);
            if (!drawToBottom()) {
                this.drawingPaint.setColor(Color.argb(100, 0, 0, 0));
                this.drawingPaint.setStyle(Paint.Style.STROKE);
                this.drawingPaint.setStrokeWidth((float) dpToPixels(5));
                int i = (this.pickedColorCoordinates.y - this.handleRad) - this.margin;
                int i2 = this.previewRad;
                canvas2.drawCircle((float) this.pickedColorCoordinates.x, (float) (i - i2), (float) i2, this.drawingPaint);
                this.drawingPaint.setColor(Color.argb(150, 255, 255, 255));
                this.drawingPaint.setStrokeWidth((float) dpToPixels(2));
                int i3 = (this.pickedColorCoordinates.y - this.handleRad) - this.margin;
                int i4 = this.previewRad;
                canvas2.drawCircle((float) this.pickedColorCoordinates.x, (float) (i3 - i4), (float) i4, this.drawingPaint);
                this.drawingPaint.setStyle(Paint.Style.FILL);
                this.drawingPaint.setColor(this.currPickedColor);
                int i5 = (this.pickedColorCoordinates.y - this.handleRad) - this.margin;
                int i6 = this.previewRad;
                canvas2.drawCircle((float) this.pickedColorCoordinates.x, (float) (i5 - i6), (float) i6, this.drawingPaint);
                return;
            }
            this.drawingPaint.setStyle(Paint.Style.STROKE);
            this.drawingPaint.setColor(Color.argb(100, 0, 0, 0));
            this.drawingPaint.setStrokeWidth((float) dpToPixels(5));
            int i7 = this.pickedColorCoordinates.y + this.handleRad + this.margin;
            int i8 = this.previewRad;
            canvas2.drawCircle((float) this.pickedColorCoordinates.x, (float) (i7 + i8), (float) i8, this.drawingPaint);
            this.drawingPaint.setColor(Color.argb(150, 255, 255, 255));
            this.drawingPaint.setStrokeWidth((float) dpToPixels(2));
            int i9 = this.pickedColorCoordinates.y + this.handleRad + this.margin;
            int i10 = this.previewRad;
            canvas2.drawCircle((float) this.pickedColorCoordinates.x, (float) (i9 + i10), (float) i10, this.drawingPaint);
            this.drawingPaint.setStyle(Paint.Style.FILL);
            this.drawingPaint.setColor(this.currPickedColor);
            int i11 = this.pickedColorCoordinates.y + this.handleRad + this.margin;
            int i12 = this.previewRad;
            canvas2.drawCircle((float) this.pickedColorCoordinates.x, (float) (i11 + i12), (float) i12, this.drawingPaint);
        }
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        Point clipPointToShapeArea = clipPointToShapeArea(motionEvent.getX(), motionEvent.getY());
        int action = motionEvent.getAction();
        if (action == 0) {
            this.pickedColorCoordinates.set(clipPointToShapeArea.x, clipPointToShapeArea.y);
            this.currPickedColor = getPixelColor(clipPointToShapeArea.x, clipPointToShapeArea.y);
            invalidate();
            return true;
        } else if (action != 2) {
            return true;
        } else {
            this.pickedColorCoordinates.set(clipPointToShapeArea.x, clipPointToShapeArea.y);
            this.currPickedColor = getPixelColor(clipPointToShapeArea.x, clipPointToShapeArea.y);
            invalidate();
            return true;
        }
    }

    /* access modifiers changed from: package-private */
    public boolean drawToBottom() {
        return ((this.pickedColorCoordinates.y - this.handleRad) - this.margin) - (this.previewRad * 2) < 0;
    }

    /* access modifiers changed from: package-private */
    public Point clipPointToShapeArea(float f, float f2) {
        RectF rectF = this.shapeArea;
        if (rectF == null) {
            return new Point(0, 0);
        }
        return new Point((int) Math.max(rectF.left, Math.min(this.shapeArea.left + this.shapeArea.width(), f)), (int) Math.max(this.shapeArea.top, Math.min(this.shapeArea.top + this.shapeArea.height(), f2)));
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }
}
