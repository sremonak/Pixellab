package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.DashPathEffect;
import android.graphics.Paint;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.view.MotionEvent;
import android.view.View;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ShapeObject.BmpPathMasks;
import com.imaginstudio.imagetools.pixellab.ShapeObject.CustomPath;
import com.imaginstudio.imagetools.pixellab.ShapeObject.EraserMask;
import com.imaginstudio.imagetools.pixellab.commonFuncs;

public class ImageEraseView extends View {
    public static final float defaultStrokeWidth = commonFuncs.dpToPx(7);
    private float TOUCH_TOLERANCE = 1.0f;
    BitmapShader backgroundCheckersShader;
    Rect bounds;
    EraserMode currEraserMode;
    CustomPath currSelectionPath;
    RectF currSelectionRect;
    SelectionShape currSelectionShape;
    int currStrokeBlur;
    float currStrokeWidth;
    TouchMode currTouchMode;
    float dX;
    float dY;
    boolean draggingSecondaryHandle;
    private final boolean enableStripes = false;
    boolean firstQuadTo;
    int gridSize;
    int handlesDrag;
    Bitmap image;
    RectF imgArea;
    PointF lastSelectionPoint;
    OnMaskChange listener;
    private float mX = -10000.0f;
    private float mY = -10000.0f;
    public BmpPathMasks masks;
    boolean needUpdateArea = false;
    float oldX;
    float oldY;
    Paint pntBackgroundCheckers;
    Paint pntBlack;
    Paint pntEraserInd;
    Paint pntGrid;
    Paint pntImg;
    Paint pntMask;
    Paint pntSelection;
    Paint pntSelection2;
    Paint pntSelection3;
    Paint pntSelectionHandle;
    Paint pntSelectionHandleInv;
    OnNeedUpdatePreview previewListener;
    Paint secondaryHandlePaint;
    private final float secondaryHandleRad = commonFuncs.dpToPx(10);
    float selectionHandleRad = (commonFuncs.dpToPx(3) * 2.0f);
    float selectionHandleRad2 = (commonFuncs.dpToPx(5) * 2.0f);
    public float sizeUnder;
    PointF touchCenterDist;

    enum EraserMode {
        erase,
        select
    }

    public interface OnMaskChange {
        void freeSelCountChanged(int i);

        void imgAreaUpdated(Rect rect);

        void masksCountChanged(int i);

        void selTypeChanged(SelectionShape selectionShape);
    }

    public interface OnNeedUpdatePreview {
        void disable();

        void update(Bitmap bitmap, RectF rectF, PointF pointF, float f, float f2);
    }

    enum SelectionShape {
        free,
        square,
        circle
    }

    enum TouchMode {
        drag,
        none
    }

    public void setSizeUnder(int i) {
        this.sizeUnder = commonFuncs.dpToPx(i);
        invalidate();
    }

    public void setPreviewListener(OnNeedUpdatePreview onNeedUpdatePreview) {
        this.previewListener = onNeedUpdatePreview;
    }

    public void setMasks(BmpPathMasks bmpPathMasks) {
        if (bmpPathMasks == null) {
            bmpPathMasks = this.masks;
        }
        this.masks = bmpPathMasks;
        invalidate();
    }

    public void setMode(EraserMode eraserMode) {
        if (eraserMode != this.currEraserMode) {
            this.currSelectionShape = SelectionShape.free;
            this.currSelectionPath.reset();
            this.currEraserMode = eraserMode;
            invalidate();
        }
    }

    public float getCurrentEraserRadius() {
        return this.currStrokeWidth;
    }

    public void setCurrentEraserRadius(int i) {
        this.currStrokeWidth = (float) i;
        invalidate();
    }

    public void setCurrStrokeBlur(int i) {
        this.currStrokeBlur = i;
    }

