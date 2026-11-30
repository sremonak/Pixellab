package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.content.Context;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import androidx.core.view.ViewCompat;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BoundedShape;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.SegmentedSelector;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ShapeChoiceId;
import com.imaginstudio.imagetools.pixellab.controls.widgets.option_label;
import com.imaginstudio.imagetools.pixellab.controls.widgets.slider_ui;
import com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector;
import java.util.ArrayList;
import java.util.Iterator;

public class ShapesCreator extends View {
    ArrayList<PointF> HandlesActive = new ArrayList<>();
    int alpha = 255;
    RectF bounds;
    public boolean changedGeometry;
    PointF currentlyDraggedPoint = null;
    float dX = 0.0f;
    float dY = 0.0f;
    public ShapeComponent editShapeReference = null;
    private FillInfo fillInfo;
    private boolean isRendering = false;
    int minDim = 3;
    Paint pnt;
    Paint pntHandles;
    float previousX = 0.0f;
    float previousY = 0.0f;
    BoundedShape shapeObject;
    Paint shapePaint;
    Paint strokePaint;
    int stroke_alpha = 255;
    int stroke_blur;
    int touchRadius = commonFuncs.dpToPxInt(18);

    public void setIsRendering(boolean z) {
        this.isRendering = z;
    }

    public void setBorderRadius(int i) {
        BoundedShape boundedShape = this.shapeObject;
        if (boundedShape != null) {
            boundedShape.rect_roundedCorners = i;
            postInvalidate();
        }
    }

    public void clearMe() {
        this.shapeObject = null;
        this.bounds = null;
        ShapeComponent shapeComponent = this.editShapeReference;
        if (shapeComponent != null) {
            shapeComponent.unhideTemp();
        }
        this.editShapeReference = null;
    }

    public void prepareEdit(ShapeComponent shapeComponent) {
        this.editShapeReference = shapeComponent;
    }

    public void init() {
        setVisibility(0);
        ShapeComponent shapeComponent = this.editShapeReference;
        if (shapeComponent == null || shapeComponent.shapeDataBundle == null) {
            setShape(BoundedShape.ShapeLabel.rect, true, true);
        } else {
            fromBundle(this.editShapeReference.shapeDataBundle);
        }
        this.changedGeometry = false;
    }

    public ShapesCreator(Context context) {
        super(context);
        setLayerType(1, (Paint) null);
        Paint paint = new Paint(1);
        this.pnt = paint;
        paint.setStyle(Paint.Style.STROKE);
        this.pnt.setPathEffect(new DashPathEffect(new float[]{(float) commonFuncs.dpToPxInt(10), (float) commonFuncs.dpToPxInt(10)}, 0.0f));
        this.pnt.setStrokeWidth((float) commonFuncs.dpToPxInt(2));
        this.pnt.setColor(-12303292);
        this.pnt.setAlpha(200);
        Paint paint2 = new Paint(1);
        this.pntHandles = paint2;
        paint2.setColor(-12303292);
        this.shapePaint = new Paint(1);
        this.strokePaint = new Paint(1);
        this.fillInfo = new FillInfo();
        restoreStyles();
    }

    public void setStroke_blur(int i) {
        this.stroke_blur = i;
        invalidate();
    }

    public void setStroke_width(int i) {
        this.fillInfo.setStroke_width(i);
        invalidate();
    }

    public Rect getBoundingBox() {
        if (this.bounds == null) {
            return null;
        }
        Rect rect = new Rect((int) Math.floor((double) this.bounds.left), (int) Math.floor((double) this.bounds.top), (int) Math.ceil((double) this.bounds.right), (int) Math.ceil((double) this.bounds.bottom));
        rect.inset(((this.fillInfo.getStroke_width() / 2) + this.stroke_blur + 1) * -1, ((this.fillInfo.getStroke_width() / 2) + this.stroke_blur + 1) * -1);
        return rect;
    }

    public void setStroke_alpha(int i) {
        this.stroke_alpha = (int) Math.ceil((double) ((((float) i) / 100.0f) * 255.0f));
        invalidate();
    }

    public void setStroke_colorFill(int i) {
        this.fillInfo.setStroke_type(unifiedColor_selector.TYPE_COLOR);
        this.fillInfo.setStroke_color(i);
        invalidate();
    }

