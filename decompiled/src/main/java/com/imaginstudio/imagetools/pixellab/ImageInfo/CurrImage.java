package com.imaginstudio.imagetools.pixellab.ImageInfo;

import android.content.Context;
import android.graphics.PointF;
import android.graphics.RectF;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.commonFuncs;

public class CurrImage {
    public static final int TYPE_COLOR = 1;
    public static final int TYPE_GRADIENT = 2;
    public static final int TYPE_PHOTO = 4;
    private int actualHeight = 1;
    private int actualWidth = 1;
    private RectF bitmapPortion = new RectF(5.0f, 5.0f, 95.0f, 95.0f);
    OnChangeListener changeListener;
    private boolean circular = false;
    private int currColor;
    private GradientMaker.GradientFill currGradient = new GradientMaker.GradientFill();
    private boolean flipH;
    private boolean flipV;
    public boolean forcedDims = false;
    private int height = 1;
    private ImageSource imgSource = new ImageSource();
    private int rotation = 0;
    public boolean shouldUnloadBitmap = false;
    private int type = 1;
    private int width = 1;

    public interface OnChangeListener {
        void typeChanged(int i);
    }

    public boolean isFlipV() {
        return this.flipV;
    }

    public boolean isFlipH() {
        return this.flipH;
    }

    public void setChangeListener(OnChangeListener onChangeListener) {
        this.changeListener = onChangeListener;
    }

    public int getRotation() {
        return this.rotation;
    }

    public void setRotation(int i) {
        this.rotation = i;
    }

    public boolean isCircular() {
        return this.circular;
    }

    public void setCircular(boolean z) {
        this.circular = z;
    }

    public void setFlipV(boolean z) {
        this.flipV = z;
    }

    public void setFlipH(boolean z) {
        this.flipH = z;
    }

    public CurrImage(int i, int i2, int i3) {
        this.width = i;
        this.height = i2;
        setType(1);
        this.currColor = i3;
    }

    public int getHeight() {
        return this.height;
    }

    public int getWidth() {
        return this.width;
    }

    public int getType() {
        return this.type;
    }

    public int getCurrColor() {
        return this.currColor;
    }

    public GradientMaker.GradientFill getCurrGradient() {
        return this.currGradient.copy();
    }

    public void setType(int i) {
        this.type = i;
        OnChangeListener onChangeListener = this.changeListener;
        if (onChangeListener != null) {
            onChangeListener.typeChanged(i);
        }
    }

    /* access modifiers changed from: package-private */
    public int[] getCurrBitmapDimensions(Context context) {
        try {
            if (this.imgSource.getSourceType() == ImageSource.SourceType.assets) {
                return commonFuncs.getDimensionsFromAssets(this.imgSource.getPath(), context);
            }
            return commonFuncs.getDimensionsFromPath(this.imgSource.getPath());
        } catch (Exception unused) {
            return new int[]{this.width, this.height};
        }
    }

    /* access modifiers changed from: package-private */
    public void updatePortionFromAspect(Context context) {
        if (this.imgSource.checkValid() && this.type == 4 && this.bitmapPortion != null) {
            int[] currBitmapDimensions = getCurrBitmapDimensions(context);
            PointF pointF = new PointF(this.bitmapPortion.centerX(), this.bitmapPortion.centerY());
            float min = Math.min((((Math.min(pointF.x, 100.0f - pointF.x) / 100.0f) * ((float) currBitmapDimensions[0])) * 2.0f) / ((float) this.width), (((Math.min(pointF.y, 100.0f - pointF.y) / 100.0f) * ((float) currBitmapDimensions[1])) * 2.0f) / ((float) this.height));
            this.bitmapPortion.set(0.0f, 0.0f, ((((float) this.width) * min) * 100.0f) / ((float) currBitmapDimensions[0]), ((((float) this.height) * min) * 100.0f) / ((float) currBitmapDimensions[1]));
            this.bitmapPortion.offset(pointF.x - this.bitmapPortion.centerX(), pointF.y - this.bitmapPortion.centerY());
            RectF rectF = this.bitmapPortion;
            rectF.left = Math.max(0.0f, rectF.left);
            RectF rectF2 = this.bitmapPortion;
            rectF2.top = Math.max(0.0f, rectF2.top);
            RectF rectF3 = this.bitmapPortion;
            rectF3.right = Math.min(100.0f, rectF3.right);
            RectF rectF4 = this.bitmapPortion;
            rectF4.bottom = Math.min(100.0f, rectF4.bottom);
        }
    }

    public void setForcedDims(int i, int i2, boolean z, Context context) {
        this.actualWidth = i;
        this.actualHeight = i2;
        setAspect(i, i2, !z, false, context);
        this.forcedDims = true;
    }

    public void setAspect(int i, int i2, boolean z, boolean z2, Context context) {
        boolean z3 = ((float) this.width) / ((float) this.height) != ((float) i) / ((float) i2);
        this.width = i;
        this.height = i2;
        if (this.forcedDims && z2) {
            int max = Math.max(this.actualWidth, this.actualHeight);
            this.actualWidth = (int) Math.ceil((double) (((float) (max * i)) / ((float) Math.max(i, i2))));
            this.actualHeight = (int) Math.ceil((double) (((float) (max * i2)) / ((float) Math.max(i, i2))));
        }
        if (z && z3) {
            updatePortionFromAspect(context);
        }
    }