    public void setSelectionType(SelectionShape selectionShape) {
        OnMaskChange onMaskChange = this.listener;
        if (onMaskChange != null) {
            onMaskChange.selTypeChanged(selectionShape);
        }
        if (this.currSelectionShape != selectionShape) {
            this.currSelectionShape = selectionShape;
            if (selectionShape == SelectionShape.square || this.currSelectionShape == SelectionShape.circle) {
                float min = Math.min(this.imgArea.width(), this.imgArea.height()) * 0.85f;
                RectF rectF = new RectF(0.0f, 0.0f, min, min);
                this.currSelectionRect = rectF;
                rectF.offset(this.imgArea.centerX() - this.currSelectionRect.centerX(), this.imgArea.centerY() - this.currSelectionRect.centerY());
            }
            this.currSelectionPath.reset();
            updateSelectionPathFromRect();
            invalidate();
        }
    }

    private void updateSelectionPathFromRect() {
        if (this.currSelectionShape == SelectionShape.circle) {
            this.currSelectionPath.reset();
            this.currSelectionPath.addOval(this.currSelectionRect);
        } else if (this.currSelectionShape == SelectionShape.square) {
            this.currSelectionPath.reset();
            this.currSelectionPath.addRect(this.currSelectionRect);
        }
    }

    public void delLastFreeSelection() {
        if (this.currSelectionShape == SelectionShape.free) {
            this.currSelectionPath.removeLast();
            invalidate();
        }
    }

    public void undoAll() {
        this.masks.remAll();
        invalidate();
        this.listener.masksCountChanged(this.masks.getCount());
    }

    public void undoOp() {
        this.masks.remLast();
        invalidate();
        this.listener.masksCountChanged(this.masks.getCount());
    }

    public ImageEraseView(Context context, Bitmap bitmap, final OnMaskChange onMaskChange) {
        super(context);
        Paint paint = new Paint(1);
        this.secondaryHandlePaint = paint;
        paint.setStrokeWidth(commonFuncs.dpToPx(1));
        this.currTouchMode = TouchMode.none;
        this.currEraserMode = EraserMode.erase;
        this.currSelectionShape = SelectionShape.free;
        this.currSelectionPath = new CustomPath();
        this.currSelectionRect = new RectF();
        this.currStrokeWidth = defaultStrokeWidth;
        this.currStrokeBlur = 0;
        this.masks = new BmpPathMasks();
        this.pntGrid = new Paint(1);
        this.gridSize = commonFuncs.dpToPxInt(10);
        this.lastSelectionPoint = new PointF();
        this.firstQuadTo = false;
        this.dX = 0.0f;
        this.dY = 0.0f;
        this.oldX = 0.0f;
        this.oldY = 0.0f;
        this.handlesDrag = -2;
        this.touchCenterDist = new PointF();
        this.pntBlack = new Paint(1);
        this.image = bitmap;
        this.listener = onMaskChange;
        Paint paint2 = new Paint(1);
        this.pntImg = paint2;
        paint2.setFilterBitmap(true);
        Paint paint3 = new Paint(1);
        this.pntMask = paint3;
        paint3.setStrokeWidth(5.0f);
        this.pntMask.setStyle(Paint.Style.STROKE);
        Paint paint4 = new Paint(1);
        this.pntEraserInd = paint4;
        paint4.setStyle(Paint.Style.FILL);
        Paint paint5 = new Paint(1);
        this.pntSelection = paint5;
        paint5.setColor(Color.argb(200, 255, 255, 255));
        this.pntSelection.setStrokeWidth(commonFuncs.dpToPx(1));
        this.pntSelection.setPathEffect(new DashPathEffect(new float[]{commonFuncs.dpToPx(5), commonFuncs.dpToPx(2)}, 0.0f));
        this.pntSelection.setStyle(Paint.Style.STROKE);
        this.pntSelection2 = new Paint(1);
        this.pntSelection3 = new Paint(1);
        this.pntSelection2.setColor(Color.argb(80, 233, 30, 99));
        this.pntSelection3.setColor(Color.argb(80, 0, 0, 0));
        this.pntSelection3.setStyle(Paint.Style.STROKE);
        this.pntSelection3.setStrokeWidth(commonFuncs.dpToPx(1));
        Paint paint6 = new Paint(1);
        this.pntSelectionHandle = paint6;
        paint6.setColor(Color.argb(180, 255, 255, 255));
        this.pntSelectionHandle.setStyle(Paint.Style.FILL);
        Paint paint7 = new Paint(1);
        this.pntSelectionHandleInv = paint7;
        paint7.setStrokeWidth(commonFuncs.dpToPx(1));
        this.pntSelectionHandleInv.setStyle(Paint.Style.STROKE);
        this.pntSelectionHandleInv.setColor(Color.argb(80, 0, 0, 0));
        this.currSelectionPath.setOnPathChangeListener(new CustomPath.OnPathChange() {
            public void countChanged(int i) {
                onMaskChange.freeSelCountChanged(i);
            }
        });
        Bitmap decodeResource = BitmapFactory.decodeResource(context.getResources(), R.drawable.checkered);
        this.backgroundCheckersShader = decodeResource != null ? new BitmapShader(decodeResource, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT) : null;
        if (decodeResource != null) {
            Paint paint8 = new Paint(1);
            this.pntBackgroundCheckers = paint8;
            paint8.setShader(this.backgroundCheckersShader);
        }
        setLayerType(1, (Paint) null);
    }

