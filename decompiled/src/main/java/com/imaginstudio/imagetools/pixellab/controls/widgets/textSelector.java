package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Typeface;
import android.graphics.drawable.Drawable;
import android.text.SpannableString;
import android.text.style.BackgroundColorSpan;
import android.util.AttributeSet;
import android.util.TypedValue;
import android.view.MotionEvent;
import android.view.ViewTreeObserver;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.appcompat.widget.AppCompatTextView;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.controls.functions.interval;
import com.imaginstudio.imagetools.pixellab.controls.functions.spansIntervals;
import com.imaginstudio.imagetools.pixellab.font.CustomTypefaceSpan;
import com.imaginstudio.imagetools.pixellab.font.customTypeface;

public class textSelector extends AppCompatTextView {
    int DRAG_HANDLE_1 = 2;
    int DRAG_HANDLE_2 = 1;
    String currText = "new text";
    int dragId = -1;
    ScrollView escapeTouchFor = null;
    spansIntervals fontsIds = new spansIntervals();
    private boolean frozen = false;
    Rect handle = new Rect(0, 0, dpToPixels(25), dpToPixels(25));
    PointF handle1 = new PointF(0.0f, 0.0f);
    PointF handle1F = new PointF(0.0f, 0.0f);
    PointF handle2 = new PointF(0.0f, 0.0f);
    PointF handle2F = new PointF(0.0f, 0.0f);
    Bitmap handleDrawable;
    Bitmap handleDrawable1;
    int handleMargin = 0;
    private int maxHeight;
    int paddingSides = dpToPixels(4);
    PointF previousPos = null;
    public int selectionEnd = 1;
    public int selectionStart = 0;
    boolean showBackground = false;

    public textSelector(Context context) {
        super(context);
        init();
    }

    public void init() {
        setGravity(17);
        setPadding(this.handle.width(), 0, this.handle.width(), this.handle.height() + this.handleMargin);
        Resources resources = getResources();
        this.handleDrawable = BitmapFactory.decodeResource(resources, R.drawable.handle_blue);
        this.handleDrawable1 = BitmapFactory.decodeResource(resources, R.drawable.handle_r_blue);
    }

    public void setFontToSelected(String str) {
        this.fontsIds.addInterval(new interval(this.selectionStart, this.selectionEnd, new customTypeface(str, createFontFromPath(str))));
        updateFonts();
    }

    public spansIntervals getFontsIds() {
        return this.fontsIds;
    }

    public void setParentTouchInterceptor(ScrollView scrollView) {
        this.escapeTouchFor = scrollView;
    }

    /* access modifiers changed from: private */
    public void updateFonts() {
        SpannableString spannableString = (SpannableString) getText();
        for (CustomTypefaceSpan removeSpan : (CustomTypefaceSpan[]) spannableString.getSpans(0, getText().length(), CustomTypefaceSpan.class)) {
            spannableString.removeSpan(removeSpan);
        }
        for (interval next : this.fontsIds.getIntervals()) {
            int max = Math.max(0, next.getStart());
            int min = Math.min(next.getEnd(), getText().length());
            if (max < getText().length()) {
                spannableString.setSpan(new CustomTypefaceSpan(next.getFont().getTypeface()), max, min, 34);
            }
        }
        setSelection(this.selectionStart, this.selectionEnd);
    }

    /* JADX WARNING: Code restructure failed: missing block: B:7:?, code lost:
        return android.graphics.Typeface.createFromFile(r3);
     */
    /* JADX WARNING: Code restructure failed: missing block: B:8:?, code lost:
        return android.graphics.Typeface.DEFAULT;
     */
    /* JADX WARNING: Failed to process nested try/catch */
    /* JADX WARNING: Missing exception handler attribute for start block: B:4:0x000f */
    public Typeface createFontFromPath(String str) {
        return Typeface.createFromAsset(getContext().getAssets(), str);
    }

    public void setShowBackground(boolean z) {
        this.showBackground = z;
    }

    public void updateText(String str) {
        setText(str, TextView.BufferType.SPANNABLE);
        updateBackgroundColor();
        this.selectionStart = 0;
        this.selectionEnd = getText().length();
        getViewTreeObserver().addOnGlobalLayoutListener(new ViewTreeObserver.OnGlobalLayoutListener() {
            public void onGlobalLayout() {
                textSelector.this.updateFonts();
            }
        });
    }

