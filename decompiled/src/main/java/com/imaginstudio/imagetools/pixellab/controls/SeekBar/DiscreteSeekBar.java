package com.imaginstudio.imagetools.pixellab.controls.SeekBar;

import android.content.Context;
import android.content.res.ColorStateList;
import android.content.res.TypedArray;
import android.graphics.Canvas;
import android.graphics.PorterDuff;
import android.graphics.Rect;
import android.graphics.drawable.Drawable;
import android.os.Parcel;
import android.os.Parcelable;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.KeyEvent;
import android.view.MotionEvent;
import android.view.View;
import android.view.ViewConfiguration;
import android.view.ViewParent;
import androidx.core.graphics.drawable.DrawableCompat;
import androidx.core.view.MotionEventCompat;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.PopupIndicator;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.compat.AnimatorCompat;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.compat.SeekBarCompat;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable.MarkerDrawable;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable.ThumbDrawable;
import com.imaginstudio.imagetools.pixellab.controls.SeekBar.internal.drawable.TrackRectDrawable;
import java.util.Formatter;
import java.util.Locale;

public class DiscreteSeekBar extends View {
    private static final String DEFAULT_FORMATTER = "%d";
    private static final int FOCUSED_STATE = 16842908;
    private static final int INDICATOR_DELAY_FOR_TAPS = 150;
    private static final int PRESSED_STATE = 16842919;
    private static final int PROGRESS_ANIMATION_DURATION = 250;
    private static final boolean isLollipopOrGreater = true;
    private boolean bubbleEnabled;
    private int mAddedTouchBounds;
    private boolean mAllowTrackClick;
    private float mAnimationPosition;
    private int mAnimationTarget;
    private float mDownX;
    private int mDragOffset;
    private MarkerDrawable.MarkerAnimationListener mFloaterListener;
    private StringBuilder mFormatBuilder;
    Formatter mFormatter;
    private PopupIndicator mIndicator;
    private String mIndicatorFormatter;
    private Rect mInvalidateRect;
    private boolean mIsDragging;
    private int mKeyProgressIncrement;
    private int mMax;
    private int mMin;
    private boolean mMirrorForRtl;
    private NumericTransformer mNumericTransformer;
    private AnimatorCompat mPositionAnimator;
    private OnProgressChangeListener mPublicChangeListener;
    private Drawable mRipple;
    private Drawable mScrubber;
    private int mScrubberHeight;
    private Runnable mShowIndicatorRunnable;
    private Rect mTempRect;
    /* access modifiers changed from: private */
    public ThumbDrawable mThumb;
    private float mTouchSlop;
    private Drawable mTrack;
    private int mTrackHeight;
    private int mValue;
    private boolean notifyButtonAsStopTrack;

    public interface OnProgressChangeListener {

        /* renamed from: com.imaginstudio.imagetools.pixellab.controls.SeekBar.DiscreteSeekBar$OnProgressChangeListener$-CC  reason: invalid class name */
        public final /* synthetic */ class CC {
            public static void $default$onStartTrackingTouch(OnProgressChangeListener _this, DiscreteSeekBar discreteSeekBar) {
            }

            public static void $default$onStopTrackingTouch(OnProgressChangeListener _this, DiscreteSeekBar discreteSeekBar) {
            }
        }

        void onProgressChanged(DiscreteSeekBar discreteSeekBar, int i, boolean z);

        void onStartTrackingTouch(DiscreteSeekBar discreteSeekBar);

        void onStopTrackingTouch(DiscreteSeekBar discreteSeekBar);
    }

    public boolean isRtl() {
        return false;
    }

    /* access modifiers changed from: protected */
    public void onHideBubble() {
    }

    /* access modifiers changed from: protected */
    public void onShowBubble() {
    }

    /* access modifiers changed from: protected */
    public void onValueChanged(int i) {
    }

    public static abstract class NumericTransformer {
        public abstract int transform(int i);

        public boolean useStringTransform() {
            return false;
        }

        public String transformToString(int i) {
            return String.valueOf(i);
        }
    }

    private static class DefaultNumericTransformer extends NumericTransformer {
        public int transform(int i) {
            return i;
        }

        private DefaultNumericTransformer() {
        }
    }

