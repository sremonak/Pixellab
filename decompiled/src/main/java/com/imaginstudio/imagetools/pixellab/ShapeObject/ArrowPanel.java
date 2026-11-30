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
import android.graphics.Shader;
import android.os.Bundle;
import android.view.MotionEvent;
import android.view.View;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.widgets.unifiedColor_selector;
import java.util.ArrayList;
import java.util.Arrays;

public class ArrowPanel extends View {
    public static final int defaultArrowMultiplier = 2;
    public static final int defaultMiddleSize = ((int) commonFuncs.dpToPx(7));
    RectF PathBounds = new RectF();
    float beginArrowMultiplier = 2.0f;
    public boolean changedGeometry;
    PointF dragged = null;
    float dx = 0.0f;
    float dy = 0.0f;
    public ShapeComponent editShapeReference = null;
    PointF end = new PointF();
    ArrowHead endArrowHead = new ArrowHead2();
    float endArrowMultiplier = 2.0f;
    Path endPath = new Path();
    PointF farthest = new PointF(100.0f, 100.0f);
    public int fillAlpha = 100;
    public FillInfo fillOptions;
    float handleRad = commonFuncs.dpToPx(6);
    OnArrowListener listener;
    PointF middle = new PointF();
    Path middlePath = new Path();
    float middleSize = ((float) defaultMiddleSize);
    boolean needUpdateEnd = true;
    boolean needUpdateMiddle = true;
    boolean needUpdateStart = true;
    PointF origin = new PointF();
    Paint pntArrow = new Paint(1);
    Paint pntArrowStroke = new Paint(1);
    Paint pntHandles = new Paint(1);
    Paint pntHandlesStroke = new Paint(1);
    float prevX = 0.0f;
    float prevY = 0.0f;
    boolean renderMode = false;
    PointF start = new PointF();
    ArrowHead startArrowHead = new ArrowHead1();
    Path startPath = new Path();
    public int strokeAlpha = 50;
    Path tmpPath;

    public static class ArrowHead1 extends ArrowHead {
        /* access modifiers changed from: protected */
        public void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
        }