    public void updateBitmapPortion(RectF rectF, int i, Context context) {
        if (this.imgSource.checkValid()) {
            this.bitmapPortion = rectF;
            int[] currBitmapDimensions = getCurrBitmapDimensions(context);
            boolean z = false;
            int i2 = currBitmapDimensions[0];
            int i3 = currBitmapDimensions[1];
            if ((i / 90) % 2 != 0) {
                z = true;
            }
            int width2 = (int) ((rectF.width() / 100.0f) * ((float) i2));
            int height2 = (int) ((rectF.height() / 100.0f) * ((float) i3));
            setAspect(z ? height2 : width2, z ? width2 : height2, false, true, context);
            this.rotation = i;
            return;
        }
    }

    public void setAsBitmapAssets(Context context, String str) {
        this.imgSource.setAssetsPath(str, false);
        requestUnloadBitmap();
        setType(4);
        this.rotation = 0;
        if (!this.forcedDims) {
            updateBitmapPortion(new RectF(0.0f, 0.0f, 100.0f, 100.0f), 0, context);
        } else {
            updatePortionFromAspect(context);
        }
    }

    public void setAsBitmap(Context context, String str, RectF rectF, int i) {
        this.imgSource.setLocalFilePath(str);
        requestUnloadBitmap();
        setType(4);
        updateBitmapPortion(rectF, i, context);
    }

    private void requestUnloadBitmap() {
        this.shouldUnloadBitmap = true;
    }

    public void setAsColor(int i) {
        setType(1);
        this.currColor = i;
    }

    public RectF getBitmapPortion() {
        return getBitmapPortion(false);
    }

    public RectF getBitmapPortion(boolean z) {
        return z ? new RectF(this.bitmapPortion) : this.bitmapPortion;
    }

    public void setAsGradient(GradientMaker.GradientFill gradientFill) {
        setType(2);
        this.currGradient = gradientFill != null ? gradientFill.copy() : null;
    }

    public void rotate90() {
        int i = this.rotation + 90;
        this.rotation = i;
        this.rotation = i % 360;
        int i2 = this.width;
        this.width = this.height;
        this.height = i2;
    }

    public ImageSource getImageSource() {
        return this.imgSource.copy();
    }

    public int getActualWidth() {
        return this.actualWidth;
    }

    public int getActualHeight() {
        return this.actualHeight;
    }

    public void setFillOptionsNoUpdate(int i, int i2, GradientMaker.GradientFill gradientFill) {
        setType(i);
        this.currColor = i2;
        this.currGradient = gradientFill;
        requestUnloadBitmap();
    }

    public CurrImage copy() {
        CurrImage currImage = new CurrImage();
        currImage.imgSource = this.imgSource.copy();
        currImage.currColor = this.currColor;
        currImage.currGradient = this.currGradient.copy();
        currImage.setType(this.type);
        currImage.rotation = this.rotation;
        currImage.bitmapPortion.set(this.bitmapPortion);
        currImage.circular = this.circular;
        currImage.width = this.width;
        currImage.height = this.height;
        currImage.actualWidth = this.actualWidth;
        currImage.actualHeight = this.actualHeight;
        currImage.forcedDims = this.forcedDims;
        currImage.flipH = this.flipH;
        currImage.flipV = this.flipV;
        return currImage;
    }

    private CurrImage() {
    }

    public void setOptions(ImageSource imageSource, int i, GradientMaker.GradientFill gradientFill, int i2, int i3, int i4, int i5, int i6, boolean z, int i7, RectF rectF, boolean z2, boolean z3, boolean z4) {
        this.currColor = i;
        this.currGradient = gradientFill;
        setType(i2);
        this.rotation = i7;
        this.bitmapPortion = rectF;
        this.circular = z2;
        this.width = i3;
        this.height = i4;
        this.actualWidth = i5;
        this.actualHeight = i6;
        this.forcedDims = z;
        this.flipH = z3;
        this.flipV = z4;
        setImageSrc(imageSource);
    }

    private void setImageSrc(ImageSource imageSource) {
        if (!imageSource.compare(this.imgSource)) {
            this.imgSource = imageSource;
            requestUnloadBitmap();
        }
    }

    @Deprecated
    public void setOptions(String str, int i, GradientMaker.GradientFill gradientFill, int i2, int i3, int i4, int i5) {
        int i6 = i2 == 3 ? 4 : i2;
        this.width = i3;
        this.height = i4;
        this.rotation = i5;
        this.currColor = i;
        this.currGradient = gradientFill;
        setType(i6);
        this.bitmapPortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
        this.circular = false;
        this.actualWidth = 1;
        this.actualHeight = 1;
        this.forcedDims = false;
        if (str == null || str.isEmpty()) {
            setImageSrc(new ImageSource());
        } else if (i2 == 4) {
            setImageSrc(new ImageSource(str));
        } else if (i2 == 3) {
            setImageSrc(new ImageSource(str, false));
        }
    }
}
