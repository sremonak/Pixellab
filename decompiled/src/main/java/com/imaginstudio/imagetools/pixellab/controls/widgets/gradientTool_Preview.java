package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.Rect;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import com.imaginstudio.imagetools.pixellab.GradientMaker;

public class gradientTool_Preview extends View {
    private final int DRAG_ID_HANDLE_END = 2;
    private final int DRAG_ID_HANDLE_START = 1;
    private final int DRAG_ID_NOTHING = -1;
    int arrowHeadSize = dpToPixels(5);
    int dragId = -1;
    public GradientMaker.GradientFill drawingGradient = new GradientMaker.GradientFill();
    final int gridSquare = dpToPixels(5);
    int handleRadius = dpToPixels(25);
    private boolean initializedColors = false;
    PointF pEnd = new PointF();
    PointF pStart = new PointF();
    Paint pnGridBlack;
    Paint pnGridWhite;
    Paint pnHandles;

    public gradientTool_Preview(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        Paint paint = new Paint(1);
        this.pnGridBlack = paint;
        paint.setColor(Color.parseColor("#bdbdbd"));
        Paint paint2 = new Paint(1);
        this.pnGridWhite = paint2;
        paint2.setColor(-1);
        Paint paint3 = new Paint(1);
        this.pnHandles = paint3;
        paint3.setStrokeCap(Paint.Cap.ROUND);
    }

    public void setDirection(final int i, final int[] iArr) {
        post(new Runnable() {
            public void run() {
                gradientTool_Preview.this.drawingGradient.setV2Direction(i, iArr);
                gradientTool_Preview.this.updatePointsFromGradient();
                gradientTool_Preview.this.postInvalidate();
            }
        });
    }

