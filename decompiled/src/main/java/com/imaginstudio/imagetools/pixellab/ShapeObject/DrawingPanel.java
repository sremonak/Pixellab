package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.content.Context;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.DashPathEffect;
import android.graphics.MaskFilter;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PathEffect;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.view.MotionEvent;
import android.view.View;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import java.util.Iterator;
import java.util.LinkedList;

public class DrawingPanel extends View implements View.OnTouchListener {
    private static final float DEFAULT_TOUCH_TOLERANCE = commonFuncs.dpToPx(3);
    private static final float MAXP = 0.75f;
    private static final float MINP = 0.25f;
    private static final String TAG = "DrawView";
    private static final float maxTolerance = commonFuncs.dpToPx(12);
    private static final float minTolerance = 0.1f;
    private float TOUCH_TOLERANCE = DEFAULT_TOUCH_TOLERANCE;
    private int currBlur;
    private int currColor;
    private boolean currDashed;
    private boolean currFill;
    private boolean currNeon;
    private PenType currPenType = PenType.default_pen;
    private int currStrokeWidth;
    float currX;
    float currY;
    private LinkedList<drawing> drawings = new LinkedList<>();
    boolean isDrawing = false;
    private Paint mPaint;
    private float mX;
    private float mY;
    Paint pntEraser;
    Paint pntEraserBorder;

    public enum PenType {
        default_pen,
        eraser
    }

    public DrawingPanel(Context context, int i, int i2) {
        super(context);
        setLayerType(1, (Paint) null);
        setFocusable(true);
        setFocusableInTouchMode(true);
        this.currColor = i;
        this.currStrokeWidth = i2;
        setOnTouchListener(this);
        Paint paint = new Paint();
        this.mPaint = paint;
        paint.setAntiAlias(true);
        this.mPaint.setDither(true);
        this.mPaint.setColor(i);
        this.mPaint.setStrokeJoin(Paint.Join.ROUND);
        this.mPaint.setStrokeCap(Paint.Cap.ROUND);
        this.mPaint.setStrokeWidth((float) i2);
        Paint paint2 = new Paint(1);
        this.pntEraser = paint2;
        paint2.setColor(Color.argb(180, 255, 255, 255));
        Paint paint3 = new Paint(1);
        this.pntEraserBorder = paint3;
        paint3.setColor(Color.argb(64, 0, 0, 0));
        this.pntEraserBorder.setStyle(Paint.Style.STROKE);
    }

    public boolean drawingsEmpty() {
        return this.drawings.isEmpty();
    }

    public boolean isDrawing() {
        return !drawingsEmpty() && getVisibility() == 0;
    }

    public void clearMe() {
        if (!this.drawings.isEmpty()) {
            this.drawings.clear();
            invalidate();
        }
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        Iterator it = this.drawings.iterator();
        while (it.hasNext()) {
            drawing drawing2 = (drawing) it.next();
            this.mPaint.setXfermode(drawing2.type == PenType.eraser ? new PorterDuffXfermode(PorterDuff.Mode.CLEAR) : null);
            this.mPaint.setStyle(Paint.Style.STROKE);
            if (drawing2.isFill() && !drawing2.stillDrawing) {
                this.mPaint.setStyle(Paint.Style.FILL);
            }
            if (drawing2.isDashed()) {
                this.mPaint.setPathEffect(new DashPathEffect(new float[]{(float) (drawing2.getStrokeWidth() + 10), (float) (drawing2.getStrokeWidth() + 20)}, 0.0f));
            }
            this.mPaint.setStrokeWidth(!drawing2.isFill() ? (float) drawing2.getStrokeWidth() : 4.0f);
            this.mPaint.setColor(drawing2.getColor());
            if (drawing2.isNeon()) {
                this.mPaint.setMaskFilter(new BlurMaskFilter(11.0f, BlurMaskFilter.Blur.NORMAL));
                canvas.drawPath(drawing2.getPath(), this.mPaint);
            }
            this.mPaint.setMaskFilter(drawing2.getBlur() != 0 ? new BlurMaskFilter((float) drawing2.getBlur(), BlurMaskFilter.Blur.NORMAL) : null);
            canvas.drawPath(drawing2.getPath(), this.mPaint);
            this.mPaint.setMaskFilter((MaskFilter) null);
            this.mPaint.setPathEffect((PathEffect) null);
        }
        if (this.isDrawing && this.currPenType == PenType.eraser) {
            canvas.drawCircle(this.currX, this.currY, ((float) this.currStrokeWidth) * 0.5f, this.pntEraserBorder);
            canvas.drawCircle(this.currX, this.currY, ((float) this.currStrokeWidth) * 0.5f, this.pntEraser);
        }
    }

    public void setSmoothness(int i) {
        this.TOUCH_TOLERANCE = (((maxTolerance - 0.1f) * ((float) i)) / 100.0f) + 0.1f;
    }

    public int getSmoothness() {
        return (int) (((this.TOUCH_TOLERANCE - 0.1f) / (maxTolerance - 0.1f)) * 100.0f);
    }