    public void updateBackgroundColor() {
        if (this.showBackground) {
            setBackgroundDrawable(new Drawable() {
                public int getOpacity() {
                    return 0;
                }

                public void setAlpha(int i) {
                }

                public void setColorFilter(ColorFilter colorFilter) {
                }

                public void draw(Canvas canvas) {
                    Paint paint = new Paint(1);
                    paint.setStyle(Paint.Style.STROKE);
                    paint.setStrokeWidth((float) textSelector.this.dpToPixels(1));
                    paint.setColor(Color.rgb(141, 139, 141));
                    RectF rectF = new RectF((float) (textSelector.this.getPaddingLeft() - textSelector.this.paddingSides), ((float) textSelector.this.getPaddingTop()) + paint.getStrokeWidth(), (float) ((textSelector.this.getWidth() - textSelector.this.getPaddingRight()) + textSelector.this.paddingSides), (float) (textSelector.this.getHeight() - textSelector.this.getPaddingBottom()));
                    if (textSelector.this.showBackground) {
                        canvas.drawRect(rectF, paint);
                    }
                    Paint paint2 = new Paint();
                    paint2.setColor(-1);
                    canvas.drawRect(rectF, paint2);
                }
            });
        }
    }

    public void setSelection(int i, int i2) {
        this.selectionStart = Math.min(i, i2);
        this.selectionEnd = Math.max(i, i2);
        updateSelection();
        post(new Runnable() {
            public void run() {
                if (textSelector.this.getLayout() != null) {
                    try {
                        textSelector.this.handle2.set(textSelector.this.getLayout().getPrimaryHorizontal(textSelector.this.selectionEnd), (float) textSelector.this.getLayout().getLineBottom(textSelector.this.getLayout().getLineForOffset(textSelector.this.selectionEnd)));
                        textSelector.this.handle1.set(textSelector.this.getLayout().getPrimaryHorizontal(textSelector.this.selectionStart), (float) textSelector.this.getLayout().getLineBottom(textSelector.this.getLayout().getLineForOffset(textSelector.this.selectionStart)));
                    } catch (Exception unused) {
                    }
                }
                textSelector.this.postInvalidate();
            }
        });
    }

    public textSelector(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }

    /* access modifiers changed from: package-private */
    public float dist(PointF pointF, PointF pointF2) {
        PointF pointF3 = new PointF(pointF2.x - pointF.x, pointF2.y - pointF.y);
        return (float) Math.sqrt((double) ((pointF3.x * pointF3.x) + (pointF3.y * pointF3.y)));
    }

    private RectF getRectToRight(PointF pointF) {
        RectF rectF = new RectF(this.handle);
        rectF.offsetTo(pointF.x, pointF.y);
        return rectF;
    }