    /* access modifiers changed from: package-private */
    public Rect rectFToRect(RectF rectF) {
        Rect rect = new Rect();
        rectF.roundOut(rect);
        return rect;
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        Canvas canvas2;
        super.onDraw(canvas);
        if (this.image != null && this.bounds != null) {
            updateArea();
            Paint paint = this.pntBackgroundCheckers;
            if (paint != null) {
                canvas.drawRect(this.imgArea, paint);
            }
            canvas.drawBitmap(this.image, (Rect) null, this.imgArea, this.pntImg);
            canvas.save();
            canvas.clipRect(this.imgArea);
            canvas.translate(this.imgArea.left, this.imgArea.top);
            drawMasks(canvas, this.pntMask, this.masks, this.imgArea, this.backgroundCheckersShader);
            canvas.translate(this.imgArea.left * -1.0f, this.imgArea.top * -1.0f);
            canvas.restore();
            if (this.currEraserMode == EraserMode.erase) {
                if (this.sizeUnder > 0.0f) {
                    this.secondaryHandlePaint.setStyle(Paint.Style.STROKE);
                    this.secondaryHandlePaint.setColor(1962934272);
                    float f = this.mX;
                    float f2 = this.mY;
                    canvas2 = canvas;
                    canvas2.drawLine(f, f2, f, f2 + getSecondaryHandleOffset(), this.secondaryHandlePaint);
                    canvas2.drawCircle(this.mX, this.mY + getSecondaryHandleOffset(), this.secondaryHandleRad, this.secondaryHandlePaint);
                    this.secondaryHandlePaint.setStyle(Paint.Style.FILL);
                    this.secondaryHandlePaint.setColor(-1);
                    float f3 = this.mX;
                    float f4 = this.mY;
                    Canvas canvas3 = canvas2;
                    canvas3.drawLine(f3, f4, f3, f4 + getSecondaryHandleOffset(), this.secondaryHandlePaint);
                    canvas2.drawCircle(this.mX, this.mY + getSecondaryHandleOffset(), this.secondaryHandleRad, this.secondaryHandlePaint);
                } else {
                    canvas2 = canvas;
                }
                this.pntEraserInd.setColor(-1778384896);
                canvas2.drawCircle(this.mX, this.mY, this.currStrokeWidth * 0.5f, this.pntEraserInd);
                this.pntEraserInd.setColor(-1761607681);
                canvas2.drawCircle(this.mX, this.mY, this.currStrokeWidth * 0.5f, this.pntEraserInd);
                canvas2.drawCircle(this.mX, this.mY, 1.0f, this.pntBlack);
                return;
            }
            Canvas canvas4 = canvas;
            if (this.currEraserMode == EraserMode.select) {
                canvas4.drawPath(this.currSelectionPath.getPath(), this.pntSelection2);
                if (this.currSelectionShape == SelectionShape.free || this.currSelectionShape == SelectionShape.square) {
                    canvas4.drawPath(this.currSelectionPath.getPath(), this.pntSelection3);
                    canvas4.drawPath(this.currSelectionPath.getPath(), this.pntSelection);
                } else if (this.currSelectionShape == SelectionShape.circle) {
                    canvas4.drawRect(this.currSelectionRect, this.pntSelection3);
                    canvas4.drawRect(this.currSelectionRect, this.pntSelection);
                }
                if (this.currSelectionPath.isEmpty()) {
                    return;
                }
                if (this.currSelectionShape == SelectionShape.free && this.currTouchMode == TouchMode.none) {
                    PointF lastPoint = this.currSelectionPath.getLastPoint();
                    this.lastSelectionPoint = lastPoint;
                    canvas4.drawCircle(lastPoint.x, this.lastSelectionPoint.y, this.selectionHandleRad / 1.4f, this.pntSelectionHandleInv);
                    canvas4.drawCircle(this.lastSelectionPoint.x, this.lastSelectionPoint.y, this.selectionHandleRad / 1.4f, this.pntSelectionHandle);
                } else if (this.currSelectionShape == SelectionShape.circle || this.currSelectionShape == SelectionShape.square) {
                    canvas4.drawCircle(this.currSelectionRect.centerX(), this.currSelectionRect.top, this.selectionHandleRad2, this.pntSelectionHandleInv);
                    canvas4.drawCircle(this.currSelectionRect.left, this.currSelectionRect.centerY(), this.selectionHandleRad2, this.pntSelectionHandleInv);
                    canvas4.drawCircle(this.currSelectionRect.right, this.currSelectionRect.bottom, this.selectionHandleRad2, this.pntSelectionHandleInv);
                    canvas4.drawCircle(this.currSelectionRect.centerX(), this.currSelectionRect.top, this.selectionHandleRad2, this.pntSelectionHandle);
                    canvas4.drawCircle(this.currSelectionRect.left, this.currSelectionRect.centerY(), this.selectionHandleRad2, this.pntSelectionHandle);
                    canvas4.drawCircle(this.currSelectionRect.right, this.currSelectionRect.bottom, this.selectionHandleRad2, this.pntSelectionHandle);
                }
            }
        }
    }

