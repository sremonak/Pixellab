package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import androidx.core.internal.view.SupportMenu;
import com.imaginstudio.imagetools.pixellab.commonFuncs;

public class cropView extends View {
    private float _lastX;
    private float _lastY;
    private RectF bmpArea = new RectF();
    RectF cropArea = null;
    Path cropOverlayPath;
    draggingSides currentlyDragged = draggingSides.none;
    float draggingDist = dpToPixels(5);
    float handleRad = dpToPixels(5);
    Bitmap lowResBMP = null;
    String path;
    Paint pntBG;
    private final Paint pntBMP;
    private final Paint pntBounds;
    Paint pntCropOverLay;
    float stroke = dpToPixels(2);

    enum draggingSides {
        none,
        top,
        bottom,
        left,
        right
    }

    public int getAspectX() {
        return (int) this.cropArea.width();
    }

    public int getAspectY() {
        return (int) this.cropArea.height();
    }

    public cropView(Context context, String str) {
        super(context);
        this.path = str;
        Paint paint = new Paint();
        this.pntBG = paint;
        paint.setColor(-7829368);
        Paint paint2 = new Paint(1);
        this.pntBMP = paint2;
        paint2.setFilterBitmap(true);
        paint2.setDither(true);
        Paint paint3 = new Paint(1);
        this.pntBounds = paint3;
        paint3.setStrokeWidth(this.stroke);
        paint3.setColor(SupportMenu.CATEGORY_MASK);
        Paint paint4 = new Paint(1);
        this.pntCropOverLay = paint4;
        paint4.setAlpha(170);
        this.cropOverlayPath = new Path();
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        Canvas canvas2 = canvas;
        canvas2.drawRect(0.0f, 0.0f, (float) getWidth(), (float) getHeight(), this.pntBG);
        Bitmap bitmap = this.lowResBMP;
        if (bitmap != null && bitmap.getWidth() != 0 && this.lowResBMP.getHeight() != 0) {
            canvas2.drawBitmap(this.lowResBMP, new Rect(0, 0, this.lowResBMP.getWidth(), this.lowResBMP.getHeight()), this.bmpArea, this.pntBMP);
            canvas2.drawPath(this.cropOverlayPath, this.pntCropOverLay);
            this.pntBounds.setStyle(Paint.Style.STROKE);
            canvas2.drawRect(this.cropArea, this.pntBounds);
            this.pntBounds.setStyle(Paint.Style.FILL);
            canvas2.drawCircle(this.cropArea.centerX(), this.cropArea.top, this.handleRad, this.pntBounds);
            canvas2.drawCircle(this.cropArea.left, this.cropArea.centerY(), this.handleRad, this.pntBounds);
            canvas2.drawCircle(this.cropArea.centerX(), this.cropArea.bottom, this.handleRad, this.pntBounds);
            canvas2.drawCircle(this.cropArea.right, this.cropArea.centerY(), this.handleRad, this.pntBounds);
        }
    }

