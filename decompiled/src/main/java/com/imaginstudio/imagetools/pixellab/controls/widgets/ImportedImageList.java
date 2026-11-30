package com.imaginstudio.imagetools.pixellab.controls.widgets;

import android.content.Context;
import android.content.res.TypedArray;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.drawable.Drawable;
import android.util.AttributeSet;
import android.view.MotionEvent;
import android.view.View;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.ImageInfo.CurrImage;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.R;
import com.imaginstudio.imagetools.pixellab.ShapeObject.ShapeComponent;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.textContainer;
import java.util.Map;

public class ImportedImageList extends View {
    private static final float margin = commonFuncs.dpToPx(8);
    Drawable backgroundCheckers = getResources().getDrawable(R.drawable.checkered_bg);
    ResImage[] list;
    OnImageListAction listener;
    private boolean orientHorizontal;

    public interface OnImageListAction {
        void selected(ResImage resImage);
    }

    public void selectFirst() {
        ResImage[] resImageArr = this.list;
        if (resImageArr != null && resImageArr.length != 0) {
            select(resImageArr[0]);
        }
    }

    public ImportedImageList(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        TypedArray obtainStyledAttributes = context.obtainStyledAttributes(attributeSet, R.styleable.ImportedImageList);
        this.orientHorizontal = obtainStyledAttributes.getBoolean(0, true);
        obtainStyledAttributes.recycle();
        post(new ImportedImageList$$ExternalSyntheticLambda0(this));
    }

    /* access modifiers changed from: private */
    public void updateImageList() {
        float height = (float) (this.orientHorizontal ? getHeight() : getWidth());
        textContainer textContain = MainActivity.helperClass.getTextContain();
        if (textContain != null) {
            int i = 1;
            this.list = new ResImage[(textContain.shapes.size() + 1)];
            CurrImage usedImageInfoBg = MainActivity.helperClass.getUsedImageInfoBg();
            if (usedImageInfoBg != null) {
                int type = usedImageInfoBg.getType();
                if (type == 1) {
                    this.list[0] = new ResImage(usedImageInfoBg.getCurrColor(), getBoundsAt(0, height));
                } else if (type == 2) {
                    this.list[0] = new ResImage(usedImageInfoBg.getCurrGradient(), getBoundsAt(0, height));
                } else if (type == 4) {
                    this.list[0] = new ResImage(MainActivity.helperClass.getUsedBitmapBg(), getBoundsAt(0, height));
                }
            }
            this.list[0].setSelected(true);
            for (Map.Entry<Integer, ShapeComponent> key : textContain.shapes.entrySet()) {
                Integer num = (Integer) key.getKey();
                num.intValue();
                this.list[i] = new ResImage(textContain.shapes.get(num).getCurrBitmap(), getBoundsAt(i, height));
                i++;
            }
            requestLayout();
            invalidate();
            selectFirst();
        }
    }

    /* access modifiers changed from: package-private */
    public RectF getBoundsAt(int i, float f) {
        float f2 = 0.0f;
        RectF rectF = new RectF(0.0f, 0.0f, f, f);
        float f3 = ((float) i) * f;
        boolean z = this.orientHorizontal;
        float f4 = z ? f3 : 0.0f;
        if (!z) {
            f2 = f3;
        }
        rectF.offset(f4, f2);
        float f5 = margin;
        rectF.inset(f5, f5);
        return rectF;
    }

    public boolean onTouchEvent(MotionEvent motionEvent) {
        if (motionEvent.getActionMasked() == 1) {
            clickedAt(motionEvent.getX(), motionEvent.getY());
        }
        return true;
    }

    private void select(ResImage resImage) {
        for (ResImage selected : this.list) {
            selected.setSelected(false);
        }
        resImage.setSelected(true);
        OnImageListAction onImageListAction = this.listener;
        if (onImageListAction != null) {
            onImageListAction.selected(resImage);
        }
        invalidate();
    }

    private void clickedAt(float f, float f2) {
        for (ResImage resImage : this.list) {
            if (resImage.bounds.contains(f, f2)) {
                select(resImage);
                return;
            }
        }
    }