    public void setStroke_gradientFill(GradientMaker.GradientFill gradientFill) {
        this.fillInfo.setStroke_type(unifiedColor_selector.TYPE_GRADIENT);
        this.fillInfo.setStroke_gradient(gradientFill);
        invalidate();
    }

    public void setFillColor(int i) {
        this.fillInfo.setFill_type(unifiedColor_selector.TYPE_COLOR);
        this.fillInfo.setFill_color(i);
        invalidate();
    }

    public void setFillGradient(GradientMaker.GradientFill gradientFill) {
        this.fillInfo.setFill_type(unifiedColor_selector.TYPE_GRADIENT);
        this.fillInfo.setFill_gradient(gradientFill);
        invalidate();
    }

    public void setOpacity(int i) {
        this.alpha = (int) Math.ceil((double) ((((float) i) / 100.0f) * 255.0f));
        invalidate();
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        if (this.bounds != null && this.shapeObject != null) {
            drawShape(canvas);
            if (!this.isRendering) {
                canvas.drawRect(this.bounds, this.pnt);
                drawAvailableHandles(canvas, this.pntHandles);
            }
        }
    }

    /* access modifiers changed from: package-private */
    public void drawShape(Canvas canvas) {
        RectF rectF;
        BoundedShape boundedShape = this.shapeObject;
        if (boundedShape != null && (rectF = this.bounds) != null) {
            Path path = boundedShape.getPath(rectF);
            if (this.fillInfo.getStroke_width() != 0) {
                this.fillInfo.applyCapOnPaint(this.strokePaint);
                this.strokePaint.setStyle(Paint.Style.STROKE);
                this.strokePaint.setStrokeWidth((float) this.fillInfo.getStroke_width());
                if (this.fillInfo.getStroke_type() == unifiedColor_selector.TYPE_COLOR) {
                    this.strokePaint.setShader((Shader) null);
                    this.strokePaint.setColor(this.fillInfo.getStroke_color());
                } else if (this.fillInfo.getStroke_type() == unifiedColor_selector.TYPE_GRADIENT) {
                    this.strokePaint.setShader(this.fillInfo.getStroke_gradient().getShader(this.bounds));
                    this.strokePaint.setColor(ViewCompat.MEASURED_STATE_MASK);
                }
                this.strokePaint.setAlpha(this.stroke_alpha);
                this.strokePaint.setMaskFilter(this.stroke_blur != 0 ? new BlurMaskFilter((float) this.stroke_blur, BlurMaskFilter.Blur.NORMAL) : null);
                canvas.drawPath(path, this.strokePaint);
            }
            if (this.fillInfo.getFill_type() == unifiedColor_selector.TYPE_COLOR) {
                this.shapePaint.setShader((Shader) null);
                this.shapePaint.setColor(this.fillInfo.getFill_color());
            } else if (this.fillInfo.getFill_type() == unifiedColor_selector.TYPE_GRADIENT) {
                this.shapePaint.setShader(this.fillInfo.getFill_gradient().getShader(this.bounds));
                this.shapePaint.setColor(ViewCompat.MEASURED_STATE_MASK);
            }
            this.shapePaint.setAlpha(this.alpha);
            canvas.drawPath(path, this.shapePaint);
        }
    }

    /* access modifiers changed from: package-private */
    public void restoreStyles() {
        this.alpha = 255;
        this.fillInfo.setStroke_cap(Paint.Cap.ROUND);
        this.fillInfo.setFill_color(-1);
        this.fillInfo.setFill_type(unifiedColor_selector.TYPE_COLOR);
        this.fillInfo.setFill_gradient(new GradientMaker.GradientFill());
        this.fillInfo.setStroke_width(0);
        this.stroke_alpha = 255;
        this.fillInfo.setStroke_color(ViewCompat.MEASURED_STATE_MASK);
        this.fillInfo.setStroke_type(unifiedColor_selector.TYPE_COLOR);
        this.fillInfo.setStroke_gradient(new GradientMaker.GradientFill());
        this.stroke_blur = 0;
        BoundedShape boundedShape = this.shapeObject;
        if (boundedShape != null) {
            boundedShape.rect_roundedCorners = 0;
        }
    }