    /* access modifiers changed from: package-private */
    public void initOrFixCropArea() {
        RectF rectF = this.cropArea;
        if (rectF != null) {
            rectF.left = Math.max(this.bmpArea.left, this.cropArea.left);
            this.cropArea.top = Math.max(this.bmpArea.top, this.cropArea.top);
            this.cropArea.right = Math.max(this.bmpArea.right, this.cropArea.right);
            this.cropArea.bottom = Math.max(this.bmpArea.bottom, this.cropArea.bottom);
            return;
        }
        RectF rectF2 = new RectF(this.bmpArea.left, this.bmpArea.top, this.bmpArea.right, this.bmpArea.bottom);
        this.cropArea = rectF2;
        rectF2.inset(rectF2.width() / 6.0f, this.cropArea.height() / 6.0f);
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        if (i == 0 || i2 == 0) {
            this.lowResBMP = null;
            return;
        }
        try {
            String str = this.path;
            Bitmap loadBitmap = commonFuncs.loadBitmap(str, commonFuncs.getInSampleFromFile(str, i, i2));
            this.lowResBMP = loadBitmap;
            loadBitmap.getWidth();
        } catch (Exception unused) {
            this.lowResBMP = null;
        }
        Bitmap bitmap = this.lowResBMP;
        if (bitmap != null && bitmap.getWidth() != 0 && this.lowResBMP.getHeight() != 0) {
            float min = Math.min(((float) i) / ((float) this.lowResBMP.getWidth()), ((float) i2) / ((float) this.lowResBMP.getHeight()));
            this.bmpArea.set(0.0f, 0.0f, ((float) this.lowResBMP.getWidth()) * min, min * ((float) this.lowResBMP.getHeight()));
            Rect rect = new Rect(0, 0, i, i2);
            this.bmpArea.offset(((float) rect.centerX()) - this.bmpArea.centerX(), ((float) rect.centerY()) - this.bmpArea.centerY());
            initOrFixCropArea();
            this.cropOverlayPath.reset();
            this.cropOverlayPath.addRect(this.bmpArea, Path.Direction.CW);
            this.cropOverlayPath.addOval(this.cropArea, Path.Direction.CCW);
        }
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        float rawY = motionEvent.getRawY() - this._lastY;
        float rawX = motionEvent.getRawX() - this._lastX;
        this._lastY = motionEvent.getRawY();
        this._lastX = motionEvent.getRawX();
        int action = motionEvent.getAction() & 255;
        if (action != 0) {
            if (action == 1) {
                this.currentlyDragged = draggingSides.none;
            } else if (action == 2) {
                int i = AnonymousClass1.$SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides[this.currentlyDragged.ordinal()];
                if (i == 1) {
                    this.cropArea.left = Math.min(Math.max(this.bmpArea.left, motionEvent.getX()), this.cropArea.right - this.draggingDist);
                } else if (i == 2) {
                    this.cropArea.top = Math.min(Math.max(this.bmpArea.top, motionEvent.getY()), this.cropArea.bottom - this.draggingDist);
                } else if (i == 3) {
                    this.cropArea.right = Math.max(Math.min(this.bmpArea.right, motionEvent.getX()), this.cropArea.left + this.draggingDist);
                } else if (i == 4) {
                    this.cropArea.bottom = Math.max(Math.min(this.bmpArea.bottom, motionEvent.getY()), this.cropArea.top + this.draggingDist);
                } else if (i == 5) {
                    this.cropArea.offset(rawX, rawY);
                    if (!this.bmpArea.contains(this.cropArea)) {
                        this.cropArea.offset(-rawX, -rawY);
                    }
                }
                this.cropOverlayPath.reset();
                this.cropOverlayPath.addRect(this.bmpArea, Path.Direction.CW);
                this.cropOverlayPath.addOval(this.cropArea, Path.Direction.CCW);
                invalidate();
            }
        } else if (Math.abs(motionEvent.getX() - this.cropArea.left) < this.draggingDist) {
            this.currentlyDragged = draggingSides.left;
        } else if (Math.abs(motionEvent.getX() - this.cropArea.right) < this.draggingDist) {
            this.currentlyDragged = draggingSides.right;
        } else if (Math.abs(motionEvent.getY() - this.cropArea.top) < this.draggingDist) {
            this.currentlyDragged = draggingSides.top;
        } else if (Math.abs(motionEvent.getY() - this.cropArea.bottom) < this.draggingDist) {
            this.currentlyDragged = draggingSides.bottom;
        } else {
            this.currentlyDragged = draggingSides.none;
        }
        return true;
    }

    /* renamed from: com.imaginstudio.imagetools.pixellab.controls.widgets.cropView$1  reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides;

        /* JADX WARNING: Can't wrap try/catch for region: R(12:0|1|2|3|4|5|6|7|8|9|10|12) */
        /* JADX WARNING: Code restructure failed: missing block: B:13:?, code lost:
            return;
         */
        /* JADX WARNING: Failed to process nested try/catch */
        /* JADX WARNING: Missing exception handler attribute for start block: B:3:0x0012 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:5:0x001d */
        /* JADX WARNING: Missing exception handler attribute for start block: B:7:0x0028 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:9:0x0033 */
        static {
            int[] iArr = new int[draggingSides.values().length];
            $SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides = iArr;
            iArr[draggingSides.left.ordinal()] = 1;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides[draggingSides.top.ordinal()] = 2;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides[draggingSides.right.ordinal()] = 3;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides[draggingSides.bottom.ordinal()] = 4;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides[draggingSides.none.ordinal()] = 5;
        }
    }

    public float getCropBoundsLeft() {
        return Math.max(0.0f, this.cropArea.left - this.bmpArea.left) / this.bmpArea.width();
    }

    public float getCropBoundsRight() {
        return Math.max(0.0f, this.cropArea.right - this.bmpArea.left) / this.bmpArea.width();
    }

    public float getCropBoundsTop() {
        return Math.max(0.0f, this.cropArea.top - this.bmpArea.top) / this.bmpArea.height();
    }

    public float getCropBoundsBottom() {
        return Math.max(0.0f, this.cropArea.bottom - this.bmpArea.top) / this.bmpArea.height();
    }

    public float dpToPixels(int i) {
        return TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }
}
