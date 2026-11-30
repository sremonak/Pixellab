package com.imaginstudio.imagetools.pixellab;

import android.animation.Animator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.View;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.AccelerateInterpolator;
import androidx.core.view.ViewCompat;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ZoomButton;
import java.util.ArrayList;
import java.util.Iterator;

public class ZoomWidget extends View implements ScaleGestureDetector.OnScaleGestureListener, View.OnTouchListener {
    private static final float MAX_ZOOM = 5.0f;
    private static final float MIN_ZOOM = 1.0f;
    private static final String TAG = "ZoomLayout";
    private RectF bounds = null;
    private View child = null;
    private float dx = 0.0f;
    private float dy = 0.0f;
    RectF horScroll;
    RectF horScrollArea;
    private float lastScaleFactor = 0.0f;
    ArrayList<OnZoomListener> listeners = new ArrayList<>();
    private Mode mode = Mode.NONE;
    Paint pntBg;
    private float prevDx = 0.0f;
    private float prevDy = 0.0f;
    int previewQuadrant = 3;
    private float scale = MIN_ZOOM;
    ScaleGestureDetector scaleDetector;
    final float scrollBarPadding = commonFuncs.dpToPx(4);
    final float scrollBarWidth = commonFuncs.dpToPx(10);
    Paint scrollPaint;
    Paint scrollPaintBorder;
    private float startX = 0.0f;
    private float startY = 0.0f;
    private ZoomButton toNotify;
    RectF verScroll;
    RectF verScrollArea;
    boolean zoomEnabled = false;

    private enum Mode {
        NONE,
        DRAG,
        ZOOM
    }

    public interface OnZoomListener {
        void zoomChanged(float f);
    }

    public void addListener(OnZoomListener onZoomListener) {
        this.listeners.add(onZoomListener);
    }

    public boolean toggleZoom() {
        toggleZoom(!this.zoomEnabled);
        return this.zoomEnabled;
    }

    public void toggleZoom(boolean z) {
        boolean z2 = this.zoomEnabled;
        this.zoomEnabled = z;
        if (z != z2) {
            ZoomButton zoomButton = this.toNotify;
            if (zoomButton != null) {
                zoomButton.setZoomOn(z);
            }
            invalidate();
        }
    }

    public void setNotifyOnChange(ZoomButton zoomButton) {
        this.toNotify = zoomButton;
    }

    public float getZoomFactor() {
        return this.scale;
    }

    public ZoomWidget(Context context) {
        super(context);
        init(context);
    }

    public ZoomWidget(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init(context);
    }

    public ZoomWidget(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init(context);
    }