    /* access modifiers changed from: protected */
    public void onMeasure(int i, int i2) {
        super.onMeasure(i, i2);
        int i3 = 1;
        if (this.orientHorizontal) {
            ResImage[] resImageArr = this.list;
            if (resImageArr != null) {
                i3 = resImageArr.length * i2;
            }
            setMeasuredDimension(i3, i2);
            return;
        }
        ResImage[] resImageArr2 = this.list;
        if (resImageArr2 != null) {
            i3 = resImageArr2.length * i;
        }
        setMeasuredDimension(i, i3);
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        ResImage[] resImageArr;
        super.onDraw(canvas);
        if (!isInEditMode() && (resImageArr = this.list) != null) {
            for (ResImage draw : resImageArr) {
                draw.draw(canvas);
            }
        }
    }

    public void setSelectListener(OnImageListAction onImageListAction) {
        this.listener = onImageListAction;
    }

    public class ResImage {
        private Bitmap bmp;
        private float borderRad = 0.0f;
        private float borderRadSelected = commonFuncs.dpToPx(2);
        /* access modifiers changed from: private */
        public final RectF bounds;
        private int color;
        private GradientMaker.GradientFill gradient;
        private Bitmap gradientCache;
        private Rect imgArea;
        private Paint pnt;
        private final Paint pntBorder;
        private final Paint pntBorderSelected;
        private boolean selected;
        private boolean thumbnail;
        private int type;

        private ResImage(RectF rectF) {
            Paint paint = new Paint(1);
            this.pntBorderSelected = paint;
            Paint paint2 = new Paint(1);
            this.pntBorder = paint2;
            paint.setColor(-1);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(commonFuncs.dpToPx(6));
            paint2.set(paint);
            paint2.setAlpha(100);
            paint2.setStrokeWidth(2.0f);
            this.bounds = rectF;
        }

        ResImage(Bitmap bitmap, RectF rectF) {
            Paint paint = new Paint(1);
            this.pntBorderSelected = paint;
            Paint paint2 = new Paint(1);
            this.pntBorder = paint2;
            paint.setColor(-1);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(commonFuncs.dpToPx(6));
            paint2.set(paint);
            paint2.setAlpha(100);
            paint2.setStrokeWidth(2.0f);
            this.bmp = bitmap;
            this.bounds = rectF;
            this.type = 4;
            this.thumbnail = true;
            if (commonFuncs.isValidImage(bitmap)) {
                buildPntImgArea();
            }
        }

        ResImage(int i, RectF rectF) {
            Paint paint = new Paint(1);
            this.pntBorderSelected = paint;
            Paint paint2 = new Paint(1);
            this.pntBorder = paint2;
            paint.setColor(-1);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(commonFuncs.dpToPx(6));
            paint2.set(paint);
            paint2.setAlpha(100);
            paint2.setStrokeWidth(2.0f);
            this.color = i;
            this.type = 1;
            this.bounds = rectF;
            this.thumbnail = true;
            buildPntImgArea();
        }

        ResImage(GradientMaker.GradientFill gradientFill, RectF rectF) {
            Paint paint = new Paint(1);
            this.pntBorderSelected = paint;
            Paint paint2 = new Paint(1);
            this.pntBorder = paint2;
            paint.setColor(-1);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(commonFuncs.dpToPx(6));
            paint2.set(paint);
            paint2.setAlpha(100);
            paint2.setStrokeWidth(2.0f);
            this.gradient = gradientFill;
            this.type = 2;
            this.bounds = rectF;
            this.thumbnail = true;
            if (gradientFill != null) {
                buildPntImgArea();
            }
        }

        public void setSelected(boolean z) {
            this.selected = z;
        }

        public RectF getBounds() {
            return this.bounds;
        }

        public Rect getImgArea() {
            return this.imgArea;
        }

        public void draw(Canvas canvas) {
            if (this.pnt == null) {
                return;
            }
            if ((this.type != 4 || commonFuncs.isValidImage(this.bmp)) && commonFuncs.isValidRect(this.bounds)) {
                ImportedImageList.this.backgroundCheckers.setBounds(this.imgArea);
                ImportedImageList.this.backgroundCheckers.draw(canvas);
                if (this.thumbnail && this.selected) {
                    RectF rectF = this.bounds;
                    float f = this.borderRadSelected;
                    canvas.drawRoundRect(rectF, f, f, this.pntBorderSelected);
                }
                if (this.type == 4) {
                    canvas.drawBitmap(this.bmp, (Rect) null, this.imgArea, this.pnt);
                } else {
                    canvas.drawRect(this.imgArea, this.pnt);
                }
                if (this.thumbnail && !this.selected) {
                    RectF rectF2 = this.bounds;
                    float f2 = this.borderRad;
                    canvas.drawRoundRect(rectF2, f2, f2, this.pntBorder);
                }
            }
        }

