package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.RectF;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import com.imaginstudio.imagetools.pixellab.AbstractComponent;
import com.imaginstudio.imagetools.pixellab.TextObject.TextComponent;
import com.imaginstudio.imagetools.pixellab.commonFuncs;

public class PerspectiveTool extends View {
    static int DRAG_HANDLE_1 = 1;
    static int DRAG_HANDLE_2 = 2;
    static int DRAG_HANDLE_3 = 3;
    static int DRAG_HANDLE_4 = 4;
    AbstractComponent componentRef;
    int dragId = -1;
    int handleDrawColor1 = Color.argb(150, 255, 255, 255);
    int handleDrawColor2 = Color.argb(100, 0, 0, 0);
    Paint handleDrawPaint = new Paint(1);
    int handleSize = dpToPixels(10);
    int handleTouchSize = dpToPixels(20);
    PerspectiveToolInterface mInterface = null;
    PointF point1 = new PointF(10.0f, 10.0f);
    PointF point1tmp = new PointF(10.0f, 10.0f);
    PointF point2 = new PointF(100.0f, 0.0f);
    PointF point2tmp = new PointF(100.0f, 0.0f);
    PointF point3 = new PointF(130.0f, 100.0f);
    PointF point3tmp = new PointF(130.0f, 100.0f);
    PointF point4 = new PointF(10.0f, 120.0f);
    PointF point4tmp = new PointF(10.0f, 120.0f);
    private RectF relativeArea;

    public interface PerspectiveToolInterface {
        void handlesDragged(PointF pointF, PointF pointF2, PointF pointF3, PointF pointF4);
    }

    public PerspectiveTool(Context context) {
        super(context);
    }

    public void disable() {
        setVisibility(8);
        AbstractComponent abstractComponent = this.componentRef;
        if (abstractComponent != null) {
            if (abstractComponent instanceof ShapeComponent) {
                ((ShapeComponent) abstractComponent).restoreRotations();
            } else if (abstractComponent instanceof TextComponent) {
                ((TextComponent) abstractComponent).restoreRotations();
            }
        }
        this.componentRef = null;
        this.mInterface = null;
    }

    public void setComponentReference(AbstractComponent abstractComponent) {
        this.componentRef = abstractComponent;
        if (abstractComponent instanceof ShapeComponent) {
            ((ShapeComponent) abstractComponent).tempDisableRotations(true, true, false);
        } else if (abstractComponent instanceof TextComponent) {
            ((TextComponent) abstractComponent).tempDisableRotations(true, true, false);
        }
    }

    public void setPerspectiveToolInterface(PerspectiveToolInterface perspectiveToolInterface) {
        this.mInterface = perspectiveToolInterface;
    }

    public void setHandles(PointF pointF, PointF pointF2, PointF pointF3, PointF pointF4, RectF rectF) {
        this.relativeArea = new RectF(rectF);
        this.point1.set(rectF.left + (pointF.x * rectF.width()), rectF.top + (pointF.y * rectF.height()));
        this.point2.set(rectF.left + (pointF2.x * rectF.width()), rectF.top + (pointF2.y * rectF.height()));
        this.point3.set(rectF.left + (pointF3.x * rectF.width()), rectF.top + (pointF3.y * rectF.height()));
        this.point4.set(rectF.left + (pointF4.x * rectF.width()), rectF.top + (pointF4.y * rectF.height()));
        invalidate();
    }

    public void setHandles(PointF pointF, PointF pointF2, PointF pointF3, PointF pointF4) {
        this.point1.set(this.relativeArea.left + (pointF.x * this.relativeArea.width()), this.relativeArea.top + (pointF.y * this.relativeArea.height()));
        this.point2.set(this.relativeArea.left + (pointF2.x * this.relativeArea.width()), this.relativeArea.top + (pointF2.y * this.relativeArea.height()));
        this.point3.set(this.relativeArea.left + (pointF3.x * this.relativeArea.width()), this.relativeArea.top + (pointF3.y * this.relativeArea.height()));
        this.point4.set(this.relativeArea.left + (pointF4.x * this.relativeArea.width()), this.relativeArea.top + (pointF4.y * this.relativeArea.height()));
        invalidate();
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        Path path = new Path();
        path.moveTo(this.point1.x, this.point1.y);
        path.lineTo(this.point2.x, this.point2.y);
        path.lineTo(this.point3.x, this.point3.y);
        path.lineTo(this.point4.x, this.point4.y);
        path.close();
        Paint paint = new Paint(1);
        paint.setARGB(60, 255, 255, 255);
        canvas.drawPath(path, paint);
        paint.setStrokeWidth((float) dpToPixels(1));
        paint.setStyle(Paint.Style.STROKE);
        paint.setColor(this.handleDrawColor2);
        canvas.drawPath(path, paint);
        drawGrid(canvas, paint, 6);
        drawHandle(canvas, this.point1);
        drawHandle(canvas, this.point2);
        drawHandle(canvas, this.point3);
        drawHandle(canvas, this.point4);
    }