    public void setShape(BoundedShape.ShapeLabel shapeLabel, boolean z, boolean z2) {
        this.shapeObject = new BoundedShape(shapeLabel, false);
        if (z) {
            restoreStyles();
        }
        updateAvailableHandlesPos();
        if (z2) {
            post(new Runnable() {
                public void run() {
                    if (ShapesCreator.this.shapeObject != null) {
                        ShapesCreator shapesCreator = ShapesCreator.this;
                        shapesCreator.bounds = shapesCreator.shapeObject.getInitialArea(ShapesCreator.this.getWidth(), ShapesCreator.this.getHeight(), true);
                        ShapesCreator.this.invalidate();
                    }
                }
            });
        }
    }

    /* access modifiers changed from: package-private */
    public PointF getAbsolutePoint(PointF pointF) {
        return new PointF((pointF.x * this.bounds.width()) + this.bounds.left, (pointF.y * this.bounds.height()) + this.bounds.top);
    }

    /* access modifiers changed from: package-private */
    public void drawAvailableHandles(Canvas canvas, Paint paint) {
        Iterator<PointF> it = this.HandlesActive.iterator();
        while (it.hasNext()) {
            PointF next = it.next();
            PointF absolutePoint = getAbsolutePoint(next);
            canvas.drawCircle(absolutePoint.x, absolutePoint.y, (float) (this.touchRadius / ((next.x > 0.5f ? 1 : (next.x == 0.5f ? 0 : -1)) != 0 && (next.y > 0.5f ? 1 : (next.y == 0.5f ? 0 : -1)) != 0 ? 2 : 3)), paint);
        }
    }

    /* access modifiers changed from: package-private */
    public void updateCurrentlyDraggedPoint(PointF pointF) {
        this.currentlyDraggedPoint = null;
        Iterator<PointF> it = this.HandlesActive.iterator();
        while (it.hasNext()) {
            PointF next = it.next();
            if (dist(getAbsolutePoint(next), pointF) <= ((float) this.touchRadius)) {
                this.currentlyDraggedPoint = next;
                return;
            }
        }
    }

    /* access modifiers changed from: package-private */
    public float dist(PointF pointF, PointF pointF2) {
        return (float) Math.sqrt((double) (((pointF.x - pointF2.x) * (pointF.x - pointF2.x)) + ((pointF.y - pointF2.y) * (pointF.y - pointF2.y))));
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (!(this.bounds == null || this.shapeObject == null)) {
            PointF pointF = new PointF(motionEvent.getX(), motionEvent.getY());
            int action = motionEvent.getAction();
            if (action == 0) {
                this.dY = 0.0f;
                this.dX = 0.0f;
                this.previousX = motionEvent.getX();
                this.previousY = motionEvent.getY();
                updateCurrentlyDraggedPoint(pointF);
            } else if (action == 1) {
                MainActivity.helperClass.motionActionUp();
                this.currentlyDraggedPoint = null;
            } else if (action == 2) {
                this.dX = motionEvent.getX() - this.previousX;
                this.dY = motionEvent.getY() - this.previousY;
                this.previousX = motionEvent.getX();
                this.previousY = motionEvent.getY();
                PointF pointF2 = this.currentlyDraggedPoint;
                if (pointF2 != null) {
                    this.changedGeometry = true;
                    boolean z = pointF2.x == 0.0f;
                    boolean z2 = this.currentlyDraggedPoint.y == 0.0f;
                    float snapPosX = MainActivity.helperClass.snapPosX(motionEvent.getX(), false);
                    float snapPosY = MainActivity.helperClass.snapPosY(motionEvent.getY(), false);
                    float f = (float) this.minDim;
                    RectF rectF = this.bounds;
                    float max = Math.max(f, z ? rectF.right - snapPosX : snapPosX - rectF.left);
                    float f2 = (float) this.minDim;
                    RectF rectF2 = this.bounds;
                    float max2 = Math.max(f2, z2 ? rectF2.bottom - snapPosY : snapPosY - rectF2.top);
                    if (this.currentlyDraggedPoint.x == 0.5f) {
                        RectF rectF3 = this.bounds;
                        rectF3.top = z2 ? rectF3.bottom - max2 : rectF3.top;
                        RectF rectF4 = this.bounds;
                        rectF4.bottom = z2 ? rectF4.bottom : max2 + rectF4.top;
                    } else if (this.currentlyDraggedPoint.y == 0.5f) {
                        RectF rectF5 = this.bounds;
                        rectF5.right = z ? rectF5.right : rectF5.left + max;
                        RectF rectF6 = this.bounds;
                        rectF6.left = z ? rectF6.right - max : rectF6.left;
                    } else {
                        float width = this.bounds.width();
                        float height = this.bounds.height();
                        float min = Math.min(max / width, max2 / height);
                        float f3 = width * min;
                        float f4 = min * height;
                        RectF rectF7 = this.bounds;
                        rectF7.right = z ? rectF7.right : rectF7.left + f3;
                        RectF rectF8 = this.bounds;
                        rectF8.bottom = z2 ? rectF8.bottom : rectF8.top + f4;
                        RectF rectF9 = this.bounds;
                        rectF9.left = z ? rectF9.right - f3 : rectF9.left;
                        RectF rectF10 = this.bounds;
                        rectF10.top = z2 ? rectF10.bottom - f4 : rectF10.top;
                    }
                    invalidate();
                } else {
                    this.changedGeometry = true;
                    this.bounds.offset(this.dX, this.dY);
                    this.bounds.offsetTo(MainActivity.helperClass.snapPosX(this.bounds.left, this.bounds.width() * 0.5f, true), MainActivity.helperClass.snapPosY(this.bounds.top, this.bounds.height() * 0.5f, true));
                    invalidate();
                }
            }
        }
        return true;
    }