        private void buildPntImgArea() {
            GradientMaker.GradientFill gradientFill;
            float min = Math.min(this.bounds.width() / ((float) getIntrinsicWidth()), this.bounds.height() / ((float) getIntrinsicHeight()));
            Rect rect = new Rect(0, 0, (int) (((float) getIntrinsicWidth()) * min), (int) (min * ((float) getIntrinsicHeight())));
            this.imgArea = rect;
            rect.offset((int) (this.bounds.centerX() - ((float) this.imgArea.centerX())), (int) (this.bounds.centerY() - ((float) this.imgArea.centerY())));
            Paint paint = new Paint(1);
            this.pnt = paint;
            paint.setDither(true);
            this.pnt.setFilterBitmap(true);
            int i = this.type;
            if (i == 1) {
                this.pnt.setColor(this.color);
            } else if (i == 2 && (gradientFill = this.gradient) != null) {
                this.pnt.setShader(gradientFill.getShader(this.bounds));
            }
        }

        public ResImage copyForDisplay(RectF rectF) {
            ResImage resImage = new ResImage(rectF);
            resImage.type = this.type;
            resImage.color = this.color;
            resImage.bmp = this.bmp;
            GradientMaker.GradientFill gradientFill = this.gradient;
            resImage.gradient = gradientFill != null ? gradientFill.copy() : null;
            resImage.selected = false;
            resImage.thumbnail = false;
            resImage.buildPntImgArea();
            return resImage;
        }

        /* access modifiers changed from: package-private */
        public int getIntrinsicWidth() {
            Bitmap bitmap;
            if (this.type != 4 || (bitmap = this.bmp) == null) {
                return 1;
            }
            return bitmap.getWidth();
        }

        /* access modifiers changed from: package-private */
        public int getIntrinsicHeight() {
            Bitmap bitmap;
            if (this.type != 4 || (bitmap = this.bmp) == null) {
                return 1;
            }
            return bitmap.getHeight();
        }

        public int getColorAt(float f, float f2) {
            Rect rect = this.imgArea;
            if (rect == null || f < ((float) rect.left) || f > ((float) this.imgArea.right) || f2 < ((float) this.imgArea.top) || f2 > ((float) this.imgArea.bottom)) {
                return -1;
            }
            int i = this.type;
            if (i == 1) {
                return this.color;
            }
            if (i == 2) {
                return getGradientColor(f, f2);
            }
            if (i != 4) {
                return -1;
            }
            return getImageColor(this.bmp, f, f2);
        }

        private int getGradientColor(float f, float f2) {
            if (this.gradient == null) {
                return -1;
            }
            if (this.gradientCache == null) {
                buildGradientCache();
            }
            return getImageColor(this.gradientCache, f, f2);
        }

        private void buildGradientCache() {
            this.gradientCache = Bitmap.createBitmap(256, 256, Bitmap.Config.ARGB_8888);
            Canvas canvas = new Canvas(this.gradientCache);
            Paint paint = new Paint(1);
            Rect rect = new Rect(0, 0, 256, 256);
            paint.setShader(this.gradient.getShader(rect));
            canvas.drawRect(rect, paint);
        }

        private int getImageColor(Bitmap bitmap, float f, float f2) {
            if (!commonFuncs.isValidImage(bitmap)) {
                return -1;
            }
            return bitmap.getPixel(commonFuncs.clipValue((int) (((f - ((float) this.imgArea.left)) / ((float) this.imgArea.width())) * ((float) bitmap.getWidth())), 0, bitmap.getWidth() - 1), commonFuncs.clipValue((int) (((f2 - ((float) this.imgArea.top)) / ((float) this.imgArea.height())) * ((float) bitmap.getHeight())), 0, bitmap.getHeight() - 1));
        }
    }
}
