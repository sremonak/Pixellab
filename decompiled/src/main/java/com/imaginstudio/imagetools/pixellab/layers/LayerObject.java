package com.imaginstudio.imagetools.pixellab.layers;

import android.animation.Animator;
import android.animation.AnimatorSet;
import android.animation.ObjectAnimator;
import android.content.Context;
import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.text.TextUtils;
import android.view.MotionEvent;
import android.view.View;
import android.view.animation.LinearInterpolator;
import android.widget.ScrollView;
import android.widget.TextView;
import androidx.core.content.ContextCompat;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent;
import com.imaginstudio.imagetools.pixellab.TextObject.TextComponent;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.textContainer;
import com.imaginstudio.imagetools.pixellab.undo.History;

public class LayerObject extends View implements TextComponent.OnTextNotifyLayers, ShapeComponent.OnShapeNotifyLayers {
    static final float autoScrollVelocity = ((float) commonFuncs.dpToPxInt(150));
    Paint bmpBorderPaint = new Paint(1);
    Paint bmpPaint = new Paint(1);
    RectF bounds;
    ColorFilter buttonsActiveColorFilter = new PorterDuffColorFilter(Color.parseColor("#e37b7b"), PorterDuff.Mode.SRC_ATOP);
    RectF buttonsArea;
    ColorFilter buttonsColorFilter = new PorterDuffColorFilter(Color.parseColor("#68768a"), PorterDuff.Mode.SRC_ATOP);
    RectF checkMarkBounds;
    Path checkMarkPath = new Path();
    boolean checked = false;
    Drawable checkers;
    RectF contentArea;
    float dY;
    RectF deleteButton;
    Drawable deleteDrawable;
    RectF dragArea;
    private float dragCirclesRadii = 1.0f;
    RectF drawableBounds = new RectF(0.0f, 0.0f, (float) commonFuncs.dpToPxInt(30), (float) commonFuncs.dpToPxInt(30));
    RectF editButton;
    Drawable editDrawable;
    RectF hideButton;
    Drawable hideDrawable;
    OnLayerAction layerActionListener;
    RectF lockButton;
    Drawable lockDrawable;
    int padding = commonFuncs.dpToPxInt(3);
    int paddingBg = commonFuncs.dpToPxInt(4);
    Paint pntBg = new Paint(1);
    Paint pntButtonsBg = new Paint(1);
    Paint pntDrag = new Paint(1);
    Paint pntSelectBg = new Paint(1);
    Paint pntSelectBorder = new Paint(1);
    Paint pntSelectCheck = new Paint(1);
    Paint pntSeparator = new Paint(1);
    float previousY;
    public String reference = null;
    ShapeComponent referencedShape = null;
    TextComponent referencedText = null;
    AnimatorSet scrollAnimation;
    RectF selectButton;
    PointF selectButtonCenter;
    float selectButtonRadius;
    boolean selectionMode = false;
    TextView textView;
    boolean textViewNeedsRedraw = true;
    TouchMode touchMode = TouchMode.none;
    History.ComponentType type = null;

    public interface OnLayerAction {
        void clickedEditButton(LayerObject layerObject, History.ComponentType componentType, Rect rect);

        void deleteMyView(View view);

        void dragLayerFinish(LayerObject layerObject);
    }

    private enum TouchMode {
        none,
        drag,
        click_all,
        click_delete,
        click_hide,
        click_edit,
        click_lock,
        click_select
    }

    public void textChanged() {
        this.textViewNeedsRedraw = true;
        postInvalidate();
    }

    /* access modifiers changed from: package-private */
    public void initTextView() {
        if (this.textViewNeedsRedraw || this.textView == null) {
            TextView textView2 = new TextView(getContext());
            this.textView = textView2;
            TextComponent textComponent = this.referencedText;
            textView2.setText(textComponent != null ? textComponent.returnText() : "empty");
            RectF rectF = this.contentArea;
            if (rectF != null) {
                this.textView.setMaxWidth((int) rectF.width());
            }
            this.textView.setMaxLines(2);
            this.textView.setEllipsize(TextUtils.TruncateAt.END);
            this.textView.setTextSize(2, 14.0f);
            this.textView.layout(0, 0, (int) this.contentArea.width(), (int) this.contentArea.height());
            this.textView.measure(0, 0);
            this.textViewNeedsRedraw = false;
        }
    }