    private float getSecondaryHandleOffset() {
        float f = this.sizeUnder;
        if (f > 0.0f) {
            return (this.currStrokeWidth * 0.5f) + this.secondaryHandleRad + f;
        }
        return 0.0f;
    }

    public static void drawMasks(Canvas canvas, Paint paint, BmpPathMasks bmpPathMasks, RectF rectF, BitmapShader bitmapShader) {
        RectF rectF2 = new RectF();
        canvas.save();
        for (EraserMask next : bmpPathMasks.getMasks()) {
            paint.setStrokeCap(Paint.Cap.ROUND);
            paint.setStyle(next.isStrokeFill() ? Paint.Style.FILL : Paint.Style.STROKE);
            paint.setStrokeWidth(next.getStrokeWidth());
            if (bitmapShader != null) {
                paint.setShader(bitmapShader);
            } else {
                paint.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
            }
            paint.setMaskFilter(next.blur == 0 ? null : new BlurMaskFilter((float) next.blur, BlurMaskFilter.Blur.NORMAL));
            if (!commonFuncs.equalsRectF(next.relativeArea, rectF2)) {
                rectF2.set(next.relativeArea);
                canvas.restore();
                canvas.save();
                canvas.scale(rectF.width() / rectF2.width(), rectF.height() / rectF2.height());
                canvas.translate(rectF2.left * -1.0f, rectF2.top * -1.0f);
            }
            canvas.drawPath(next.getPath().getPath(), paint);
        }
        canvas.restore();
    }

    private void updateArea() {
        if (this.needUpdateArea) {
            float min = Math.min(((float) this.bounds.width()) / ((float) this.image.getWidth()), ((float) this.bounds.height()) / ((float) this.image.getHeight()));
            RectF rectF = new RectF(0.0f, 0.0f, ((float) this.image.getWidth()) * min, min * ((float) this.image.getHeight()));
            this.imgArea = rectF;
            rectF.offset(this.bounds.exactCenterX() - this.imgArea.centerX(), ((float) this.bounds.centerY()) - this.imgArea.centerY());
            OnMaskChange onMaskChange = this.listener;
            if (onMaskChange != null) {
                onMaskChange.imgAreaUpdated(new Rect((int) Math.ceil((double) this.imgArea.left), (int) Math.ceil((double) this.imgArea.top), (int) Math.floor((double) this.imgArea.right), (int) Math.floor((double) this.imgArea.bottom)));
            }
            this.needUpdateArea = false;
        }
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        Rect rect = new Rect(0, 0, i, i2);
        this.bounds = rect;
        int min = (int) (((float) Math.min(rect.width(), this.bounds.height())) * 0.05f);
        this.bounds.inset(min, min);
        this.needUpdateArea = true;
    }