    private void init(Context context) {
        Paint paint = new Paint(1);
        this.pntBg = paint;
        paint.setColor(ViewCompat.MEASURED_STATE_MASK);
        this.pntBg.setAlpha(100);
        this.scaleDetector = new ScaleGestureDetector(context, this);
        this.scrollPaint = new Paint(1);
        this.scrollPaintBorder = new Paint(1);
        this.scrollPaint.setColor(Color.parseColor("#a6a6a6"));
        this.scrollPaintBorder.setColor(Color.parseColor("#69222222"));
        this.scrollPaintBorder.setStyle(Paint.Style.FILL_AND_STROKE);
        this.scrollPaintBorder.setStrokeWidth(commonFuncs.dpToPx(2));
        this.verScroll = new RectF();
        this.horScroll = new RectF();
        setOnTouchListener(this);
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        if (this.bounds == null) {
            this.bounds = new RectF();
        }
        if (this.horScrollArea == null) {
            this.horScrollArea = new RectF();
        }
        if (this.verScrollArea == null) {
            this.verScrollArea = new RectF();
        }
        this.bounds.set(0.0f, 0.0f, (float) i, (float) i2);
        this.horScrollArea.set(0.0f, ((float) getHeight()) - this.scrollBarWidth, (float) getWidth(), (float) getHeight());
        this.horScrollArea.inset(this.scrollBarWidth + (this.scrollBarPadding * 2.0f), 0.0f);
        this.horScrollArea.offset(0.0f, -this.scrollBarPadding);
        this.verScrollArea.set(((float) getWidth()) - this.scrollBarWidth, 0.0f, (float) getWidth(), (float) getHeight());
        this.verScrollArea.inset(0.0f, this.scrollBarWidth + (this.scrollBarPadding * 2.0f));
        this.verScrollArea.offset(-this.scrollBarPadding, 0.0f);
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.zoomEnabled && this.bounds != null) {
            drawScrollBars(canvas);
        }
    }

    /* access modifiers changed from: package-private */
    public void drawScrollBars(Canvas canvas) {
        RectF rectF;
        if (this.horScrollArea != null && (rectF = this.verScrollArea) != null) {
            this.verScroll.set(rectF);
            this.horScroll.set(this.horScrollArea);
            this.verScroll.bottom /= this.scale;
            this.horScroll.right /= this.scale;
            if (this.scale > MIN_ZOOM) {
                this.verScroll.offset(0.0f, this.verScrollArea.centerY() - this.verScroll.centerY());
                float f = this.scale;
                this.verScroll.offset(0.0f, (((this.verScrollArea.height() - this.verScroll.height()) / 2.0f) / (((((float) child().getHeight()) - (((float) child().getHeight()) / f)) / 2.0f) * f)) * -1.0f * this.dy);
                this.horScroll.offset(this.horScrollArea.centerX() - this.horScroll.centerX(), 0.0f);
                float f2 = this.scale;
                this.horScroll.offset((((this.horScrollArea.width() - this.horScroll.width()) / 2.0f) / (((((float) child().getWidth()) - (((float) child().getWidth()) / f2)) / 2.0f) * f2)) * -1.0f * this.dx, 0.0f);
            }
            canvas.drawRect(this.verScroll, this.scrollPaintBorder);
            canvas.drawRect(this.verScroll, this.scrollPaint);
            canvas.drawRect(this.horScroll, this.scrollPaintBorder);
            canvas.drawRect(this.horScroll, this.scrollPaint);
        }
    }

    public void setZoomLevel(float f) {
        this.scale = f;
        notifyScaleChanged();
        this.prevDx = this.dx;
        this.prevDy = this.dy;
        this.dx = 0.0f;
        this.dy = 0.0f;
        child().animate().setListener(new Animator.AnimatorListener() {
            public void onAnimationCancel(Animator animator) {
            }

            public void onAnimationRepeat(Animator animator) {
            }

            public void onAnimationStart(Animator animator) {
            }

            public void onAnimationEnd(Animator animator) {
                ZoomWidget.this.invalidate();
            }
        }).scaleX(this.scale).translationX(this.dx).translationY(this.dy).scaleY(this.scale).setDuration(200).setInterpolator(new AccelerateInterpolator()).start();
    }

    public void resetZoom(boolean z) {
        if (!(this.scale == MIN_ZOOM && this.dx == 0.0f && this.dy == 0.0f)) {
            this.scale = MIN_ZOOM;
            notifyScaleChanged();
            this.prevDx = this.dx;
            this.prevDy = this.dy;
            this.dx = 0.0f;
            this.dy = 0.0f;
            child().animate().setListener(new Animator.AnimatorListener() {
                public void onAnimationCancel(Animator animator) {
                }

                public void onAnimationRepeat(Animator animator) {
                }

                public void onAnimationStart(Animator animator) {
                }

                public void onAnimationEnd(Animator animator) {
                    ZoomWidget.this.invalidate();
                }
            }).scaleX(this.scale).scaleY(this.scale).translationX(this.dx).translationY(this.dy).setDuration(200).setInterpolator(new AccelerateDecelerateInterpolator()).start();
        }
        if (z) {
            toggleZoom(false);
        }
    }

    private boolean setPreviewQuadrant(float f, float f2) {
        int i = this.previewQuadrant;
        int i2 = f > ((float) getWidth()) / 2.0f ? f2 > ((float) getHeight()) / 2.0f ? 1 : 4 : f2 > ((float) getHeight()) / 2.0f ? 2 : 3;
        this.previewQuadrant = i2;
        return i != i2;
    }

    public boolean onScaleBegin(ScaleGestureDetector scaleGestureDetector) {
        Log.i(TAG, "onScaleBegin");
        return true;
    }

    public boolean onScale(ScaleGestureDetector scaleGestureDetector) {
        float scaleFactor = scaleGestureDetector.getScaleFactor();
        Log.i(TAG, "onScale" + scaleFactor);
        if (this.lastScaleFactor == 0.0f || Math.signum(scaleFactor) == Math.signum(this.lastScaleFactor)) {
            float f = this.scale * scaleFactor;
            this.scale = f;
            this.scale = Math.max(MIN_ZOOM, Math.min(f, MAX_ZOOM));
            notifyScaleChanged();
            this.lastScaleFactor = scaleFactor;
            return true;
        }
        this.lastScaleFactor = 0.0f;
        return true;
    }

    private void notifyScaleChanged() {
        Iterator<OnZoomListener> it = this.listeners.iterator();
        while (it.hasNext()) {
            it.next().zoomChanged(this.scale);
        }
        ZoomButton zoomButton = this.toNotify;
        if (zoomButton != null) {
            zoomButton.updateZoom(this.scale);
        }
    }

    public void onScaleEnd(ScaleGestureDetector scaleGestureDetector) {
        Log.i(TAG, "onScaleEnd");
    }

    private void applyScaleAndTranslation() {
        child().setScaleX(this.scale);
        child().setScaleY(this.scale);
        child().setTranslationX(this.dx);
        child().setTranslationY(this.dy);
        invalidate();
    }

    private View child() {
        return this.child;
    }

    public void setChild(View view) {
        this.child = view;
    }

    /* access modifiers changed from: package-private */
    public float dpToPixels(int i) {
        return TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }

    /* access modifiers changed from: package-private */
    public float inRange(float f, float f2, float f3) {
        return Math.min(Math.max(f, f2), f3);
    }

    public PointF getViewOrigin() {
        return new PointF(inRange((((float) child().getWidth()) / 2.0f) - ((this.dx + (((float) getWidth()) / 2.0f)) / this.scale), 0.0f, (float) child().getWidth()), inRange((((float) child().getHeight()) / 2.0f) - ((this.dy + (((float) getHeight()) / 2.0f)) / this.scale), 0.0f, (float) child().getWidth()));
    }

    public boolean onTouch(View view, MotionEvent motionEvent) {
        if (!this.zoomEnabled) {
            return false;
        }
        int action = motionEvent.getAction() & 255;
        if (action == 0) {
            if (this.scale > MIN_ZOOM) {
                this.mode = Mode.DRAG;
                this.startX = motionEvent.getX() - this.prevDx;
                this.startY = motionEvent.getY() - this.prevDy;
            }
            if (setPreviewQuadrant(motionEvent.getX(), motionEvent.getY())) {
                invalidate();
            }
        } else if (action == 1) {
            this.mode = Mode.NONE;
            this.prevDx = this.dx;
            this.prevDy = this.dy;
        } else if (action != 2) {
            if (action == 5) {
                this.mode = Mode.ZOOM;
                if (setPreviewQuadrant(motionEvent.getX(), motionEvent.getY())) {
                    invalidate();
                }
            }
        } else if (this.mode == Mode.DRAG) {
            this.dx = motionEvent.getX() - this.startX;
            this.dy = motionEvent.getY() - this.startY;
        }
        this.scaleDetector.onTouchEvent(motionEvent);
        if ((this.mode == Mode.DRAG && this.scale >= MIN_ZOOM) || this.mode == Mode.ZOOM) {
            getParent().requestDisallowInterceptTouchEvent(true);
            float f = this.scale;
            float width = ((((float) child().getWidth()) - (((float) child().getWidth()) / f)) / 2.0f) * f;
            float f2 = this.scale;
            float height = ((((float) child().getHeight()) - (((float) child().getHeight()) / f2)) / 2.0f) * f2;
            this.dx = Math.min(Math.max(this.dx, -width), width);
            this.dy = Math.min(Math.max(this.dy, -height), height);
            applyScaleAndTranslation();
        }
        return true;
    }
}