    public void setColors(int[] iArr, float[] fArr) {
        this.drawingGradient.setV2Colors(iArr, fArr);
        this.initializedColors = true;
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        Canvas canvas2 = canvas;
        super.onDraw(canvas);
        int i = 0;
        Rect rect = new Rect(0, 0, getWidth(), getHeight());
        if (this.initializedColors) {
            Paint paint = new Paint(1);
            paint.setShader(this.drawingGradient.getShader(this.pStart, this.pEnd));
            canvas2.drawRect(rect, paint);
            this.pnHandles.setColor(-12303292);
            this.pnHandles.setAlpha(100);
            char c = 4;
            this.pnHandles.setStrokeWidth((float) dpToPixels(4));
            this.pnHandles.setStyle(Paint.Style.STROKE);
            float dist = dist(this.pStart, this.pEnd) - ((float) (this.handleRadius * 2));
            double atan2 = Math.atan2((double) (this.pEnd.y - this.pStart.y), (double) (this.pEnd.x - this.pStart.x));
            double d = 1.5707963267948966d + atan2;
            lineEquation lineequation = new lineEquation(atan2, this.pStart);
            PointF pointF = new PointF();
            pointF.set(lineequation.getPointAtDistance((float) this.handleRadius));
            PointF pointF2 = new PointF();
            pointF2.set(lineequation.getPointAtDistance(((float) this.handleRadius) + dist));
            if (dist > 0.0f) {
                i = Math.min(4, (int) (dist / ((float) (this.arrowHeadSize * 2))));
            }
            int i2 = i;
            float f = dist / ((float) i2);
            int i3 = 1;
            while (i3 <= i2) {
                float f2 = (((float) i3) * f) + ((float) this.handleRadius);
                PointF pointF3 = new PointF();
                pointF3.set(lineequation.getPointAtDistance(f2 - ((float) this.arrowHeadSize)));
                PointF pointF4 = new PointF();
                pointF4.set(lineequation.getPointAtDistance(f2));
                PointF pointF5 = new PointF();
                lineEquation lineequation2 = new lineEquation(d, pointF3);
                pointF5.set(lineequation2.getPointAtDistance((float) this.arrowHeadSize));
                char c2 = c;
                PointF pointF6 = pointF5;
                PointF pointF7 = pointF6;
                PointF pointF8 = pointF4;
                canvas2.drawLine(pointF4.x, pointF4.y, pointF5.x, pointF6.y, this.pnHandles);
                pointF7.set(lineequation2.getPointAtDistance((float) (this.arrowHeadSize * -1)));
                canvas2 = canvas;
                canvas2.drawLine(pointF8.x, pointF8.y, pointF7.x, pointF7.y, this.pnHandles);
                i3++;
                i2 = i2;
                c = c2;
                d = d;
            }
            char c3 = c;
            double d2 = d;
            int i4 = i2;
            Canvas canvas3 = canvas;
            canvas3.drawLine(pointF.x, pointF.y, pointF2.x, pointF2.y, this.pnHandles);
            this.pnHandles.setStyle(Paint.Style.FILL_AND_STROKE);
            canvas3.drawCircle(this.pStart.x, this.pStart.y, (float) this.handleRadius, this.pnHandles);
            canvas3.drawCircle(this.pEnd.x, this.pEnd.y, (float) this.handleRadius, this.pnHandles);
            this.pnHandles.setColor(-1);
            this.pnHandles.setAlpha(230);
            this.pnHandles.setStrokeWidth((float) dpToPixels(2));
            this.pnHandles.setStyle(Paint.Style.STROKE);
            for (int i5 = 1; i5 <= i4; i5++) {
                float f3 = (((float) i5) * f) + ((float) this.handleRadius);
                PointF pointF9 = new PointF();
                pointF9.set(lineequation.getPointAtDistance(f3 - ((float) this.arrowHeadSize)));
                PointF pointF10 = new PointF();
                pointF10.set(lineequation.getPointAtDistance(f3));
                PointF pointF11 = new PointF();
                lineEquation lineequation3 = new lineEquation(d2, pointF9);
                pointF11.set(lineequation3.getPointAtDistance((float) this.arrowHeadSize));
                canvas3.drawLine(pointF10.x, pointF10.y, pointF11.x, pointF11.y, this.pnHandles);
                pointF11.set(lineequation3.getPointAtDistance((float) (this.arrowHeadSize * -1)));
                canvas3 = canvas;
                canvas3.drawLine(pointF10.x, pointF10.y, pointF11.x, pointF11.y, this.pnHandles);
            }
            Canvas canvas4 = canvas;
            canvas4.drawLine(pointF.x, pointF.y, pointF2.x, pointF2.y, this.pnHandles);
            this.pnHandles.setStyle(Paint.Style.FILL_AND_STROKE);
            canvas4.drawCircle(this.pStart.x, this.pStart.y, (float) this.handleRadius, this.pnHandles);
            canvas4.drawCircle(this.pEnd.x, this.pEnd.y, (float) this.handleRadius, this.pnHandles);
            this.pnHandles.setStyle(Paint.Style.STROKE);
            this.pnHandles.setColor(-12303292);
            canvas4.drawCircle(this.pStart.x, this.pStart.y, (float) (this.handleRadius / 4), this.pnHandles);
            canvas4.drawCircle(this.pEnd.x, this.pEnd.y, (float) (this.handleRadius / 4), this.pnHandles);
        }
    }

    public GradientMaker.GradientFill getCurrentGradient() {
        return this.drawingGradient;
    }

    class lineEquation {
        double angle;
        float cosAlpha;
        PointF pointAlongLine = new PointF();
        float sinAlpha;
        PointF startingPoint;

        lineEquation(double d, PointF pointF) {
            this.angle = d;
            this.startingPoint = pointF;
            this.cosAlpha = (float) Math.cos(d);
            this.sinAlpha = (float) Math.sin(d);
        }

        /* access modifiers changed from: package-private */
        public PointF getPointAtDistance(float f) {
            this.pointAlongLine.set(this.startingPoint.x + (this.cosAlpha * f), this.startingPoint.y + (this.sinAlpha * f));
            return this.pointAlongLine;
        }
    }