    private void updateAvailableHandlesPos() {
        if (this.shapeObject != null) {
            this.HandlesActive.clear();
            if (this.shapeObject.activeHandles.active_H0) {
                this.HandlesActive.add(new PointF(0.5f, 0.0f));
            }
            if (this.shapeObject.activeHandles.active_1H) {
                this.HandlesActive.add(new PointF(1.0f, 0.5f));
            }
            if (this.shapeObject.activeHandles.active_H1) {
                this.HandlesActive.add(new PointF(0.5f, 1.0f));
            }
            if (this.shapeObject.activeHandles.active_0H) {
                this.HandlesActive.add(new PointF(0.0f, 0.5f));
            }
            if (this.shapeObject.activeHandles.active_00) {
                this.HandlesActive.add(new PointF(0.0f, 0.0f));
            }
            if (this.shapeObject.activeHandles.active_10) {
                this.HandlesActive.add(new PointF(1.0f, 0.0f));
            }
            if (this.shapeObject.activeHandles.active_11) {
                this.HandlesActive.add(new PointF(1.0f, 1.0f));
            }
            if (this.shapeObject.activeHandles.active_01) {
                this.HandlesActive.add(new PointF(0.0f, 1.0f));
            }
        }
    }

    public Bundle toBundle() {
        Bundle bundle = new Bundle();
        if (this.shapeObject == null) {
            return bundle;
        }
        bundle.putBundle(appStateConstants.SHAPE_CREATOR_STYLE, this.fillInfo.toBundle());
        bundle.putInt(appStateConstants.SHAPE_CREATOR_ALPHA, this.alpha);
        bundle.putInt(appStateConstants.SHAPE_CREATOR_STROKE_ALPHA, this.stroke_alpha);
        bundle.putInt(appStateConstants.SHAPE_CREATOR_STROKE_BLUR, this.stroke_blur);
        int containerWidth = MainActivity.helperClass.getContainerWidth();
        float f = (float) containerWidth;
        float containerHeight = (float) MainActivity.helperClass.getContainerHeight();
        bundle.putStringArrayList(appStateConstants.SHAPE_CREATOR_BOUNDING_BOX, commonFuncs.rectFToArr(new RectF((this.bounds.left * 100.0f) / f, (this.bounds.top * 100.0f) / containerHeight, (this.bounds.right * 100.0f) / f, (this.bounds.bottom * 100.0f) / containerHeight)));
        bundle.putString(appStateConstants.SHAPE_CREATOR_SHAPE_LABEL, this.shapeObject.currShapeLabel.name());
        bundle.putInt(appStateConstants.SHAPE_CREATOR_RECT_RADIUS, this.shapeObject.rect_roundedCorners);
        return bundle;
    }

