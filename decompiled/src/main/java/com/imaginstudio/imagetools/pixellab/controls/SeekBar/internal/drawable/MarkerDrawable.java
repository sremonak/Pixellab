package com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable;

import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Animatable;
import android.os.SystemClock;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.Interpolator;

public class MarkerDrawable extends StateDrawable implements Animatable {
    private static final int ANIMATION_DURATION = 250;
    private static final long FRAME_DURATION = 16;
    private float mAnimationInitialValue;
    private float mClosedStateSize;
    private float mCurrentScale = 0.0f;
    /* access modifiers changed from: private */
    public int mDuration = 250;
    private int mEndColor;
    private int mExternalOffset;
    /* access modifiers changed from: private */
    public Interpolator mInterpolator = new AccelerateDecelerateInterpolator();
    private MarkerAnimationListener mMarkerListener;
    Matrix mMatrix = new Matrix();
    Path mPath = new Path();
    RectF mRect = new RectF();
    private boolean mReverse = false;
    /* access modifiers changed from: private */
    public boolean mRunning = false;
    private int mStartColor;
    /* access modifiers changed from: private */
    public long mStartTime;
    /* access modifiers changed from: private */
    public final Runnable mUpdater = new Runnable() {
        public void run() {
            long uptimeMillis = SystemClock.uptimeMillis();
            long access$000 = uptimeMillis - MarkerDrawable.this.mStartTime;
            if (access$000 < ((long) MarkerDrawable.this.mDuration)) {
                float interpolation = MarkerDrawable.this.mInterpolator.getInterpolation(((float) access$000) / ((float) MarkerDrawable.this.mDuration));
                MarkerDrawable markerDrawable = MarkerDrawable.this;
                markerDrawable.scheduleSelf(markerDrawable.mUpdater, uptimeMillis + 16);
                MarkerDrawable.this.updateAnimation(interpolation);
                return;
            }
            MarkerDrawable markerDrawable2 = MarkerDrawable.this;
            markerDrawable2.unscheduleSelf(markerDrawable2.mUpdater);
            boolean unused = MarkerDrawable.this.mRunning = false;
            MarkerDrawable.this.updateAnimation(1.0f);
            MarkerDrawable.this.notifyFinishedToListener();
        }
    };

    public interface MarkerAnimationListener {
        void onClosingComplete();

        void onOpeningComplete();
    }

    public void start() {
    }

    public MarkerDrawable(ColorStateList colorStateList, int i) {
        super(colorStateList);
        this.mClosedStateSize = (float) i;
        this.mStartColor = colorStateList.getColorForState(new int[]{16842919}, colorStateList.getDefaultColor());
        this.mEndColor = colorStateList.getDefaultColor();
    }

    public void setExternalOffset(int i) {
        this.mExternalOffset = i;
    }

    public void setColors(int i, int i2) {
        this.mStartColor = i;
        this.mEndColor = i2;
    }

    /* access modifiers changed from: package-private */
    public void doDraw(Canvas canvas, Paint paint) {
        if (!this.mPath.isEmpty()) {
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(blendColors(this.mStartColor, this.mEndColor, this.mCurrentScale));
            canvas.drawPath(this.mPath, paint);
        }
    }

    public Path getPath() {
        return this.mPath;
    }

    /* access modifiers changed from: protected */
    public void onBoundsChange(Rect rect) {
        super.onBoundsChange(rect);
        computePath(rect);
    }

    private void computePath(Rect rect) {
        float f = this.mCurrentScale;
        Path path = this.mPath;
        RectF rectF = this.mRect;
        Matrix matrix = this.mMatrix;
        path.reset();
        int min = Math.min(rect.width(), rect.height());
        float f2 = this.mClosedStateSize;
        float f3 = f2 + ((((float) min) - f2) * f);
        float f4 = f3 / 2.0f;
        float f5 = 1.0f - f;
        float f6 = f4 * f5;
        rectF.set((float) rect.left, (float) rect.top, ((float) rect.left) + f3, ((float) rect.top) + f3);
        path.addRoundRect(rectF, new float[]{f4, f4, f4, f4, f4, f4, f6, f6}, Path.Direction.CCW);
        matrix.reset();
        matrix.postRotate(-45.0f, ((float) rect.left) + f4, ((float) rect.top) + f4);
        matrix.postTranslate((((float) rect.width()) - f3) / 2.0f, 0.0f);
        matrix.postTranslate(0.0f, ((((float) rect.bottom) - f3) - ((float) this.mExternalOffset)) * f5);
        path.transform(matrix);
    }

    /* access modifiers changed from: private */
    public void updateAnimation(float f) {
        float f2 = this.mAnimationInitialValue;
        this.mCurrentScale = f2 + (((this.mReverse ? 0.0f : 1.0f) - f2) * f);
        computePath(getBounds());
        invalidateSelf();
    }

    public void animateToPressed() {
        unscheduleSelf(this.mUpdater);
        this.mReverse = false;
        float f = this.mCurrentScale;
        if (f < 1.0f) {
            this.mRunning = true;
            this.mAnimationInitialValue = f;
            this.mDuration = (int) ((1.0f - f) * 250.0f);
            long uptimeMillis = SystemClock.uptimeMillis();
            this.mStartTime = uptimeMillis;
            scheduleSelf(this.mUpdater, uptimeMillis + 16);
            return;
        }
        notifyFinishedToListener();
    }

    public void animateToNormal() {
        this.mReverse = true;
        unscheduleSelf(this.mUpdater);
        float f = this.mCurrentScale;
        if (f > 0.0f) {
            this.mRunning = true;
            this.mAnimationInitialValue = f;
            this.mDuration = 250 - ((int) ((1.0f - f) * 250.0f));
            long uptimeMillis = SystemClock.uptimeMillis();
            this.mStartTime = uptimeMillis;
            scheduleSelf(this.mUpdater, uptimeMillis + 16);
            return;
        }
        notifyFinishedToListener();
    }

    public void setMarkerListener(MarkerAnimationListener markerAnimationListener) {
        this.mMarkerListener = markerAnimationListener;
    }

    /* access modifiers changed from: private */
    public void notifyFinishedToListener() {
        MarkerAnimationListener markerAnimationListener = this.mMarkerListener;
        if (markerAnimationListener == null) {
            return;
        }
        if (this.mReverse) {
            markerAnimationListener.onClosingComplete();
        } else {
            markerAnimationListener.onOpeningComplete();
        }
    }

    public void stop() {
        unscheduleSelf(this.mUpdater);
    }

    public boolean isRunning() {
        return this.mRunning;
    }

    private static int blendColors(int i, int i2, float f) {
        float f2 = 1.0f - f;
        return Color.argb((int) ((((float) Color.alpha(i)) * f) + (((float) Color.alpha(i2)) * f2)), (int) ((((float) Color.red(i)) * f) + (((float) Color.red(i2)) * f2)), (int) ((((float) Color.green(i)) * f) + (((float) Color.green(i2)) * f2)), (int) ((((float) Color.blue(i)) * f) + (((float) Color.blue(i2)) * f2)));
    }
}