        public final boolean isAdjustableSize() {
            return false;
        }
    }

    public interface OnArrowListener {
        void endChanged(ArrowHead arrowHead);

        void startChanged(ArrowHead arrowHead);
    }

    public void init() {
    }

    public void prepareEdit(ShapeComponent shapeComponent) {
        this.editShapeReference = shapeComponent;
    }

    public ArrowPanel(Context context) {
        super(context);
        setLayerType(1, (Paint) null);
        this.pntHandles.setColor(-1);
        this.pntHandlesStroke.setColor(Color.argb(160, 0, 0, 0));
        this.pntHandlesStroke.setStyle(Paint.Style.FILL_AND_STROKE);
        this.pntHandlesStroke.setStrokeWidth(commonFuncs.dpToPx(2));
        this.pntArrow.setStyle(Paint.Style.FILL);
        this.pntArrowStroke.setStyle(Paint.Style.STROKE);
    }

    /* JADX WARNING: Code restructure failed: missing block: B:4:0x0015, code lost:
        if (r10 != 3) goto L_0x00b7;
     */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        float x = motionEvent.getX();
        float y = motionEvent.getY();
        int actionMasked = motionEvent.getActionMasked();
        if (actionMasked != 0) {
            if (actionMasked != 1) {
                if (actionMasked == 2) {
                    this.dx = x - this.prevX;
                    this.dy = y - this.prevY;
                    this.prevX = x;
                    this.prevY = y;
                    PointF pointF = this.dragged;
                    if (pointF != null) {
                        pointF.set(MainActivity.helperClass.snapPosX(this.dragged.x + this.dx, true), MainActivity.helperClass.snapPosY(this.dragged.y + this.dy, true));
                        if (this.dragged == this.middle) {
                            PointF pointF2 = this.end;
                            pointF2.set(pointF2.x + this.dx, this.end.y + this.dy);
                            PointF pointF3 = this.start;
                            pointF3.set(pointF3.x + this.dx, this.start.y + this.dy);
                        } else {
                            this.middle = commonFuncs.pointAlongSegment(this.start, this.end, 0.5f);
                        }
                        this.needUpdateMiddle = true;
                        this.needUpdateStart = true;
                        this.needUpdateEnd = true;
                        this.changedGeometry = true;
                        invalidate();
                    }
                }
            }
            MainActivity.helperClass.motionActionUp();
            this.dragged = null;
        } else {
            this.prevX = x;
            this.prevY = y;
            this.dx = 0.0f;
            this.dy = 0.0f;
            PointF pointF4 = this.middle;
            this.dragged = commonFuncs.getSelected(x, y, this.handleRad * 4.0f, pointF4, this.start, this.end, pointF4);
        }
        return true;
    }

    /* access modifiers changed from: package-private */
    public void computeBounds() {
        if (!this.needUpdateEnd && !this.needUpdateStart && !this.needUpdateMiddle) {
            if (this.fillOptions.getFill_type() == unifiedColor_selector.TYPE_GRADIENT || this.fillOptions.getStroke_type() == unifiedColor_selector.TYPE_GRADIENT) {
                this.PathBounds.set(0.0f, 0.0f, 0.0f, 0.0f);
                commonFuncs.computePathsBounds(this.PathBounds, this.startPath, this.middlePath, this.endPath);
            }
        }
    }

    private void updatePaint() {
        computeBounds();
        if (this.fillOptions.getFill_type() == unifiedColor_selector.TYPE_GRADIENT) {
            this.pntArrow.setShader(this.fillOptions.getFill_gradient().getShader(this.PathBounds));
        } else {
            this.pntArrow.setShader((Shader) null);
            this.pntArrow.setColor(this.fillOptions.getFill_color());
        }
        this.pntArrow.setAlpha((int) (((double) this.fillAlpha) * 2.55d));
        if (this.fillOptions.getStroke_type() == unifiedColor_selector.TYPE_GRADIENT) {
            this.pntArrowStroke.setShader(this.fillOptions.getStroke_gradient().getShader(this.PathBounds));
        } else {
            this.pntArrowStroke.setShader((Shader) null);
            this.pntArrowStroke.setColor(this.fillOptions.getStroke_color());
        }
        this.pntArrowStroke.setAlpha((int) (((double) this.strokeAlpha) * 2.55d));
        this.pntArrowStroke.setStrokeWidth((float) this.fillOptions.getStroke_width());
    }

    /* access modifiers changed from: package-private */
    public void updatePaths() {
        if (this.needUpdateMiddle) {
            this.middlePath.reset();
            PointF pointAlongSegment = commonFuncs.pointAlongSegment(this.start, this.end, 1.0f, this.middleSize);
            PointF pointAlongSegment2 = commonFuncs.pointAlongSegment(this.end, this.start, 1.0f, this.middleSize);
            PointF rotateAroundDegrees = commonFuncs.rotateAroundDegrees(pointAlongSegment, this.end, 90.0f);
            PointF rotateAroundDegrees2 = commonFuncs.rotateAroundDegrees(pointAlongSegment, this.end, -90.0f);
            PointF rotateAroundDegrees3 = commonFuncs.rotateAroundDegrees(pointAlongSegment2, this.start, 90.0f);
            PointF rotateAroundDegrees4 = commonFuncs.rotateAroundDegrees(pointAlongSegment2, this.start, -90.0f);
            commonFuncs.translatePointAlongVector(rotateAroundDegrees, this.start, this.end, 1.0f);
            commonFuncs.translatePointAlongVector(rotateAroundDegrees2, this.start, this.end, 1.0f);
            commonFuncs.translatePointAlongVector(rotateAroundDegrees3, this.end, this.start, 1.0f);
            commonFuncs.translatePointAlongVector(rotateAroundDegrees4, this.end, this.start, 1.0f);
            this.middlePath.moveTo(rotateAroundDegrees.x, rotateAroundDegrees.y);
            this.middlePath.lineTo(rotateAroundDegrees2.x, rotateAroundDegrees2.y);
            this.middlePath.lineTo(rotateAroundDegrees3.x, rotateAroundDegrees3.y);
            this.middlePath.lineTo(rotateAroundDegrees4.x, rotateAroundDegrees4.y);
            this.middlePath.close();
        }
        if (this.needUpdateEnd) {
            ArrowHead arrowHead = this.endArrowHead;
            Path path = this.endPath;
            PointF pointF = this.end;
            arrowHead.getPath(path, pointF, commonFuncs.pointAlongSegment(this.start, pointF, 1.0f, arrowHead.isAdjustableSize() ? this.endArrowMultiplier * this.middleSize : this.middleSize));
        }
        if (this.needUpdateStart) {
            ArrowHead arrowHead2 = this.startArrowHead;
            Path path2 = this.startPath;
            PointF pointF2 = this.start;
            arrowHead2.getPath(path2, pointF2, commonFuncs.pointAlongSegment(this.end, pointF2, 1.0f, arrowHead2.isAdjustableSize() ? this.beginArrowMultiplier * this.middleSize : this.middleSize));
        }
        this.needUpdateMiddle = false;
        this.needUpdateEnd = false;
        this.needUpdateStart = false;
    }

    public void setArrowSize(int i) {
        this.middleSize = (float) i;
        this.needUpdateMiddle = true;
        this.needUpdateEnd = true;
        this.needUpdateStart = true;
        invalidate();
    }

    public void setBeginArrowMultiplier(float f) {
        this.beginArrowMultiplier = f;
        this.needUpdateStart = true;
        invalidate();
    }

    public void setEndArrowMultiplier(float f) {
        this.endArrowMultiplier = f;
        this.needUpdateEnd = true;
        invalidate();
    }

    public void setStartArrowHead(ArrowHead arrowHead) {
        OnArrowListener onArrowListener = this.listener;
        if (onArrowListener != null) {
            onArrowListener.startChanged(arrowHead);
        }
        this.startArrowHead = arrowHead;
        this.needUpdateStart = true;
        invalidate();
    }

    public void setEndArrowHead(ArrowHead arrowHead) {
        OnArrowListener onArrowListener = this.listener;
        if (onArrowListener != null) {
            onArrowListener.endChanged(arrowHead);
        }
        this.endArrowHead = arrowHead;
        this.needUpdateEnd = true;
        invalidate();
    }

    private void drawPaths(Canvas canvas, Paint paint) {
        canvas.drawPath(this.startPath, paint);
        canvas.drawPath(this.middlePath, paint);
        canvas.drawPath(this.endPath, paint);
    }

    public Path constructFinalPath() {
        Path path = new Path();
        this.tmpPath = path;
        path.setFillType(Path.FillType.WINDING);
        this.tmpPath.addPath(this.startPath);
        this.tmpPath.addPath(this.middlePath);
        this.tmpPath.addPath(this.endPath);
        return this.tmpPath;
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        updatePaths();
        updatePaint();
        if (this.fillOptions.getStroke_width() > 0) {
            drawPaths(canvas, this.pntArrowStroke);
        }
        drawPaths(canvas, this.pntArrow);
        if (!this.renderMode) {
            drawHandles(canvas, this.pntHandlesStroke);
            drawHandles(canvas, this.pntHandles);
        }
    }

    public void drawHandles(Canvas canvas, Paint paint) {
        canvas.drawCircle(this.start.x, this.start.y, this.handleRad, paint);
        canvas.drawCircle(this.end.x, this.end.y, this.handleRad, paint);
    }

    public void clearMe() {
        ShapeComponent shapeComponent = this.editShapeReference;
        if (shapeComponent != null) {
            shapeComponent.unhideTemp();
        }
        this.editShapeReference = null;
        this.listener = null;
    }

    private void initDefaultStyle() {
        this.middleSize = (float) defaultMiddleSize;
        this.beginArrowMultiplier = 2.0f;
        this.endArrowMultiplier = 2.0f;
        this.endArrowHead = new ArrowHead2();
        this.startArrowHead = new ArrowHead1();
        this.fillOptions = new FillInfo(unifiedColor_selector.TYPE_COLOR, -1, new GradientMaker.GradientFill(), unifiedColor_selector.TYPE_COLOR, Color.parseColor("#212121"), new GradientMaker.GradientFill(), commonFuncs.dpToPxInt(3), Paint.Cap.ROUND);
        post(new Runnable() {
            public void run() {
                ArrowPanel.this.farthest.set((float) ArrowPanel.this.getWidth(), (float) ArrowPanel.this.getHeight());
                ArrowPanel.this.start.set(commonFuncs.pointAlongSegment(ArrowPanel.this.farthest, ArrowPanel.this.origin, 0.4f));
                ArrowPanel.this.middle.set(commonFuncs.pointAlongSegment(ArrowPanel.this.farthest, ArrowPanel.this.origin, 0.5f));
                ArrowPanel.this.end.set(commonFuncs.pointAlongSegment(ArrowPanel.this.farthest, ArrowPanel.this.origin, 0.6f));
                ArrowPanel.this.needUpdateMiddle = true;
                ArrowPanel.this.needUpdateStart = true;
                ArrowPanel.this.needUpdateEnd = true;
                ArrowPanel.this.invalidate();
                ArrowPanel.this.setVisibility(0);
            }
        });
    }

    public void initiate(OnArrowListener onArrowListener) {
        setVisibility(4);
        ShapeComponent shapeComponent = this.editShapeReference;
        if (shapeComponent == null || shapeComponent.arrowDataBundle == null) {
            initDefaultStyle();
        } else {
            fromBundle(this.editShapeReference.arrowDataBundle);
        }
        this.listener = onArrowListener;
        if (onArrowListener != null) {
            onArrowListener.startChanged(this.startArrowHead);
        }
        if (onArrowListener != null) {
            onArrowListener.endChanged(this.endArrowHead);
        }
        this.changedGeometry = false;
    }

    public Bitmap getBitmapFromBezierPanel(int i) throws Exception {
        Rect rect = new Rect(0, 0, getWidth(), getHeight());
        Bitmap createBitmap = Bitmap.createBitmap(rect.width() * i, rect.height() * i, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        float f = (float) i;
        canvas.scale(f, f);
        canvas.translate((float) (rect.left * -1), (float) (rect.top * -1));
        this.renderMode = true;
        draw(canvas);
        this.renderMode = false;
        return createBitmap;
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.needUpdateMiddle = true;
        this.needUpdateStart = true;
        this.needUpdateEnd = true;
    }

    public void setFillOpacity(int i) {
        this.fillAlpha = i;
        invalidate();
    }

    public void setFill(int i, int i2, GradientMaker.GradientFill gradientFill) {
        if (i == unifiedColor_selector.TYPE_COLOR) {
            this.fillAlpha = (int) (((float) Color.alpha(i2)) * 0.39215687f);
        } else {
            this.fillAlpha = 100;
        }
        this.fillOptions.setFill_color(i2);
        this.fillOptions.setFill_gradient(gradientFill);
        this.fillOptions.setFill_type(i);
        invalidate();
    }

    public void setStrokeWidth(int i) {
        this.fillOptions.setStroke_width(i);
        invalidate();
    }

    public void setStrokeOpacity(int i) {
        this.strokeAlpha = i;
        invalidate();
    }

    public void setStroke(int i, int i2, GradientMaker.GradientFill gradientFill) {
        if (i == unifiedColor_selector.TYPE_COLOR) {
            this.strokeAlpha = (int) (((float) Color.alpha(i2)) * 0.39215687f);
        } else {
            this.strokeAlpha = 100;
        }
        this.fillOptions.setStroke_color(i2);
        this.fillOptions.setStroke_gradient(gradientFill);
        this.fillOptions.setStroke_type(i);
        invalidate();
    }

    public Bundle toBundle() {
        Bundle bundle = new Bundle();
        int containerWidth = MainActivity.helperClass.getContainerWidth();
        int containerHeight = MainActivity.helperClass.getContainerHeight();
        bundle.putBundle(appStateConstants.SHAPE_ARROW_STYLE, this.fillOptions.toBundle());
        bundle.putStringArrayList(appStateConstants.SHAPE_ARROW_POSITIONS, getPositions(containerWidth, containerHeight));
        bundle.putInt(appStateConstants.SHAPE_ARROW_END_MUL, (int) (this.endArrowMultiplier * 100.0f));
        bundle.putInt(appStateConstants.SHAPE_ARROW_START_MUL, (int) (this.beginArrowMultiplier * 100.0f));
        bundle.putString(appStateConstants.SHAPE_ARROW_SIZE, String.valueOf(this.middleSize / ((float) containerWidth)));
        bundle.putInt(appStateConstants.SHAPE_ARROW_END_HEAD, getIdFromArrowHead(this.endArrowHead));
        bundle.putInt(appStateConstants.SHAPE_ARROW_START_HEAD, getIdFromArrowHead(this.startArrowHead));
        bundle.putInt(appStateConstants.SHAPE_ARROW_STROKE_ALPHA, this.strokeAlpha);
        bundle.putInt(appStateConstants.SHAPE_ARROW_ALPHA, this.fillAlpha);
        return bundle;
    }

    public void fromBundle(Bundle bundle) {
        final int containerWidth = MainActivity.helperClass.getContainerWidth();
        final int containerHeight = MainActivity.helperClass.getContainerHeight();
        this.endArrowMultiplier = ((float) bundle.getInt(appStateConstants.SHAPE_ARROW_END_MUL, 200)) / 100.0f;
        this.beginArrowMultiplier = ((float) bundle.getInt(appStateConstants.SHAPE_ARROW_START_MUL, 200)) / 100.0f;
        this.middleSize = Float.parseFloat(bundle.getString(appStateConstants.SHAPE_ARROW_SIZE)) * ((float) containerWidth);
        this.endArrowHead = getArrowHeadById(bundle.getInt(appStateConstants.SHAPE_ARROW_END_HEAD, 0));
        this.startArrowHead = getArrowHeadById(bundle.getInt(appStateConstants.SHAPE_ARROW_START_HEAD, 0));
        this.fillOptions.fromBundle(bundle.getBundle(appStateConstants.SHAPE_ARROW_STYLE));
        this.strokeAlpha = bundle.getInt(appStateConstants.SHAPE_ARROW_STROKE_ALPHA, 100);
        this.fillAlpha = bundle.getInt(appStateConstants.SHAPE_ARROW_ALPHA, 255);
        final ArrayList<String> stringArrayList = bundle.getStringArrayList(appStateConstants.SHAPE_ARROW_POSITIONS);
        post(new Runnable() {
            public void run() {
                ArrowPanel.this.updatePositions(containerWidth, containerHeight, stringArrayList);
                ArrowPanel.this.needUpdateMiddle = true;
                ArrowPanel.this.needUpdateStart = true;
                ArrowPanel.this.needUpdateEnd = true;
                ArrowPanel.this.invalidate();
                ArrowPanel.this.setVisibility(0);
            }
        });
    }

    private ArrayList<String> getPositions(int i, int i2) {
        float f = (float) i;
        float f2 = (float) i2;
        return new ArrayList<>(Arrays.asList(new String[]{String.valueOf(this.start.x / f), String.valueOf(this.start.y / f2), String.valueOf(this.end.x / f), String.valueOf(this.end.y / f2)}));
    }

    /* access modifiers changed from: private */
    public void updatePositions(int i, int i2, ArrayList<String> arrayList) {
        if (arrayList != null && arrayList.size() == 4) {
            try {
                float f = (float) i;
                float f2 = (float) i2;
                this.start.set(Float.parseFloat(arrayList.get(0)) * f, Float.parseFloat(arrayList.get(1)) * f2);
                this.end.set(Float.parseFloat(arrayList.get(2)) * f, Float.parseFloat(arrayList.get(3)) * f2);
            } catch (Exception unused) {
            }
        }
    }

    public static abstract class ArrowHead {
        static Class[] subclasses = {ArrowHead1.class, ArrowHead2.class, ArrowHead3.class, ArrowHead4.class, ArrowHead5.class, ArrowHead6.class, ArrowHead7.class};

        /* access modifiers changed from: protected */
        public abstract void doShapeSpecific(Path path, PointF pointF, PointF pointF2);

        public boolean isAdjustableSize() {
            return true;
        }

        public void getPath(Path path, PointF pointF, PointF pointF2) {
            path.reset();
            if (pointF.x != pointF2.x || pointF.y != pointF2.y) {
                doShapeSpecific(path, pointF, pointF2);
            }
        }

        public void draw(Canvas canvas, Paint paint, PointF pointF, float f) {
            RectF rectF = new RectF(0.0f, 0.0f, 0.3f * f, 0.7f * f);
            rectF.offset(pointF.x - rectF.centerX(), (pointF.y + (0.2f * f)) - rectF.centerY());
            canvas.drawRect(rectF, paint);
            Path path = new Path();
            getPath(path, pointF, new PointF(pointF.x, pointF.y - ((isAdjustableSize() ? 0.4f : 0.15f) * f)));
            path.offset(0.0f, f * -0.1f);
            canvas.drawPath(path, paint);
        }
    }

    private ArrowHead getArrowHeadById(int i) {
        try {
            return (ArrowHead) ArrowHead.subclasses[i].newInstance();
        } catch (Exception unused) {
            return new ArrowHead1();
        }
    }

    private int getIdFromArrowHead(ArrowHead arrowHead) {
        if (arrowHead != null) {
            for (int i = 0; i < ArrowHead.subclasses.length; i++) {
                if (arrowHead.getClass().equals(ArrowHead.subclasses[i])) {
                    return i;
                }
            }
        }
        return 0;
    }

    public static ArrowHead[] getArrowInstances() {
        int length = ArrowHead.subclasses.length;
        ArrowHead[] arrowHeadArr = new ArrowHead[length];
        for (int i = 0; i < length; i++) {
            try {
                arrowHeadArr[i] = (ArrowHead) ArrowHead.subclasses[i].newInstance();
            } catch (Exception unused) {
                arrowHeadArr[i] = new ArrowHead1();
            }
        }
        return arrowHeadArr;
    }

    public static class ArrowHead2 extends ArrowHead {
        /* access modifiers changed from: protected */
        public void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
            PointF rotateAroundDegrees = commonFuncs.rotateAroundDegrees(pointF2, pointF, 90.0f);
            PointF rotateAroundDegrees2 = commonFuncs.rotateAroundDegrees(pointF2, pointF, -90.0f);
            path.moveTo(rotateAroundDegrees.x, rotateAroundDegrees.y);
            path.lineTo(pointF2.x, pointF2.y);
            path.lineTo(rotateAroundDegrees2.x, rotateAroundDegrees2.y);
            path.close();
        }
    }

    public static class ArrowHead3 extends ArrowHead {
        /* access modifiers changed from: protected */
        public void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
            path.addCircle(pointF.x, pointF.y, commonFuncs.dist(pointF, pointF2), Path.Direction.CCW);
        }
    }

    public static class ArrowHead4 extends ArrowHead {
        /* access modifiers changed from: protected */
        public void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
            PointF rotateAroundDegrees = commonFuncs.rotateAroundDegrees(pointF2, pointF, 45.0f);
            PointF rotateAroundDegrees2 = commonFuncs.rotateAroundDegrees(rotateAroundDegrees, pointF, 90.0f);
            PointF rotateAroundDegrees3 = commonFuncs.rotateAroundDegrees(rotateAroundDegrees2, pointF, 90.0f);
            PointF rotateAroundDegrees4 = commonFuncs.rotateAroundDegrees(rotateAroundDegrees3, pointF, 90.0f);
            path.moveTo(rotateAroundDegrees.x, rotateAroundDegrees.y);
            path.lineTo(rotateAroundDegrees2.x, rotateAroundDegrees2.y);
            path.lineTo(rotateAroundDegrees3.x, rotateAroundDegrees3.y);
            path.lineTo(rotateAroundDegrees4.x, rotateAroundDegrees4.y);
            path.close();
        }
    }

    public static class ArrowHead5 extends ArrowHead {
        /* access modifiers changed from: protected */
        public void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
            PointF pointF3 = new PointF(pointF2.x, pointF2.y);
            PointF rotateAroundDegrees = commonFuncs.rotateAroundDegrees(pointF3, pointF, 90.0f);
            PointF rotateAroundDegrees2 = commonFuncs.rotateAroundDegrees(rotateAroundDegrees, pointF, 90.0f);
            PointF rotateAroundDegrees3 = commonFuncs.rotateAroundDegrees(rotateAroundDegrees2, pointF, 90.0f);
            path.moveTo(pointF3.x, pointF3.y);
            path.lineTo(rotateAroundDegrees.x, rotateAroundDegrees.y);
            path.lineTo(rotateAroundDegrees2.x, rotateAroundDegrees2.y);
            path.lineTo(rotateAroundDegrees3.x, rotateAroundDegrees3.y);
            path.close();
        }
    }

    public static class ArrowHead6 extends ArrowHead {
        /* access modifiers changed from: protected */
        public void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
            PointF pointAlongSegment = commonFuncs.pointAlongSegment(pointF, pointF2, -1.0f);
            PointF pointAlongSegment2 = commonFuncs.pointAlongSegment(pointF, pointAlongSegment, 1.8f);
            PointF pointAlongSegment3 = commonFuncs.pointAlongSegment(pointF, pointAlongSegment, 2.2f);
            PointF pointF3 = new PointF(pointAlongSegment2.x, pointAlongSegment2.y);
            PointF pointF4 = new PointF(pointAlongSegment3.x, pointAlongSegment3.y);
            PointF rotateAroundDegrees = commonFuncs.rotateAroundDegrees(pointAlongSegment2, pointAlongSegment, 90.0f);
            PointF rotateAroundDegrees2 = commonFuncs.rotateAroundDegrees(pointAlongSegment3, pointAlongSegment, 90.0f);
            PointF rotateAroundDegrees3 = commonFuncs.rotateAroundDegrees(pointF3, pointAlongSegment, -90.0f);
            PointF rotateAroundDegrees4 = commonFuncs.rotateAroundDegrees(pointF4, pointAlongSegment, -90.0f);
            path.moveTo(pointF2.x, pointF2.y);
            path.lineTo(rotateAroundDegrees2.x, rotateAroundDegrees2.y);
            path.lineTo(rotateAroundDegrees.x, rotateAroundDegrees.y);
            path.lineTo(pointF.x, pointF.y);
            path.lineTo(rotateAroundDegrees3.x, rotateAroundDegrees3.y);
            path.lineTo(rotateAroundDegrees4.x, rotateAroundDegrees4.y);
            path.close();
        }
    }

    public static class ArrowHead7 extends ArrowHead {
        public final boolean isAdjustableSize() {
            return false;
        }

        /* access modifiers changed from: protected */
        public void doShapeSpecific(Path path, PointF pointF, PointF pointF2) {
            float dist = commonFuncs.dist(pointF, pointF2);
            PointF rotateAroundDegrees = commonFuncs.rotateAroundDegrees(pointF2, pointF, 90.0f);
            PointF pointF3 = new PointF(rotateAroundDegrees.x, rotateAroundDegrees.y);
            float f = dist * 2.0f;
            commonFuncs.translatePointAlongVector(pointF3, pointF, pointF2, f);
            PointF rotateAroundDegrees2 = commonFuncs.rotateAroundDegrees(pointF2, pointF, -90.0f);
            PointF pointF4 = new PointF(rotateAroundDegrees2.x, rotateAroundDegrees2.y);
            commonFuncs.translatePointAlongVector(pointF4, pointF, pointF2, f);
            path.moveTo(rotateAroundDegrees.x, rotateAroundDegrees.y);
            path.lineTo(pointF3.x, pointF3.y);
            path.lineTo(pointF2.x, pointF2.y);
            path.lineTo(pointF4.x, pointF4.y);
            path.lineTo(rotateAroundDegrees2.x, rotateAroundDegrees2.y);
        }
    }
}