    /* access modifiers changed from: package-private */
    public void touchFreeModeStart(float f, float f2) {
        this.firstQuadTo = true;
        if (this.currEraserMode == EraserMode.erase) {
            this.masks.add(new EraserMask(this.currStrokeWidth, false, this.currStrokeBlur, this.imgArea));
            this.masks.getLast().getPath().reset();
            this.masks.getLast().getPath().lineTo(f, f2, this.currSelectionPath.isEmpty());
            this.listener.masksCountChanged(this.masks.getCount());
        } else if (this.currEraserMode == EraserMode.select) {
            CustomPath customPath = this.currSelectionPath;
            customPath.lineTo(f, f2, customPath.isEmpty());
            invalidate();
        }
        this.mX = f;
        this.mY = f2;
    }

    /* access modifiers changed from: package-private */
    public void touchFreeModeMove(float f, float f2) {
        CustomPath customPath;
        float abs = Math.abs(f - this.mX);
        float abs2 = Math.abs(f2 - this.mY);
        float f3 = this.TOUCH_TOLERANCE;
        if (abs >= f3 || abs2 >= f3) {
            CustomPath customPath2 = this.currSelectionPath;
            if (this.currEraserMode == EraserMode.erase) {
                EraserMask last = this.masks.getLast();
                CustomPath path = last.getPath();
                last.moved();
                customPath = path;
            } else {
                customPath = customPath2;
            }
            float f4 = this.mX;
            float f5 = this.mY;
            customPath.quadTo(f4, f5, (f + f4) / 2.0f, (f2 + f5) / 2.0f, this.firstQuadTo);
            this.firstQuadTo = false;
            this.mX = f;
            this.mY = f2;
        }
        invalidate();
    }

    public void removeFreeSelection(boolean z) {
        this.masks.add(new EraserMask(!z ? this.currSelectionPath : this.currSelectionPath.getInverted(this.imgArea, 3), this.imgArea));
        if (this.currSelectionShape == SelectionShape.free) {
            this.currSelectionPath.reset();
        }
        invalidate();
        this.listener.masksCountChanged(this.masks.getCount());
    }

    /* access modifiers changed from: package-private */
    public int touchedRectSide(PointF pointF, RectF rectF) {
        float width = this.currSelectionRect.width();
        float f = this.selectionHandleRad2;
        if (width > f * 3.0f) {
            f *= 2.0f;
        }
        int i = (int) f;
        float height = this.currSelectionRect.height();
        float f2 = this.selectionHandleRad2;
        if (height > 3.0f * f2) {
            f2 *= 2.0f;
        }
        RectF rectF2 = new RectF();
        float f3 = (float) i;
        float f4 = (float) ((int) f2);
        rectF2.set(rectF.left + f3, rectF.top + f4, rectF.right - f3, rectF.bottom - f4);
        if (rectF2.contains(pointF.x, pointF.y)) {
            return -1;
        }
        rectF2.set(rectF.left - f3, rectF.top, rectF.left + f3, rectF.bottom);
        if (rectF2.contains(pointF.x, pointF.y)) {
            return 0;
        }
        rectF2.set(rectF.left, rectF.top - f4, rectF.right, rectF.top + f4);
        if (rectF2.contains(pointF.x, pointF.y)) {
            return 1;
        }
        rectF2.set(rectF.right - f3, rectF.bottom - f4, rectF.right + f3, rectF.bottom + f4);
        return rectF2.contains(pointF.x, pointF.y) ? 2 : -2;
    }

