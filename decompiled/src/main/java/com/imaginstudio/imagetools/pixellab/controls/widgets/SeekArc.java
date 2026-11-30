package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.content.res.Resources;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.util.Log;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.View;
import android.widget.ScrollView;
import com.imaginstudio.imagetools.pixellab.R;

public class SeekArc extends View {
    private static int INVALID_PROGRESS_VALUE = -1;
    private static final String TAG = "SeekArc";
    private boolean drawMiddle = true;
    private ScrollView ignoreTouchFor = null;
    private final int mAngleOffset = -90;
    private Paint mArcPaint;
    private int mArcRadius = 0;
    private RectF mArcRect = new RectF();
    private int mArcWidth = 2;
    private boolean mClockwise = true;
    private int mMax = 100;
    private OnSeekArcChangeListener mOnSeekArcChangeListener;
    private int mProgress = 0;
    private Paint mProgressPaint;
    private Boolean mProgressShow = true;
    private float mProgressSweep = 0.0f;
    private int mProgressWidth = 4;
    private int mRotation = 0;
    private boolean mRoundedEdges = false;
    private int mStartAngle = 0;
    private int mSweepAngle = 360;
    private Drawable mThumb;
    private int mThumbXPos;
    private int mThumbYPos;
    private double mTouchAngle;
    private float mTouchIgnoreRadius;
    private boolean mTouchInside = true;
    private int mTranslateX;
    private int mTranslateY;

    public interface OnSeekArcChangeListener {
        void onProgressChanged(SeekArc seekArc, int i, boolean z);

        void onStartTrackingTouch(SeekArc seekArc);

        void onStopTrackingTouch(SeekArc seekArc);
    }

    public void setIgnoreTouchFor(ScrollView scrollView) {
        this.ignoreTouchFor = scrollView;
    }

    public SeekArc(Context context, Boolean bool) {
        super(context);
        this.mProgressShow = bool;
        init(context, (AttributeSet) null, 0);
    }

    public SeekArc(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init(context, attributeSet, R.attr.seekArcStyle);
    }

    public SeekArc(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        init(context, attributeSet, i);
    }

