package com.imaginstudio.imagetools.pixellab.Image;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.util.AttributeSet;
import android.view.View;
import androidx.core.view.ViewCompat;
import com.imaginstudio.imagetools.pixellab.ImageInfo.CurrImage;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.effects.ColorFilterGenerator;

public class BackgroundImageHolder extends View {
    Rect bounds = new Rect(0, 0, 100, 100);
    int brightness = 0;
    int contrast = 0;
    private Bitmap currBitmap = null;
    int hue = 0;
    Paint pntColor;
    Paint pntGradient;
    Paint pntImage;
    Paint pntImageCircle;
    boolean renderMode = false;
    float renderScaleF = 1.0f;
    int saturation = 0;
    private CurrImage usedImage;

    public void setRenderMode(boolean z, float f) {
        this.renderMode = z;
        this.renderScaleF = f;
        this.currBitmap = null;
    }

    /* access modifiers changed from: package-private */
    public float getRenderScaleF() {
        if (this.renderMode) {
            return this.renderScaleF;
        }
        return 1.0f;
    }

    public int getBrightness() {
        return this.brightness;
    }

    public void setBrightness(int i) {
        this.brightness = i;
        applyEffects();
    }

    public int getContrast() {
        return this.contrast;
    }

    public void setContrast(int i) {
        this.contrast = i;
        applyEffects();
    }

    public int getHue() {
        return this.hue;
    }

    public void setHue(int i) {
        this.hue = i;
        applyEffects();
    }

    public int getSaturation() {
        return this.saturation;
    }

    public void setSaturation(int i) {
        this.saturation = i;
        applyEffects();
    }

    public void setEffectsNoUpdate(int i, int i2, int i3, int i4) {
        this.brightness = i;
        this.contrast = i2;
        this.saturation = i3;
        this.hue = i4;
        applyEffects();
    }

    public void applyEffects() {
        ColorFilter colorFilter;
        int i = this.brightness;
        if (i == 0 && this.contrast == 0 && this.saturation == 0 && this.hue == 0) {
            colorFilter = null;
        } else {
            colorFilter = ColorFilterGenerator.adjustColor(i, this.contrast, this.saturation, this.hue);
        }
        this.pntColor.setColorFilter(colorFilter);
        this.pntGradient.setColorFilter(colorFilter);
        this.pntImage.setColorFilter(colorFilter);
        invalidate();
    }

    public void setUsedImage(CurrImage currImage) {
        this.usedImage = currImage;
    }