    /* access modifiers changed from: package-private */
    public void updateGradientDirectionFromPoints() {
        this.drawingGradient.getGradV2_direction()[0] = (int) ((this.pStart.x / ((float) getWidth())) * 100.0f);
        this.drawingGradient.getGradV2_direction()[1] = (int) ((this.pStart.y / ((float) getHeight())) * 100.0f);
        this.drawingGradient.getGradV2_direction()[2] = (int) ((this.pEnd.x / ((float) getWidth())) * 100.0f);
        this.drawingGradient.getGradV2_direction()[3] = (int) ((this.pEnd.y / ((float) getHeight())) * 100.0f);
    }

    /* access modifiers changed from: package-private */
    public void updatePointsFromGradient() {
        this.pStart.set((((float) this.drawingGradient.getGradV2_direction()[0]) / 100.0f) * ((float) getWidth()), (((float) this.drawingGradient.getGradV2_direction()[1]) / 100.0f) * ((float) getHeight()));
        this.pEnd.set((((float) this.drawingGradient.getGradV2_direction()[2]) / 100.0f) * ((float) getWidth()), (((float) this.drawingGradient.getGradV2_direction()[3]) / 100.0f) * ((float) getHeight()));
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        int i;
        PointF pointF = new PointF(Math.min(Math.max(0.0f, motionEvent.getX()), (float) getWidth()), Math.min(Math.max(0.0f, motionEvent.getY()), (float) getHeight()));
        int action = motionEvent.getAction() & 255;
        int i2 = -1;
        if (action == 0) {
            boolean z = false;
            boolean z2 = dist(pointF, this.pStart) <= ((float) this.handleRadius);
            if (!z2 && dist(pointF, this.pEnd) <= ((float) this.handleRadius)) {
                z = true;
            }
            if (z2) {
                i2 = 1;
            } else if (z) {
                i2 = 2;
            }
            this.dragId = i2;
        } else if (action == 1) {
            this.dragId = -1;
        } else if (action == 2 && (i = this.dragId) != -1) {
            if (i == 1) {
                this.pStart.set(pointF);
            } else if (i == 2) {
                this.pEnd.set(pointF);
            }
            updateGradientDirectionFromPoints();
            invalidate();
        }
        return true;
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }

    /* access modifiers changed from: package-private */
    public float dist(PointF pointF, PointF pointF2) {
        return (float) Math.sqrt((double) (((pointF.x - pointF2.x) * (pointF.x - pointF2.x)) + ((pointF.y - pointF2.y) * (pointF.y - pointF2.y))));
    }

    public void modifyDirectionsWithDefault(int i) {
        defaultDirections.modifyGradientWith(this.drawingGradient, i);
        updatePointsFromGradient();
    }

    public static class defaultDirections {
        public static final int LIN_1 = 1;
        public static final int LIN_2 = 2;
        public static final int LIN_3 = 3;
        public static final int RAD_1 = 4;
        public static final int RAD_2 = 5;
        public static final int RAD_3 = 6;

        public static void modifyGradientWith(GradientMaker.GradientFill gradientFill, int i) {
            int[] iArr;
            int i2 = 4;
            switch (i) {
                case 1:
                    iArr = new int[]{0, 50, 100, 50};
                    break;
                case 2:
                    iArr = new int[]{50, 0, 50, 100};
                    break;
                case 3:
                    iArr = new int[]{0, 0, 100, 100};
                    break;
                case 4:
                    iArr = new int[]{50, 50, 100, 100};
                    break;
                case 5:
                    iArr = new int[]{50, 0, 50, 100};
                    break;
                case 6:
                    iArr = new int[]{0, 50, 100, 50};
                    break;
                default:
                    iArr = new int[]{0, 50, 100, 50};
                    break;
            }
            i2 = 3;
            gradientFill.setV2Direction(i2, iArr);
        }
    }
}
