package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PointF;
import android.graphics.Rect;
import android.graphics.RectF;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import androidx.core.view.ViewCompat;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier;
import com.imaginstudio.imagetools.pixellab.TextObject.TextComponent;
import com.imaginstudio.imagetools.pixellab.ZoomWidget;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.widgets.BezierTools;
import com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector;
import java.util.ArrayList;
import java.util.Iterator;

public class BezierPanel extends View implements customBezier.OnBezierListener, BezierTools.OnBezierToolsAction, ZoomWidget.OnZoomListener {
    BezierMode currMode = BezierMode.addP;
    public ArrayList<customBezier> customBeziers = new ArrayList<>();
    float defaultOffset = commonFuncs.dpToPx(5);
    float dx = 0.0f;
    float dy = 0.0f;
    public ShapeComponent editShapeReference = null;
    PointF fingerPos = new PointF();
    boolean isMotionMove = false;
    OnBezierPanelAction listener = null;
    boolean maskMode = false;
    int maskOffsetCounter = 0;
    boolean needNotifyMaskedObject = false;
    float objectAngle = 0.0f;
    PointF objectPivot = new PointF();
    Paint pntBezier;
    Paint pntBezierSelected;
    float prevX = 0.0f;
    float prevY = 0.0f;
    private boolean renderMode = false;
    ShapeComponent shapeReference;
    TextComponent textReference;
    float zoomF = 1.0f;

    public enum BezierMode {
        addP,
        dragP,
        moveB
    }

    public interface OnBezierPanelAction {
        void pathChanged(int i, boolean z, boolean z2, boolean z3);

        void selectionChanged(int i);

        void updateMode(BezierMode bezierMode);
    }

    interface SelectedBezierAction {
        void doOnBezier(customBezier custombezier);
    }

