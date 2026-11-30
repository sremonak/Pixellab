package com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable;

import android.content.res.ColorStateList;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.drawable.Animatable;
import android.os.SystemClock;
import android.view.animation.AccelerateDecelerateInterpolator;
import android.view.animation.Interpolator;
import androidx.core.internal.view.SupportMenu;

public class AlmostRippleDrawable extends StateDrawable implements Animatable {
    private static final float ACTIVE_SCALE = 1.0f;
    private static final int ANIMATION_DURATION = 250;
    private static final long FRAME_DURATION = 16;
    private static final float INACTIVE_SCALE = 0.0f;
    private float mAnimationInitialValue;
    private float mCurrentScale = 0.0f;
    private int mDisabledColor;
    /* access modifiers changed from: private */
    public int mDuration = 250;
    private int mFocusedColor;
    /* access modifiers changed from: private */
    public Interpolator mInterpolator = new AccelerateDecelerateInterpolator();
    private int mPressedColor;
    private boolean mReverse = false;
    private int mRippleBgColor;
    private int mRippleColor;
    /* access modifiers changed from: private */
    public boolean mRunning = false;
    /* access modifiers changed from: private */
    public long mStartTime;
    /* access modifiers changed from: private */
    public final Runnable mUpdater = new Runnable() {
        public void run() {
            long uptimeMillis = SystemClock.uptimeMillis();
            long access$000 = uptimeMillis - AlmostRippleDrawable.this.mStartTime;
            if (access$000 < ((long) AlmostRippleDrawable.this.mDuration)) {
                float interpolation = AlmostRippleDrawable.this.mInterpolator.getInterpolation(((float) access$000) / ((float) AlmostRippleDrawable.this.mDuration));
                AlmostRippleDrawable almostRippleDrawable = AlmostRippleDrawable.this;
                almostRippleDrawable.scheduleSelf(almostRippleDrawable.mUpdater, uptimeMillis + 16);
                AlmostRippleDrawable.this.updateAnimation(interpolation);
                return;
            }
            AlmostRippleDrawable almostRippleDrawable2 = AlmostRippleDrawable.this;
            almostRippleDrawable2.unscheduleSelf(almostRippleDrawable2.mUpdater);
            boolean unused = AlmostRippleDrawable.this.mRunning = false;
            AlmostRippleDrawable.this.updateAnimation(AlmostRippleDrawable.ACTIVE_SCALE);
        }
    };

    private int decreasedAlpha(int i) {
        return (i * 100) >> 8;
    }

    public void start() {
    }

    public void stop() {
    }

    public AlmostRippleDrawable(ColorStateList colorStateList) {
        super(colorStateList);
        this.mFocusedColor = colorStateList.getColorForState(new int[]{16842908}, SupportMenu.CATEGORY_MASK);
        this.mPressedColor = colorStateList.getColorForState(new int[]{16842919}, SupportMenu.CATEGORY_MASK);
        this.mDisabledColor = colorStateList.getColorForState(new int[]{-16842910}, SupportMenu.CATEGORY_MASK);
    }

    public void doDraw(Canvas canvas, Paint paint) {
        Rect bounds = getBounds();
        int min = Math.min(bounds.width(), bounds.height());
        float f = this.mCurrentScale;
        int i = this.mRippleColor;
        int i2 = this.mRippleBgColor;
        float f2 = (float) (min / 2);
        float f3 = f2 * f;
        if (f > 0.0f) {
            if (i2 != 0) {
                paint.setColor(i2);
                paint.setAlpha(decreasedAlpha(Color.alpha(i2)));
                canvas.drawCircle((float) bounds.centerX(), (float) bounds.centerY(), f2, paint);
            }
            if (i != 0) {
                paint.setColor(i);
                paint.setAlpha(modulateAlpha(Color.alpha(i)));
                canvas.drawCircle((float) bounds.centerX(), (float) bounds.centerY(), f3, paint);
            }
        }
    }

    public boolean setState(int[] iArr) {
        boolean z = false;
        for (int i : getState()) {
            if (i == 16842919) {
                z = true;
            }
        }
        super.setState(iArr);
        boolean z2 = false;
        boolean z3 = false;
        boolean z4 = true;
        for (int i2 : iArr) {
            if (i2 == 16842908) {
                z3 = true;
            } else if (i2 == 16842919) {
                z2 = true;
            } else if (i2 == 16842910) {
                z4 = false;
            }
        }
        if (z4) {
            unscheduleSelf(this.mUpdater);
            this.mRippleColor = this.mDisabledColor;
            this.mRippleBgColor = 0;
            this.mCurrentScale = 0.5f;
            invalidateSelf();
        } else if (z2) {
            animateToPressed();
            int i3 = this.mPressedColor;
            this.mRippleBgColor = i3;
            this.mRippleColor = i3;
        } else if (z) {
            int i4 = this.mPressedColor;
            this.mRippleBgColor = i4;
            this.mRippleColor = i4;
            animateToNormal();
        } else if (z3) {
            this.mRippleColor = this.mFocusedColor;
            this.mRippleBgColor = 0;
            this.mCurrentScale = ACTIVE_SCALE;
            invalidateSelf();
        } else {
            this.mRippleColor = 0;
            this.mRippleBgColor = 0;
            this.mCurrentScale = 0.0f;
            invalidateSelf();
        }
        return true;
    }

    public void animateToPressed() {
        unscheduleSelf(this.mUpdater);
        float f = this.mCurrentScale;
        if (f < ACTIVE_SCALE) {
            this.mReverse = false;
            this.mRunning = true;
            this.mAnimationInitialValue = f;
            this.mDuration = (int) ((ACTIVE_SCALE - ((f - 0.0f) / ACTIVE_SCALE)) * 250.0f);
            long uptimeMillis = SystemClock.uptimeMillis();
            this.mStartTime = uptimeMillis;
            scheduleSelf(this.mUpdater, uptimeMillis + 16);
        }
    }

    public void animateToNormal() {
        unscheduleSelf(this.mUpdater);
        float f = this.mCurrentScale;
        if (f > 0.0f) {
            this.mReverse = true;
            this.mRunning = true;
            this.mAnimationInitialValue = f;
            this.mDuration = (int) ((ACTIVE_SCALE - ((f - ACTIVE_SCALE) / -1.0f)) * 250.0f);
            long uptimeMillis = SystemClock.uptimeMillis();
            this.mStartTime = uptimeMillis;
            scheduleSelf(this.mUpdater, uptimeMillis + 16);
        }
    }

    /* access modifiers changed from: private */
    public void updateAnimation(float f) {
        float f2 = this.mAnimationInitialValue;
        this.mCurrentScale = f2 + (((this.mReverse ? 0.0f : ACTIVE_SCALE) - f2) * f);
        invalidateSelf();
    }

    public boolean isRunning() {
        return this.mRunning;
    }
}