    private void touch_start(float f, float f2) {
        float f3 = f;
        float f4 = f2;
        this.drawings.add(new drawing(this.currBlur, this.currColor, this.currDashed, this.currFill, this.currNeon, new Path(), this.currStrokeWidth, this.currPenType, f3, f4));
        if (getCurrPath() != null) {
            getCurrPath().reset();
            getCurrPath().moveTo(f3, f4);
            this.mX = f3;
            this.mY = f4;
        }
    }

    public void setCurrPenType(PenType penType) {
        this.currPenType = penType;
    }

    private void touch_move(float f, float f2) {
        if (getCurrPath() != null) {
            float abs = Math.abs(f - this.mX);
            float abs2 = Math.abs(f2 - this.mY);
            float f3 = this.TOUCH_TOLERANCE;
            if (abs >= f3 || abs2 >= f3) {
                Path currPath = getCurrPath();
                float f4 = this.mX;
                float f5 = this.mY;
                currPath.quadTo(f4, f5, (f + f4) / 2.0f, (f2 + f5) / 2.0f);
                this.mX = f;
                this.mY = f2;
            }
        }
    }

    private void touch_up() {
        if (getCurrPath() != null) {
            getCurrPath().lineTo(this.mX, this.mY);
        }
        if (getCurrDrawing() != null) {
            getCurrDrawing().doneDrawing();
        }
    }

    private Path getCurrPath() {
        LinkedList<drawing> linkedList = this.drawings;
        if (linkedList == null || linkedList.isEmpty()) {
            return null;
        }
        LinkedList<drawing> linkedList2 = this.drawings;
        return linkedList2.get(linkedList2.size() - 1).getPath();
    }

    private drawing getCurrDrawing() {
        LinkedList<drawing> linkedList = this.drawings;
        if (linkedList == null || linkedList.isEmpty()) {
            return null;
        }
        LinkedList<drawing> linkedList2 = this.drawings;
        return linkedList2.get(linkedList2.size() - 1);
    }

    public int getCurrStrokeWidth() {
        return this.currStrokeWidth;
    }

    public void setCurrColor(int i) {
        this.currColor = i;
    }

    public void setCurrBlur(int i) {
        this.currBlur = i;
    }

    public void setCurrDashed(boolean z) {
        this.currDashed = z;
    }

    public void setCurrFill(boolean z) {
        this.currFill = z;
    }

    public void setCurrNeon(boolean z) {
        this.currNeon = z;
    }

    public void setCurrStrokeWidth(int i) {
        this.currStrokeWidth = i;
    }

    public void undo() {
        if (!this.drawings.isEmpty()) {
            LinkedList<drawing> linkedList = this.drawings;
            linkedList.remove(linkedList.size() - 1);
        }
        invalidate();
    }

    /* JADX WARNING: Code restructure failed: missing block: B:7:0x001a, code lost:
        if (r6 != 3) goto L_0x0046;
     */
    public boolean onTouch(View view, MotionEvent motionEvent) {
        float x = motionEvent.getX();
        this.currX = x;
        float y = motionEvent.getY();
        this.currY = y;
        int action = motionEvent.getAction();
        if (action != 0) {
            if (action != 1) {
                if (action == 2) {
                    touch_move(MainActivity.helperClass.snapPosX(x, false), MainActivity.helperClass.snapPosY(y, false));
                    invalidate();
                }
            }
            touch_up();
            this.isDrawing = false;
            MainActivity.helperClass.motionActionUp();
            invalidate();
        } else {
            touch_start(x, y);
            this.isDrawing = true;
            invalidate();
        }
        return true;
    }

    public void restoreOptions() {
        this.TOUCH_TOLERANCE = DEFAULT_TOUCH_TOLERANCE;
        this.currPenType = PenType.default_pen;
    }

    class drawing {
        int blur;
        int color;
        boolean dashed;
        boolean fill;
        private float initX = 0.0f;
        private float initY = 0.0f;
        boolean neon;
        Path path;
        public boolean stillDrawing = true;
        int strokeWidth;
        PenType type;

        public drawing(int i, int i2, boolean z, boolean z2, boolean z3, Path path2, int i3, PenType penType, float f, float f2) {
            PenType penType2 = PenType.default_pen;
            this.blur = i;
            this.color = i2;
            this.dashed = z;
            this.fill = z2;
            this.neon = z3;
            this.path = path2;
            this.strokeWidth = i3;
            this.type = penType;
            this.initX = f;
            this.initY = f2;
        }

        public void doneDrawing() {
            this.stillDrawing = false;
        }

        public int getBlur() {
            return this.blur;
        }

        public int getColor() {
            return this.color;
        }

        public boolean isDashed() {
            return this.dashed;
        }

        public boolean isFill() {
            return this.fill;
        }

        public boolean isNeon() {
            return this.neon;
        }

        public Path getPath() {
            return this.path;
        }

        public int getStrokeWidth() {
            return this.strokeWidth;
        }
    }
}