    public void fromBundle(Bundle bundle) {
        BoundedShape.ShapeLabel shapeLabel;
        if (bundle != null) {
            try {
                shapeLabel = BoundedShape.ShapeLabel.valueOf(bundle.getString(appStateConstants.SHAPE_CREATOR_SHAPE_LABEL));
            } catch (Exception unused) {
                shapeLabel = BoundedShape.ShapeLabel.rect;
            }
            setShape(shapeLabel, false, false);
            this.bounds = commonFuncs.absolutePortionF(commonFuncs.arrToRectF(bundle.getStringArrayList(appStateConstants.SHAPE_CREATOR_BOUNDING_BOX)), MainActivity.helperClass.getContainerWidth(), MainActivity.helperClass.getContainerHeight());
            this.fillInfo.fromBundle(bundle.getBundle(appStateConstants.SHAPE_CREATOR_STYLE));
            this.alpha = bundle.getInt(appStateConstants.SHAPE_CREATOR_ALPHA, 255);
            this.stroke_alpha = bundle.getInt(appStateConstants.SHAPE_CREATOR_STROKE_ALPHA, 255);
            this.stroke_blur = bundle.getInt(appStateConstants.SHAPE_CREATOR_STROKE_BLUR);
            this.shapeObject.rect_roundedCorners = bundle.getInt(appStateConstants.SHAPE_CREATOR_RECT_RADIUS);
            invalidate();
        }
    }

    public void setStrokeCap(Paint.Cap cap) {
        this.fillInfo.setStroke_cap(cap);
        invalidate();
    }

    /* JADX WARNING: Removed duplicated region for block: B:14:0x00b3  */
    public void updateControlsFromBundle(ShapeChoiceId shapeChoiceId, option_label option_label, slider_ui slider_ui, option_label option_label2, slider_ui slider_ui2, unifiedColor_selector unifiedcolor_selector, option_label option_label3, slider_ui slider_ui3, option_label option_label4, slider_ui slider_ui4, unifiedColor_selector unifiedcolor_selector2, SegmentedSelector segmentedSelector, option_label option_label5, slider_ui slider_ui5) {
        int i;
        ShapeComponent shapeComponent = this.editShapeReference;
        if (shapeComponent != null && shapeComponent.shapeDataBundle != null) {
            shapeChoiceId.setCurrShape(this.shapeObject.currShapeLabel);
            slider_ui.setBarValue(this.shapeObject.rect_roundedCorners);
            slider_ui2.setBarValue((int) (((float) (this.alpha * 100)) / 255.0f));
            unifiedcolor_selector.setParamsQuietly(this.fillInfo.getFill_type(), this.fillInfo.getFill_color(), this.fillInfo.getFill_gradient());
            slider_ui4.setBarValue((int) (((float) (this.stroke_alpha * 100)) / 255.0f));
            slider_ui3.setBarValue(this.fillInfo.getStroke_width());
            unifiedcolor_selector2.setParamsQuietly(this.fillInfo.getStroke_type(), this.fillInfo.getStroke_color(), this.fillInfo.getStroke_gradient());
            int i2 = 0;
            if (this.fillInfo.getStroke_cap() == Paint.Cap.SQUARE) {
                i = 2;
            } else if (this.fillInfo.getStroke_cap() == Paint.Cap.BUTT) {
                i = 1;
            } else {
                SegmentedSelector segmentedSelector2 = segmentedSelector;
                i = 0;
                segmentedSelector.setSelected(i);
                slider_ui slider_ui6 = slider_ui5;
                slider_ui6.setBarValue(this.stroke_blur);
                option_label.setValue(slider_ui.getBarValue());
                option_label2.setValue(slider_ui2.getBarValue());
                option_label3.setValue(slider_ui3.getBarValue());
                option_label4.setValue(slider_ui4.getBarValue());
                option_label5.setValue(slider_ui6.getBarValue());
                if (this.shapeObject.currShapeLabel != BoundedShape.ShapeLabel.rect) {
                    i2 = 8;
                }
                option_label.setVisibility(i2);
                slider_ui.setVisibility(option_label.getVisibility());
            }
            SegmentedSelector segmentedSelector3 = segmentedSelector;
            segmentedSelector.setSelected(i);
            slider_ui slider_ui62 = slider_ui5;
            slider_ui62.setBarValue(this.stroke_blur);
            option_label.setValue(slider_ui.getBarValue());
            option_label2.setValue(slider_ui2.getBarValue());
            option_label3.setValue(slider_ui3.getBarValue());
            option_label4.setValue(slider_ui4.getBarValue());
            option_label5.setValue(slider_ui62.getBarValue());
            if (this.shapeObject.currShapeLabel != BoundedShape.ShapeLabel.rect) {
            }
            option_label.setVisibility(i2);
            slider_ui.setVisibility(option_label.getVisibility());
        }
    }
}