    private RectF getRectToLeft(PointF pointF) {
        RectF rectF = new RectF(this.handle);
        rectF.offsetTo(pointF.x - ((float) this.handle.width()), pointF.y);
        return rectF;
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        PointF pointF = new PointF(motionEvent.getX() - ((float) this.handle.width()), motionEvent.getY());
        int action = motionEvent.getAction() & 255;
        if (action == 0) {
            RectF rectToRight = getRectToRight(this.handle2);
            rectToRight.top -= (float) getLineHeight();
            rectToRight.right += (float) dpToPixels(10);
            rectToRight.left -= (float) dpToPixels(10);
            RectF rectToLeft = getRectToLeft(this.handle1);
            rectToLeft.top -= (float) getLineHeight();
            rectToLeft.left -= (float) dpToPixels(10);
            rectToLeft.right += (float) dpToPixels(10);
            if (rectToLeft.contains(pointF.x, pointF.y)) {
                this.dragId = this.DRAG_HANDLE_1;
                this.previousPos = new PointF(pointF.x, pointF.y);
                ScrollView scrollView = this.escapeTouchFor;
                if (scrollView != null) {
                    scrollView.requestDisallowInterceptTouchEvent(true);
                }
            }
            if (rectToRight.contains(pointF.x, pointF.y)) {
                this.dragId = this.DRAG_HANDLE_2;
                this.previousPos = new PointF(pointF.x, pointF.y);
                ScrollView scrollView2 = this.escapeTouchFor;
                if (scrollView2 != null) {
                    scrollView2.requestDisallowInterceptTouchEvent(true);
                }
            }
        } else if (action == 1) {
            this.dragId = -1;
            this.previousPos = null;
        } else if (action == 2) {
            int i = this.dragId;
            if (i == this.DRAG_HANDLE_2) {
                PointF pointF2 = new PointF(pointF.x - this.previousPos.x, pointF.y - this.previousPos.y);
                this.handle2.offset(pointF2.x, pointF2.y);
                this.handle2F = new PointF(this.handle2.x, (this.handle2.y - ((float) this.handleMargin)) - ((float) (getLineHeight() / 2)));
                int lineForVertical = getLayout().getLineForVertical((int) this.handle2F.y);
                float lineBottom = (float) (getLayout().getLineBottom(lineForVertical) + this.handleMargin);
                float primaryHorizontal = getLayout().getPrimaryHorizontal(getLayout().getOffsetForHorizontal(lineForVertical, this.handle2F.x));
                int offsetForHorizontal = getLayout().getOffsetForHorizontal(lineForVertical, primaryHorizontal);
                this.selectionEnd = offsetForHorizontal;
                if (offsetForHorizontal > this.selectionStart) {
                    updateSelection();
                    PointF pointF3 = new PointF(primaryHorizontal - this.handle2.x, lineBottom - this.handle2.y);
                    this.handle2.set(primaryHorizontal, lineBottom);
                    PointF pointF4 = new PointF(pointF.x, pointF.y);
                    this.previousPos = pointF4;
                    pointF4.offset(pointF3.x, pointF3.y);
                } else {
                    int max = Math.max(lineForVertical, getLayout().getLineForVertical((((int) this.handle1.y) - this.handleMargin) - (getLineHeight() / 2)));
                    float lineBottom2 = (float) (getLayout().getLineBottom(max) + this.handleMargin);
                    float max2 = Math.max(this.handle1.x, this.handle2.x);
                    int offsetForHorizontal2 = getLayout().getOffsetForHorizontal(max, max2);
                    this.selectionEnd = offsetForHorizontal2;
                    if (offsetForHorizontal2 == this.selectionStart) {
                        this.selectionEnd = offsetForHorizontal2 + 1;
                        max2 = getLayout().getPrimaryHorizontal(this.selectionEnd);
                    }
                    updateSelection();
                    PointF pointF5 = new PointF(max2 - this.handle2.x, lineBottom2 - this.handle2.y);
                    this.handle2.set(max2, lineBottom2);
                    PointF pointF6 = new PointF(pointF.x, pointF.y);
                    this.previousPos = pointF6;
                    pointF6.offset(pointF5.x, pointF5.y);
                }
            } else if (i == this.DRAG_HANDLE_1) {
                PointF pointF7 = new PointF(pointF.x - this.previousPos.x, pointF.y - this.previousPos.y);
                this.handle1.offset(pointF7.x, pointF7.y);
                this.handle1F = new PointF(this.handle1.x, (this.handle1.y - ((float) this.handleMargin)) - ((float) (getLineHeight() / 2)));
                int lineForVertical2 = getLayout().getLineForVertical((int) this.handle1F.y);
                float lineBottom3 = (float) (getLayout().getLineBottom(lineForVertical2) + this.handleMargin);
                float primaryHorizontal2 = getLayout().getPrimaryHorizontal(getLayout().getOffsetForHorizontal(lineForVertical2, this.handle1F.x));
                int offsetForHorizontal3 = getLayout().getOffsetForHorizontal(lineForVertical2, primaryHorizontal2);
                this.selectionStart = offsetForHorizontal3;
                if (offsetForHorizontal3 < this.selectionEnd) {
                    updateSelection();
                    PointF pointF8 = new PointF(primaryHorizontal2 - this.handle1.x, lineBottom3 - this.handle1.y);
                    this.handle1.set(primaryHorizontal2, lineBottom3);
                    PointF pointF9 = new PointF(pointF.x, pointF.y);
                    this.previousPos = pointF9;
                    pointF9.offset(pointF8.x, pointF8.y);
                } else {
                    int min = Math.min(lineForVertical2, getLayout().getLineForVertical((((int) this.handle2.y) - this.handleMargin) - (getLineHeight() / 2)));
                    float lineBottom4 = (float) (getLayout().getLineBottom(min) + this.handleMargin);
                    float min2 = Math.min(this.handle1.x, this.handle2.x);
                    int offsetForHorizontal4 = getLayout().getOffsetForHorizontal(min, min2);
                    this.selectionStart = offsetForHorizontal4;
                    if (offsetForHorizontal4 == this.selectionEnd) {
                        this.selectionStart = offsetForHorizontal4 - 1;
                        min2 = getLayout().getPrimaryHorizontal(this.selectionStart);
                    }
                    updateSelection();
                    PointF pointF10 = new PointF(min2 - this.handle1.x, lineBottom4 - this.handle1.y);
                    this.handle1.set(min2, lineBottom4);
                    PointF pointF11 = new PointF(pointF.x, pointF.y);
                    this.previousPos = pointF11;
                    pointF11.offset(pointF10.x, pointF10.y);
                }
            }
        }
        invalidate();
        return true;
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        canvas.save();
        canvas.translate((float) this.handle.width(), 0.0f);
        Paint paint = new Paint();
        paint.setDither(true);
        paint.setAntiAlias(true);
        paint.setFilterBitmap(true);
        if (getText().length() != 0) {
            canvas.drawBitmap(this.handleDrawable1, (Rect) null, getRectToLeft(this.handle1), paint);
            canvas.drawBitmap(this.handleDrawable, (Rect) null, getRectToRight(this.handle2), paint);
        }
        canvas.restore();
    }

