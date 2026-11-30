package com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.compat;

import android.animation.ValueAnimator;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.compat.AnimatorCompat;

public class AnimatorCompatV11 extends AnimatorCompat {
    ValueAnimator animator;

    public AnimatorCompatV11(float f, float f2, final AnimatorCompat.AnimationFrameUpdateListener animationFrameUpdateListener) {
        ValueAnimator ofFloat = ValueAnimator.ofFloat(new float[]{f, f2});
        this.animator = ofFloat;
        ofFloat.addUpdateListener(new ValueAnimator.AnimatorUpdateListener() {
            public void onAnimationUpdate(ValueAnimator valueAnimator) {
                animationFrameUpdateListener.onAnimationFrame(((Float) valueAnimator.getAnimatedValue()).floatValue());
            }
        });
    }

    public void cancel() {
        this.animator.cancel();
    }

    public boolean isRunning() {
        return this.animator.isRunning();
    }

    public void setDuration(int i) {
        this.animator.setDuration((long) i);
    }

    public void start() {
        this.animator.start();
    }
}
