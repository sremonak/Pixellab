package com.imaginstudio.imagetools.pixellab.controls;

import android.content.Context;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import androidx.core.content.ContextCompat;
import androidx.core.view.ViewCompat;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ArrowPanel;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import java.util.ArrayList;
import java.util.Iterator;

public class SegmentedSelector extends View {
    RectF aChoiceArea = new RectF();
    int additionalHorPadding = commonFuncs.dpToPxInt(8);
    RectF anIconArea = new RectF();
    ArrayList<SegmentedItem> choices = new ArrayList<>();
    RectF fullArea = new RectF();
    int hoverColor = Color.parseColor("#9d9d9d");
    int itemHeight = commonFuncs.dpToPxInt(24);
    int itemWidth = commonFuncs.dpToPxInt(24);
    OnSegmentedSelect listener = null;
    int padding = commonFuncs.dpToPxInt(8);
    Paint pntArrow = new Paint(1);
    Paint pntFill;
    Paint pntStroke = new Paint(1);
    Paint pntText = new Paint(1);
    SegmentedItem pressedItem = null;
    int radius = commonFuncs.dpToPxInt(4);
    int selectedColor = ViewCompat.MEASURED_STATE_MASK;
    SegmentedItem selectedItem = null;
    int unselectedColor = Color.parseColor("#f5f3f0");

    public interface OnSegmentedSelect {
        void selected(int i);
    }

    public SegmentedSelector(Context context) {
        super(context);
        init();
    }

    public void setListener(OnSegmentedSelect onSegmentedSelect) {
        this.listener = onSegmentedSelect;
    }

    /* access modifiers changed from: protected */
    public void onMeasure(int i, int i2) {
        setMeasuredDimension(((this.padding + this.additionalHorPadding) * (Math.max(this.choices.size() - 1, 0) + 2)) + (this.itemWidth * Math.max(1, this.choices.size())), this.itemHeight + (this.padding * 2));
    }

    public SegmentedSelector(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        init();
    }

    /* access modifiers changed from: package-private */
    public void init() {
        this.pntStroke.setColor(ContextCompat.getColor(getContext(), R.color.blue_normal));
        this.pntStroke.setStyle(Paint.Style.STROKE);
        this.pntStroke.setStrokeWidth(commonFuncs.dpToPx(1));
        Paint paint = new Paint(this.pntStroke);
        this.pntFill = paint;
        paint.setStyle(Paint.Style.FILL);
        this.pntText.setTextSize(commonFuncs.spToPx(14));
        this.pntText.setTextAlign(Paint.Align.CENTER);
        this.selectedColor = ContextCompat.getColor(getContext(), R.color.blue_normal);
    }

    /* access modifiers changed from: package-private */
    public void updateAreas() {
        this.fullArea.set(0.0f, 0.0f, (float) getWidth(), (float) getHeight());
        this.fullArea.inset(this.pntStroke.getStrokeWidth(), this.pntStroke.getStrokeWidth());
        this.aChoiceArea.set(this.fullArea.left, this.fullArea.top, this.fullArea.left + (this.fullArea.width() / ((float) Math.max(1, this.choices.size()))), this.fullArea.bottom);
        RectF rectF = this.anIconArea;
        int i = this.itemWidth;
        rectF.set(0.0f, 0.0f, (float) i, (float) i);
        this.anIconArea.offset(this.aChoiceArea.centerX() - this.anIconArea.centerX(), this.aChoiceArea.centerY() - this.anIconArea.centerY());
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        updateAreas();
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        RectF rectF = this.fullArea;
        int i = this.radius;
        canvas.drawRoundRect(rectF, (float) i, (float) i, this.pntStroke);
        this.aChoiceArea.offsetTo(this.fullArea.left, this.fullArea.top);
        this.anIconArea.offset(this.aChoiceArea.centerX() - this.anIconArea.centerX(), this.aChoiceArea.centerY() - this.anIconArea.centerY());
        for (int i2 = 0; i2 < this.choices.size(); i2++) {
            boolean z = true;
            if (this.choices.get(i2).isSelected()) {
                RectF rectF2 = this.aChoiceArea;
                float f = (float) this.radius;
                boolean z2 = true;
                if (i2 != 0) {
                    z = false;
                }
                if (i2 != this.choices.size() - 1) {
                    z2 = false;
                }
                commonFuncs.drawRoundedRectCustom(rectF2, f, z, z2, this.pntFill, canvas);
            } else if (i2 != this.choices.size() - 1) {
                canvas.drawLine(this.aChoiceArea.right, this.aChoiceArea.top, this.aChoiceArea.right, this.aChoiceArea.bottom, this.pntStroke);
            }
            this.choices.get(i2).drawIcon(canvas, this.anIconArea);
            RectF rectF3 = this.aChoiceArea;
            rectF3.offset(rectF3.width(), 0.0f);
            this.anIconArea.offset(this.aChoiceArea.centerX() - this.anIconArea.centerX(), this.aChoiceArea.centerY() - this.anIconArea.centerY());
        }
    }

    /* access modifiers changed from: package-private */
    public SegmentedItem getItemAtPos(float f, float f2) {
        if (!this.fullArea.contains(f, f2)) {
            return null;
        }
        this.aChoiceArea.offsetTo(this.fullArea.left, this.fullArea.top);
        for (int i = 0; i < this.choices.size(); i++) {
            if (this.aChoiceArea.contains(f, f2)) {
                return this.choices.get(i);
            }
            RectF rectF = this.aChoiceArea;
            rectF.offset(rectF.width(), 0.0f);
        }
        return null;
    }