    private void drawGrid(Canvas canvas, Paint paint, int i) {
        int i2 = i;
        float f = (float) i2;
        PointF pointF = new PointF((this.point4.x - this.point1.x) / f, (this.point4.y - this.point1.y) / f);
        PointF pointF2 = new PointF((this.point3.x - this.point2.x) / f, (this.point3.y - this.point2.y) / f);
        PointF pointF3 = new PointF((this.point2.x - this.point1.x) / f, (this.point2.y - this.point1.y) / f);
        PointF pointF4 = new PointF((this.point3.x - this.point4.x) / f, (this.point3.y - this.point4.y) / f);
        for (int i3 = 1; i3 < i2; i3++) {
            float f2 = (float) i3;
            PointF pointF5 = new PointF(this.point1.x + (pointF.x * f2), this.point1.y + (pointF.y * f2));
            PointF pointF6 = new PointF(this.point2.x + (pointF2.x * f2), this.point2.y + (pointF2.y * f2));
            PointF pointF7 = new PointF(this.point1.x + (pointF3.x * f2), this.point1.y + (pointF3.y * f2));
            PointF pointF8 = new PointF(this.point4.x + (pointF4.x * f2), this.point4.y + (f2 * pointF4.y));
            float f3 = pointF5.x;
            float f4 = pointF5.y;
            float f5 = pointF6.x;
            float f6 = f5;
            canvas.drawLine(f3, f4, f6, pointF6.y, paint);
            float f7 = pointF7.x;
            float f8 = pointF7.y;
            canvas.drawLine(f7, f8, pointF8.x, pointF8.y, paint);
        }
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        setFocusable(true);
        setFocusableInTouchMode(true);
        int action = motionEvent.getAction();
        if (action == 0) {
            if (circleToRect(this.point1, (float) this.handleTouchSize, 0).contains(motionEvent.getX(), motionEvent.getY())) {
                this.dragId = DRAG_HANDLE_1;
            } else if (circleToRect(this.point2, (float) this.handleTouchSize, 0).contains(motionEvent.getX(), motionEvent.getY())) {
                this.dragId = DRAG_HANDLE_2;
            } else if (circleToRect(this.point3, (float) this.handleTouchSize, 0).contains(motionEvent.getX(), motionEvent.getY())) {
                this.dragId = DRAG_HANDLE_3;
            } else if (circleToRect(this.point4, (float) this.handleTouchSize, 0).contains(motionEvent.getX(), motionEvent.getY())) {
                this.dragId = DRAG_HANDLE_4;
            }
            invalidate();
        } else if (action == 1) {
            this.dragId = -1;
            invalidate();
        } else if (action == 2) {
            PointF pointF = new PointF();
            pointF.set(motionEvent.getX(), motionEvent.getY());
            this.point1tmp.set(this.point1);
            this.point2tmp.set(this.point2);
            this.point3tmp.set(this.point3);
            this.point4tmp.set(this.point4);
            int i = this.dragId;
            if (i == DRAG_HANDLE_1) {
                this.point1.x = pointF.x;
                this.point1.y = pointF.y;
            } else if (i == DRAG_HANDLE_2) {
                this.point2.x = pointF.x;
                this.point2.y = pointF.y;
            } else if (i == DRAG_HANDLE_3) {
                this.point3.x = pointF.x;
                this.point3.y = pointF.y;
            } else if (i == DRAG_HANDLE_4) {
                this.point4.x = pointF.x;
                this.point4.y = pointF.y;
            }
            if (!validPoly()) {
                this.point1.set(this.point1tmp);
                this.point2.set(this.point2tmp);
                this.point3.set(this.point3tmp);
                this.point4.set(this.point4tmp);
            }
            if (this.mInterface != null) {
                this.mInterface.handlesDragged(new PointF((this.point1.x - this.relativeArea.left) / this.relativeArea.width(), (this.point1.y - this.relativeArea.top) / this.relativeArea.height()), new PointF((this.point2.x - this.relativeArea.left) / this.relativeArea.width(), (this.point2.y - this.relativeArea.top) / this.relativeArea.height()), new PointF((this.point3.x - this.relativeArea.left) / this.relativeArea.width(), (this.point3.y - this.relativeArea.top) / this.relativeArea.height()), new PointF((this.point4.x - this.relativeArea.left) / this.relativeArea.width(), (this.point4.y - this.relativeArea.top) / this.relativeArea.height()));
            }
            invalidate();
        }
        return true;
    }

    private boolean validPoly() {
        return commonFuncs.intersect(this.point1, this.point3, this.point2, this.point4);
    }

    /* access modifiers changed from: package-private */
    public RectF circleToRect(PointF pointF, float f, int i) {
        RectF rectF = new RectF(pointF.x - f, pointF.y - f, pointF.x + f, pointF.y + f);
        float f2 = (float) (i * -1);
        rectF.inset(f2, f2);
        return rectF;
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }

    /* access modifiers changed from: package-private */
    public void drawHandle(Canvas canvas, PointF pointF) {
        this.handleDrawPaint.setColor(this.handleDrawColor2);
        this.handleDrawPaint.setStyle(Paint.Style.STROKE);
        this.handleDrawPaint.setStrokeWidth((float) dpToPixels(2));
        canvas.drawCircle(pointF.x, pointF.y, (float) this.handleSize, this.handleDrawPaint);
        this.handleDrawPaint.setStyle(Paint.Style.FILL);
        this.handleDrawPaint.setColor(this.handleDrawColor1);
        canvas.drawCircle(pointF.x, pointF.y, (float) this.handleSize, this.handleDrawPaint);
    }
}