    public Bitmap getBitmapFromBezierPanel(int i) {
        Rect rect = new Rect(0, 0, getWidth(), getHeight());
        Bitmap createBitmap = Bitmap.createBitmap(rect.width() * i, rect.height() * i, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        float f = (float) i;
        canvas.scale(f, f);
        canvas.translate((float) (rect.left * -1), (float) (rect.top * -1));
        toggleRenderMode(true);
        draw(canvas);
        toggleRenderMode(false);
        return createBitmap;
    }

    public void initiateMaskMode(TextComponent textComponent, ShapeComponent shapeComponent) {
        if (textComponent != null || shapeComponent != null) {
            this.objectAngle = 0.0f;
            this.objectPivot.set(0.0f, 0.0f);
            setVisibility(0);
            this.shapeReference = shapeComponent;
            this.textReference = textComponent;
            if (shapeComponent != null) {
                shapeComponent.tempDisableRotations(false, true, true);
                this.objectAngle = (float) shapeComponent.angle;
                this.objectPivot.set(shapeComponent.getX() + (shapeComponent.width_f * 0.5f), shapeComponent.getY() + (shapeComponent.height_f * 0.5f));
            }
            if (textComponent != null) {
                textComponent.tempDisableRotations(false, true, true);
                this.objectAngle = (float) textComponent.angle;
                this.objectPivot.set(textComponent.getX() + (((float) textComponent.textWidth) * 0.5f), textComponent.getY() + (((float) textComponent.textHeight) * 0.5f));
            }
            this.currMode = BezierMode.dragP;
            this.maskMode = true;
            RectF boundsRect = shapeComponent != null ? shapeComponent.getBoundsRect() : textComponent.getBoundsRect();
            Bundle bundle = shapeComponent != null ? shapeComponent.bezierMaskBundle : textComponent.bezierMaskBundle;
            if (bundle == null || bundle.getStringArrayList(appStateConstants.BEZIER_CURVE_RECT) == null || bundle.size() < 2) {
                startNewDefaultForMask(boundsRect);
            } else {
                RectF arrToRectF = commonFuncs.arrToRectF(bundle.getStringArrayList(appStateConstants.BEZIER_CURVE_RECT));
                for (String str : bundle.keySet()) {
                    if (!appStateConstants.BEZIER_CURVE_RECT.equals(str) && !str.endsWith("st")) {
                        addFromStringArrayList(bundle.getStringArrayList(str), arrToRectF, boundsRect, (Bundle) null);
                    }
                }
            }
            if (!this.customBeziers.isEmpty()) {
                selectBezier(this.customBeziers.get(0));
            }
        }
    }

    public void initiate() {
        this.objectAngle = 0.0f;
        this.objectPivot.set(0.0f, 0.0f);
        setVisibility(0);
        post(new Runnable() {
            public void run() {
                BezierPanel.this.startNewDefault(true);
            }
        });
    }

    public void toggleRenderMode(boolean z) {
        this.renderMode = z;
    }

    public void zoomChanged(float f) {
        this.zoomF = f;
        invalidate();
    }

    public void prepareEdit(ShapeComponent shapeComponent) {
        this.editShapeReference = shapeComponent;
    }

    public void clearMe() {
        this.customBeziers.clear();
        this.maskOffsetCounter = 0;
        this.currMode = BezierMode.addP;
        this.listener = null;
        TextComponent textComponent = this.textReference;
        if (textComponent != null) {
            textComponent.restoreRotations();
        }
        ShapeComponent shapeComponent = this.shapeReference;
        if (shapeComponent != null) {
            shapeComponent.restoreRotations();
        }
        this.shapeReference = null;
        this.textReference = null;
        ShapeComponent shapeComponent2 = this.editShapeReference;
        if (shapeComponent2 != null) {
            shapeComponent2.unhideTemp();
        }
        this.editShapeReference = null;
        this.objectAngle = 0.0f;
        this.objectPivot.set(0.0f, 0.0f);
    }

    public void restoreOptions() {
        clearMe();
    }

    public void setListener(OnBezierPanelAction onBezierPanelAction) {
        this.listener = onBezierPanelAction;
    }

    public BezierPanel(Context context) {
        super(context);
        Paint paint = new Paint(1);
        this.pntBezier = paint;
        paint.setColor(-1);
        this.pntBezier.setStrokeWidth(commonFuncs.dpToPx(1));
        this.pntBezier.setStyle(Paint.Style.STROKE);
        Paint paint2 = new Paint(this.pntBezier);
        this.pntBezierSelected = paint2;
        paint2.setColor(ViewCompat.MEASURED_STATE_MASK);
        setLayerType(1, (Paint) null);
    }

    private customBezier getSelectedBezier() {
        return getSelectedBezierAndDo((SelectedBezierAction) null);
    }

    private customBezier getSelectedBezierAndDo(SelectedBezierAction selectedBezierAction) {
        customBezier custombezier;
        Iterator<customBezier> it = this.customBeziers.iterator();
        while (true) {
            if (!it.hasNext()) {
                custombezier = null;
                break;
            }
            custombezier = it.next();
            if (custombezier.selected != null) {
                break;
            }
        }
        if (!(custombezier == null || selectedBezierAction == null)) {
            selectedBezierAction.doOnBezier(custombezier);
        }
        return custombezier;
    }

    public void removeSelected() {
        customBezier selectedBezier = getSelectedBezier();
        if (selectedBezier != null) {
            if (this.maskMode && selectedBezier.getCount() < 3) {
                return;
            }
            if ((this.customBeziers.size() >= 2 || selectedBezier.actions.count() >= 2) && !selectedBezier.removeSelected()) {
                this.customBeziers.remove(selectedBezier);
                if (!this.customBeziers.isEmpty()) {
                    ArrayList<customBezier> arrayList = this.customBeziers;
                    selectBezier(arrayList.get(arrayList.size() - 1));
                }
                notifySelectionChanged();
                invalidate();
            }
        }
    }

    public void addAfterSelected() {
        getSelectedBezierAndDo(new SelectedBezierAction() {
            public void doOnBezier(customBezier custombezier) {
                custombezier.addPointAfterSelected();
            }
        });
    }

    public boolean isCurrBezierClosed() {
        customBezier selectedBezier = getSelectedBezier();
        return selectedBezier != null && selectedBezier.closedContour;
    }

    public void defaultOnSelected() {
        getSelectedBezierAndDo(new SelectedBezierAction() {
            public void doOnBezier(customBezier custombezier) {
                custombezier.doDefaultPreset(new PointF(((float) BezierPanel.this.getWidth()) * 0.5f, ((float) BezierPanel.this.getHeight()) * 0.5f), (float) BezierPanel.this.getWidth());
            }
        });
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (this.objectAngle != 0.0f) {
            canvas.save();
            canvas.rotate(this.objectAngle, this.objectPivot.x, this.objectPivot.y);
        }
        Iterator<customBezier> it = this.customBeziers.iterator();
        while (it.hasNext()) {
            customBezier next = it.next();
            next.drawPath(canvas);
            boolean z = false;
            if (!this.renderMode) {
                next.drawPathPoints(canvas, this.currMode == BezierMode.dragP, false, this.zoomF);
            }
            if (!this.renderMode) {
                if (this.currMode == BezierMode.dragP) {
                    z = true;
                }
                next.drawPathPoints(canvas, z, true, this.zoomF);
            }
        }
        if (this.objectAngle != 0.0f) {
            canvas.restore();
        }
    }

    /* access modifiers changed from: package-private */
    public void selectBezier(customBezier custombezier) {
        Iterator<customBezier> it = this.customBeziers.iterator();
        while (it.hasNext()) {
            customBezier next = it.next();
            if (next != custombezier) {
                next.selected = null;
            } else {
                next.selectMe();
            }
        }
    }

    /* JADX WARNING: Code restructure failed: missing block: B:18:0x0053, code lost:
        if (r8 != 3) goto L_0x00ec;
     */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        this.isMotionMove = motionEvent.getActionMasked() == 2;
        this.fingerPos.set(motionEvent.getX(), motionEvent.getY());
        float f = this.objectAngle;
        if (f != 0.0f) {
            this.fingerPos = commonFuncs.rotateAroundDegrees(this.fingerPos, this.objectPivot, f * -1.0f);
        }
        float f2 = this.fingerPos.x;
        float f3 = this.fingerPos.y;
        if (this.customBeziers.isEmpty()) {
            startNew(f2, f3);
        }
        customBezier selectedBezier = getSelectedBezier();
        if (selectedBezier == null) {
            return true;
        }
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            if (actionMasked != 1) {
                if (actionMasked == 2) {
                    float f4 = f2 - this.prevX;
                    this.dx = f4;
                    float f5 = f3 - this.prevY;
                    this.dy = f5;
                    this.prevX = f2;
                    this.prevY = f3;
                    selectedBezier.dragCurrent(f4, f5);
                }
            }
            setX(0.0f);
            setY(0.0f);
            selectedBezier.resetDragTarget();
            MainActivity.helperClass.motionActionUp();
            if (this.needNotifyMaskedObject) {
                notifyMaskedObject();
            }
        } else {
            if (this.currMode == BezierMode.moveB) {
                Iterator<customBezier> it = this.customBeziers.iterator();
                while (true) {
                    if (!it.hasNext()) {
                        break;
                    }
                    customBezier next = it.next();
                    if (next.selectPoint(f2, f3, this.zoomF) && next != selectedBezier) {
                        selectedBezier.selected = null;
                        OnBezierPanelAction onBezierPanelAction = this.listener;
                        if (onBezierPanelAction != null) {
                            onBezierPanelAction.selectionChanged(this.customBeziers.indexOf(next));
                        }
                        selectedBezier = next;
                    }
                }
                selectedBezier.setDragWhole();
            } else if (this.currMode == BezierMode.dragP) {
                selectedBezier.selectPoint(f2, f3, this.zoomF);
                selectedBezier.setDragTarget(f2, f3, this.zoomF);
                reportActionability();
            } else {
                if (selectedBezier.addPointLast(new PointF(f2, f3))) {
                    reportActionability();
                } else {
                    startNew(f2, f3);
                }
                selectedBezier.setDragTarget(customBezier.DragTarget.currP);
            }
            this.prevX = f2;
            this.prevY = f3;
            this.dx = 0.0f;
            this.dy = 0.0f;
        }
        return true;
    }

    public Bundle pathsToBundle(boolean z) {
        ArrayList<customBezier> arrayList = this.customBeziers;
        if (arrayList == null || arrayList.isEmpty()) {
            return null;
        }
        Bundle bundle = new Bundle(this.customBeziers.size());
        Iterator<customBezier> it = this.customBeziers.iterator();
        int i = 0;
        while (it.hasNext()) {
            customBezier next = it.next();
            ArrayList arrayList2 = new ArrayList();
            next.addToArrayList(arrayList2, z);
            if (z) {
                bundle.putBundle(String.valueOf(i) + "st", next.styleToBundle());
            }
            bundle.putStringArrayList(String.valueOf(i), arrayList2);
            i++;
        }
        return bundle;
    }

    private customBezier startEmpty() {
        Iterator<customBezier> it = this.customBeziers.iterator();
        while (it.hasNext()) {
            it.next().selected = null;
        }
        customBezier custombezier = new customBezier(this);
        this.customBeziers.add(custombezier);
        return custombezier;
    }

    private void startNew(float f, float f2) {
        startEmpty().addPointLast(new PointF(f, f2));
        notifySelectionChanged();
    }

    public void startNewDefault(boolean z) {
        ShapeComponent shapeComponent;
        if (!(!z || (shapeComponent = this.editShapeReference) == null || shapeComponent.bezierShapeBundle == null)) {
            RectF rectF = new RectF(0.0f, 0.0f, (float) MainActivity.helperClass.getContainerWidth(), (float) MainActivity.helperClass.getContainerHeight());
            Bundle bundle = this.editShapeReference.bezierShapeBundle;
            if (!(bundle == null || bundle.getStringArrayList(appStateConstants.BEZIER_CURVE_RECT) == null || bundle.size() < 2)) {
                RectF arrToRectF = commonFuncs.arrToRectF(bundle.getStringArrayList(appStateConstants.BEZIER_CURVE_RECT));
                for (String str : bundle.keySet()) {
                    if (!appStateConstants.BEZIER_CURVE_RECT.equals(str) && !str.endsWith("st")) {
                        addFromStringArrayList(bundle.getStringArrayList(str), arrToRectF, rectF, bundle.getBundle(str + "st"));
                    }
                }
                if (!this.customBeziers.isEmpty()) {
                    selectBezier(this.customBeziers.get(0));
                }
                OnBezierPanelAction onBezierPanelAction = this.listener;
                if (onBezierPanelAction != null) {
                    onBezierPanelAction.updateMode(BezierMode.dragP);
                }
                notifySelectionChanged();
                return;
            }
        }
        float width = (float) getWidth();
        PointF pointF = new PointF(width * 0.5f, ((float) getHeight()) * 0.5f);
        int i = 0;
        boolean z2 = false;
        while (true) {
            int i2 = i + 1;
            if (i >= 100 || z2) {
                startEmpty().doDefaultPreset(pointF, width);
                notifySelectionChanged();
            } else {
                Iterator<customBezier> it = this.customBeziers.iterator();
                while (true) {
                    if (it.hasNext()) {
                        if (it.next().isStillDefault(pointF, width)) {
                            pointF.set((pointF.x + this.defaultOffset) % ((float) getWidth()), (pointF.y + (this.defaultOffset * 3.0f)) % ((float) getHeight()));
                            z2 = false;
                            break;
                        }
                    } else {
                        z2 = true;
                        break;
                    }
                }
                i = i2;
            }
        }
        startEmpty().doDefaultPreset(pointF, width);
        notifySelectionChanged();
    }

    public void addFromStringArrayList(ArrayList<String> arrayList, RectF rectF, RectF rectF2, Bundle bundle) {
        if (arrayList != null && rectF != null && rectF2 != null && commonFuncs.isValidRect(rectF) && commonFuncs.isValidRect(rectF2)) {
            customBezier startEmpty = startEmpty();
            if (bundle != null) {
                startEmpty.setStyleFromBundle(bundle);
            } else {
                startEmpty.setStyleForMask();
            }
            startEmpty.dataFromStringArrayList(arrayList, -rectF.left, -rectF.top, rectF2.left, rectF2.top, rectF2.width() / rectF.width(), rectF2.height() / rectF.height());
            notifySelectionChanged();
        }
    }

    public void startNewDefaultForMask(RectF rectF) {
        if (rectF != null) {
            customBezier styleForMask = startEmpty().setStyleForMask();
            float f = this.defaultOffset;
            int i = this.maskOffsetCounter;
            this.maskOffsetCounter = i + 1;
            styleForMask.doDefaultPresetMask(rectF, f * ((float) i));
            notifySelectionChanged();
        }
    }

    /* access modifiers changed from: package-private */
    public ArrayList<Path> getAllPaths() {
        ArrayList<Path> arrayList = new ArrayList<>(this.customBeziers.size());
        Iterator<customBezier> it = this.customBeziers.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().getPath());
        }
        return arrayList;
    }

    private void notifyMaskedObject() {
        ShapeComponent shapeComponent = this.shapeReference;
        if (shapeComponent != null) {
            shapeComponent.setBezierMaskPath(getAllPaths());
        }
        TextComponent textComponent = this.textReference;
        if (textComponent != null) {
            textComponent.setBezierMaskPath(getAllPaths());
        }
        this.needNotifyMaskedObject = false;
    }

    public void pathChanged(customBezier custombezier) {
        invalidate();
        if (this.isMotionMove) {
            this.needNotifyMaskedObject = true;
        } else {
            notifyMaskedObject();
        }
    }

    public void notifySelectionChanged() {
        customBezier selectedBezier = getSelectedBezier();
        OnBezierPanelAction onBezierPanelAction = this.listener;
        if (!(onBezierPanelAction == null || selectedBezier == null)) {
            onBezierPanelAction.selectionChanged(this.customBeziers.indexOf(selectedBezier));
        }
        invalidate();
    }

    public void addNew() {
        ShapeComponent shapeComponent;
        if (!this.maskMode || ((shapeComponent = this.shapeReference) == null && this.textReference == null)) {
            startNewDefault(false);
        } else {
            startNewDefaultForMask(shapeComponent != null ? shapeComponent.getBoundsRect() : this.textReference.getBoundsRect());
        }
    }

    public void copySelected() {
        customBezier selectedBezier = getSelectedBezier();
        if (selectedBezier != null) {
            customBezier copy = selectedBezier.copy(this, this.defaultOffset * 2.0f);
            getSelectedBezier().selected = null;
            copy.selectMe();
            this.customBeziers.add(copy);
            copy.updatePath();
            notifySelectionChanged();
        }
    }

    public void selectPrevBezier() {
        for (int size = this.customBeziers.size() - 1; size > 0; size--) {
            if (this.customBeziers.get(size).selected != null) {
                this.customBeziers.get(size).selected = null;
                this.customBeziers.get(size - 1).selectMe();
                notifySelectionChanged();
                return;
            }
        }
    }

    public void selectNextBezier() {
        for (int i = 0; i < this.customBeziers.size() - 1; i++) {
            if (this.customBeziers.get(i).selected != null) {
                this.customBeziers.get(i).selected = null;
                this.customBeziers.get(i + 1).selectMe();
                notifySelectionChanged();
                return;
            }
        }
    }

    public void removeSelectedBezier() {
        int indexOf;
        if (this.customBeziers.size() >= 2 && (indexOf = this.customBeziers.indexOf(getSelectedBezier())) != -1) {
            int i = indexOf - 1;
            if (i < 0) {
                i = Math.min(this.customBeziers.size() - 1, indexOf + 1);
            }
            this.customBeziers.get(i).selectMe();
            this.customBeziers.remove(indexOf);
            notifySelectionChanged();
            notifyMaskedObject();
        }
    }

    public void setCurrMode(BezierMode bezierMode) {
        this.currMode = bezierMode;
        reportActionability();
        invalidate();
    }

    public void removeSelectedPoint() {
        removeSelected();
        reportActionability();
    }

    public void divideNext() {
        getSelectedBezierAndDo(new SelectedBezierAction() {
            public void doOnBezier(customBezier custombezier) {
                custombezier.addPointAfterSelected();
            }
        });
    }

    /* access modifiers changed from: package-private */
    public void reportActionability() {
        customBezier selectedBezier = getSelectedBezier();
        OnBezierPanelAction onBezierPanelAction = this.listener;
        if (onBezierPanelAction != null && selectedBezier != null) {
            int count = selectedBezier.getCount();
            boolean z = true;
            boolean z2 = selectedBezier.selected == selectedBezier.actions.tail;
            boolean z3 = selectedBezier.closedContour;
            if (this.currMode != BezierMode.moveB) {
                z = false;
            }
            onBezierPanelAction.pathChanged(count, z2, z3, z);
        }
    }

    public void closeSelected() {
        getSelectedBezierAndDo(new SelectedBezierAction() {
            public void doOnBezier(customBezier custombezier) {
                custombezier.close(true);
            }
        });
        reportActionability();
        notifySelectionChanged();
    }

    public void openSelected() {
        getSelectedBezierAndDo(new SelectedBezierAction() {
            public void doOnBezier(customBezier custombezier) {
                custombezier.close(false);
            }
        });
        reportActionability();
        notifySelectionChanged();
    }

    public void setFillOpacity(final int i) {
        getSelectedBezierAndDo(new SelectedBezierAction() {
            public void doOnBezier(customBezier custombezier) {
                custombezier.fillAlpha = i;
                BezierPanel.this.invalidate();
            }
        });
    }

    public void setFill(final int i, final int i2, final GradientMaker.GradientFill gradientFill) {
        getSelectedBezierAndDo(new SelectedBezierAction() {
            public void doOnBezier(customBezier custombezier) {
                if (i == unifiedColor_selector.TYPE_COLOR) {
                    custombezier.fillAlpha = Color.alpha(i2);
                } else {
                    custombezier.fillAlpha = 255;
                }
                custombezier.getFillOptions().setFill_color(i2);
                custombezier.getFillOptions().setFill_gradient(gradientFill);
                custombezier.getFillOptions().setFill_type(i);
                BezierPanel.this.invalidate();
            }
        });
    }

    public void setStrokeWidth(final int i) {
        getSelectedBezierAndDo(new SelectedBezierAction() {
            public void doOnBezier(customBezier custombezier) {
                custombezier.getFillOptions().setStroke_width(i);
                custombezier.updatedGeometry = true;
                BezierPanel.this.invalidate();
            }
        });
    }

    public void setStrokeOpacity(final int i) {
        getSelectedBezierAndDo(new SelectedBezierAction() {
            public void doOnBezier(customBezier custombezier) {
                custombezier.strokeAlpha = i;
                BezierPanel.this.invalidate();
            }
        });
    }

    public void setStroke(final int i, final int i2, final GradientMaker.GradientFill gradientFill) {
        getSelectedBezierAndDo(new SelectedBezierAction() {
            public void doOnBezier(customBezier custombezier) {
                if (i == unifiedColor_selector.TYPE_COLOR) {
                    custombezier.strokeAlpha = Color.alpha(i2);
                } else {
                    custombezier.strokeAlpha = 255;
                }
                custombezier.getFillOptions().setStroke_color(i2);
                custombezier.getFillOptions().setStroke_gradient(gradientFill);
                custombezier.getFillOptions().setStroke_type(i);
                BezierPanel.this.invalidate();
            }
        });
    }

    public void setStrokeCap(final Paint.Cap cap) {
        getSelectedBezierAndDo(new SelectedBezierAction() {
            public void doOnBezier(customBezier custombezier) {
                custombezier.getFillOptions().setStroke_cap(cap);
                BezierPanel.this.invalidate();
            }
        });
    }

    public void scaleBezier(final int i) {
        getSelectedBezierAndDo(new SelectedBezierAction() {
            public void doOnBezier(customBezier custombezier) {
                custombezier.scale(i);
            }
        });
    }

    public void rotateBezier(final int i) {
        getSelectedBezierAndDo(new SelectedBezierAction() {
            public void doOnBezier(customBezier custombezier) {
                custombezier.rotate(i);
            }
        });
    }

    public void commitTransform(boolean z) {
        Iterator<customBezier> it = this.customBeziers.iterator();
        while (it.hasNext()) {
            it.next().commitTransforms(z);
        }
    }
}