    public float rectRad(Rect rect) {
        return (float) (Math.sqrt((double) ((rect.width() * rect.width()) + (rect.height() * rect.height()))) / 2.0d);
    }

    public void updateSelection() {
        SpannableString spannableString = (SpannableString) getText();
        for (BackgroundColorSpan removeSpan : (BackgroundColorSpan[]) spannableString.getSpans(0, getText().length(), BackgroundColorSpan.class)) {
            spannableString.removeSpan(removeSpan);
        }
        spannableString.setSpan(new BackgroundColorSpan(Color.rgb(156, 206, 255)), Math.min(Math.max(this.selectionStart, 0), Math.min(this.selectionEnd, getText().length())), Math.max(Math.max(this.selectionStart, 0), Math.min(this.selectionEnd, getText().length())), 33);
    }

    public int getCharIndexFromCoordinate(float f, float f2) {
        if (getLayout() == null) {
            return -1;
        }
        return getLayout().getOffsetForHorizontal(getLayout().getLineForVertical((int) f2), f);
    }

    /* access modifiers changed from: package-private */
    public int dpToPixels(int i) {
        return (int) TypedValue.applyDimension(1, (float) i, getResources().getDisplayMetrics());
    }

    public void setFonts(spansIntervals spansintervals) {
        if (spansintervals == null) {
            spansintervals = new spansIntervals();
        }
        this.fontsIds = spansintervals;
    }

    class circle {
        PointF center;
        float rad;

        public circle(PointF pointF, float f) {
            new PointF(0.0f, 0.0f);
            this.center = pointF;
            this.rad = f;
        }

        public circle(Rect rect) {
            this.center = new PointF(0.0f, 0.0f);
            this.rad = 0.0f;
            this.center = new PointF((float) rect.centerX(), (float) rect.centerY());
            this.rad = textSelector.this.rectRad(rect);
        }

        /* access modifiers changed from: package-private */
        public circle offsetCopy(float f, float f2) {
            PointF pointF = new PointF(this.center.x, this.center.y);
            pointF.offset(f, f2);
            return new circle(pointF, this.rad);
        }

        /* access modifiers changed from: package-private */
        public void offset(float f, float f2) {
            this.center.offset(f, f2);
        }

        public PointF getCenter() {
            return this.center;
        }

        public void setCenter(PointF pointF) {
            this.center = pointF;
        }

        public float getRad() {
            return this.rad;
        }

        public void setRad(float f) {
            this.rad = f;
        }
    }

    public void freezeRedraw() {
        this.frozen = true;
    }

    public void unfreezeRedraw() {
        this.frozen = false;
        requestLayout();
        invalidate();
    }

    public void requestLayout() {
        if (!this.frozen) {
            super.requestLayout();
        }
    }

    public void postInvalidate() {
        if (!this.frozen) {
            super.postInvalidate();
        }
    }

    public void postInvalidate(int i, int i2, int i3, int i4) {
        if (!this.frozen) {
            super.postInvalidate(i, i2, i3, i4);
        }
    }

    public void invalidate() {
        if (!this.frozen) {
            super.invalidate();
        }
    }

    public void invalidate(Rect rect) {
        if (!this.frozen) {
            super.invalidate(rect);
        }
    }

    public void invalidate(int i, int i2, int i3, int i4) {
        if (!this.frozen) {
            super.invalidate(i, i2, i3, i4);
        }
    }
}