    public void selectionChanged(boolean z) {
        postInvalidate();
    }

    public void imageChanged(boolean z) {
        if (!z) {
            postInvalidate();
        }
    }

    public void setSelectionMode(boolean z) {
        this.checked = false;
        this.selectionMode = z;
        invalidate();
    }

    public boolean isChecked() {
        return this.checked;
    }

    public void setLayerActionListener(OnLayerAction onLayerAction) {
        this.layerActionListener = onLayerAction;
    }

    public static int pxToDp(float f) {
        return (int) (f / Resources.getSystem().getDisplayMetrics().density);
    }

    public LayerObject(Context context, String str, History.ComponentType componentType, boolean z) {
        super(context);
        this.reference = str;
        this.type = componentType;
        this.selectionMode = z;
        textContainer textContain = MainActivity.helperClass.getTextContain();
        if (textContain != null) {
            if (componentType == History.ComponentType.shape) {
                ShapeComponent shapeByRef = textContain.getShapeByRef(str);
                this.referencedShape = shapeByRef;
                shapeByRef.setLayersListener(this);
            } else if (componentType == History.ComponentType.text) {
                TextComponent textByRef = textContain.getTextByRef(str);
                this.referencedText = textByRef;
                textByRef.setLayersListener(this);
            }
        }
        this.bmpPaint.setFilterBitmap(true);
        this.bmpPaint.setDither(true);
        this.bmpPaint.setAlpha(230);
        this.bmpBorderPaint.setColor(Color.parseColor("#aa000000"));
        this.bmpBorderPaint.setStyle(Paint.Style.STROKE);
        this.bmpBorderPaint.setStrokeWidth(commonFuncs.dpToPx(1));
        this.checkers = ContextCompat.getDrawable(getContext(), R.drawable.checkered_bg);
        this.editDrawable = ContextCompat.getDrawable(getContext(), R.drawable.layers_edit);
        this.deleteDrawable = ContextCompat.getDrawable(getContext(), R.drawable.layers_delete);
        this.hideDrawable = ContextCompat.getDrawable(getContext(), R.drawable.layers_hide);
        this.lockDrawable = ContextCompat.getDrawable(getContext(), R.drawable.layers_lock);
        this.editDrawable.setColorFilter(this.buttonsColorFilter);
        this.deleteDrawable.setColorFilter(this.buttonsColorFilter);
        this.pntBg.setColor(Color.parseColor("#f4f4f4"));
        this.pntButtonsBg.setColor(Color.parseColor("#cfcfcf"));
        this.pntDrag.setColor(Color.parseColor("#918d91"));
        this.pntSeparator.setColor(Color.parseColor("#d1d1d1"));
        this.pntSeparator.setStrokeWidth(commonFuncs.dpToPx(1));
        this.pntSelectBorder.setStrokeWidth(commonFuncs.dpToPx(3));
        this.pntSelectBorder.setColor(Color.parseColor("#6d6d6d"));
        this.pntSelectBorder.setStyle(Paint.Style.STROKE);
        this.pntSelectBg.setColor(Color.parseColor("#dddddd"));
        this.pntSelectCheck.setColor(Color.parseColor("#2d939c"));
        this.pntSelectCheck.setStrokeWidth(commonFuncs.dpToPx(3));
        this.pntSelectCheck.setStyle(Paint.Style.STROKE);
    }

    /* access modifiers changed from: package-private */
    public long durationFromDistance(int i) {
        if (i < 2) {
            return 0;
        }
        return Math.max(200, ((long) (((float) i) / autoScrollVelocity)) * 1000);
    }

    /* access modifiers changed from: package-private */
    public boolean isObjectSelected() {
        if (this.type == History.ComponentType.text) {
            return this.referencedText.isSelected();
        }
        if (this.type == History.ComponentType.shape) {
            return this.referencedShape.isSelected();
        }
        return false;
    }