    private void actionClick(float f, float f2) {
        SegmentedItem segmentedItem;
        if (this.pressedItem != null && getItemAtPos(f, f2) == (segmentedItem = this.pressedItem)) {
            int indexOf = this.choices.indexOf(segmentedItem);
            setSelected(indexOf);
            OnSegmentedSelect onSegmentedSelect = this.listener;
            if (onSegmentedSelect != null) {
                onSegmentedSelect.selected(indexOf);
            }
        }
    }

    private void actionPress(float f, float f2) {
        SegmentedItem itemAtPos = getItemAtPos(f, f2);
        if (itemAtPos != null) {
            playSoundEffect(0);
            itemAtPos.setHovered(true);
            this.pressedItem = itemAtPos;
        }
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked == 0) {
            actionPress(x, y);
            invalidate();
        } else if (actionMasked == 1 || actionMasked == 3) {
            actionClick(x, y);
            SegmentedItem segmentedItem = this.pressedItem;
            if (segmentedItem != null) {
                segmentedItem.setHovered(false);
            }
            this.pressedItem = null;
            invalidate();
        }
        return true;
    }

    public void addItems(int... iArr) {
        for (int segmentedItem : iArr) {
            this.choices.add(new SegmentedItem(segmentedItem));
        }
        requestLayout();
        setSelected(0);
    }

    public void addItems(String... strArr) {
        for (String segmentedItem : strArr) {
            this.choices.add(new SegmentedItem(segmentedItem));
        }
        requestLayout();
        setSelected(0);
    }

    public void addItems(ArrowPanel.ArrowHead... arrowHeadArr) {
        for (ArrowPanel.ArrowHead segmentedItem : arrowHeadArr) {
            this.choices.add(new SegmentedItem(segmentedItem));
        }
        requestLayout();
        setSelected(0);
    }

    public void setSelected(int i) {
        if (!this.choices.isEmpty()) {
            this.selectedItem = this.choices.get(Math.min(this.choices.size() - 1, Math.max(0, i)));
            Iterator<SegmentedItem> it = this.choices.iterator();
            while (it.hasNext()) {
                SegmentedItem next = it.next();
                next.setSelected(next == this.selectedItem);
            }
            invalidate();
        }
    }

    public ArrowPanel.ArrowHead getArrowHeadFromId(int i) {
        ArrowPanel.ArrowHead arrowHead = this.choices.get(i).arrowHead;
        if (arrowHead != null) {
            return arrowHead;
        }
        return new ArrowPanel.ArrowHead1();
    }

    private class SegmentedItem {
        ArrowPanel.ArrowHead arrowHead;
        boolean hovered;
        Drawable iconD;
        int iconRes;
        boolean selected;
        String text;

        SegmentedItem(int i) {
            this.text = null;
            this.iconD = null;
            this.arrowHead = null;
            this.selected = false;
            this.hovered = false;
            this.iconRes = i;
            try {
                this.iconD = ContextCompat.getDrawable(SegmentedSelector.this.getContext(), i);
            } catch (Exception unused) {
                this.iconD = null;
            }
        }

        SegmentedItem(String str) {
            this.iconRes = 0;
            this.iconD = null;
            this.arrowHead = null;
            this.selected = false;
            this.hovered = false;
            this.text = str;
        }

        SegmentedItem(ArrowPanel.ArrowHead arrowHead2) {
            this.iconRes = 0;
            this.text = null;
            this.iconD = null;
            this.selected = false;
            this.hovered = false;
            this.arrowHead = arrowHead2;
        }

        public boolean isSelected() {
            return this.selected;
        }

        public void setSelected(boolean z) {
            this.selected = z;
        }

        public boolean isHovered() {
            return this.hovered;
        }

        public void setHovered(boolean z) {
            this.hovered = z;
        }

        public void drawIcon(Canvas canvas, RectF rectF) {
            int i = !this.selected ? !this.hovered ? SegmentedSelector.this.selectedColor : SegmentedSelector.this.hoverColor : SegmentedSelector.this.unselectedColor;
            Drawable drawable = this.iconD;
            if (drawable != null) {
                drawable.setBounds((int) rectF.left, (int) rectF.top, (int) rectF.right, (int) rectF.bottom);
                this.iconD.setColorFilter(i, PorterDuff.Mode.SRC_ATOP);
                this.iconD.draw(canvas);
                this.iconD.setColorFilter((ColorFilter) null);
            } else if (this.arrowHead != null) {
                SegmentedSelector.this.pntArrow.setColor(i);
                this.arrowHead.draw(canvas, SegmentedSelector.this.pntArrow, new PointF(rectF.centerX(), rectF.centerY()), rectF.width());
            } else if (this.text != null) {
                SegmentedSelector.this.pntText.setColor(i);
                SegmentedSelector.this.pntText.setTextSize(rectF.height() * 0.8f);
                canvas.drawText(this.text, rectF.centerX(), rectF.centerY() - ((SegmentedSelector.this.pntText.getFontMetrics().ascent + SegmentedSelector.this.pntText.getFontMetrics().descent) * 0.5f), SegmentedSelector.this.pntText);
            }
        }

        /* access modifiers changed from: package-private */
        public float getTextWidth() {
            if (this.text == null) {
                return 0.0f;
            }
            return SegmentedSelector.this.pntText.measureText(this.text);
        }
    }
}
