package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.animation.Animator;
import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.BitmapDrawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageButton;
import androidx.core.content.ContextCompat;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.commonFuncs;

public class ZoomButton extends FrameLayout implements View.OnClickListener {
    ZoomLabel label;
    int width = commonFuncs.dpToPxInt(76);
    ImageButton zoom;
    OnZoomEvent zoomListener;
    boolean zoomOn = false;

    public interface OnZoomEvent {
        void zoomReset();

        void zoomToggle(boolean z);
    }

    public void setZoomOn(boolean z) {
        boolean z2 = this.zoomOn;
        this.zoomOn = z;
        if (z2 != z) {
            updateButtons();
        }
    }

    public void setZoomListener(OnZoomEvent onZoomEvent) {
        this.zoomListener = onZoomEvent;
    }

    public void updateZoom(float f) {
        this.label.setZoom(f);
    }

    /* access modifiers changed from: package-private */
    public void init() {
        ImageButton imageButton = new ImageButton(getContext());
        this.zoom = imageButton;
        imageButton.setBackgroundDrawable(ContextCompat.getDrawable(getContext(), R.drawable.top_bar_button1));
        FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(commonFuncs.dpToPxInt(38), commonFuncs.dpToPxInt(38));
        layoutParams.gravity = 17;
        this.zoom.setImageDrawable(ContextCompat.getDrawable(getContext(), R.drawable.action_zoom));
        ((BitmapDrawable) this.zoom.getDrawable()).setAntiAlias(true);
        this.label = new ZoomLabel(getContext(), new View.OnClickListener() {
            public void onClick(View view) {
                if (ZoomButton.this.zoomListener != null) {
                    ZoomButton.this.zoomListener.zoomReset();
                }
            }
        });
        FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, commonFuncs.dpToPxInt(30));
        layoutParams2.gravity = 17;
        this.label.setVisibility(8);
        this.zoom.setOnClickListener(this);
        addView(this.label, layoutParams2);
        addView(this.zoom, layoutParams);
    }

    public ZoomButton(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }

    /* access modifiers changed from: package-private */
    public void updateButtons() {
        this.zoom.setSelected(this.zoomOn);
        OnZoomEvent onZoomEvent = this.zoomListener;
        if (onZoomEvent != null) {
            onZoomEvent.zoomToggle(this.zoomOn);
        }
        if (this.zoomOn) {
            this.zoom.animate().x(0.0f).setDuration(100).start();
            this.label.setAlpha(0.0f);
            this.label.setVisibility(0);
            this.label.animate().alpha(1.0f).scaleX(1.0f).setDuration(150).setListener((Animator.AnimatorListener) null).start();
            return;
        }
        this.zoom.animate().x((((float) getWidth()) / 2.0f) - (((float) this.zoom.getWidth()) / 2.0f)).setDuration(100).start();
        this.label.animate().alpha(0.0f).scaleX(0.6f).setDuration(150).setListener(new Animator.AnimatorListener() {
            public void onAnimationCancel(Animator animator) {
            }

            public void onAnimationRepeat(Animator animator) {
            }

            public void onAnimationStart(Animator animator) {
            }

            public void onAnimationEnd(Animator animator) {
                ZoomButton.this.label.setVisibility(8);
            }
        }).start();
    }

    public void onClick(View view) {
        setZoomOn(!this.zoomOn);
    }

    class ZoomLabel extends View {
        RectF bounds;
        boolean isClicked = false;
        View.OnClickListener listener;
        Paint pntBg;
        Paint pntText;
        float roundness = commonFuncs.dpToPx(5);
        RectF textArea;
        Rect textBounds = new Rect();
        String zoomText = "100%";

        public ZoomLabel(Context context, View.OnClickListener onClickListener) {
            super(context);
            Paint paint = new Paint(1);
            this.pntBg = paint;
            paint.setColor(Color.parseColor("#152e59"));
            Paint paint2 = new Paint(1);
            this.pntText = paint2;
            paint2.setTextSize(commonFuncs.spToPx(12));
            this.pntText.setColor(-1);
            this.listener = onClickListener;
        }

        /* access modifiers changed from: protected */
        public void onDraw(Canvas canvas) {
            super.onDraw(canvas);
            if (this.bounds != null) {
                this.pntBg.setAlpha(this.isClicked ? 170 : 255);
                RectF rectF = this.bounds;
                float f = this.roundness;
                canvas.drawRoundRect(rectF, f, f, this.pntBg);
                Paint paint = this.pntText;
                String str = this.zoomText;
                paint.getTextBounds(str, 0, str.length(), this.textBounds);
                canvas.drawText(this.zoomText, this.textArea.centerX() - ((float) this.textBounds.centerX()), this.textArea.centerY() - ((float) this.textBounds.centerY()), this.pntText);
            }
        }

        public void setZoom(float f) {
            this.zoomText = ((int) (f * 100.0f)) + "%";
            invalidate();
        }

        /* access modifiers changed from: protected */
        public void onMeasure(int i, int i2) {
            super.onMeasure(i, i2);
            setMeasuredDimension(ZoomButton.this.width, getMeasuredHeight());
        }

        /* access modifiers changed from: protected */
        public void onSizeChanged(int i, int i2, int i3, int i4) {
            super.onSizeChanged(i, i2, i3, i4);
            float f = (float) i2;
            this.bounds = new RectF(commonFuncs.dpToPx(20), 0.0f, (float) i, f);
            this.textArea = new RectF(commonFuncs.dpToPx(38), 0.0f, this.bounds.right, f);
        }

        public boolean onTouchEvent(MotionEvent motionEvent) {
            int actionMasked = motionEvent.getActionMasked();
            if (actionMasked == 0) {
                this.isClicked = true;
                invalidate();
            } else if (actionMasked == 1 || actionMasked == 3) {
                this.isClicked = false;
                invalidate();
                this.listener.onClick(this);
            }
            return true;
        }
    }
}