    /* access modifiers changed from: package-private */
    public boolean isObjectLocked() {
        if (this.type == History.ComponentType.text) {
            return this.referencedText.isLocked();
        }
        if (this.type == History.ComponentType.shape) {
            return this.referencedShape.isLocked();
        }
        return false;
    }

    /* access modifiers changed from: package-private */
    public boolean isObjectHidden() {
        if (this.type == History.ComponentType.text) {
            return this.referencedText.isHidden();
        }
        if (this.type == History.ComponentType.shape) {
            return this.referencedShape.isHidden();
        }
        return false;
    }

    /* access modifiers changed from: package-private */
    public void drawDrawable(Drawable drawable, Canvas canvas) {
        if (drawable != null) {
            drawable.draw(canvas);
        }
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.bounds != null) {
            if (isObjectSelected()) {
                canvas.drawColor(Color.parseColor("#2196f3"));
            }
            canvas.drawRect(this.bounds, this.pntBg);
            drawDragArea(canvas);
            if (!this.selectionMode) {
                int i = AnonymousClass1.$SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode[this.touchMode.ordinal()];
                if (i == 1) {
                    canvas.drawRect(this.editButton, this.pntButtonsBg);
                } else if (i == 2) {
                    canvas.drawRect(this.hideButton, this.pntButtonsBg);
                } else if (i == 3) {
                    canvas.drawRect(this.lockButton, this.pntButtonsBg);
                } else if (i == 4) {
                    canvas.drawRect(this.deleteButton, this.pntButtonsBg);
                }
                drawDrawable(this.editDrawable, canvas);
                drawDrawable(this.deleteDrawable, canvas);
                if (isObjectHidden()) {
                    this.hideDrawable.setColorFilter(this.buttonsActiveColorFilter);
                } else {
                    this.hideDrawable.setColorFilter(this.buttonsColorFilter);
                }
                if (isObjectLocked()) {
                    this.lockDrawable.setColorFilter(this.buttonsActiveColorFilter);
                } else {
                    this.lockDrawable.setColorFilter(this.buttonsColorFilter);
                }
                drawDrawable(this.hideDrawable, canvas);
                drawDrawable(this.lockDrawable, canvas);
            } else {
                float width = this.selectButton.width() * 0.2f;
                if (this.touchMode == TouchMode.click_select) {
                    canvas.drawCircle(this.selectButtonCenter.x, this.selectButtonCenter.y, this.selectButtonRadius, this.pntSelectBg);
                }
                canvas.drawRoundRect(this.selectButton, width, width, this.pntSelectBorder);
                if (this.checked) {
                    canvas.drawPath(this.checkMarkPath, this.pntSelectCheck);
                }
            }
            drawSeparator(canvas);
            if (this.type == History.ComponentType.shape) {
                if (this.referencedShape.getCurrBitmap() != null) {
                    drawShapeBmp(canvas, this.referencedShape.getCurrBitmap(), this.contentArea);
                }
            } else if (this.type == History.ComponentType.text) {
                initTextView();
                canvas.save();
                canvas.translate(this.contentArea.left, this.contentArea.centerY() - (((float) this.textView.getMeasuredHeight()) * 0.5f));
                this.textView.draw(canvas);
                canvas.restore();
            }
        }
    }

    /* renamed from: com.imaginstudio.imagetools.pixellab.layers.LayerObject$1  reason: invalid class name */
    static /* synthetic */ class AnonymousClass1 {
        static final /* synthetic */ int[] $SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode;

        /* JADX WARNING: Can't wrap try/catch for region: R(8:0|1|2|3|4|5|6|(3:7|8|10)) */
        /* JADX WARNING: Failed to process nested try/catch */
        /* JADX WARNING: Missing exception handler attribute for start block: B:3:0x0012 */
        /* JADX WARNING: Missing exception handler attribute for start block: B:5:0x001d */
        /* JADX WARNING: Missing exception handler attribute for start block: B:7:0x0028 */
        static {
            int[] iArr = new int[TouchMode.values().length];
            $SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode = iArr;
            iArr[TouchMode.click_edit.ordinal()] = 1;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode[TouchMode.click_hide.ordinal()] = 2;
            $SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode[TouchMode.click_lock.ordinal()] = 3;
            try {
                $SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode[TouchMode.click_delete.ordinal()] = 4;
            } catch (NoSuchFieldError unused) {
            }
        }
    }

    /* access modifiers changed from: package-private */
    public RectF fitRect(int i, int i2, RectF rectF, boolean z, boolean z2) {
        float f;
        float f2;
        float f3;
        float f4;
        float f5 = (float) i;
        float f6 = (float) i2;
        float min = Math.min(rectF.width() / f5, rectF.height() / f6);
        RectF rectF2 = new RectF(0.0f, 0.0f, f5 * min, f6 * min);
        if (z) {
            f2 = rectF.centerX();
            f = rectF2.centerX();
        } else {
            f2 = rectF.left;
            f = rectF2.left;
        }
        float f7 = f2 - f;
        if (z2) {
            f4 = rectF.centerY();
            f3 = rectF2.centerY();
        } else {
            f4 = rectF.top;
            f3 = rectF2.top;
        }
        rectF2.offset(f7, f4 - f3);
        return rectF2;
    }

    /* access modifiers changed from: package-private */
    public void drawShapeBmp(Canvas canvas, Bitmap bitmap, RectF rectF) {
        RectF fitRect = fitRect(bitmap.getWidth(), bitmap.getHeight(), rectF, false, true);
        if (bitmap.hasAlpha()) {
            this.checkers.setBounds((int) Math.ceil((double) fitRect.left), (int) Math.ceil((double) fitRect.top), (int) Math.floor((double) fitRect.right), (int) Math.floor((double) fitRect.bottom));
            this.checkers.draw(canvas);
        }
        canvas.drawBitmap(bitmap, (Rect) null, fitRect, this.bmpPaint);
        canvas.drawRect(fitRect, this.bmpBorderPaint);
    }

    private void drawDragArea(Canvas canvas) {
        float f = this.dragArea.top + this.dragCirclesRadii;
        boolean z = false;
        while (f < this.dragArea.bottom) {
            float width = this.dragArea.left + (this.dragArea.width() * 0.25f);
            if (z) {
                canvas.drawCircle(width, f, this.dragCirclesRadii / 1.5f, this.pntDrag);
            }
            float width2 = this.dragArea.left + (this.dragArea.width() * 0.75f);
            if (z) {
                canvas.drawCircle(width2, f, this.dragCirclesRadii / 1.5f, this.pntDrag);
            }
            f += this.dragCirclesRadii * 2.0f;
            z = !z;
        }
    }

    private void drawSeparator(Canvas canvas) {
        canvas.drawLine(this.buttonsArea.left, this.bounds.top + (this.bounds.height() * 0.0f), this.buttonsArea.left, this.bounds.top + (this.bounds.height() * 1.0f), this.pntSeparator);
        if (!this.selectionMode) {
            Canvas canvas2 = canvas;
            canvas2.drawLine(this.buttonsArea.centerX(), this.bounds.top + (this.bounds.height() * 0.0f), this.buttonsArea.centerX(), this.bounds.top + (this.bounds.height() * 1.0f), this.pntSeparator);
            canvas2.drawLine(this.buttonsArea.left, this.buttonsArea.centerY(), this.bounds.right, this.buttonsArea.centerY(), this.pntSeparator);
        }
    }

    /* access modifiers changed from: package-private */
    public void initializeRect() {
        if (this.bounds == null) {
            this.bounds = new RectF();
        }
        if (this.dragArea == null) {
            this.dragArea = new RectF();
        }
        if (this.contentArea == null) {
            this.contentArea = new RectF();
        }
        if (this.buttonsArea == null) {
            this.buttonsArea = new RectF();
        }
        if (this.editButton == null) {
            this.editButton = new RectF();
        }
        if (this.deleteButton == null) {
            this.deleteButton = new RectF();
        }
        if (this.hideButton == null) {
            this.hideButton = new RectF();
        }
        if (this.lockButton == null) {
            this.lockButton = new RectF();
        }
        if (this.selectButton == null) {
            this.selectButton = new RectF();
        }
        if (this.checkMarkBounds == null) {
            this.checkMarkBounds = new RectF();
        }
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        initializeRect();
        this.bounds.set(0.0f, 0.0f, (float) i, (float) i2);
        this.bounds.bottom -= (float) this.paddingBg;
        this.buttonsArea.set(this.bounds);
        this.buttonsArea.left = this.bounds.left + (this.bounds.width() - this.bounds.height());
        this.contentArea.set(this.bounds);
        this.contentArea.right = this.buttonsArea.left;
        this.contentArea.left = (this.bounds.width() * 0.12f) + this.bounds.left;
        this.dragArea.set(this.bounds);
        this.dragArea.right = this.contentArea.left;
        this.editButton.set(this.buttonsArea);
        this.deleteButton.set(this.buttonsArea);
        this.lockButton.set(this.buttonsArea);
        this.hideButton.set(this.buttonsArea);
        RectF rectF = this.lockButton;
        rectF.right = (rectF.width() * 0.5f) + this.lockButton.left;
        RectF rectF2 = this.lockButton;
        rectF2.bottom = (rectF2.height() * 0.5f) + this.lockButton.top;
        RectF rectF3 = this.deleteButton;
        rectF3.left = rectF3.right - (this.deleteButton.width() * 0.5f);
        RectF rectF4 = this.deleteButton;
        rectF4.top = rectF4.bottom - (this.deleteButton.height() * 0.5f);
        this.selectButton.set(this.buttonsArea.left + (this.buttonsArea.width() * 0.35f), this.buttonsArea.top + (this.buttonsArea.height() * 0.35f), this.buttonsArea.left + (this.buttonsArea.width() * 0.65f), this.buttonsArea.top + (this.buttonsArea.height() * 0.65f));
        this.selectButtonCenter = new PointF(this.selectButton.centerX(), this.selectButton.centerY());
        this.selectButtonRadius = this.selectButton.width() * 1.1f;
        this.editButton.left = this.lockButton.right;
        this.editButton.bottom = this.deleteButton.top;
        this.hideButton.right = this.deleteButton.left;
        this.hideButton.top = this.lockButton.bottom;
        setDrawableBounds(this.editDrawable, this.editButton);
        setDrawableBounds(this.hideDrawable, this.hideButton);
        setDrawableBounds(this.lockDrawable, this.lockButton);
        setDrawableBounds(this.deleteDrawable, this.deleteButton);
        RectF rectF5 = this.dragArea;
        int i5 = this.padding;
        rectF5.inset((float) i5, (float) i5);
        this.dragCirclesRadii = this.dragArea.height() / 18.0f;
        this.checkMarkBounds.set(this.selectButton);
        this.checkMarkBounds.inset(commonFuncs.dpToPx(2), commonFuncs.dpToPx(2));
        this.checkMarkPath.reset();
        this.checkMarkPath.moveTo(this.checkMarkBounds.left + (this.checkMarkBounds.width() * 0.136f), this.checkMarkBounds.top + (this.checkMarkBounds.height() * 0.421f));
        this.checkMarkPath.lineTo(this.checkMarkBounds.left + (this.checkMarkBounds.width() * 0.415f), this.checkMarkBounds.top + (this.checkMarkBounds.height() * 0.694f));
        this.checkMarkPath.lineTo(this.checkMarkBounds.left + (this.checkMarkBounds.width() * 0.847f), this.checkMarkBounds.top + (this.checkMarkBounds.height() * 0.263f));
        this.contentArea.inset(commonFuncs.dpToPx(5), commonFuncs.dpToPx(5));
    }

    /* access modifiers changed from: package-private */
    public void setDrawableBounds(Drawable drawable, RectF rectF) {
        if (drawable != null && rectF != null) {
            this.drawableBounds.offset(rectF.centerX() - this.drawableBounds.centerX(), rectF.centerY() - this.drawableBounds.centerY());
            drawable.setBounds((int) this.drawableBounds.left, (int) this.drawableBounds.top, (int) this.drawableBounds.right, (int) this.drawableBounds.bottom);
        }
    }

    /* access modifiers changed from: package-private */
    public boolean updateTouchMode(MotionEvent motionEvent) {
        TouchMode touchMode2 = this.touchMode;
        if (!this.bounds.contains(motionEvent.getX(), motionEvent.getY())) {
            this.touchMode = TouchMode.none;
        } else if (this.selectionMode) {
            RectF rectF = this.dragArea;
            if (rectF != null && rectF.contains(motionEvent.getX(), motionEvent.getY())) {
                this.touchMode = TouchMode.drag;
            } else if (this.buttonsArea.contains(motionEvent.getX(), motionEvent.getY())) {
                this.touchMode = TouchMode.click_select;
            } else {
                this.touchMode = TouchMode.click_all;
            }
        } else {
            RectF rectF2 = this.dragArea;
            if (rectF2 != null && rectF2.contains(motionEvent.getX(), motionEvent.getY())) {
                this.touchMode = TouchMode.drag;
            } else if (this.deleteButton.contains(motionEvent.getX(), motionEvent.getY())) {
                this.touchMode = TouchMode.click_delete;
            } else if (this.hideButton.contains(motionEvent.getX(), motionEvent.getY())) {
                this.touchMode = TouchMode.click_hide;
            } else if (this.lockButton.contains(motionEvent.getX(), motionEvent.getY())) {
                this.touchMode = TouchMode.click_lock;
            } else if (this.editButton.contains(motionEvent.getX(), motionEvent.getY())) {
                this.touchMode = TouchMode.click_edit;
            } else {
                this.touchMode = TouchMode.click_all;
            }
        }
        return touchMode2 == this.touchMode;
    }

    /* JADX WARNING: Code restructure failed: missing block: B:6:0x0012, code lost:
        if (r1 != 3) goto L_0x00e5;
     */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        float rawY = motionEvent.getRawY();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            if (actionMasked != 1) {
                if (actionMasked == 2) {
                    if (this.touchMode == TouchMode.drag) {
                        requestNoIntercept();
                        this.dY = rawY - this.previousY;
                        setConfinedY(getY() + this.dY);
                        this.previousY = rawY;
                    }
                }
            }
            animate().alpha(1.0f).scaleY(1.0f).setDuration(300).setListener((Animator.AnimatorListener) null).start();
            if (this.touchMode == TouchMode.drag) {
                cancelAnimation();
                OnLayerAction onLayerAction = this.layerActionListener;
                if (onLayerAction != null) {
                    onLayerAction.dragLayerFinish(this);
                }
            }
            if (updateTouchMode(motionEvent)) {
                if (this.touchMode == TouchMode.click_delete) {
                    clickDelete();
                } else if (this.touchMode == TouchMode.click_hide) {
                    clickHide();
                } else if (this.touchMode == TouchMode.click_lock) {
                    clickLock();
                } else if (this.touchMode == TouchMode.click_edit) {
                    clickEdit();
                } else if (this.touchMode == TouchMode.click_select) {
                    clickSelect();
                } else if (this.touchMode == TouchMode.click_all) {
                    clickAll();
                }
            }
            invalidate();
            this.touchMode = TouchMode.none;
        } else {
            updateTouchMode(motionEvent);
            if (this.touchMode == TouchMode.drag) {
                bringToFront();
                this.previousY = rawY;
                this.dY = 0.0f;
                animate().alpha(0.7f).setDuration(200).scaleY(0.75f).setListener((Animator.AnimatorListener) null).start();
            }
            if (!(this.touchMode == TouchMode.click_all || this.touchMode == TouchMode.drag)) {
                invalidate();
            }
        }
        return true;
    }

    private void clickEdit() {
        clickAll();
        if (this.layerActionListener != null) {
            int[] iArr = {0, 0};
            getLocationInWindow(iArr);
            Rect rect = new Rect();
            this.editButton.round(rect);
            rect.offset(iArr[0], iArr[1]);
            this.layerActionListener.clickedEditButton(this, this.type, rect);
        }
    }

    private void clickHide() {
        if (this.type == History.ComponentType.text) {
            TextComponent textComponent = this.referencedText;
            textComponent.setHidden(!textComponent.isHidden());
        } else if (this.type == History.ComponentType.shape) {
            ShapeComponent shapeComponent = this.referencedShape;
            shapeComponent.setHidden(!shapeComponent.isHidden());
        }
        invalidate();
    }

    private void clickLock() {
        if (this.type == History.ComponentType.text) {
            TextComponent textComponent = this.referencedText;
            textComponent.setLocked(!textComponent.isLocked());
        } else if (this.type == History.ComponentType.shape) {
            ShapeComponent shapeComponent = this.referencedShape;
            shapeComponent.setLocked(!shapeComponent.isLocked());
        }
        invalidate();
    }

    private void clickDelete() {
        textContainer textContain = MainActivity.helperClass.getTextContain();
        if (textContain != null) {
            textContain.removeObjectByReference(this.type, this.reference, false);
        }
        this.layerActionListener.deleteMyView(this);
    }

    private void clickAll() {
        if (this.type == History.ComponentType.text) {
            this.referencedText.selectMe();
        } else if (this.type == History.ComponentType.shape) {
            this.referencedShape.selectMe();
        }
    }

    private void clickSelect() {
        this.checked = !this.checked;
        invalidate();
    }

    /* access modifiers changed from: package-private */
    public void cancelAnimation() {
        AnimatorSet animatorSet = this.scrollAnimation;
        if (animatorSet != null) {
            animatorSet.cancel();
        }
    }

    /* access modifiers changed from: package-private */
    public void setConfinedY(float f) {
        cancelAnimation();
        ScrollView layerHolderScroll = MainActivity.helperClass.getLayerHolderScroll();
        int scrollY = layerHolderScroll.getScrollY() + LayersHolder.verticalMargin;
        int scrollY2 = ((layerHolderScroll.getScrollY() + layerHolderScroll.getHeight()) - LayersHolder.height) - LayersHolder.verticalMargin;
        float f2 = (float) scrollY;
        if (f <= f2) {
            setY(f2);
            int i = LayersHolder.verticalMargin;
            int max = Math.max(0, scrollY - i);
            ObjectAnimator duration = ObjectAnimator.ofInt(layerHolderScroll, "scrollY", new int[]{0}).setDuration(durationFromDistance(Math.max(0, layerHolderScroll.getScrollY())));
            duration.setInterpolator(new LinearInterpolator());
            ObjectAnimator duration2 = ObjectAnimator.ofFloat(this, "Y", new float[]{(float) i}).setDuration(durationFromDistance(max));
            duration2.setInterpolator(new LinearInterpolator());
            AnimatorSet animatorSet = new AnimatorSet();
            this.scrollAnimation = animatorSet;
            animatorSet.playTogether(new Animator[]{duration, duration2});
            this.scrollAnimation.start();
            return;
        }
        float f3 = (float) scrollY2;
        if (f >= f3) {
            setY(f3);
            int height = ((LayersHolder) getParent()).getHeight() - layerHolderScroll.getHeight();
            int height2 = (((LayersHolder) getParent()).getHeight() - LayersHolder.height) - LayersHolder.verticalMargin;
            int max2 = Math.max(0, height2 - scrollY2);
            ObjectAnimator duration3 = ObjectAnimator.ofInt(layerHolderScroll, "scrollY", new int[]{height}).setDuration(durationFromDistance(Math.max(0, height - layerHolderScroll.getScrollY())));
            duration3.setInterpolator(new LinearInterpolator());
            ObjectAnimator duration4 = ObjectAnimator.ofFloat(this, "Y", new float[]{(float) height2}).setDuration(durationFromDistance(max2));
            duration4.setInterpolator(new LinearInterpolator());
            AnimatorSet animatorSet2 = new AnimatorSet();
            this.scrollAnimation = animatorSet2;
            animatorSet2.playTogether(new Animator[]{duration3, duration4});
            this.scrollAnimation.start();
            return;
        }
        setY(f);
    }

    private void requestNoIntercept() {
        if (MainActivity.helperClass.getLayerHolderScroll() != null) {
            MainActivity.helperClass.getLayerHolderScroll().requestDisallowInterceptTouchEvent(true);
        }
    }
}