    public BackgroundImageHolder(Context context, AttributeSet attributeSet) {
        super(context, attributeSet);
        setLayerType(1, (Paint) null);
        this.pntColor = new Paint();
        Paint paint = new Paint(1);
        this.pntGradient = paint;
        paint.setDither(true);
        Paint paint2 = new Paint(1);
        this.pntImage = paint2;
        paint2.setFilterBitmap(true);
        Paint paint3 = new Paint(1);
        this.pntImageCircle = paint3;
        paint3.setFilterBitmap(true);
    }

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        super.onDraw(canvas);
        if (isInEditMode()) {
            canvas.drawColor(Color.parseColor("#f44336"));
            return;
        }
        if (this.usedImage.shouldUnloadBitmap) {
            this.currBitmap = null;
            this.usedImage.shouldUnloadBitmap = false;
        }
        if (this.usedImage.getType() == 1) {
            this.currBitmap = null;
            this.pntColor.setColor(this.usedImage.getCurrColor());
            canvas.drawRect(this.bounds, this.pntColor);
        } else if (this.usedImage.getType() == 2) {
            this.currBitmap = null;
            this.pntGradient.setShader(this.usedImage.getCurrGradient().getShader(this.bounds));
            canvas.drawRect(this.bounds, this.pntGradient);
        } else if (this.usedImage.getType() == 4) {
            if (this.currBitmap == null) {
                loadBitmap();
            }
            if (this.currBitmap != null) {
                canvas.save();
                float f = -1.0f;
                float f2 = this.usedImage.isFlipH() ? -1.0f : 1.0f;
                if (!this.usedImage.isFlipV()) {
                    f = 1.0f;
                }
                canvas.scale(f2, f, this.bounds.exactCenterX(), this.bounds.exactCenterY());
                canvas.rotate((float) this.usedImage.getRotation(), this.bounds.exactCenterX(), this.bounds.exactCenterY());
                canvas.drawBitmap(this.currBitmap, absolutePortion(flipPortion(this.usedImage.getBitmapPortion(), this.usedImage.isFlipH(), this.usedImage.isFlipV()), this.currBitmap.getWidth(), this.currBitmap.getHeight()), rotateRect(this.bounds, this.usedImage.getRotation()), this.pntImage);
                this.pntImageCircle.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
                if (this.usedImage.isCircular()) {
                    canvas.drawPath(getOvalPath(rotateRect(this.bounds, this.usedImage.getRotation())), this.pntImageCircle);
                }
                canvas.restore();
            }
        }
        if (this.renderMode) {
            this.currBitmap = null;
        }
    }

    /* access modifiers changed from: package-private */
    public Path getOvalPath(RectF rectF) {
        Path path = new Path();
        path.addRect(rectF, Path.Direction.CW);
        path.addOval(new RectF((float) ((int) Math.ceil((double) rectF.left)), (float) ((int) Math.ceil((double) rectF.top)), (float) ((int) Math.floor((double) rectF.right)), (float) ((int) Math.floor((double) rectF.bottom))), Path.Direction.CCW);
        return path;
    }

    /* access modifiers changed from: package-private */
    public Rect absolutePortion(RectF rectF, int i, int i2) {
        float f = (float) i;
        float f2 = (float) i2;
        return new Rect((int) ((rectF.left / 100.0f) * f), (int) ((rectF.top / 100.0f) * f2), (int) ((rectF.right / 100.0f) * f), (int) ((rectF.bottom / 100.0f) * f2));
    }

    /* access modifiers changed from: package-private */
    public RectF flipPortion(RectF rectF, boolean z, boolean z2) {
        return new RectF(z ? 100.0f - rectF.right : rectF.left, z2 ? 100.0f - rectF.bottom : rectF.top, z ? 100.0f - rectF.left : rectF.right, z2 ? 100.0f - rectF.top : rectF.bottom);
    }

    /* access modifiers changed from: package-private */
    public RectF rotateRect(Rect rect, int i) {
        RectF rectF = new RectF(rect);
        Matrix matrix = new Matrix();
        matrix.setRotate((float) i, rect.exactCenterX(), rect.exactCenterY());
        matrix.mapRect(rectF);
        return rectF;
    }

    /* access modifiers changed from: protected */
    public void onSizeChanged(int i, int i2, int i3, int i4) {
        super.onSizeChanged(i, i2, i3, i4);
        this.bounds.set(0, 0, i, i2);
    }

    private boolean calculateContrastColor(int i) {
        if (Color.alpha(i) == 0) {
            i = Color.rgb(0, 0, 0);
        }
        if ((((float) Color.red(i)) * 0.299f) + (((float) Color.green(i)) * 0.587f) + (((float) Color.blue(i)) * 0.114f) > 186.0f) {
            return true;
        }
        return false;
    }

    public boolean contrastColorIsDark() {
        int i;
        if (this.usedImage.getType() == 2) {
            try {
                i = this.usedImage.getCurrGradient().getColorAtTopLeft();
            } catch (Exception e) {
                e.printStackTrace();
                i = ViewCompat.MEASURED_STATE_MASK;
            }
            return calculateContrastColor(i);
        } else if (this.usedImage.getType() != 4) {
            return calculateContrastColor(this.usedImage.getCurrColor());
        } else {
            if (this.currBitmap == null) {
                loadBitmap();
            }
            Bitmap bitmap = this.currBitmap;
            if (bitmap != null) {
                try {
                    return calculateContrastColor(bitmap.getPixel(0, 0));
                } catch (Exception unused) {
                }
            }
            return false;
        }
    }

    public int getContrastColor() {
        return contrastColorIsDark() ? -12303292 : -1;
    }

    public void loadBitmap() {
        try {
            if (this.usedImage.getImageSource().checkValid()) {
                boolean z = this.renderMode;
                int width = (int) (((float) getWidth()) * getRenderScaleF());
                int height = (int) (((float) getHeight()) * getRenderScaleF());
                float f = 1.0f;
                if (this.usedImage.getImageSource().getSourceType() == ImageSource.SourceType.local_file) {
                    int[] dimensionsFromPath = commonFuncs.getDimensionsFromPath(this.usedImage.getImageSource().getPath());
                    int width2 = (int) (((float) dimensionsFromPath[0]) * (z ? this.usedImage.getBitmapPortion().width() / 100.0f : 1.0f));
                    float f2 = (float) dimensionsFromPath[1];
                    if (z) {
                        f = this.usedImage.getBitmapPortion().height() / 100.0f;
                    }
                    this.currBitmap = commonFuncs.getBitmapFromPath(this.usedImage.getImageSource().getPath(), commonFuncs.getInSampleSize(width2, (int) (f2 * f), width, height));
                } else if (this.usedImage.getImageSource().getSourceType() == ImageSource.SourceType.assets) {
                    int[] dimensionsFromAssets = commonFuncs.getDimensionsFromAssets(this.usedImage.getImageSource().getPath(), getContext());
                    int width3 = (int) (((float) dimensionsFromAssets[0]) * (z ? this.usedImage.getBitmapPortion().width() / 100.0f : 1.0f));
                    float f3 = (float) dimensionsFromAssets[1];
                    if (z) {
                        f = this.usedImage.getBitmapPortion().height() / 100.0f;
                    }
                    this.currBitmap = commonFuncs.loadBitmapFromAsset(getContext(), this.usedImage.getImageSource().getPath(), commonFuncs.getInSampleSize(width3, (int) (f3 * f), width, height));
                }
            }
        } catch (Exception e) {
            this.currBitmap = null;
            e.printStackTrace();
        }
    }

    private void unloadImage() {
        this.currBitmap = null;
    }

    public boolean hasTransparency() {
        Bitmap bitmap;
        if (this.usedImage.getType() == 1) {
            return Color.alpha(this.usedImage.getCurrColor()) != 255;
        }
        if (this.usedImage.getType() == 2) {
            return this.usedImage.getCurrGradient().hasAlpha();
        }
        if (this.usedImage.getType() == 4) {
            return this.usedImage.isCircular() || ((bitmap = this.currBitmap) != null && bitmap.hasAlpha());
        }
        return false;
    }

    public Bitmap getCurrentBitmap() {
        if (this.usedImage.getType() != 4 || this.currBitmap.getWidth() <= 0 || this.currBitmap.getHeight() <= 0) {
            return null;
        }
        return this.currBitmap;
    }

    public CurrImage getUsedImage() {
        return this.usedImage;
    }
}