    private void init(Context context, AttributeSet attributeSet, int i) {
        Log.d(TAG, "Initialising SeekArc");
        Resources resources = getResources();
        float f = context.getResources().getDisplayMetrics().density;
        int color = resources.getColor(R.color.progress_gray_dark);
        int color2 = resources.getColor(17170450);
        this.mThumb = resources.getDrawable(R.drawable.seek_arc_control_selector);
        this.mProgressWidth = (int) (((float) this.mProgressWidth) * f);
        int i2 = 0;
        if (attributeSet != null) {
            TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.SeekArc, i, 0);
            Drawable drawable = obtainStyledAttributes.getDrawable(11);
            if (drawable != null) {
                this.mThumb = drawable;
            }
            int intrinsicHeight = this.mThumb.getIntrinsicHeight() / 2;
            int intrinsicWidth = this.mThumb.getIntrinsicWidth() / 2;
            this.mThumb.setBounds(-intrinsicWidth, -intrinsicHeight, intrinsicWidth, intrinsicHeight);
            this.mMax = obtainStyledAttributes.getInteger(3, this.mMax);
            this.mProgress = obtainStyledAttributes.getInteger(4, this.mProgress);
            this.mProgressWidth = (int) obtainStyledAttributes.getDimension(6, (float) this.mProgressWidth);
            this.mArcWidth = (int) obtainStyledAttributes.getDimension(1, (float) this.mArcWidth);
            this.mStartAngle = obtainStyledAttributes.getInt(9, this.mStartAngle);
            this.mSweepAngle = obtainStyledAttributes.getInt(10, this.mSweepAngle);
            this.mRotation = obtainStyledAttributes.getInt(7, this.mRotation);
            this.mRoundedEdges = obtainStyledAttributes.getBoolean(8, this.mRoundedEdges);
            this.mTouchInside = obtainStyledAttributes.getBoolean(13, this.mTouchInside);
            this.mClockwise = obtainStyledAttributes.getBoolean(2, this.mClockwise);
            color = obtainStyledAttributes.getColor(0, color);
            color2 = obtainStyledAttributes.getColor(5, color2);
            obtainStyledAttributes.recycle();
        }
        int i3 = this.mProgress;
        int i4 = this.mMax;
        if (i3 > i4) {
            i3 = i4;
        }
        this.mProgress = i3;
        if (i3 < 0) {
            i3 = 0;
        }
        this.mProgress = i3;
        int i5 = this.mSweepAngle;
        if (i5 > 360) {
            i5 = 360;
        }
        this.mSweepAngle = i5;
        if (i5 < 0) {
            i5 = 0;
        }
        this.mSweepAngle = i5;
        int i6 = this.mStartAngle;
        if (i6 > 360) {
            i6 = 0;
        }
        this.mStartAngle = i6;
        if (i6 >= 0) {
            i2 = i6;
        }
        this.mStartAngle = i2;
        Paint paint = new Paint();
        this.mArcPaint = paint;
        paint.setColor(color);
        this.mArcPaint.setAntiAlias(true);
        this.mArcPaint.setStyle(Paint.Style.STROKE);
        this.mArcPaint.setStrokeWidth((float) this.mArcWidth);
        Paint paint2 = new Paint();
        this.mProgressPaint = paint2;
        paint2.setColor(color2);
        this.mProgressPaint.setAntiAlias(true);
        this.mProgressPaint.setStyle(Paint.Style.STROKE);
        this.mProgressPaint.setStrokeWidth((float) this.mProgressWidth);
        if (this.mRoundedEdges) {
            this.mArcPaint.setStrokeCap(Paint.Cap.ROUND);
            this.mProgressPaint.setStrokeCap(Paint.Cap.ROUND);
        }
    }

    public void setmProgressShow(Boolean bool) {
        this.mProgressShow = bool;
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        if (this.drawMiddle) {
            Paint paint = new Paint(1);
            paint.setDither(true);
            paint.setColor(getResources().getColor(R.color.progress_gray_dark));
            paint.setTextSize((float) dpToPixels(20));
            canvas.drawText("" + this.mProgress, this.mArcRect.centerX() - (paint.measureText("" + this.mProgress) / 2.0f), this.mArcRect.centerY() + (Math.abs(paint.getFontMetrics().ascent) / 2.0f), paint);
        }
        if (!this.mClockwise) {
            canvas.scale(-1.0f, 1.0f, this.mArcRect.centerX(), this.mArcRect.centerY());
        }
        float f = (float) ((this.mStartAngle - 90) + this.mRotation);
        Canvas canvas2 = canvas;
        canvas2.drawArc(this.mArcRect, f, (float) this.mSweepAngle, false, this.mArcPaint);
        if (this.mProgressShow.booleanValue()) {
            canvas2.drawArc(this.mArcRect, f, this.mProgressSweep, false, this.mProgressPaint);
        }
        canvas2.translate((float) (this.mTranslateX - this.mThumbXPos), (float) (this.mTranslateY - this.mThumbYPos));
        this.mThumb.draw(canvas2);
    }

    /* access modifiers changed from: protected */
    public void onMeasure(int i, int i2) {
        int defaultSize = getDefaultSize(getSuggestedMinimumHeight(), i2);
        int defaultSize2 = getDefaultSize(getSuggestedMinimumWidth(), i);
        int min = Math.min(defaultSize2, defaultSize);
        this.mTranslateX = (int) (((float) defaultSize2) * 0.5f);
        this.mTranslateY = (int) (((float) defaultSize) * 0.5f);
        int paddingLeft = min - getPaddingLeft();
        int i3 = paddingLeft / 2;
        this.mArcRadius = i3;
        float f = (float) ((defaultSize / 2) - i3);
        float f2 = (float) ((defaultSize2 / 2) - i3);
        float f3 = (float) paddingLeft;
        this.mArcRect.set(f2, f, f2 + f3, f3 + f);
        double d = (double) (((int) this.mProgressSweep) + this.mStartAngle + this.mRotation + 90);
        this.mThumbXPos = (int) (((double) this.mArcRadius) * Math.cos(Math.toRadians(d)));
        this.mThumbYPos = (int) (((double) this.mArcRadius) * Math.sin(Math.toRadians(d)));
        setTouchInSide(this.mTouchInside);
        super.onMeasure(i, i2);
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        ScrollView scrollView;
        int action = motionEvent.getAction();
        if (action == 0) {
            onStartTrackingTouch();
            updateOnTouch(motionEvent);
            if (!ignoreTouch(motionEvent.getX(), motionEvent.getY()) && (scrollView = this.ignoreTouchFor) != null) {
                scrollView.requestDisallowInterceptTouchEvent(true);
            }
        } else if (action == 1) {
            onStopTrackingTouch();
            setPressed(false);
        } else if (action == 2) {
            updateOnTouch(motionEvent);
        } else if (action == 3) {
            onStopTrackingTouch();
            setPressed(false);
        }
        return true;
    }

    /* access modifiers changed from: protected */
    public void drawableStateChanged() {
        super.drawableStateChanged();
        Drawable drawable = this.mThumb;
        if (drawable != null && drawable.isStateful()) {
            this.mThumb.setState(getDrawableState());
        }
        invalidate();
    }

    private void onStartTrackingTouch() {
        OnSeekArcChangeListener onSeekArcChangeListener = this.mOnSeekArcChangeListener;
        if (onSeekArcChangeListener != null) {
            onSeekArcChangeListener.onStartTrackingTouch(this);
        }
    }

    private void onStopTrackingTouch() {
        OnSeekArcChangeListener onSeekArcChangeListener = this.mOnSeekArcChangeListener;
        if (onSeekArcChangeListener != null) {
            onSeekArcChangeListener.onStopTrackingTouch(this);
        }
    }

    private void updateOnTouch(MotionEvent motionEvent) {
        if (!ignoreTouch(motionEvent.getX(), motionEvent.getY())) {
            setPressed(true);
            double touchDegrees = getTouchDegrees(motionEvent.getX(), motionEvent.getY());
            this.mTouchAngle = touchDegrees;
            onProgressRefresh(getProgressForAngle(touchDegrees), true);
        }
    }

    private boolean ignoreTouch(float f, float f2) {
        float f3 = f - ((float) this.mTranslateX);
        float f4 = f2 - ((float) this.mTranslateY);
        return ((float) Math.sqrt((double) ((f3 * f3) + (f4 * f4)))) < this.mTouchIgnoreRadius;
    }

    private double getTouchDegrees(float f, float f2) {
        float f3 = f - ((float) this.mTranslateX);
        float f4 = f2 - ((float) this.mTranslateY);
        if (!this.mClockwise) {
            f3 = -f3;
        }
        double degrees = Math.toDegrees((Math.atan2((double) f4, (double) f3) + 1.5707963267948966d) - Math.toRadians((double) this.mRotation));
        if (degrees < 0.0d) {
            degrees += 360.0d;
        }
        return degrees - ((double) this.mStartAngle);
    }

    private int getProgressForAngle(double d) {
        int round = (int) Math.round(((double) valuePerDegree()) * d);
        if (round < 0) {
            round = INVALID_PROGRESS_VALUE;
        }
        return round > this.mMax ? INVALID_PROGRESS_VALUE : round;
    }

    private float valuePerDegree() {
        return ((float) this.mMax) / ((float) this.mSweepAngle);
    }

    private void onProgressRefresh(int i, boolean z) {
        updateProgress(i, z);
    }

    private void updateThumbPosition() {
        double d = (double) ((int) (((float) this.mStartAngle) + this.mProgressSweep + ((float) this.mRotation) + 90.0f));
        this.mThumbXPos = (int) (((double) this.mArcRadius) * Math.cos(Math.toRadians(d)));
        this.mThumbYPos = (int) (((double) this.mArcRadius) * Math.sin(Math.toRadians(d)));
    }

    private void updateProgress(int i, boolean z) {
        if (i != INVALID_PROGRESS_VALUE) {
            OnSeekArcChangeListener onSeekArcChangeListener = this.mOnSeekArcChangeListener;
            if (onSeekArcChangeListener != null) {
                onSeekArcChangeListener.onProgressChanged(this, i, z);
            }
            int i2 = this.mMax;
            if (i > i2) {
                i = i2;
            }
            if (this.mProgress < 0) {
                i = 0;
            }
            this.mProgress = i;
            this.mProgressSweep = (((float) i) / ((float) i2)) * ((float) this.mSweepAngle);
            updateThumbPosition();
            invalidate();
        }
    }

    public void setOnSeekArcChangeListener(OnSeekArcChangeListener onSeekArcChangeListener) {
        this.mOnSeekArcChangeListener = onSeekArcChangeListener;
    }

    public void setProgress(int i) {
        updateProgress(i, false);
    }

    public int getProgressWidth() {
        return this.mProgressWidth;
    }

    public void setProgressWidth(int i) {
        this.mProgressWidth = i;
        this.mProgressPaint.setStrokeWidth((float) i);
    }

    public int getArcWidth() {
        return this.mArcWidth;
    }

    public void setArcWidth(int i) {
        this.mArcWidth = i;
        this.mArcPaint.setStrokeWidth((float) i);
    }

    public int getArcRotation() {
        return this.mRotation;
    }

    public void setArcRotation(int i) {
        this.mRotation = i;
        updateThumbPosition();
    }

    public int getStartAngle() {
        return this.mStartAngle;
    }

    public void setStartAngle(int i) {
        this.mStartAngle = i;
        updateThumbPosition();
    }

    public int getSweepAngle() {
        return this.mSweepAngle;
    }

    public void setSweepAngle(int i) {
        this.mSweepAngle = i;
        updateThumbPosition();
    }

    public void setRoundedEdges(boolean z) {
        this.mRoundedEdges = z;
        if (z) {
            this.mArcPaint.setStrokeCap(Paint.Cap.ROUND);
            this.mProgressPaint.setStrokeCap(Paint.Cap.ROUND);
            return;
        }
        this.mArcPaint.setStrokeCap(Paint.Cap.SQUARE);
        this.mProgressPaint.setStrokeCap(Paint.Cap.SQUARE);
    }

    public void setTouchInSide(boolean z) {
        int intrinsicHeight = this.mThumb.getIntrinsicHeight() / 2;
        int intrinsicWidth = this.mThumb.getIntrinsicWidth() / 2;
        this.mTouchInside = z;
        if (z) {
            this.mTouchIgnoreRadius = ((float) this.mArcRadius) / 4.0f;
        } else {
            this.mTouchIgnoreRadius = (float) (this.mArcRadius - Math.min(intrinsicWidth, intrinsicHeight));
        }
    }

    public void setClockwise(boolean z) {
        this.mClockwise = z;
    }
}