    public DiscreteSeekBar(Context context) {
        this(context, (AttributeSet) null);
    }

    public DiscreteSeekBar(Context context, AttributeSet attributeSet) {
        this(context, attributeSet, R.style.DefaultSeekBar);
    }

    public DiscreteSeekBar(Context context, AttributeSet attributeSet, int i) {
        super(context, attributeSet, i);
        int i2;
        int i3;
        this.mKeyProgressIncrement = 1;
        this.mMirrorForRtl = false;
        this.mAllowTrackClick = true;
        this.bubbleEnabled = false;
        this.mInvalidateRect = new Rect();
        this.mTempRect = new Rect();
        this.mShowIndicatorRunnable = new Runnable() {
            public void run() {
                DiscreteSeekBar.this.showFloater();
            }
        };
        this.mFloaterListener = new MarkerDrawable.MarkerAnimationListener() {
            public void onOpeningComplete() {
            }

            public void onClosingComplete() {
                DiscreteSeekBar.this.mThumb.animateToNormal();
            }
        };
        setFocusable(true);
        setWillNotDraw(false);
        this.mTouchSlop = (float) ViewConfiguration.get(context).getScaledTouchSlop();
        float f = context.getResources().getDisplayMetrics().density;
        this.mTrackHeight = (int) (1.0f * f);
        this.mScrubberHeight = (int) (4.0f * f);
        int i4 = (int) (12.0f * f);
        this.mAddedTouchBounds = (((int) (f * 32.0f)) - i4) / 2;
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.DiscreteSeekBar, R.attr.discreteSeekBarStyle, i);
        this.mMirrorForRtl = obtainStyledAttributes.getBoolean(8, this.mMirrorForRtl);
        this.mAllowTrackClick = obtainStyledAttributes.getBoolean(0, this.mAllowTrackClick);
        TypedValue typedValue = new TypedValue();
        int i5 = 100;
        if (obtainStyledAttributes.getValue(6, typedValue)) {
            if (typedValue.type == 5) {
                i5 = obtainStyledAttributes.getDimensionPixelSize(6, 100);
            } else {
                i5 = obtainStyledAttributes.getInteger(6, 100);
            }
        }
        if (obtainStyledAttributes.getValue(7, typedValue)) {
            i2 = typedValue.type == 5 ? obtainStyledAttributes.getDimensionPixelSize(7, 0) : obtainStyledAttributes.getInteger(7, 0);
        } else {
            i2 = 0;
        }
        if (obtainStyledAttributes.getValue(12, typedValue)) {
            i3 = typedValue.type == 5 ? obtainStyledAttributes.getDimensionPixelSize(12, 0) : obtainStyledAttributes.getInteger(12, 0);
        } else {
            i3 = 0;
        }
        this.mMin = i2;
        this.mMax = Math.max(i2 + 1, i5);
        this.mValue = Math.max(i2, Math.min(i5, i3));
        updateKeyboardRange();
        this.mIndicatorFormatter = obtainStyledAttributes.getString(4);
        ColorStateList colorStateList = obtainStyledAttributes.getColorStateList(11);
        ColorStateList colorStateList2 = obtainStyledAttributes.getColorStateList(9);
        ColorStateList colorStateList3 = obtainStyledAttributes.getColorStateList(10);
        boolean isInEditMode = isInEditMode();
        if (isInEditMode && colorStateList3 == null) {
            colorStateList3 = new ColorStateList(new int[][]{new int[0]}, new int[]{-12303292});
        }
        if (isInEditMode && colorStateList == null) {
            colorStateList = new ColorStateList(new int[][]{new int[0]}, new int[]{-7829368});
        }
        if (isInEditMode && colorStateList2 == null) {
            colorStateList2 = new ColorStateList(new int[][]{new int[0]}, new int[]{-16738680});
        }
        Drawable ripple = SeekBarCompat.getRipple(colorStateList3);
        this.mRipple = ripple;
        if (isLollipopOrGreater) {
            SeekBarCompat.setBackground(this, ripple);
        } else {
            ripple.setCallback(this);
        }
        TrackRectDrawable trackRectDrawable = new TrackRectDrawable(colorStateList);
        this.mTrack = trackRectDrawable;
        trackRectDrawable.setCallback(this);
        TrackRectDrawable trackRectDrawable2 = new TrackRectDrawable(colorStateList2);
        this.mScrubber = trackRectDrawable2;
        trackRectDrawable2.setCallback(this);
        ThumbDrawable thumbDrawable = new ThumbDrawable(colorStateList2, i4);
        this.mThumb = thumbDrawable;
        thumbDrawable.setCallback(this);
        ThumbDrawable thumbDrawable2 = this.mThumb;
        thumbDrawable2.setBounds(0, 0, thumbDrawable2.getIntrinsicWidth(), this.mThumb.getIntrinsicHeight());
        if (!isInEditMode) {
            PopupIndicator popupIndicator = new PopupIndicator(context, attributeSet, i, convertValueToMessage(this.mMax));
            this.mIndicator = popupIndicator;
            popupIndicator.setListener(this.mFloaterListener);
        }
        setBubbleEnabled(obtainStyledAttributes.getBoolean(3, true));
        obtainStyledAttributes.recycle();
        setNumericTransformer(new DefaultNumericTransformer());
    }

    public boolean isBubbleEnabled() {
        return this.bubbleEnabled;
    }

    public void setBubbleEnabled(boolean z) {
        this.bubbleEnabled = z;
    }

    public void setIndicatorFormatter(String str) {
        this.mIndicatorFormatter = str;
        updateProgressMessage(this.mValue);
    }

    public void setNumericTransformer(NumericTransformer numericTransformer) {
        if (numericTransformer == null) {
            numericTransformer = new DefaultNumericTransformer();
        }
        this.mNumericTransformer = numericTransformer;
        if (!isInEditMode()) {
            if (this.mNumericTransformer.useStringTransform()) {
                this.mIndicator.updateSizes(this.mNumericTransformer.transformToString(this.mMax));
            } else {
                this.mIndicator.updateSizes(convertValueToMessage(this.mNumericTransformer.transform(this.mMax)));
            }
        }
        updateProgressMessage(this.mValue);
    }

    public NumericTransformer getNumericTransformer() {
        return this.mNumericTransformer;
    }

    public void setMax(int i) {
        this.mMax = i;
        if (i < this.mMin) {
            setMin(i - 1);
        }
        updateKeyboardRange();
        int i2 = this.mValue;
        int i3 = this.mMin;
        if (i2 < i3 || i2 > this.mMax) {
            setProgress(i3);
        }
    }

    public int getMax() {
        return this.mMax;
    }

    public void setMin(int i) {
        this.mMin = i;
        if (i > this.mMax) {
            setMax(i + 1);
        }
        updateKeyboardRange();
        int i2 = this.mValue;
        int i3 = this.mMin;
        if (i2 < i3 || i2 > this.mMax) {
            setProgress(i3);
        }
    }

    public int getMin() {
        return this.mMin;
    }

    public void setProgress(int i) {
        setProgress(i, false);
    }

    public void setProgressAsIfTheUserHadDoneSo(int i) {
        OnProgressChangeListener onProgressChangeListener;
        setProgress(i, true);
        if (this.notifyButtonAsStopTrack && (onProgressChangeListener = this.mPublicChangeListener) != null) {
            onProgressChangeListener.onStopTrackingTouch(this);
        }
    }

    public void setNotifyButtonAsStopTrack(boolean z) {
        this.notifyButtonAsStopTrack = z;
    }

    private void setProgress(int i, boolean z) {
        int max = Math.max(this.mMin, Math.min(this.mMax, i));
        if (isAnimationRunning()) {
            this.mPositionAnimator.cancel();
        }
        if (this.mValue != max) {
            this.mValue = max;
            notifyProgress(max, z);
            updateProgressMessage(max);
            updateThumbPosFromCurrentProgress();
        }
    }

    public int getProgress() {
        return this.mValue;
    }

    public void setOnProgressChangeListener(OnProgressChangeListener onProgressChangeListener) {
        this.mPublicChangeListener = onProgressChangeListener;
    }

    public void setThumbColor(int i, int i2) {
        this.mThumb.setColorStateList(ColorStateList.valueOf(i));
        this.mIndicator.setColors(i, i2);
    }

    public void setScrubberColor(int i) {
        this.mScrubber.setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
    }

    private void notifyProgress(int i, boolean z) {
        OnProgressChangeListener onProgressChangeListener = this.mPublicChangeListener;
        if (onProgressChangeListener != null) {
            onProgressChangeListener.onProgressChanged(this, i, z);
        }
        onValueChanged(i);
    }

    private void notifyBubble(boolean z) {
        if (z) {
            onShowBubble();
        } else {
            onHideBubble();
        }
    }

    private void updateKeyboardRange() {
        int i = this.mMax - this.mMin;
        int i2 = this.mKeyProgressIncrement;
        if (i2 == 0 || i / i2 > 20) {
            this.mKeyProgressIncrement = Math.max(1, Math.round(((float) i) / 20.0f));
        }
    }

    /* access modifiers changed from: protected */
    public void onMeasure(int i, int i2) {
        setMeasuredDimension(View.MeasureSpec.getSize(i), this.mThumb.getIntrinsicHeight() + getPaddingTop() + getPaddingBottom() + (this.mAddedTouchBounds * 2));
    }

    /* access modifiers changed from: protected */
    public void onLayout(boolean z, int i, int i2, int i3, int i4) {
        super.onLayout(z, i, i2, i3, i4);
        boolean z2 = z;
        if (z2) {
            removeCallbacks(this.mShowIndicatorRunnable);
            if (!isInEditMode()) {
                this.mIndicator.dismissComplete();
            }
            updateFromDrawableState();
        }
    }

    public void scheduleDrawable(Drawable drawable, Runnable runnable, long j) {
        super.scheduleDrawable(drawable, runnable, j);
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        int intrinsicWidth = this.mThumb.getIntrinsicWidth();
        int intrinsicHeight = this.mThumb.getIntrinsicHeight();
        int i5 = this.mAddedTouchBounds;
        int i6 = intrinsicWidth / 2;
        int paddingLeft = getPaddingLeft() + i5;
        int paddingRight = getPaddingRight();
        int height = (getHeight() - getPaddingBottom()) - i5;
        this.mThumb.setBounds(paddingLeft, height - intrinsicHeight, intrinsicWidth + paddingLeft, height);
        int max = Math.max(this.mTrackHeight / 2, 1);
        int i7 = paddingLeft + i6;
        int i8 = height - i6;
        this.mTrack.setBounds(i7, i8 - max, ((getWidth() - i6) - paddingRight) - i5, max + i8);
        int max2 = Math.max(this.mScrubberHeight / 2, 2);
        this.mScrubber.setBounds(i7, i8 - max2, i7, i8 + max2);
        updateThumbPosFromCurrentProgress();
    }

    /* access modifiers changed from: protected */
    public synchronized void onDraw(Canvas canvas) {
        if (!isLollipopOrGreater) {
            this.mRipple.draw(canvas);
        }
        super.onDraw(canvas);
        this.mTrack.draw(canvas);
        this.mScrubber.draw(canvas);
        this.mThumb.draw(canvas);
    }

    /* access modifiers changed from: protected */
    public void drawableStateChanged() {
        super.drawableStateChanged();
        updateFromDrawableState();
    }

    private void updateFromDrawableState() {
        int[] drawableState = getDrawableState();
        boolean z = false;
        boolean z2 = false;
        for (int i : drawableState) {
            if (i == FOCUSED_STATE) {
                z = true;
            } else if (i == PRESSED_STATE) {
                z2 = true;
            }
        }
        if (!isEnabled() || (!z && !z2)) {
            hideFloater();
        } else {
            removeCallbacks(this.mShowIndicatorRunnable);
            postDelayed(this.mShowIndicatorRunnable, 150);
        }
        this.mThumb.setState(drawableState);
        this.mTrack.setState(drawableState);
        this.mScrubber.setState(drawableState);
        this.mRipple.setState(drawableState);
    }

    private void updateProgressMessage(int i) {
        if (isInEditMode()) {
            return;
        }
        if (this.mNumericTransformer.useStringTransform()) {
            this.mIndicator.setValue(this.mNumericTransformer.transformToString(i));
        } else {
            this.mIndicator.setValue(convertValueToMessage(this.mNumericTransformer.transform(i)));
        }
    }

    private String convertValueToMessage(int i) {
        String str = this.mIndicatorFormatter;
        if (str == null) {
            str = DEFAULT_FORMATTER;
        }
        Formatter formatter = this.mFormatter;
        if (formatter == null || !formatter.locale().equals(Locale.getDefault())) {
            int length = str.length() + String.valueOf(this.mMax).length();
            StringBuilder sb = this.mFormatBuilder;
            if (sb == null) {
                this.mFormatBuilder = new StringBuilder(length);
            } else {
                sb.ensureCapacity(length);
            }
            this.mFormatter = new Formatter(this.mFormatBuilder, Locale.getDefault());
        } else {
            this.mFormatBuilder.setLength(0);
        }
        return this.mFormatter.format(str, new Object[]{Integer.valueOf(i)}).toString();
    }

    /* JADX WARNING: Code restructure failed: missing block: B:9:0x0015, code lost:
        if (r0 != 3) goto L_0x0048;
     */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!isEnabled()) {
            return false;
        }
        int actionMasked = MotionEventCompat.getActionMasked(motionEvent);
        if (actionMasked != 0) {
            if (actionMasked != 1) {
                if (actionMasked == 2) {
                    if (isDragging()) {
                        updateDragging(motionEvent);
                    } else if (Math.abs(motionEvent.getX() - this.mDownX) > this.mTouchSlop) {
                        startDragging(motionEvent, false);
                    }
                }
            }
            stopDragging();
        } else {
            this.mDownX = motionEvent.getX();
            startDragging(motionEvent, isInScrollingContainer());
        }
        return true;
    }

    private boolean isInScrollingContainer() {
        return SeekBarCompat.isInScrollingContainer(getParent());
    }

    private boolean startDragging(MotionEvent motionEvent, boolean z) {
        Rect rect = this.mTempRect;
        this.mThumb.copyBounds(rect);
        int i = this.mAddedTouchBounds;
        rect.inset(-i, -i);
        boolean contains = rect.contains((int) motionEvent.getX(), (int) motionEvent.getY());
        this.mIsDragging = contains;
        if (!contains && this.mAllowTrackClick && !z) {
            this.mIsDragging = true;
            this.mDragOffset = (rect.width() / 2) - this.mAddedTouchBounds;
            updateDragging(motionEvent);
            this.mThumb.copyBounds(rect);
            int i2 = this.mAddedTouchBounds;
            rect.inset(-i2, -i2);
        }
        if (this.mIsDragging) {
            setPressed(true);
            attemptClaimDrag();
            setHotspot(motionEvent.getX(), motionEvent.getY());
            this.mDragOffset = (int) ((motionEvent.getX() - ((float) rect.left)) - ((float) this.mAddedTouchBounds));
            OnProgressChangeListener onProgressChangeListener = this.mPublicChangeListener;
            if (onProgressChangeListener != null) {
                onProgressChangeListener.onStartTrackingTouch(this);
            }
        }
        return this.mIsDragging;
    }

    private boolean isDragging() {
        return this.mIsDragging;
    }

    private void stopDragging() {
        OnProgressChangeListener onProgressChangeListener = this.mPublicChangeListener;
        if (onProgressChangeListener != null) {
            onProgressChangeListener.onStopTrackingTouch(this);
        }
        this.mIsDragging = false;
        setPressed(false);
    }

    public boolean onKeyDown(int i, KeyEvent keyEvent) {
        if (isEnabled()) {
            int animatedProgress = getAnimatedProgress();
            if (i != 21) {
                if (i == 22) {
                    if (animatedProgress >= this.mMax) {
                        return true;
                    }
                    animateSetProgress(animatedProgress + this.mKeyProgressIncrement);
                    return true;
                }
            } else if (animatedProgress <= this.mMin) {
                return true;
            } else {
                animateSetProgress(animatedProgress - this.mKeyProgressIncrement);
                return true;
            }
        }
        return super.onKeyDown(i, keyEvent);
    }

    private int getAnimatedProgress() {
        return isAnimationRunning() ? getAnimationTarget() : this.mValue;
    }

    /* access modifiers changed from: package-private */
    public boolean isAnimationRunning() {
        AnimatorCompat animatorCompat = this.mPositionAnimator;
        return animatorCompat != null && animatorCompat.isRunning();
    }

    /* access modifiers changed from: package-private */
    public void animateSetProgress(int i) {
        float animationPosition = isAnimationRunning() ? getAnimationPosition() : (float) getProgress();
        int i2 = this.mMin;
        if (i < i2 || i > (i2 = this.mMax)) {
            i = i2;
        }
        AnimatorCompat animatorCompat = this.mPositionAnimator;
        if (animatorCompat != null) {
            animatorCompat.cancel();
        }
        this.mAnimationTarget = i;
        AnimatorCompat create = AnimatorCompat.create(animationPosition, (float) i, new AnimatorCompat.AnimationFrameUpdateListener() {
            public void onAnimationFrame(float f) {
                DiscreteSeekBar.this.setAnimationPosition(f);
            }
        });
        this.mPositionAnimator = create;
        create.setDuration(250);
        this.mPositionAnimator.start();
    }

    private int getAnimationTarget() {
        return this.mAnimationTarget;
    }

    /* access modifiers changed from: package-private */
    public void setAnimationPosition(float f) {
        this.mAnimationPosition = f;
        int i = this.mMin;
        updateProgressFromAnimation((f - ((float) i)) / ((float) (this.mMax - i)));
    }

    /* access modifiers changed from: package-private */
    public float getAnimationPosition() {
        return this.mAnimationPosition;
    }

    private void updateDragging(MotionEvent motionEvent) {
        setHotspot(motionEvent.getX(), motionEvent.getY());
        int width = this.mThumb.getBounds().width() / 2;
        int i = this.mAddedTouchBounds;
        int x = (((int) motionEvent.getX()) - this.mDragOffset) + width;
        int paddingLeft = getPaddingLeft() + width + i;
        int width2 = getWidth() - ((getPaddingRight() + width) + i);
        if (x < paddingLeft) {
            x = paddingLeft;
        } else if (x > width2) {
            x = width2;
        }
        float f = ((float) (x - paddingLeft)) / ((float) (width2 - paddingLeft));
        if (isRtl()) {
            f = 1.0f - f;
        }
        int i2 = this.mMax;
        int i3 = this.mMin;
        setProgress(Math.round((f * ((float) (i2 - i3))) + ((float) i3)), true);
    }

    private void updateProgressFromAnimation(float f) {
        int width = this.mThumb.getBounds().width() / 2;
        int i = this.mAddedTouchBounds;
        int width2 = (getWidth() - ((getPaddingRight() + width) + i)) - ((getPaddingLeft() + width) + i);
        int i2 = this.mMax;
        int i3 = this.mMin;
        int round = Math.round((((float) (i2 - i3)) * f) + ((float) i3));
        if (round != getProgress()) {
            this.mValue = round;
            notifyProgress(round, true);
            updateProgressMessage(round);
        }
        updateThumbPos((int) ((f * ((float) width2)) + 0.5f));
    }

    private void updateThumbPosFromCurrentProgress() {
        int intrinsicWidth = this.mThumb.getIntrinsicWidth();
        int i = this.mAddedTouchBounds;
        int i2 = intrinsicWidth / 2;
        int i3 = this.mValue;
        int i4 = this.mMin;
        updateThumbPos((int) (((((float) (i3 - i4)) / ((float) (this.mMax - i4))) * ((float) ((getWidth() - ((getPaddingRight() + i2) + i)) - ((getPaddingLeft() + i2) + i)))) + 0.5f));
    }

    private void updateThumbPos(int i) {
        int i2;
        int i3;
        int intrinsicWidth = this.mThumb.getIntrinsicWidth();
        int i4 = intrinsicWidth / 2;
        if (isRtl()) {
            i3 = (getWidth() - getPaddingRight()) - this.mAddedTouchBounds;
            i2 = (i3 - i) - intrinsicWidth;
        } else {
            i3 = getPaddingLeft() + this.mAddedTouchBounds;
            i2 = i + i3;
        }
        this.mThumb.copyBounds(this.mInvalidateRect);
        this.mThumb.setBounds(i2, this.mInvalidateRect.top, intrinsicWidth + i2, this.mInvalidateRect.bottom);
        if (isRtl()) {
            this.mScrubber.getBounds().right = i3 - i4;
            this.mScrubber.getBounds().left = i2 + i4;
        } else {
            this.mScrubber.getBounds().left = i3 + i4;
            this.mScrubber.getBounds().right = i2 + i4;
        }
        Rect rect = this.mTempRect;
        this.mThumb.copyBounds(rect);
        if (!isInEditMode()) {
            this.mIndicator.move(rect.centerX());
        }
        Rect rect2 = this.mInvalidateRect;
        int i5 = this.mAddedTouchBounds;
        rect2.inset(-i5, -i5);
        int i6 = this.mAddedTouchBounds;
        rect.inset(-i6, -i6);
        this.mInvalidateRect.union(rect);
        SeekBarCompat.setHotspotBounds(this.mRipple, rect.left, rect.top, rect.right, rect.bottom);
        invalidate(this.mInvalidateRect);
    }

    private void setHotspot(float f, float f2) {
        DrawableCompat.setHotspot(this.mRipple, f, f2);
    }

    /* access modifiers changed from: protected */
    public boolean verifyDrawable(Drawable drawable) {
        return drawable == this.mThumb || drawable == this.mTrack || drawable == this.mScrubber || drawable == this.mRipple || super.verifyDrawable(drawable);
    }

    private void attemptClaimDrag() {
        ViewParent parent = getParent();
        if (parent != null) {
            parent.requestDisallowInterceptTouchEvent(true);
        }
    }

    /* access modifiers changed from: private */
    public void showFloater() {
        if (isBubbleEnabled() && !isInEditMode()) {
            this.mThumb.animateToPressed();
            this.mIndicator.showIndicator(this, this.mThumb.getBounds());
            notifyBubble(true);
        }
    }

    private void hideFloater() {
        removeCallbacks(this.mShowIndicatorRunnable);
        if (!isInEditMode()) {
            this.mIndicator.dismiss();
            notifyBubble(false);
        }
    }

    /* access modifiers changed from: protected */
    public void onDetachedFromWindow() {
        super.onDetachedFromWindow();
        removeCallbacks(this.mShowIndicatorRunnable);
        if (!isInEditMode()) {
            this.mIndicator.dismissComplete();
        }
    }

    /* access modifiers changed from: protected */
    public Parcelable onSaveInstanceState() {
        CustomState customState = new CustomState(super.onSaveInstanceState());
        int unused = customState.progress = getProgress();
        int unused2 = customState.max = this.mMax;
        int unused3 = customState.min = this.mMin;
        return customState;
    }

    /* access modifiers changed from: protected */
    public void onRestoreInstanceState(Parcelable parcelable) {
        if (parcelable == null || !parcelable.getClass().equals(CustomState.class)) {
            super.onRestoreInstanceState(parcelable);
            return;
        }
        CustomState customState = (CustomState) parcelable;
        setMin(customState.min);
        setMax(customState.max);
        setProgress(customState.progress, false);
        super.onRestoreInstanceState(customState.getSuperState());
    }

    static class CustomState extends View.BaseSavedState {
        public static final Parcelable.Creator<CustomState> CREATOR = new Parcelable.Creator<CustomState>() {
            public CustomState[] newArray(int i) {
                return new CustomState[i];
            }

            public CustomState createFromParcel(Parcel parcel) {
                return new CustomState(parcel);
            }
        };
        /* access modifiers changed from: private */
        public int max;
        /* access modifiers changed from: private */
        public int min;
        /* access modifiers changed from: private */
        public int progress;

        public CustomState(Parcel parcel) {
            super(parcel);
            this.progress = parcel.readInt();
            this.max = parcel.readInt();
            this.min = parcel.readInt();
        }

        public CustomState(Parcelable parcelable) {
            super(parcelable);
        }

        public void writeToParcel(Parcel parcel, int i) {
            super.writeToParcel(parcel, i);
            parcel.writeInt(this.progress);
            parcel.writeInt(this.max);
            parcel.writeInt(this.min);
        }
    }
}