    /* JADX WARNING: Code restructure failed: missing block: B:7:0x0050, code lost:
        if (r2 != 3) goto L_0x02d3;
     */
    public boolean onTouchEvent(MotionEvent motionEvent) {
        float max = Math.max((float) Math.floor((double) this.imgArea.left), Math.min(motionEvent.getX(), (float) Math.ceil((double) this.imgArea.right)));
        float max2 = Math.max((float) Math.floor((double) this.imgArea.top), Math.min(motionEvent.getY(), (float) Math.ceil((double) this.imgArea.bottom)));
        int actionMasked = motionEvent.getActionMasked();
        boolean z = false;
        if (actionMasked != 0) {
            if (actionMasked != 1) {
                if (actionMasked == 2) {
                    this.dX = motionEvent.getX() - this.oldX;
                    this.dY = motionEvent.getY() - this.oldY;
                    this.oldX = motionEvent.getX();
                    this.oldY = motionEvent.getY();
                    if (this.currEraserMode != EraserMode.select || this.currSelectionShape == SelectionShape.free) {
                        if (this.currEraserMode == EraserMode.erase) {
                            float f = this.sizeUnder;
                            if (f > 0.0f && !this.draggingSecondaryHandle) {
                                this.mX = max;
                                this.mY = max2;
                                invalidate();
                            } else if (f > 0.0f) {
                                touchFreeModeMove(commonFuncs.clipValue(motionEvent.getX() - this.touchCenterDist.x, this.imgArea.left, this.imgArea.right), commonFuncs.clipValue((motionEvent.getY() - this.touchCenterDist.y) - getSecondaryHandleOffset(), this.imgArea.top, this.imgArea.bottom));
                            } else if (f == 0.0f) {
                                touchFreeModeMove(max, max2);
                            }
                        } else {
                            touchFreeModeMove(max, max2);
                        }
                        OnNeedUpdatePreview onNeedUpdatePreview = this.previewListener;
                        if (onNeedUpdatePreview != null) {
                            Bitmap bitmap = this.image;
                            RectF rectF = this.imgArea;
                            PointF pointF = new PointF(this.mX, this.mY);
                            float currentEraserRadius = this.currEraserMode == EraserMode.erase ? getCurrentEraserRadius() : defaultStrokeWidth;
                            EraserMode eraserMode = EraserMode.erase;
                            onNeedUpdatePreview.update(bitmap, rectF, pointF, currentEraserRadius, 0.0f);
                        }
                    } else {
                        this.imgArea.inset(-1.0f, -1.0f);
                        int i = this.handlesDrag;
                        if (i == -1) {
                            this.currSelectionRect.offset(Math.min(this.imgArea.right - this.currSelectionRect.right, Math.max(this.imgArea.left - this.currSelectionRect.left, this.dX)), Math.min(this.imgArea.bottom - this.currSelectionRect.bottom, Math.max(this.imgArea.top - this.currSelectionRect.top, this.dY)));
                        } else if (i == 0) {
                            this.currSelectionRect.left = Math.max(this.imgArea.left, Math.min(this.currSelectionRect.right, this.currSelectionRect.left + this.dX));
                        } else if (i == 1) {
                            this.currSelectionRect.top = Math.max(this.imgArea.top, Math.min(this.currSelectionRect.bottom, this.currSelectionRect.top + this.dY));
                        } else if (i == 2) {
                            float min = Math.min(this.imgArea.right - this.currSelectionRect.left, Math.max(2.0f, motionEvent.getX() - this.currSelectionRect.left));
                            float min2 = Math.min(this.imgArea.bottom - this.currSelectionRect.top, Math.max(2.0f, motionEvent.getY() - this.currSelectionRect.top));
                            float width = this.currSelectionRect.width();
                            float height = this.currSelectionRect.height();
                            float min3 = Math.min(min / width, min2 / height);
                            RectF rectF2 = this.currSelectionRect;
                            rectF2.right = rectF2.left + (width * min3);
                            RectF rectF3 = this.currSelectionRect;
                            rectF3.bottom = rectF3.top + (min3 * height);
                        }
                        this.imgArea.inset(1.0f, 1.0f);
                        if (this.handlesDrag != -2) {
                            updateSelectionPathFromRect();
                            invalidate();
                        }
                    }
                    this.currTouchMode = TouchMode.drag;
                }
            }
            OnNeedUpdatePreview onNeedUpdatePreview2 = this.previewListener;
            if (onNeedUpdatePreview2 != null) {
                onNeedUpdatePreview2.disable();
            }
            this.handlesDrag = -2;
            if (this.currEraserMode == EraserMode.erase && this.sizeUnder == 0.0f) {
                this.masks.getLast().pointIfNotMoved(max, max2);
            }
            this.draggingSecondaryHandle = false;
            this.currTouchMode = TouchMode.none;
            invalidate();
        } else {
            if (this.currEraserMode == EraserMode.erase) {
                if (this.sizeUnder > 0.0f) {
                    if (commonFuncs.dist(this.mX, this.mY, motionEvent.getX(), motionEvent.getY()) > this.currStrokeWidth * 0.5f && commonFuncs.dist(this.mX, this.mY + getSecondaryHandleOffset(), motionEvent.getX(), motionEvent.getY()) <= this.secondaryHandleRad * 1.5f) {
                        z = true;
                    }
                    this.draggingSecondaryHandle = z;
                    if (!z) {
                        this.mX = max;
                        this.mY = max2;
                        invalidate();
                    } else {
                        this.touchCenterDist.set(motionEvent.getX() - this.mX, motionEvent.getY() - (this.mY + getSecondaryHandleOffset()));
                        touchFreeModeStart(this.mX, this.mY);
                    }
                } else {
                    touchFreeModeStart(max, max2);
                }
            } else if (this.currEraserMode == EraserMode.select && this.currSelectionShape == SelectionShape.free) {
                touchFreeModeStart(max, max2);
            } else if (this.currEraserMode == EraserMode.select) {
                this.handlesDrag = touchedRectSide(new PointF(motionEvent.getX(), motionEvent.getY()), this.currSelectionRect);
            }
            this.oldX = motionEvent.getX();
            this.oldY = motionEvent.getY();
            this.dX = 0.0f;
            this.dY = 0.0f;
            this.currTouchMode = TouchMode.drag;
        }
        return true;
    }

    /* access modifiers changed from: package-private */
    public void drawStripes(Canvas canvas, RectF rectF) {
        this.pntBlack.setAlpha(150);
        canvas.save();
        canvas.rotate(45.0f, rectF.centerX(), rectF.centerY());
        float ceil = (float) ((int) Math.ceil(Math.sqrt((double) ((rectF.width() * rectF.width()) + (rectF.height() * rectF.height())))));
        float f = ceil / ((float) 40);
        float width = (ceil - rectF.width()) * 0.5f;
        float height = (ceil - rectF.height()) * 0.5f;
        for (float f2 = rectF.left - width; f2 <= rectF.right + width; f2 += f) {
            Canvas canvas2 = canvas;
            canvas2.drawLine(f2, rectF.top - height, f2, rectF.bottom + height, this.pntBlack);
        }
        canvas.restore();
    }

    /* access modifiers changed from: package-private */
    public void drawAlphaGrid(Canvas canvas, RectF rectF) {
        if (rectF != null) {
            this.pntGrid.setColor(Color.argb(150, 255, 255, 255));
            for (int i = 0; ((float) (this.gridSize * i)) < rectF.height(); i++) {
                for (int i2 = 0; ((float) (this.gridSize * i2)) < rectF.width(); i2++) {
                    boolean z = true;
                    boolean z2 = i2 % 2 == 0;
                    if (i % 2 != 0) {
                        z = false;
                    }
                    if (z2 ^ z) {
                        RectF rectF2 = new RectF(((float) (this.gridSize * i2)) + rectF.left, ((float) (this.gridSize * i)) + rectF.top, ((float) ((i2 + 1) * this.gridSize)) + rectF.left, ((float) ((i + 1) * this.gridSize)) + rectF.top);
                        rectF2.left = Math.max(rectF.left, rectF2.left);
                        rectF2.top = Math.max(rectF.top, rectF2.top);
                        rectF2.bottom = Math.min(rectF.bottom, rectF2.bottom);
                        rectF2.right = Math.min(rectF.right, rectF2.right);
                        canvas.drawRect(rectF2, this.pntGrid);
                    }
                }
            }
        }
    }
}
