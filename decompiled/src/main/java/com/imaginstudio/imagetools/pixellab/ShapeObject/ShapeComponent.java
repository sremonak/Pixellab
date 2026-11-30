package com.imaginstudio.imagetools.pixellab.ShapeObject;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.BlurMaskFilter;
import android.graphics.Camera;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.EmbossMaskFilter;
import android.graphics.MaskFilter;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.PaintFlagsDrawFilter;
import android.graphics.Path;
import android.graphics.Point;
import android.graphics.PointF;
import android.graphics.PorterDuff;
import android.graphics.PorterDuffColorFilter;
import android.graphics.PorterDuffXfermode;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.os.Build;
import android.os.Bundle;
import androidx.core.internal.view.SupportMenu;
import androidx.core.view.ViewCompat;
import com.imaginstudio.imagetools.pixellab.AbstractComponent;
import com.imaginstudio.imagetools.pixellab.CustomMotionEvent;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.Image.CropInfo;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.widgets.ImageEraseView;
import com.imaginstudio.imagetools.pixellab.effects.ColorFilterGenerator;
import java.io.IOException;
import java.io.InputStream;
import java.util.ArrayList;
import java.util.Iterator;

public class ShapeComponent extends AbstractComponent {
    private static final int DRAGGING_HANDLE_HEIGHTOR = 3;
    private static final int DRAGGING_HANDLE_RESIZOR = 0;
    private static final int DRAGGING_HANDLE_ROTATE = 5;
    private static final int DRAGGING_HANDLE_WIDTHOR = 2;
    private static final int DRAGGING_WHOLE = 4;
    public static final int FILL_TYPE_COLOR = 1;
    public static final int FILL_TYPE_GRADIENT = 2;
    public static int SHAPE_TYPE_ARROW = 6;
    public static int SHAPE_TYPE_BEZIER = 4;
    public static int SHAPE_TYPE_DRAWING = 3;
    public static int SHAPE_TYPE_GALLERY = 2;
    public static int SHAPE_TYPE_SHAPE = 5;
    public static int SHAPE_TYPE_STICKER = 1;
    public static final int threeD_TYPE_OBLIQUE = 3;
    public static final int threeD_TYPE_PERSPECTIVE = 1;
    private int EmbossAmbient = 70;
    private int EmbossBevel = 40;
    private boolean EmbossEnabled = false;
    private int EmbossHardness = 20;
    private int EmbossIntensity = 80;
    private int EmbossLightAngle = 90;
    private int RotationX = 0;
    private int RotationY = 0;
    OnSelectEventListener_shape SelectListener;
    Rect absoluteRegion;
    public int angle;
    public Bundle arrowDataBundle = null;
    public int assigned_id_shape;
    public Bundle bezierMaskBundle = null;
    public boolean bezierMaskEnabled = false;
    public boolean bezierMaskIn = true;
    private ArrayList<Path> bezierMaskPath = null;
    private RectF bezierMaskRect = new RectF();
    public Bundle bezierShapeBundle = null;
    float bigBallRadius = commonFuncs.dpToPx(10);
    private int bitmapInRotation = 0;
    private RectF bitmapPortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
    private Bitmap bitmap_3d_cache = null;
    private Bitmap bitmap_cache = null;
    private Bitmap bitmap_emboss = null;
    private Bitmap bitmap_inner_shadow = null;
    private Bitmap bitmap_shadow = null;
    private Bitmap bitmap_stroke = null;
    private BmpPathMasks bmpMasks;
    RectF bmpRegion;
    RectF boundsToDraw;
    int brightness = 0;
    private boolean circularCrop = false;
    int colorOverlayColor = SupportMenu.CATEGORY_MASK;
    boolean colorOverlayEnabled = false;
    int colorOverlayFillType = 1;
    GradientMaker.GradientFill colorOverlayGradient = new GradientMaker.GradientFill();
    int contrast = 0;
    Bitmap currBitmap;
    private ColorFilter currColorFilter;
    float dX;
    float dY;
    private int dragID = -1;
    private boolean flipHor = false;
    private boolean flipVer = false;
    private final float floatPrecision = 1000.0f;
    private boolean frozen;
    public float height_f = 300.0f;
    PointF heightor = new PointF();
    private boolean hidden = false;
    int hue = 0;
    ImageSource imgSource = new ImageSource();
    private boolean isSelected = true;
    private OnShapeNotifyLayers layersListener;
    private boolean locked = false;
    private Matrix mMatrix = new Matrix();
    private int min_height = 1;
    private int min_width = 1;
    private boolean need_redraw = true;
    int oldAngle;
    float oldHeight;
    float oldPosX;
    float oldPosY;
    float oldWidth;
    Paint paint = new Paint(1);
    Paint paintHandleRotate = new Paint(1);
    Paint paintHandleRotateBorder = new Paint(1);
    Paint paintHandles = new Paint(1);
    Paint paintHandlesBorder = new Paint(1);
    Paint paintHandlesHighlight = new Paint(1);
    Paint paintSelected = new Paint(1);
    Paint paintSelectedBorder = new Paint(1);
    private boolean perspectiveEnabled = false;
    public PointF perspectivePoint1 = new PointF(0.0f, 0.0f);
    public PointF perspectivePoint2 = new PointF(1.0f, 0.0f);
    public PointF perspectivePoint3 = new PointF(1.0f, 1.0f);
    public PointF perspectivePoint4 = new PointF(0.0f, 1.0f);
    float previousX;
    float previousY;
    public String reference = "0";
    private int removeColorBlur = 0;
    private ArrayList<ColorTolerance> removeColorColors = new ArrayList<>();
    private boolean removeColorEnabled = false;
    boolean renderMode = false;
    float renderScaleF = 1.0f;
    PointF resizor = new PointF();
    PointF rotator = new PointF();
    int saturation = 0;
    private int shadow_color = ViewCompat.MEASURED_STATE_MASK;
    private int shadow_dx = 0;
    private int shadow_dy = 0;
    private Boolean shadow_enabled = false;
    private int shadow_inner_color = ViewCompat.MEASURED_STATE_MASK;
    private int shadow_inner_dx = 0;
    private int shadow_inner_dy = 0;
    private Boolean shadow_inner_enabled = false;
    private int shadow_inner_radius = 10;
    private int shadow_padding = 0;
    private float shadow_radius = 10.0f;
    public Bundle shapeDataBundle = null;
    private int shapeOpacity = 100;
    private boolean shapeOpacityShadowInclude = false;
    int shapeType = SHAPE_TYPE_STICKER;
    float smallBallRadius = commonFuncs.dpToPx(4);
    private int strokeColor = -1;
    private boolean strokeEnabled = false;
    private int strokeRadius = 2;
    private boolean tempDisable3DRots;
    private boolean tempDisablePerspective;
    private boolean tempDisableRot;
    private Bitmap textureBmb = null;
    boolean textureFlipH = false;
    boolean textureFlipV = false;
    int textureInRot = 0;
    private boolean textureMaintainAspect = false;
    RectF texturePortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
    private int textureScale = 10;
    private ImageSource textureSrc = new ImageSource();
    int threeDDepth = 25;
    boolean threeDDepthColorAutomatic = true;
    int threeDDepthColorFill = -16776961;
    int threeDDepthDarken = 30;
    int threeDDepthFillType = 1;
    GradientMaker.GradientFill threeDDepthGradientFill = new GradientMaker.GradientFill();
    boolean threeDEnabled = false;
    boolean threeDLightingEnabled = true;
    int threeDLightingIntensity = 80;
    int threeDLightingShadow = 10;
    int threeDLightingSpecularHardness = 80;
    int threeDObliqueAngle = 45;
    int threeDQuality = 1;
    boolean threeDStokeInclude = true;
    int threeDViewType = 1;
    Canvas tmpCanvas = new Canvas();
    private boolean tmpHidden = false;
    float[] tmpPointPost = new float[2];
    float[] tmpPointPre = new float[2];
    public float width_f = 300.0f;
    PointF widthor = new PointF();

    public interface OnSelectEventListener_shape {
        void onEvent_SelectShape(int i);

        void onEvent_ShapeGeometryChanged(Bundle bundle, String str);
    }

    public interface OnShapeNotifyLayers {
        void imageChanged(boolean z);

        void selectionChanged(boolean z);
    }

    private int colorDist(int i, int i2, int i3, int i4, int i5, int i6) {
        double d = (double) i;
        double d2 = (double) i2;
        double d3 = (double) i3;
        double d4 = (double) i4;
        double d5 = (double) i5;
        double d6 = (double) i6;
        int i7 = (int) ((d4 * 0.299d) + (0.587d * d5) + (0.114d * d6));
        float f = (float) (((int) (((d * 0.299d) + (d2 * 0.587d)) + (d3 * 0.114d))) - i7);
        float f2 = 1.4f * f * f;
        float f3 = (float) (((int) (((128.0d - (d * 0.169d)) - (d2 * 0.331d)) + (d3 * 0.5d))) - ((int) (((128.0d - (0.169d * d4)) - (0.331d * d5)) + (d6 * 0.5d))));
        double d7 = (double) (((int) ((((d * 0.5d) + 128.0d) - (d2 * 0.419d)) - (d3 * 0.081d))) - ((int) ((((d4 * 0.5d) + 128.0d) - (d5 * 0.419d)) - (d6 * 0.081d))));
        return (int) (((double) (f2 + (0.8f * f3 * f3))) + (0.8d * d7 * d7));
    }

    private int colorDist2(int i, int i2, int i3, int i4, int i5, int i6) {
        float f = ((float) (i + i4)) / 2.0f;
        int i7 = i - i4;
        int i8 = i2 - i5;
        float f2 = (float) (i3 - i6);
        return (int) ((((f / 256.0f) + 2.0f) * ((float) (i7 * i7))) + ((float) (i8 * i8 * 4)) + ((((255.0f - f) / 256.0f) + 2.0f) * f2 * f2));
    }

    private void invalidateParent() {
    }

    public void setRenderMode(boolean z, float f) {
        this.renderMode = z;
        this.renderScaleF = f;
        unloadBitmaps();
        this.need_redraw = true;
    }

    public Bitmap getCurrBitmap() {
        return this.currBitmap;
    }

    public void relativeScale(float f) {
        setDims(this.width_f * f, this.height_f * f);
    }

    public void setBmpPathMasks(BmpPathMasks bmpPathMasks) {
        if (bmpPathMasks == null || bmpPathMasks.isEmpty()) {
            bmpPathMasks = null;
        }
        this.bmpMasks = bmpPathMasks;
        fullRedraw();
    }

    public BmpPathMasks getBmpPathMasks() {
        BmpPathMasks bmpPathMasks = this.bmpMasks;
        if (bmpPathMasks != null) {
            return bmpPathMasks.copy();
        }
        return null;
    }

    public RectF getBoundsRect() {
        return new RectF(getX(), getY(), getX() + this.width_f, getY() + this.height_f);
    }

    public void setArrowData(Bundle bundle) {
        this.arrowDataBundle = bundle;
    }

    public void setLayersListener(OnShapeNotifyLayers onShapeNotifyLayers) {
        this.layersListener = onShapeNotifyLayers;
    }

    public boolean isFlipHor() {
        return this.flipHor;
    }

    public void setFlipHor(boolean z) {
        this.flipHor = z;
        fullRedraw();
    }

    public boolean isFlipVer() {
        return this.flipVer;
    }

    public void setFlipVer(boolean z) {
        this.flipVer = z;
        fullRedraw();
    }

    public int getThreeDDepth() {
        return this.threeDDepth;
    }

    public boolean isThreeDDepthColorAutomatic() {
        return this.threeDDepthColorAutomatic;
    }

    public int getThreeDDepthColorFill() {
        return this.threeDDepthColorFill;
    }

    public int getThreeDDepthDarken() {
        return this.threeDDepthDarken;
    }

    public int getThreeDDepthFillType() {
        return this.threeDDepthFillType;
    }

    public boolean isThreeDEnabled() {
        return this.threeDEnabled;
    }

    public boolean isThreeDLightingEnabled() {
        return this.threeDLightingEnabled;
    }

    public int getThreeDLightingSpecularHardness() {
        return this.threeDLightingSpecularHardness;
    }

    public int getThreeDLightingIntensity() {
        return this.threeDLightingIntensity;
    }

    public int getThreeDLightingShadow() {
        return this.threeDLightingShadow;
    }

    public int getThreeDQuality() {
        return this.threeDQuality;
    }

    public boolean isThreeDStokeInclude() {
        return this.threeDStokeInclude;
    }

    public int getThreeDObliqueAngle() {
        return this.threeDObliqueAngle;
    }

    public void set3dObliqueAngle(int i) {
        this.threeDObliqueAngle = i;
        fullRedraw();
    }

    public int getThreeDViewType() {
        return this.threeDViewType;
    }

    public GradientMaker.GradientFill getThreeDDepthGradientFill() {
        return this.threeDDepthGradientFill;
    }

    public void freezeFullRedraw() {
        this.frozen = true;
    }

    public void UnFreezeFullRedraw() {
        this.frozen = false;
        requestLayout();
        fullRedraw();
    }

    public void set3dViewType(int i) {
        this.threeDViewType = i;
        fullRedraw();
    }

    public void set3dEnabled(boolean z) {
        this.threeDEnabled = z;
        fullRedraw();
    }

    public void set3dLighting(boolean z, int i, int i2, int i3, int i4) {
        this.threeDLightingEnabled = z;
        this.EmbossLightAngle = i;
        this.threeDLightingIntensity = i2;
        this.threeDLightingShadow = i3;
        this.threeDLightingSpecularHardness = i4;
        fullRedraw();
    }

    public void set3dDepthColor(int i, int i2, GradientMaker.GradientFill gradientFill, boolean z) {
        this.threeDDepthFillType = i;
        this.threeDDepthColorFill = i2;
        this.threeDDepthGradientFill = gradientFill;
        this.threeDDepthColorAutomatic = z;
        fullRedraw();
    }

    public void set3dDepth(int i, int i2, int i3, boolean z) {
        this.threeDDepth = i;
        this.threeDDepthDarken = i2;
        this.threeDQuality = i3;
        this.threeDStokeInclude = z;
        fullRedraw();
    }

    private void loadTexture() {
        if (this.textureSrc.getSourceType() == ImageSource.SourceType.local_file) {
            try {
                int[] dimensionsFromPath = commonFuncs.getDimensionsFromPath(this.textureSrc.getPath());
                float f = 1.0f;
                dimensionsFromPath[0] = (int) (((float) dimensionsFromPath[0]) * (this.renderMode ? this.texturePortion.width() / 100.0f : 1.0f));
                float f2 = (float) dimensionsFromPath[1];
                if (this.renderMode) {
                    f = this.texturePortion.height() / 100.0f;
                }
                int i = (int) (f2 * f);
                dimensionsFromPath[1] = i;
                this.textureBmb = commonFuncs.cropRotBitmap(commonFuncs.getBitmapFromPath(this.textureSrc.getPath(), commonFuncs.getInSampleSize(dimensionsFromPath[0], i, (int) (this.width_f * getRenderScaleF()), (int) (this.height_f * getRenderScaleF()))), this.texturePortion, this.textureInRot, this.textureFlipH, this.textureFlipV);
            } catch (Exception unused) {
                this.textureBmb = null;
            }
        }
    }

    public void setTextureScale(int i) {
        this.textureScale = i;
        fullRedraw();
    }

    public void setTextureMaintainAspect(boolean z) {
        this.textureMaintainAspect = z;
        fullRedraw();
    }

    public int getTextureScale() {
        return this.textureScale;
    }

    public boolean isTextureMaintainAspect() {
        return this.textureMaintainAspect;
    }

    public ImageSource getTextureSrc() {
        return this.textureSrc.copy();
    }

    public void setNewTextureSrc(ImageSource imageSource, int i, RectF rectF, boolean z, boolean z2) {
        this.textureSrc = imageSource;
        this.textureInRot = i;
        this.texturePortion = rectF;
        this.textureFlipH = z;
        this.textureFlipV = z2;
        this.textureScale = 10;
        this.textureMaintainAspect = false;
        this.textureBmb = null;
        fullRedraw();
    }

    public void removeTexture() {
        this.textureBmb = null;
        this.textureSrc = new ImageSource();
        fullRedraw();
    }

    public int getBrightness() {
        return this.brightness;
    }

    public int getContrast() {
        return this.contrast;
    }

    public int getSaturation() {
        return this.saturation;
    }

    public int getHue() {
        return this.hue;
    }

    public void setEffects(int i, int i2, int i3, int i4) {
        this.brightness = i3;
        this.contrast = i4;
        this.saturation = i2;
        this.hue = i;
        applyEffects();
    }

    public void applyEffects() {
        int i = this.brightness;
        if (i == 0 && this.contrast == 0 && this.saturation == 0 && this.hue == 0) {
            this.currColorFilter = null;
        } else {
            this.currColorFilter = ColorFilterGenerator.adjustColor(i, this.contrast, this.saturation, this.hue);
        }
        fullRedraw();
    }

    public ArrayList<ColorTolerance> getRemoveColorsTolerances(boolean z) {
        if (!z) {
            return this.removeColorColors;
        }
        ArrayList<ColorTolerance> arrayList = new ArrayList<>(this.removeColorColors.size());
        Iterator<ColorTolerance> it = this.removeColorColors.iterator();
        while (it.hasNext()) {
            arrayList.add(it.next().copy());
        }
        return arrayList;
    }

    public void setRemoveColorOptions(boolean z, int i, ArrayList<ColorTolerance> arrayList) {
        this.removeColorEnabled = z;
        this.removeColorBlur = i;
        this.removeColorColors = arrayList;
        fullRedraw();
    }

    public void setRemoveColorOptionsPacked(boolean z, int i, ArrayList<String> arrayList) {
        this.removeColorEnabled = z;
        this.removeColorBlur = i;
        this.removeColorColors.clear();
        int i2 = 0;
        while (arrayList != null) {
            int i3 = i2 + 1;
            try {
                if (i3 >= arrayList.size()) {
                    break;
                }
                this.removeColorColors.add(new ColorTolerance(Integer.parseInt(arrayList.get(i2)), Integer.parseInt(arrayList.get(i3))));
                i2 += 2;
            } catch (Exception e) {
                e.printStackTrace();
            }
        }
        if (this.removeColorColors.isEmpty()) {
            this.removeColorColors.add(new ColorTolerance(-1, 100));
        }
        fullRedraw();
    }

    public boolean isRemoveColorEnabled() {
        return this.removeColorEnabled;
    }

    public void setRemoveColorEnabled(boolean z) {
        this.removeColorEnabled = z;
        fullRedraw();
    }

    public int getRemoveColorBlur() {
        return this.removeColorBlur;
    }

    public void setRemoveColorBlur(int i) {
        this.removeColorBlur = i;
        if (this.removeColorEnabled) {
            fullRedraw();
        }
    }

    public void setPerspectivePoints(PointF pointF, PointF pointF2, PointF pointF3, PointF pointF4) {
        this.perspectivePoint1.set(pointF.x, pointF.y);
        this.perspectivePoint2.set(pointF2.x, pointF2.y);
        this.perspectivePoint3.set(pointF3.x, pointF3.y);
        this.perspectivePoint4.set(pointF4.x, pointF4.y);
        invalidate();
    }

    public void restorePerspectivePoints() {
        this.perspectivePoint1.set(0.0f, 0.0f);
        this.perspectivePoint2.set(1.0f, 0.0f);
        this.perspectivePoint3.set(1.0f, 1.0f);
        this.perspectivePoint4.set(0.0f, 1.0f);
        invalidate();
    }

    public int getShapeOpacity() {
        return this.shapeOpacity;
    }

    public void setShapeOpacity(int i) {
        this.shapeOpacity = i;
        invalidate();
    }

    public boolean isShapeOpacityShadowInclude() {
        return this.shapeOpacityShadowInclude;
    }

    public void setShapeOpacityShadowInclude(boolean z) {
        this.shapeOpacityShadowInclude = z;
        invalidate();
    }

    private void applyAlphaToPaint(Paint paint2) {
        int i = this.shapeOpacity;
        if (i != 100) {
            paint2.setAlpha((int) ((((float) i) / 100.0f) * 255.0f));
        }
    }

    public boolean isPerspectiveEnabled() {
        return this.perspectiveEnabled;
    }

    public void setPerspectiveEnabled(boolean z) {
        this.perspectiveEnabled = z;
        invalidate();
    }

    public int getColorAt(int i, int i2) {
        if (!validImage(this.bitmap_cache)) {
            return 0;
        }
        Bitmap bitmap = this.bitmap_cache;
        return bitmap.getPixel(Math.min(i, bitmap.getWidth() - 1), Math.min(i2, this.bitmap_cache.getHeight() - 1));
    }

    public boolean getStrokeEnabled() {
        return this.strokeEnabled;
    }

    public int getStrokeColor() {
        return this.strokeColor;
    }

    public int getStrokeRadius() {
        return this.strokeRadius;
    }

    public void setStroke(boolean z, int i, int i2) {
        this.strokeEnabled = z;
        this.strokeRadius = i;
        this.strokeColor = i2;
        fullRedraw();
    }

    public ImageSource getImageSource() {
        return this.imgSource.copy();
    }

    public RectF getBitmapPortion(boolean z) {
        return z ? new RectF(this.bitmapPortion) : this.bitmapPortion;
    }

    public int getBitmapInRotation() {
        return this.bitmapInRotation;
    }

    public boolean isBitmapCircularCrop() {
        return this.circularCrop;
    }

    public void resetCropPortion() {
        this.bitmapPortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
    }

    /* access modifiers changed from: package-private */
    public int[] getCurrBitmapDimensions() {
        Bitmap bitmap = this.currBitmap;
        if (bitmap != null) {
            return new int[]{bitmap.getWidth(), this.currBitmap.getHeight()};
        }
        try {
            if (this.imgSource.getSourceType() != ImageSource.SourceType.assets) {
                return commonFuncs.getDimensionsFromPath(this.imgSource.getPath());
            }
            String path = this.imgSource.getPath();
            if (this.imgSource.isAssetFolder()) {
                String[] list = getContext().getAssets().list(this.imgSource.getPath());
                path = path + "/" + list[0];
            }
            return commonFuncs.getDimensionsFromAssets(path, getContext());
        } catch (Exception unused) {
            return new int[]{1, 1};
        }
    }

    public void setCrop(RectF rectF, int i, boolean z, boolean z2, boolean z3) {
        int[] currBitmapDimensions = getCurrBitmapDimensions();
        boolean z4 = false;
        Rect absolutePortion = absolutePortion(rectF, currBitmapDimensions[0], currBitmapDimensions[1]);
        boolean z5 = (i / 90) % 2 != 0;
        if ((this.bitmapInRotation / 90) % 2 != 0) {
            z4 = true;
        }
        float f = !z4 ? this.width_f : this.height_f;
        float f2 = z4 ? this.width_f : this.height_f;
        float width = (float) absolutePortion.width();
        float height = (float) absolutePortion.height();
        float min = Math.min(f / width, f2 / height);
        this.width_f = Math.max(!z5 ? width * min : height * min, (float) this.min_width);
        this.height_f = Math.max(z5 ? width * min : height * min, (float) this.min_height);
        this.bitmapPortion = rectF;
        this.circularCrop = z;
        this.bitmapInRotation = i;
        this.flipHor = z2;
        this.flipVer = z3;
        fullRedraw();
        requestLayout();
    }

    public boolean compareCrop(RectF rectF, int i, boolean z, boolean z2, boolean z3) {
        return this.bitmapPortion.equals(rectF) && this.bitmapInRotation == i && isBitmapCircularCrop() == z && this.flipHor == z2 && this.flipVer == z3;
    }

    public float getZoomFactor() {
        return MainActivity.helperClass.getZoomFactor();
    }

    public void setTouchEventListener(OnSelectEventListener_shape onSelectEventListener_shape) {
        this.SelectListener = onSelectEventListener_shape;
    }

    public boolean isSelected() {
        return this.isSelected;
    }

    public void toggleSelect(boolean z) {
        if (this.isSelected != z) {
            this.isSelected = z;
            OnShapeNotifyLayers onShapeNotifyLayers = this.layersListener;
            if (onShapeNotifyLayers != null) {
                onShapeNotifyLayers.selectionChanged(z);
            }
            requestLayout();
            invalidate();
        }
    }

    public float getShapeHeight() {
        return this.height_f;
    }

    public float getShapeWidth() {
        return this.width_f;
    }

    public void hideTemp() {
        if (!this.hidden) {
            setHidden(true);
            this.tmpHidden = true;
        }
    }

    public void unhideTemp() {
        if (this.tmpHidden) {
            setHidden(false);
            this.tmpHidden = false;
        }
    }

    public void setHidden(boolean z) {
        boolean z2 = this.hidden;
        this.hidden = z;
        if (z2 != z) {
            invalidate();
        }
    }

    public void setLocked(boolean z) {
        boolean z2 = this.hidden;
        this.locked = z;
        if (z2 != z) {
            invalidate();
        }
    }

    public boolean isHidden() {
        return this.hidden;
    }

    public boolean isLocked() {
        return this.locked;
    }

    private void init() {
        this.removeColorColors.add(new ColorTolerance(-1, 100));
        this.paintSelected.setColor(-1);
        this.paintSelected.setStyle(Paint.Style.STROKE);
        this.paintSelected.setStrokeWidth(commonFuncs.dpToPx(1));
        this.paintSelectedBorder.setColor(Color.argb(70, 0, 0, 0));
        this.paintSelectedBorder.setStyle(Paint.Style.STROKE);
        this.paintSelectedBorder.setStrokeWidth(commonFuncs.dpToPx(2));
        this.paintHandles.setColor(-1);
        this.paintHandlesBorder.setColor(Color.argb(60, 0, 0, 0));
        this.paintHandlesBorder.setStyle(Paint.Style.FILL_AND_STROKE);
        this.paintHandlesBorder.setStrokeWidth(commonFuncs.dpToPx(1));
        this.paintHandlesHighlight.setColor(Color.parseColor("#4db8f3"));
        this.paintHandleRotate.setColor(this.paintHandles.getColor());
        this.paintHandleRotate.setStyle(Paint.Style.STROKE);
        this.paintHandleRotate.setStrokeWidth(commonFuncs.dpToPx(3));
        this.paintHandleRotate.setStrokeJoin(Paint.Join.ROUND);
        this.paintHandleRotate.setStrokeCap(Paint.Cap.ROUND);
        this.paintHandleRotateBorder.set(this.paintHandleRotate);
        this.paintHandleRotateBorder.setStrokeWidth(commonFuncs.dpToPx(4));
        this.paintHandleRotateBorder.setColor(this.paintHandlesBorder.getColor());
    }

    public ShapeComponent(Context context, int i, ImageSource imageSource, float f, float f2, String str) {
        super(context);
        init();
        this.reference = str;
        this.shapeType = i;
        this.imgSource = imageSource;
        setWillNotDraw(false);
        setDrawingCacheEnabled(false);
        this.width_f = f;
        this.height_f = f2;
        this.currBitmap = null;
    }

    public ShapeComponent(Context context, Bundle bundle, boolean z, String str) {
        super(context);
        init();
        if (z || bundle.getString(appStateConstants.SHAPE_REFERENCE) == null) {
            this.reference = str;
        } else {
            this.reference = bundle.getString(appStateConstants.SHAPE_REFERENCE);
        }
        setWillNotDraw(false);
        setDrawingCacheEnabled(false);
        this.mMatrix = new Matrix();
        applyBundle(bundle, z);
    }

    public void editSrc(int i, ImageSource imageSource, boolean z, float f, float f2) {
        this.shapeType = i;
        this.imgSource = imageSource;
        this.bitmapPortion = new RectF(0.0f, 0.0f, 100.0f, 100.0f);
        this.circularCrop = false;
        this.currBitmap = null;
        this.bmpMasks = null;
        if (z) {
            this.width_f = Math.max(f, (float) this.min_width);
            this.height_f = Math.max(f2, (float) this.min_height);
            requestLayout();
        }
        fullRedraw();
    }

    public int getColorOverlayColor() {
        return this.colorOverlayColor;
    }

    public int getColorOverlayFillType() {
        return this.colorOverlayFillType;
    }

    public GradientMaker.GradientFill getColorOverlayGradient() {
        return this.colorOverlayGradient;
    }

    public void setColorOverlay(boolean z, int i, int i2, GradientMaker.GradientFill gradientFill) {
        this.colorOverlayEnabled = z;
        this.colorOverlayColor = i2;
        this.colorOverlayFillType = i;
        this.colorOverlayGradient = gradientFill;
        fullRedraw();
    }

    public void setColorOverlayEnabled(boolean z) {
        this.colorOverlayEnabled = z;
        fullRedraw();
    }

    public boolean isColorOverlayEnabled() {
        return this.colorOverlayEnabled;
    }

    public int getShadowColor() {
        return this.shadow_color;
    }

    public boolean getShadowEnabled() {
        return this.shadow_enabled.booleanValue();
    }

    public int getShadow_dy() {
        return this.shadow_dy;
    }

    public int getShadow_radius() {
        return (int) this.shadow_radius;
    }

    public int getShadow_dx() {
        return this.shadow_dx;
    }

    public void setShadow(boolean z, float f, int i, int i2, int i3) {
        this.shadow_enabled = Boolean.valueOf(z);
        if (z) {
            this.shadow_radius = f;
            this.shadow_color = i3;
            this.shadow_dx = i;
            this.shadow_dy = i2;
            this.shadow_padding = (int) Math.ceil((double) f);
        }
        fullRedraw();
    }

    public int getInnerShadowColor() {
        return this.shadow_inner_color;
    }

    public boolean getInnerShadowEnabled() {
        return this.shadow_inner_enabled.booleanValue();
    }

    public int getInnerShadow_dy() {
        return this.shadow_inner_dy;
    }

    public int getInnerShadow_radius() {
        return this.shadow_inner_radius;
    }

    public int getInnerShadow_dx() {
        return this.shadow_inner_dx;
    }

    public void setInnerShadow(boolean z, int i, int i2, int i3, int i4) {
        this.shadow_inner_enabled = Boolean.valueOf(z);
        if (z) {
            this.shadow_inner_radius = i;
            this.shadow_inner_color = i4;
            this.shadow_inner_dx = i2;
            this.shadow_inner_dy = i3;
        }
        fullRedraw();
    }

    public void rotateShape(int i) {
        rotateShape((float) i, false);
    }

    private void rotateShape(float f, boolean z) {
        int normalizeAngle = commonFuncs.normalizeAngle(f);
        this.angle = normalizeAngle;
        if (z) {
            normalizeAngle = snapAngle(normalizeAngle);
        }
        this.angle = normalizeAngle;
        int i = this.tempDisableRot ? 0 : normalizeAngle;
        this.angle = i;
        setRotation((float) i);
        this.angle = normalizeAngle;
        if (z && this.rotationListener != null) {
            this.rotationListener.rotated(this.angle);
        }
    }

    private void updateHandlePos() {
        this.resizor.x = this.width_f;
        this.resizor.y = this.height_f;
        this.rotator.x = 0.0f - (getBigRadius() * 0.3f);
        this.rotator.y = this.height_f + (getBigRadius() * 0.3f);
        this.widthor.x = this.width_f;
        this.widthor.y = this.height_f / 2.0f;
        this.heightor.x = this.width_f / 2.0f;
        this.heightor.y = this.height_f;
    }

    /* access modifiers changed from: package-private */
    public float getBigRadius() {
        float max = Math.max(this.width_f, this.height_f);
        float f = this.bigBallRadius;
        return max > 2.0f * f ? f : max * 0.3f;
    }

    /* access modifiers changed from: package-private */
    public boolean enoughRoomWidthor() {
        return this.height_f >= this.bigBallRadius * 3.0f;
    }

    /* access modifiers changed from: package-private */
    public boolean enoughRoomHeightor() {
        return this.width_f >= this.bigBallRadius * 3.0f;
    }

    /* access modifiers changed from: protected */
    public void onMeasure(int i, int i2) {
        setMeasuredDimension((int) Math.max((float) this.min_width, this.width_f), (int) Math.max((float) this.min_height, this.height_f));
    }

    public void selectMe() {
        OnSelectEventListener_shape onSelectEventListener_shape = this.SelectListener;
        if (onSelectEventListener_shape != null && !this.isSelected) {
            onSelectEventListener_shape.onEvent_SelectShape(this.assigned_id_shape);
        }
    }

    /* JADX WARNING: Code restructure failed: missing block: B:10:0x0034, code lost:
        if (r6 != 3) goto L_0x0295;
     */
    public boolean OnCustomTouchEvent(CustomMotionEvent customMotionEvent) {
        if (!this.locked && (!isHidden() || this.isSelected)) {
            float rawX = customMotionEvent.getRawX();
            float rawY = customMotionEvent.getRawY();
            float relX = customMotionEvent.getRelX();
            float relY = customMotionEvent.getRelY();
            int actionMasked = customMotionEvent.getActionMasked();
            if (actionMasked != 0) {
                if (actionMasked != 1) {
                    if (actionMasked == 2) {
                        if (this.dragID != 5 && this.angle == 0) {
                            relX = MainActivity.helperClass.snapPosX(relX + getX(), false) - getX();
                        }
                        float f = relX;
                        if (this.dragID != 5 && this.angle == 0) {
                            relY = MainActivity.helperClass.snapPosY(relY + getY(), false) - getY();
                        }
                        float f2 = relY;
                        int i = this.dragID;
                        if (i == 4) {
                            this.dX = (rawX - this.previousX) / getZoomFactor();
                            this.dY = (rawY - this.previousY) / getZoomFactor();
                            this.previousX = rawX;
                            this.previousY = rawY;
                            setX(MainActivity.helperClass.snapPosX(getX() + this.dX, this.width_f * 0.5f, true));
                            setY(MainActivity.helperClass.snapPosY(getY() + this.dY, this.height_f * 0.5f, true));
                        } else if (i == 5) {
                            float angleThreePoints = commonFuncs.getAngleThreePoints(this.rotator.x, this.rotator.y, this.width_f / 2.0f, this.height_f / 2.0f, f, f2);
                            if (Math.abs(angleThreePoints) >= 1.0f) {
                                rotateShape(((float) this.angle) - angleThreePoints, true);
                            }
                        } else {
                            float f3 = f;
                            float f4 = f2;
                            commonFuncs.rotateAroundFloat(0.0f, 0.0f, this.width_f * 0.5f, this.height_f * 0.5f, this.angle, this.tmpPointPre);
                            int i2 = this.dragID;
                            if (i2 == 0) {
                                float max = Math.max((float) this.min_width, f3);
                                float max2 = Math.max((float) this.min_height, f4);
                                float f5 = this.width_f;
                                float f6 = this.height_f;
                                float f7 = max / max2 > f5 / f6 ? max2 / f6 : max / f5;
                                this.width_f = Math.max(f5 * f7, (float) this.min_width);
                                this.height_f = Math.max(this.height_f * f7, (float) this.min_height);
                            } else if (i2 == 2) {
                                this.width_f = Math.max((float) this.min_width, f3);
                            } else if (i2 == 3) {
                                this.height_f = Math.max((float) this.min_height, f4);
                            }
                            requestLayout();
                            fullRedraw();
                            commonFuncs.rotateAroundFloat(0.0f, 0.0f, this.width_f * 0.5f, this.height_f * 0.5f, this.angle, this.tmpPointPost);
                            setX(getX() + (this.tmpPointPre[0] - this.tmpPointPost[0]));
                            setY(getY() + (this.tmpPointPre[1] - this.tmpPointPost[1]));
                        }
                    }
                }
                MainActivity.helperClass.motionActionUp();
                if (!(getX() == this.oldPosX && getY() == this.oldPosY && this.oldWidth == this.width_f && this.oldHeight == this.height_f && this.oldAngle == this.angle)) {
                    if (this.dragID != 5 || this.rotationListener == null) {
                        OnSelectEventListener_shape onSelectEventListener_shape = this.SelectListener;
                        if (onSelectEventListener_shape != null) {
                            onSelectEventListener_shape.onEvent_ShapeGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldWidth, this.oldHeight, this.oldAngle), this.reference);
                        }
                    } else {
                        this.rotationListener.rotated(this.angle);
                    }
                }
                this.dragID = -1;
                invalidate();
            } else {
                this.dX = 0.0f;
                this.dY = 0.0f;
                this.previousX = rawX;
                this.previousY = rawY;
                float bigRadius = getBigRadius();
                this.oldPosX = getX();
                this.oldPosY = getY();
                float f8 = this.width_f;
                this.oldWidth = f8;
                float f9 = this.height_f;
                this.oldHeight = f9;
                this.oldAngle = this.angle;
                boolean z = relX <= f8 && relY <= f9 && relY >= 0.0f && relX >= 0.0f;
                if (!this.isSelected && !z) {
                    return false;
                }
                float dist = dist(relX, relY, this.resizor);
                if (dist <= bigRadius) {
                    this.dragID = 0;
                } else {
                    float dist2 = dist(relX, relY, this.widthor);
                    if (dist2 > bigRadius || !enoughRoomWidthor()) {
                        float dist3 = dist(relX, relY, this.heightor);
                        if (dist3 <= bigRadius && enoughRoomHeightor()) {
                            this.dragID = 3;
                        } else if (z) {
                            this.dragID = 4;
                        } else {
                            float f10 = bigRadius * 2.0f;
                            if (dist <= f10) {
                                this.dragID = 0;
                            } else if (enoughRoomWidthor() && dist2 <= f10) {
                                this.dragID = 2;
                            } else if (enoughRoomHeightor() && dist3 <= f10) {
                                this.dragID = 3;
                            } else if (dist(relX, relY, this.rotator) <= f10) {
                                this.dragID = 5;
                            }
                        }
                    } else {
                        this.dragID = 2;
                    }
                }
                OnSelectEventListener_shape onSelectEventListener_shape2 = this.SelectListener;
                if (onSelectEventListener_shape2 != null && !this.isSelected) {
                    onSelectEventListener_shape2.onEvent_SelectShape(this.assigned_id_shape);
                }
                invalidate();
            }
            return true;
        }
        return false;
    }

    public void setBezierMaskEnabled(boolean z) {
        if (this.bezierMaskEnabled != z) {
            this.bezierMaskEnabled = z;
            fullRedraw();
        }
    }

    public boolean isBezierMaskIn() {
        return this.bezierMaskIn;
    }

    public boolean isBezierMaskEnabled() {
        return this.bezierMaskEnabled;
    }

    public void setBezierMaskIn(boolean z) {
        if (this.bezierMaskIn != z) {
            this.bezierMaskIn = z;
            fullRedraw();
        }
    }

    public void setBezierMaskPath(ArrayList<Path> arrayList) {
        this.bezierMaskPath = arrayList;
        this.bezierMaskRect.set(getX(), getY(), getX() + this.width_f, getY() + this.height_f);
        fullRedraw();
    }

    public void setBezierShapeData(Bundle bundle) {
        this.bezierShapeBundle = bundle;
    }

    public void setShapeData(Bundle bundle) {
        this.shapeDataBundle = bundle;
    }

    public void setBezierMaskBundle(Bundle bundle) {
        this.bezierMaskBundle = bundle;
    }

    private void recreateBezierMaskPath() {
        Bundle bundle = this.bezierMaskBundle;
        if (bundle != null && bundle.getStringArrayList(appStateConstants.BEZIER_CURVE_RECT) != null) {
            this.bezierMaskPath = new ArrayList<>();
            for (String str : this.bezierMaskBundle.keySet()) {
                ArrayList<String> stringArrayList = this.bezierMaskBundle.getStringArrayList(str);
                if (appStateConstants.BEZIER_CURVE_RECT.equals(str)) {
                    this.bezierMaskRect = commonFuncs.arrToRectF(stringArrayList);
                } else {
                    this.bezierMaskPath.add(customBezier.getPathFromStringArrayList(stringArrayList));
                }
            }
        }
    }

    public void fullRedraw() {
        this.need_redraw = true;
        invalidate();
    }

    /* access modifiers changed from: package-private */
    public float dist(float f, float f2, PointF pointF) {
        return (float) Math.sqrt((double) (((f - pointF.x) * (f - pointF.x)) + ((f2 - pointF.y) * (f2 - pointF.y))));
    }

    /* access modifiers changed from: protected */
    public void dispatchDraw(Canvas canvas) {
        canvas.setDrawFilter(new PaintFlagsDrawFilter(1, 1));
        super.dispatchDraw(canvas);
    }

    private void MakeTransparent(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[(width * height)];
        bitmap.getPixels(iArr, 0, width, 0, 0, width, height);
        for (int i = 0; i < height; i++) {
            for (int i2 = 0; i2 < width; i2++) {
                int i3 = (i * width) + i2;
                int i4 = iArr[i3];
                ShapeComponent shapeComponent = this;
                Iterator<ColorTolerance> it = shapeComponent.removeColorColors.iterator();
                while (it.hasNext()) {
                    ColorTolerance next = it.next();
                    int red = Color.red(i4);
                    int green = Color.green(i4);
                    int i5 = red;
                    int blue = Color.blue(i4);
                    int alpha = Color.alpha(i4);
                    int red2 = Color.red(next.c);
                    int green2 = Color.green(next.c);
                    int blue2 = Color.blue(next.c);
                    int i6 = next.t * next.t;
                    int[] iArr2 = iArr;
                    int i7 = i5;
                    int i8 = alpha;
                    int colorDist2 = shapeComponent.colorDist2(i7, green, blue, red2, green2, blue2);
                    if (colorDist2 <= i6) {
                        i4 = Color.argb(Math.min((int) ((((float) colorDist2) / ((float) i6)) * 255.0f), i8), i7, green, blue);
                    }
                    shapeComponent = this;
                    iArr = iArr2;
                }
                iArr[i3] = i4;
            }
            int[] iArr3 = iArr;
        }
        int[] iArr4 = iArr;
        bitmap.setPixels(iArr, 0, width, 0, 0, width, height);
    }

    public Bitmap blurMask(Bitmap bitmap, int i) {
        Bitmap createBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Paint paint2 = new Paint(1);
        paint2.setAntiAlias(true);
        paint2.setDither(true);
        Canvas canvas = new Canvas();
        canvas.setBitmap(createBitmap);
        paint2.setMaskFilter(new BlurMaskFilter((float) i, BlurMaskFilter.Blur.NORMAL));
        canvas.drawBitmap(bitmap.extractAlpha(), 0.0f, 0.0f, paint2);
        paint2.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint2);
        return createBitmap;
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
    public RectF rotateRect(RectF rectF, int i) {
        RectF rectF2 = new RectF(rectF);
        Matrix matrix = new Matrix();
        matrix.setRotate((float) i, rectF.centerX(), rectF.centerY());
        matrix.mapRect(rectF2);
        return rectF2;
    }

    /* access modifiers changed from: package-private */
    public void unloadBitmaps() {
        this.textureBmb = null;
        this.bitmap_cache = null;
        this.bitmap_shadow = null;
        this.bitmap_inner_shadow = null;
        this.bitmap_emboss = null;
        this.bitmap_stroke = null;
        this.bitmap_3d_cache = null;
        this.currBitmap = null;
        this.need_redraw = true;
    }

    /* access modifiers changed from: protected */
    /* JADX WARNING: Removed duplicated region for block: B:100:0x045a  */
    /* JADX WARNING: Removed duplicated region for block: B:103:0x046b  */
    /* JADX WARNING: Removed duplicated region for block: B:55:0x0315  */
    /* JADX WARNING: Removed duplicated region for block: B:67:0x036c  */
    /* JADX WARNING: Removed duplicated region for block: B:68:0x0370  */
    /* JADX WARNING: Removed duplicated region for block: B:72:0x03ac  */
    /* JADX WARNING: Removed duplicated region for block: B:77:0x03ca  */
    /* JADX WARNING: Removed duplicated region for block: B:80:0x03de  */
    /* JADX WARNING: Removed duplicated region for block: B:88:0x0403  */
    /* JADX WARNING: Removed duplicated region for block: B:97:0x044a  */
    public void onDraw(Canvas canvas) {
        boolean z;
        int i;
        int i2;
        int i3;
        float f;
        float f2;
        int i4;
        int i5;
        float f3;
        float f4;
        float f5;
        Rect rect;
        RectF rectF;
        int i6;
        Bitmap bitmap;
        Canvas canvas2 = canvas;
        updateHandlePos();
        int max = Math.max(1, commonFuncs.dpToPxInt(this.threeDDepth));
        RectF rectF2 = new RectF(0.0f, 0.0f, this.width_f, this.height_f);
        canvas2.save();
        if (!this.perspectiveEnabled || this.tempDisablePerspective) {
            z = true;
            i2 = 2;
            i3 = 3;
            i = 0;
        } else {
            Matrix matrix = new Matrix();
            float f6 = this.width_f;
            float f7 = this.height_f;
            i3 = 3;
            i2 = 2;
            i = 0;
            z = true;
            matrix.setPolyToPoly(new float[]{0.0f, 0.0f, f6, 0.0f, f6, f7, 0.0f, f7}, 0, new float[]{this.perspectivePoint1.x * this.width_f, this.perspectivePoint1.y * this.height_f, this.perspectivePoint2.x * this.width_f, this.perspectivePoint2.y * this.height_f, this.perspectivePoint3.x * this.width_f, this.perspectivePoint3.y * this.height_f, this.perspectivePoint4.x * this.width_f, this.perspectivePoint4.y * this.height_f}, 0, 4);
            canvas2.concat(matrix);
        }
        Camera camera = new Camera();
        boolean z2 = z;
        camera.rotateY((float) clipAngle(this.RotationY, z2));
        camera.rotateX((float) clipAngle(this.RotationX, z2));
        Camera camera2 = new Camera();
        camera2.rotateY((float) clipAngle(this.RotationY, z2));
        camera2.rotateX((float) clipAngle(this.RotationX, z2));
        float f8 = (float) max;
        camera2.translate(0.0f, 0.0f, f8);
        canvas2.save();
        applyCamera(canvas2, camera);
        this.paint.setAntiAlias(z2);
        this.paint.setFilterBitmap(z2);
        this.paint.setDither(z2);
        this.paint.setStrokeJoin(Paint.Join.ROUND);
        this.paint.setStrokeWidth(1.0f);
        this.paint.setStyle(Paint.Style.STROKE);
        this.paint.setColor(Color.parseColor("#000000"));
        if (this.need_redraw && this.currBitmap == null) {
            loadResources();
        }
        if (validImage(this.currBitmap)) {
            if (!this.need_redraw || this.dragID != -1) {
                f = 1.0f;
            } else {
                this.bitmap_cache = Bitmap.createBitmap((int) (this.width_f * getRenderScaleF()), (int) (this.height_f * getRenderScaleF()), Bitmap.Config.ARGB_8888);
                Canvas canvas3 = new Canvas();
                this.tmpCanvas = canvas3;
                canvas3.setBitmap(this.bitmap_cache);
                this.tmpCanvas.save();
                this.tmpCanvas.scale(getRenderScaleF(), getRenderScaleF());
                this.paint.setFilterBitmap(true);
                this.paint.setDither(true);
                RectF rectF3 = new RectF(0.0f, 0.0f, this.width_f, this.height_f);
                this.boundsToDraw = rectF3;
                RectF rectF4 = this.bitmapPortion;
                this.bmpRegion = rotateRect(rectF3, this.bitmapInRotation);
                this.absoluteRegion = absolutePortion(rectF4, this.currBitmap.getWidth(), this.currBitmap.getHeight());
                this.tmpCanvas.save();
                this.tmpCanvas.scale(this.flipHor ? -1.0f : 1.0f, this.flipVer ? -1.0f : 1.0f, this.boundsToDraw.centerX(), this.boundsToDraw.centerY());
                this.tmpCanvas.rotate((float) this.bitmapInRotation, this.boundsToDraw.centerX(), this.boundsToDraw.centerY());
                this.paint.setColorFilter(this.currColorFilter);
                this.tmpCanvas.drawBitmap(this.currBitmap, this.absoluteRegion, this.bmpRegion, this.paint);
                this.paint.setColorFilter((ColorFilter) null);
                Paint paint2 = new Paint(1);
                paint2.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
                if (this.circularCrop) {
                    this.tmpCanvas.drawPath(getOvalPath(rotateRect(this.boundsToDraw, this.bitmapInRotation)), paint2);
                }
                if (this.bmpMasks != null) {
                    this.tmpCanvas.save();
                    this.tmpCanvas.translate(this.bmpRegion.left, this.bmpRegion.top);
                    this.tmpCanvas.scale(100.0f / rectF4.width(), 100.0f / rectF4.height());
                    this.tmpCanvas.translate((rectF4.left / 100.0f) * -1.0f * this.bmpRegion.width(), (rectF4.top / 100.0f) * -1.0f * this.bmpRegion.height());
                    Paint paint3 = new Paint(1);
                    paint3.setStyle(Paint.Style.STROKE);
                    ImageEraseView.drawMasks(this.tmpCanvas, paint3, this.bmpMasks, this.bmpRegion, (BitmapShader) null);
                    this.tmpCanvas.restore();
                }
                this.tmpCanvas.restore();
                if (this.bezierMaskEnabled) {
                    if (this.bezierMaskPath == null) {
                        recreateBezierMaskPath();
                    }
                    if (this.bezierMaskPath != null && commonFuncs.isValidRect(this.bezierMaskRect)) {
                        this.tmpCanvas.save();
                        this.tmpCanvas.scale(this.width_f / this.bezierMaskRect.width(), this.height_f / this.bezierMaskRect.height());
                        this.tmpCanvas.translate(-this.bezierMaskRect.left, -this.bezierMaskRect.top);
                        if (this.bezierMaskIn) {
                            Iterator<Path> it = this.bezierMaskPath.iterator();
                            while (it.hasNext()) {
                                this.tmpCanvas.drawPath(it.next(), paint2);
                            }
                            f = 1.0f;
                        } else {
                            f = 1.0f;
                            this.tmpCanvas.drawPath(commonFuncs.invertPath(this.bezierMaskPath, this.bezierMaskRect.left, this.bezierMaskRect.top, this.bezierMaskRect.right, this.bezierMaskRect.bottom), paint2);
                        }
                        this.tmpCanvas.restore();
                        this.tmpCanvas.restore();
                        if (this.renderMode) {
                            this.currBitmap = null;
                        }
                        if (this.textureSrc.checkValid() && this.textureBmb == null) {
                            loadTexture();
                        }
                        if (this.textureBmb != null && this.textureSrc.checkValid()) {
                            this.tmpCanvas.setBitmap((Bitmap) null);
                            this.tmpCanvas = new Canvas();
                            Bitmap extractAlpha = this.bitmap_cache.extractAlpha();
                            BitmapShader bitmapShader = new BitmapShader(this.textureBmb, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
                            Matrix matrix2 = new Matrix();
                            float width = this.width_f / ((float) this.textureBmb.getWidth());
                            float height = this.height_f / ((float) this.textureBmb.getHeight());
                            if (!this.textureMaintainAspect) {
                                matrix2.preScale(width, height);
                            } else {
                                matrix2.preScale(Math.min(width, height), Math.min(width, height));
                            }
                            float f9 = this.renderScaleF;
                            int i7 = this.textureScale;
                            matrix2.postScale((((float) i7) * f9) / 10.0f, (f9 * ((float) i7)) / 10.0f);
                            bitmapShader.setLocalMatrix(matrix2);
                            Paint paint4 = new Paint(this.paint);
                            paint4.setFilterBitmap(true);
                            paint4.setShader(bitmapShader);
                            this.tmpCanvas.setBitmap(this.bitmap_cache);
                            this.tmpCanvas.drawBitmap(extractAlpha, 0.0f, 0.0f, paint4);
                        }
                        if (this.removeColorEnabled) {
                            MakeTransparent(this.bitmap_cache);
                            int i8 = this.removeColorBlur;
                            if (i8 != 0) {
                                this.bitmap_cache = blurMask(this.bitmap_cache, (int) (((float) i8) * getRenderScaleF()));
                            }
                        }
                        if (getStrokeEnabled()) {
                            this.bitmap_stroke = updateStroke(this.bitmap_cache, getRenderScaleF());
                        }
                        if (this.shadow_enabled.booleanValue()) {
                            if (!getStrokeEnabled() || (bitmap = this.bitmap_stroke) == null) {
                                this.bitmap_shadow = updateShadow(this.bitmap_cache, getRenderScaleF());
                            } else {
                                this.bitmap_shadow = updateShadow(bitmap, getRenderScaleF());
                            }
                        }
                        if (this.colorOverlayEnabled) {
                            Paint paint5 = new Paint(1);
                            int i9 = i;
                            Rect rect2 = new Rect(i9, i9, this.bitmap_cache.getWidth(), this.bitmap_cache.getHeight());
                            int i10 = this.colorOverlayFillType;
                            if (i10 == 1) {
                                paint5.setColor(this.colorOverlayColor);
                            } else if (i10 == i2) {
                                paint5.setShader(this.colorOverlayGradient.getShader(rect2));
                            }
                            paint5.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_ATOP));
                            this.tmpCanvas.drawRect(rect2, paint5);
                        }
                        if (this.shadow_inner_enabled.booleanValue()) {
                            this.bitmap_inner_shadow = updateInnerShadow(this.bitmap_cache, getRenderScaleF());
                        }
                        if (this.EmbossEnabled) {
                            this.bitmap_emboss = EmbossImage(this.bitmap_cache, getRenderScaleF(), false);
                        }
                        if (this.threeDEnabled) {
                            this.bitmap_3d_cache = EmbossImage(this.bitmap_cache, getRenderScaleF(), true);
                        }
                        this.need_redraw = false;
                    }
                }
                f = 1.0f;
                try {
                    this.tmpCanvas.restore();
                } catch (IllegalStateException unused) {
                }
                if (this.renderMode) {
                }
                loadTexture();
                this.tmpCanvas.setBitmap((Bitmap) null);
                this.tmpCanvas = new Canvas();
                Bitmap extractAlpha2 = this.bitmap_cache.extractAlpha();
                BitmapShader bitmapShader2 = new BitmapShader(this.textureBmb, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
                Matrix matrix22 = new Matrix();
                float width2 = this.width_f / ((float) this.textureBmb.getWidth());
                float height2 = this.height_f / ((float) this.textureBmb.getHeight());
                if (!this.textureMaintainAspect) {
                }
                float f92 = this.renderScaleF;
                int i72 = this.textureScale;
                matrix22.postScale((((float) i72) * f92) / 10.0f, (f92 * ((float) i72)) / 10.0f);
                bitmapShader2.setLocalMatrix(matrix22);
                Paint paint42 = new Paint(this.paint);
                paint42.setFilterBitmap(true);
                paint42.setShader(bitmapShader2);
                this.tmpCanvas.setBitmap(this.bitmap_cache);
                this.tmpCanvas.drawBitmap(extractAlpha2, 0.0f, 0.0f, paint42);
                if (this.removeColorEnabled) {
                }
                if (getStrokeEnabled()) {
                }
                if (this.shadow_enabled.booleanValue()) {
                }
                if (this.colorOverlayEnabled) {
                }
                if (this.shadow_inner_enabled.booleanValue()) {
                }
                if (this.EmbossEnabled) {
                }
                if (this.threeDEnabled) {
                }
                this.need_redraw = false;
            }
            if (!this.hidden && validImage(this.bitmap_cache)) {
                this.paint.setFilterBitmap(true);
                this.paint.setDither(true);
                if (!this.shadow_enabled.booleanValue() || (i6 = this.dragID) == 0 || i6 == i3 || i6 == 2) {
                    f2 = 100.0f;
                } else {
                    Paint paint6 = new Paint();
                    paint6.setColorFilter(new PorterDuffColorFilter(solidColor(this.shadow_color), PorterDuff.Mode.SRC_ATOP));
                    paint6.setAlpha(Color.alpha(this.shadow_color));
                    if (isShapeOpacityShadowInclude()) {
                        applyAlphaToPaint(paint6);
                    }
                    paint6.setFilterBitmap(true);
                    paint6.setDither(true);
                    paint6.setAntiAlias(true);
                    if (this.threeDEnabled) {
                        canvas2.restore();
                        canvas2.save();
                        int i11 = this.threeDViewType;
                        if (i11 == 1) {
                            applyCamera(canvas2, camera2);
                        } else if (i11 == 3) {
                            PointF pointF = new PointF(((float) Math.cos(Math.toRadians((double) this.threeDObliqueAngle))) * f8, ((float) Math.sin(Math.toRadians((double) this.threeDObliqueAngle))) * -1.0f * f8);
                            canvas2.translate(pointF.x, pointF.y);
                        }
                    }
                    canvas2.save();
                    canvas2.translate((float) this.shadow_dx, (float) this.shadow_dy);
                    int i12 = this.strokeEnabled ? this.shadow_padding + this.strokeRadius : this.shadow_padding;
                    float f10 = (float) (-i12);
                    float f11 = (float) i12;
                    f2 = 100.0f;
                    canvas2.drawBitmap(this.bitmap_shadow, new Rect(0, 0, this.bitmap_shadow.getWidth(), this.bitmap_shadow.getHeight()), new RectF(f10, f10, this.width_f + f11, this.height_f + f11), paint6);
                    canvas2.restore();
                    if (this.threeDEnabled) {
                        canvas2.restore();
                        canvas2.save();
                        applyCamera(canvas2, camera);
                    }
                }
                if (this.threeDEnabled) {
                    Paint paint7 = new Paint();
                    paint7.setAntiAlias(true);
                    paint7.setDither(true);
                    paint7.setFilterBitmap(true);
                    int argb = Color.argb((int) ((((float) this.threeDDepthDarken) / f2) * 220.0f), 0, 0, 0);
                    applyAlphaToPaint(paint7);
                    paint7.setColorFilter(new PorterDuffColorFilter(argb, PorterDuff.Mode.SRC_ATOP));
                    float max2 = f / ((float) Math.max(this.threeDQuality, 1));
                    int ceil = (int) Math.ceil((double) (f8 / max2));
                    Rect rect3 = new Rect(0, 0, this.bitmap_3d_cache.getWidth(), this.bitmap_3d_cache.getHeight());
                    RectF rectF5 = new RectF(0.0f, 0.0f, this.width_f, this.height_f);
                    Paint paint8 = new Paint();
                    paint8.setAlpha(Color.alpha(this.strokeColor));
                    applyAlphaToPaint(paint8);
                    paint8.setFilterBitmap(true);
                    paint8.setDither(true);
                    paint8.setAntiAlias(true);
                    if (this.strokeEnabled) {
                        f5 = -1.0f;
                        f4 = f8;
                        Rect rect4 = new Rect(new Rect(0, 0, this.bitmap_stroke.getWidth(), this.bitmap_stroke.getHeight()));
                        int i13 = this.strokeRadius;
                        f3 = max2;
                        rectF = new RectF((float) (-i13), (float) (-i13), this.width_f + ((float) i13), this.height_f + ((float) i13));
                        rect = rect4;
                    } else {
                        f4 = f8;
                        f3 = max2;
                        f5 = -1.0f;
                        rectF = null;
                        rect = null;
                    }
                    int i14 = this.threeDViewType;
                    if (i14 == 1) {
                        canvas2.restore();
                        for (int i15 = 0; i15 < ceil; i15++) {
                            canvas2.save();
                            camera2.translate(0.0f, 0.0f, f3 * f5);
                            applyCamera(canvas2, camera2);
                            if (this.strokeEnabled && this.threeDStokeInclude && rectF != null) {
                                canvas2.drawBitmap(this.bitmap_stroke, rect, rectF, paint8);
                            }
                            canvas2.drawBitmap(this.bitmap_3d_cache, rect3, rectF5, paint7);
                            canvas2.restore();
                        }
                        canvas2.save();
                        applyCamera(canvas2, camera);
                    } else if (i14 == 3) {
                        canvas2.save();
                        PointF pointF2 = new PointF(((float) Math.cos(Math.toRadians((double) this.threeDObliqueAngle))) * f4, ((float) Math.sin(Math.toRadians((double) this.threeDObliqueAngle))) * f5 * f4);
                        PointF invertVector = invertVector(divideVector(pointF2, ceil));
                        canvas2.translate(pointF2.x, pointF2.y);
                        for (int i16 = 0; i16 < ceil; i16++) {
                            canvas2.translate(invertVector.x, invertVector.y);
                            if (this.strokeEnabled && this.threeDStokeInclude && rectF != null) {
                                canvas2.drawBitmap(this.bitmap_stroke, rect, rectF, paint8);
                            }
                            canvas2.drawBitmap(this.bitmap_3d_cache, rect3, rectF5, paint7);
                        }
                        canvas2.restore();
                    }
                }
                if (!(!this.strokeEnabled || (i5 = this.dragID) == 0 || i5 == 3 || i5 == 2)) {
                    Paint paint9 = new Paint();
                    if (this.shapeOpacity == 100) {
                        paint9.setAlpha(Color.alpha(this.strokeColor));
                    } else {
                        applyAlphaToPaint(paint9);
                    }
                    paint9.setFilterBitmap(true);
                    paint9.setDither(true);
                    paint9.setAntiAlias(true);
                    Bitmap bitmap2 = this.bitmap_stroke;
                    int i17 = this.strokeRadius;
                    canvas2.drawBitmap(bitmap2, (Rect) null, new RectF((float) (-i17), (float) (-i17), this.width_f + ((float) i17), this.height_f + ((float) i17)), paint9);
                }
                canvas2.setDrawFilter(new PaintFlagsDrawFilter(0, 3));
                Paint paint10 = new Paint(2);
                paint10.setFilterBitmap(true);
                paint10.setDither(true);
                paint10.setAntiAlias(true);
                applyAlphaToPaint(paint10);
                canvas2.drawBitmap(getBitmapToDraw(), (Rect) null, rectF2, paint10);
                if (!(!this.shadow_inner_enabled.booleanValue() || (i4 = this.dragID) == 0 || i4 == 3 || i4 == 2)) {
                    Paint paint11 = new Paint();
                    paint11.setColorFilter(new PorterDuffColorFilter(solidColor(this.shadow_inner_color), PorterDuff.Mode.SRC_ATOP));
                    paint11.setAlpha(Color.alpha(this.shadow_inner_color));
                    applyAlphaToPaint(paint11);
                    paint11.setFilterBitmap(true);
                    paint11.setDither(true);
                    paint11.setAntiAlias(true);
                    canvas2.drawBitmap(this.bitmap_inner_shadow, (Rect) null, rectF2, paint11);
                }
            }
        } else if (!this.hidden) {
            Paint paint12 = new Paint(1);
            paint12.setColor(Color.parseColor("#f44336"));
            canvas2.drawRect(rectF2, paint12);
            paint12.setColor(-1);
            paint12.setStrokeWidth(3.0f);
            float f12 = this.width_f;
            float f13 = this.height_f;
            canvas2.drawLine(f12 * 0.3f, f13 * 0.3f, f12 * 0.7f, f13 * 0.7f, paint12);
            float f14 = this.width_f;
            float f15 = this.height_f;
            canvas.drawLine(f14 * 0.3f, f15 * 0.7f, f14 * 0.7f, f15 * 0.3f, paint12);
        }
        canvas.restore();
        canvas.restore();
        if (this.isSelected && !this.renderMode && !this.hidden) {
            Canvas canvas4 = canvas;
            canvas4.drawRect(0.0f, 0.0f, this.width_f, this.height_f, this.paintSelectedBorder);
            canvas4.drawRect(0.0f, 0.0f, this.width_f, this.height_f, this.paintSelected);
            drawHandles(canvas);
        }
    }

    private int getBitmapBottomPadding(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[width];
        int i = height - 1;
        while (true) {
            if (i < 0) {
                return 0;
            }
            Bitmap bitmap2 = bitmap;
            bitmap2.getPixels(iArr, 0, width, 0, i, width, 1);
            for (int i2 = 0; i2 < width; i2++) {
                if (Color.alpha(iArr[i2]) != 0) {
                    return height - (i + 1);
                }
            }
            i--;
            bitmap = bitmap2;
        }
    }

    /* access modifiers changed from: package-private */
    public int solidColor(int i) {
        return Color.argb(255, Color.red(i), Color.green(i), Color.blue(i));
    }

    private int getBitmapTopPadding(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[width];
        int i = 0;
        while (i < height) {
            Bitmap bitmap2 = bitmap;
            bitmap2.getPixels(iArr, 0, width, 0, i, width, 1);
            for (int i2 = 0; i2 < width; i2++) {
                if (Color.alpha(iArr[i2]) != 0) {
                    return i;
                }
            }
            i++;
            bitmap = bitmap2;
        }
        return 0;
    }

    /* access modifiers changed from: package-private */
    public void applyCamera(Canvas canvas, Camera camera) {
        camera.getMatrix(this.mMatrix);
        this.mMatrix.preTranslate((float) ((-((getWidth() - getPaddingLeft()) - getPaddingRight())) / 2), (float) ((-((getHeight() - getPaddingTop()) - getPaddingBottom())) / 2));
        this.mMatrix.postTranslate((float) (((getWidth() - getPaddingLeft()) - getPaddingRight()) / 2), (float) (((getHeight() - getPaddingTop()) - getPaddingBottom()) / 2));
        canvas.concat(this.mMatrix);
    }

    /* access modifiers changed from: package-private */
    public PointF invertVector(PointF pointF) {
        return new PointF(pointF.x * -1.0f, pointF.y * -1.0f);
    }

    /* access modifiers changed from: package-private */
    public PointF divideVector(PointF pointF, int i) {
        float f = (float) i;
        return new PointF(pointF.x / f, pointF.y / f);
    }

    private int clipAngle(int i, boolean z) {
        if ((z && this.tempDisable3DRots) || (!z && this.tempDisableRot)) {
            return 0;
        }
        if (this.threeDEnabled) {
            int i2 = this.threeDViewType;
            if (i2 == 3) {
                return 0;
            }
            if (i2 == 1) {
                if (i > 80) {
                    return 80;
                }
                if (i < -80) {
                    return -80;
                }
            }
        }
        return i;
    }

    /* access modifiers changed from: package-private */
    public boolean validImage(Bitmap bitmap) {
        return bitmap != null && !bitmap.isRecycled() && bitmap.getWidth() > 0 && bitmap.getHeight() > 0;
    }

    public int getTextRotationX() {
        return this.RotationX;
    }

    public int getTextRotationY() {
        return this.RotationY;
    }

    public void rotate3d(int i, int i2) {
        this.RotationX = i;
        this.RotationY = i2;
        fullRedraw();
    }

    public Bitmap updateStroke(Bitmap bitmap, float f) {
        float f2 = f;
        float f3 = this.width_f;
        int i = this.strokeRadius;
        Bitmap createBitmap = Bitmap.createBitmap((int) ((f3 + ((float) (i * 2))) * f2), (int) ((this.height_f + ((float) (i * 2))) * f2), Bitmap.Config.ARGB_8888);
        Bitmap extractAlpha = bitmap.extractAlpha();
        Canvas canvas = new Canvas(createBitmap);
        canvas.save();
        Paint paint2 = new Paint();
        paint2.setDither(true);
        paint2.setAntiAlias(true);
        int i2 = this.strokeRadius;
        canvas.translate(((float) i2) * f2, ((float) i2) * f2);
        int i3 = 0;
        canvas.drawBitmap(extractAlpha, new Rect(0, 0, extractAlpha.getWidth(), extractAlpha.getHeight()), new Rect(0, 0, bitmap.getWidth(), bitmap.getHeight()), paint2);
        int width = createBitmap.getWidth();
        int height = createBitmap.getHeight();
        int[] iArr = new int[(width * height)];
        createBitmap.getPixels(iArr, 0, width, 0, 0, width, height);
        int max = (int) Math.max(1.0f, ((float) this.strokeRadius) * Math.min(f2, f2));
        for (int i4 = 0; i4 < height; i4++) {
            for (int i5 = 0; i5 < width; i5++) {
                int i6 = (i4 * width) + i5;
                int alpha = Color.alpha(iArr[i6]);
                int min = Math.min(i4 + max, height - 1);
                int i7 = alpha;
                for (int max2 = Math.max(i4 - max, 0); max2 <= min; max2++) {
                    i7 = Math.max(i7, Color.alpha(iArr[(max2 * width) + i5]));
                    if (i7 == 255) {
                        break;
                    }
                }
                iArr[i6] = Color.argb(alpha, i7, 255, 255);
            }
        }
        int i8 = 0;
        while (i8 < height) {
            int i9 = i3;
            while (i9 < width) {
                int i10 = i8 * width;
                int i11 = i10 + i9;
                int red = Color.red(iArr[i11]);
                int min2 = Math.min(i9 + max, width - 1);
                int i12 = red;
                for (int max3 = Math.max(i9 - max, i3); max3 <= min2; max3++) {
                    i12 = Math.max(i12, Color.red(iArr[i10 + max3]));
                    if (i12 == 255) {
                        break;
                    }
                }
                iArr[i11] = Color.argb(255, red, i12, 255);
                i9++;
                i3 = 0;
            }
            i8++;
            i3 = 0;
        }
        int red2 = Color.red(this.strokeColor);
        int green = Color.green(this.strokeColor);
        int blue = Color.blue(this.strokeColor);
        for (int i13 = 0; i13 < height; i13++) {
            for (int i14 = 0; i14 < width; i14++) {
                int i15 = (i13 * width) + i14;
                iArr[i15] = Color.argb(Color.green(iArr[i15]), red2, green, blue);
            }
        }
        createBitmap.setPixels(iArr, 0, width, 0, 0, width, height);
        return createBitmap;
    }

    public Bitmap updateShadow(Bitmap bitmap, float f) {
        float f2 = (float) ((this.strokeEnabled ? this.shadow_padding + this.strokeRadius : this.shadow_padding) * 2);
        Bitmap createBitmap = Bitmap.createBitmap((int) ((this.width_f + f2) * f), (int) ((this.height_f + f2) * f), Bitmap.Config.ARGB_8888);
        Bitmap extractAlpha = bitmap.extractAlpha();
        Canvas canvas = new Canvas(createBitmap);
        canvas.save();
        int i = this.shadow_padding;
        canvas.translate(((float) i) * f, ((float) i) * f);
        Paint paint2 = new Paint();
        paint2.setDither(true);
        paint2.setAntiAlias(true);
        paint2.setMaskFilter(new BlurMaskFilter(Math.max(0.1f, this.shadow_radius * f), BlurMaskFilter.Blur.NORMAL));
        canvas.drawBitmap(extractAlpha, new Rect(0, 0, extractAlpha.getWidth(), extractAlpha.getHeight()), new Rect(0, 0, bitmap.getWidth(), bitmap.getHeight()), paint2);
        return createBitmap;
    }

    public Bitmap updateInnerShadow(Bitmap bitmap, float f) {
        Bitmap createBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Bitmap createBitmap2 = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Bitmap extractAlpha = bitmap.extractAlpha();
        Canvas canvas = new Canvas(createBitmap);
        Paint paint2 = new Paint();
        paint2.setDither(true);
        paint2.setAntiAlias(true);
        paint2.setFilterBitmap(true);
        float max = Math.max(0.1f, ((float) this.shadow_inner_radius) * f);
        canvas.drawColor(ViewCompat.MEASURED_STATE_MASK);
        paint2.setMaskFilter(new BlurMaskFilter(max, BlurMaskFilter.Blur.NORMAL));
        paint2.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_OUT));
        canvas.translate(((float) this.shadow_inner_dx) * f, ((float) this.shadow_inner_dy) * f);
        canvas.drawBitmap(extractAlpha, new Rect(0, 0, extractAlpha.getWidth(), extractAlpha.getHeight()), new Rect(0, 0, bitmap.getWidth(), bitmap.getHeight()), paint2);
        paint2.setMaskFilter((MaskFilter) null);
        Canvas canvas2 = new Canvas(createBitmap2);
        paint2.setAlpha(Color.alpha(this.shadow_inner_color));
        canvas2.drawBitmap(extractAlpha, new Rect(0, 0, extractAlpha.getWidth(), extractAlpha.getHeight()), new Rect(0, 0, bitmap.getWidth(), bitmap.getHeight()), paint2);
        paint2.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        canvas2.drawBitmap(createBitmap, new Rect(0, 0, createBitmap.getWidth(), createBitmap.getHeight()), new Rect(0, 0, bitmap.getWidth(), bitmap.getHeight()), paint2);
        return createBitmap2;
    }

    /* access modifiers changed from: package-private */
    /* JADX WARNING: Code restructure failed: missing block: B:2:0x0004, code lost:
        r0 = r1.bitmap_emboss;
     */
    public Bitmap getBitmapToDraw() {
        Bitmap bitmap;
        return (!this.EmbossEnabled || bitmap == null) ? this.bitmap_cache : bitmap;
    }

    private EmbossMaskFilter getCurrEmbossEffect(float f) {
        double radians = Math.toRadians((double) this.EmbossLightAngle);
        if (!this.EmbossEnabled) {
            return null;
        }
        return new EmbossMaskFilter(new float[]{(float) (Math.cos(radians) * -1.0d), (float) Math.sin(radians), ((float) this.EmbossIntensity) / 100.0f}, ((float) this.EmbossAmbient) / 100.0f, (((float) this.EmbossHardness) * 6.0f) / 100.0f, Math.min(100.0f, ((((float) this.EmbossBevel) * f) * 25.0f) / 100.0f));
    }

    private EmbossMaskFilter getCurr3DEmbossEffect() {
        double radians = Math.toRadians((double) this.EmbossLightAngle);
        if (!this.threeDLightingEnabled) {
            return null;
        }
        return new EmbossMaskFilter(new float[]{(float) (Math.cos(radians) * -1.0d), (float) Math.sin(radians), ((float) this.threeDLightingIntensity) / 100.0f}, ((float) (100 - this.threeDLightingShadow)) / 100.0f, (((float) this.threeDLightingSpecularHardness) * 6.0f) / 100.0f, 10.0f);
    }

    public Bitmap EmbossImage(Bitmap bitmap, float f, boolean z) {
        Bitmap createBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Bitmap extractAlpha = bitmap.extractAlpha(new Paint(1), (int[]) null);
        Canvas canvas = new Canvas(createBitmap);
        Paint paint2 = new Paint();
        paint2.setMaskFilter(z ? getCurr3DEmbossEffect() : getCurrEmbossEffect(f));
        paint2.setDither(true);
        paint2.setAntiAlias(true);
        paint2.setFilterBitmap(true);
        if (!z || this.threeDDepthColorAutomatic) {
            paint2.setShader(new BitmapShader(bitmap, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT));
        } else {
            int i = this.threeDDepthFillType;
            if (i == 1) {
                paint2.setColor(this.threeDDepthColorFill);
            } else if (i == 2) {
                paint2.setShader(this.threeDDepthGradientFill.getShader(new Rect(0, getBitmapTopPadding(bitmap), bitmap.getWidth(), bitmap.getHeight() - getBitmapBottomPadding(bitmap))));
            }
        }
        if (Build.VERSION.SDK_INT >= 26 && z && !this.threeDDepthColorAutomatic && this.threeDDepthFillType == 2) {
            paint2.setMaskFilter((MaskFilter) null);
        }
        canvas.drawBitmap(extractAlpha, 0.0f, 0.0f, paint2);
        return createBitmap;
    }

    /* access modifiers changed from: package-private */
    public Bitmap screenBlend(Bitmap bitmap, Bitmap bitmap2) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        Bitmap createBitmap = Bitmap.createBitmap(width, height, Bitmap.Config.ARGB_8888);
        int[] iArr = new int[(width * height)];
        for (int i = 0; i < height; i++) {
            for (int i2 = 0; i2 < width; i2++) {
                int pixel = bitmap.getPixel(i2, i);
                int pixel2 = bitmap2.getPixel(i2, i);
                iArr[(i * width) + i2] = Color.argb(Color.alpha(pixel2), 255 - (((255 - Color.red(pixel)) * (255 - Color.red(pixel2))) / 255), 255 - (((255 - Color.green(pixel)) * (255 - Color.green(pixel2))) / 255), 255 - (((255 - Color.blue(pixel)) * (255 - Color.blue(pixel2))) / 255));
            }
            Bitmap bitmap3 = bitmap;
            Bitmap bitmap4 = bitmap2;
        }
        createBitmap.setPixels(iArr, 0, width, 0, 0, width, height);
        return createBitmap;
    }

    public int getEmbossAmbient() {
        return this.EmbossAmbient;
    }

    public int getEmbossBevel() {
        return this.EmbossBevel;
    }

    public boolean isEmbossEnabled() {
        return this.EmbossEnabled;
    }

    public int getEmbossHardness() {
        return this.EmbossHardness;
    }

    public int getEmbossIntensity() {
        return this.EmbossIntensity;
    }

    public int getEmbossLightAngle() {
        return this.EmbossLightAngle;
    }

    public void setEmboss(boolean z, int i, int i2, int i3, int i4, int i5) {
        this.EmbossEnabled = z;
        this.EmbossLightAngle = i;
        this.EmbossIntensity = i2;
        this.EmbossAmbient = i3;
        this.EmbossHardness = i4;
        this.EmbossBevel = i5;
        fullRedraw();
    }

    public boolean isEmptySticker() {
        return this.imgSource.checkValid() && this.imgSource.getPath().equals("misc/empty") && getShapeType() == SHAPE_TYPE_STICKER;
    }

    public int getShapeType() {
        return this.shapeType;
    }

    public void setShapeType(int i) {
        this.shapeType = i;
    }

    /* access modifiers changed from: package-private */
    public void loadResources() {
        if (this.imgSource.checkValid()) {
            float f = 1.0f;
            if (this.imgSource.getSourceType() == ImageSource.SourceType.assets) {
                try {
                    String[] list = getContext().getAssets().list(this.imgSource.getPath());
                    int max = (int) (Math.max(this.width_f, this.height_f) * getRenderScaleF());
                    String str = list[0];
                    int length = list.length;
                    int i = 0;
                    while (true) {
                        if (i >= length) {
                            break;
                        }
                        String str2 = list[i];
                        if (!str2.contains("thumb")) {
                            int[] dimensionsFromAssets = commonFuncs.getDimensionsFromAssets(this.imgSource.getPath() + "/" + str2, getContext());
                            dimensionsFromAssets[0] = (int) (((float) dimensionsFromAssets[0]) * (this.renderMode ? this.bitmapPortion.width() / 100.0f : 1.0f));
                            int height = (int) (((float) dimensionsFromAssets[1]) * (this.renderMode ? this.bitmapPortion.height() / 100.0f : 1.0f));
                            dimensionsFromAssets[1] = height;
                            if (Math.max(dimensionsFromAssets[0], height) >= max) {
                                str = str2;
                                break;
                            }
                        }
                        i++;
                    }
                    this.currBitmap = commonFuncs.loadBitmapFromAsset(getContext(), this.imgSource.getPath() + "/" + str, 1);
                } catch (Exception unused) {
                    this.currBitmap = null;
                }
            } else if (this.imgSource.getSourceType() == ImageSource.SourceType.local_file) {
                try {
                    int[] dimensionsFromPath = commonFuncs.getDimensionsFromPath(this.imgSource.getPath());
                    dimensionsFromPath[0] = (int) (((float) dimensionsFromPath[0]) * (this.renderMode ? this.bitmapPortion.width() / 100.0f : 1.0f));
                    float f2 = (float) dimensionsFromPath[1];
                    if (this.renderMode) {
                        f = this.bitmapPortion.height() / 100.0f;
                    }
                    int i2 = (int) (f2 * f);
                    dimensionsFromPath[1] = i2;
                    this.currBitmap = commonFuncs.getBitmapFromPath(this.imgSource.getPath(), commonFuncs.getInSampleSize(dimensionsFromPath[0], i2, (int) (this.width_f * getRenderScaleF()), (int) (this.height_f * getRenderScaleF())));
                } catch (Exception unused2) {
                    this.currBitmap = null;
                }
            }
        } else {
            this.currBitmap = null;
        }
        OnShapeNotifyLayers onShapeNotifyLayers = this.layersListener;
        if (onShapeNotifyLayers != null) {
            onShapeNotifyLayers.imageChanged(this.renderMode);
        }
    }

    /* access modifiers changed from: package-private */
    public float getRenderScaleF() {
        if (this.renderMode) {
            return this.renderScaleF;
        }
        return 1.0f;
    }

    /* access modifiers changed from: package-private */
    public boolean isNotVisible() {
        if (!MainActivity.helperClass.safetyCheck()) {
            return false;
        }
        Rect rect = new Rect(0, 0, MainActivity.helperClass.getContainerWidth(), MainActivity.helperClass.getContainerHeight());
        Point point = new Point(getLeft(), getTop());
        Point point2 = new Point(getLeft(), getBottom());
        Point point3 = new Point(getRight(), getTop());
        Point point4 = new Point(getRight(), getBottom());
        if (rect.contains(point.x, point.y) || rect.contains(point2.x, point2.y) || rect.contains(point3.x, point3.y) || rect.contains(point4.x, point4.y)) {
            return false;
        }
        return true;
    }

    public void visibilityCheck() {
        if (isNotVisible()) {
            makeMeVisible();
        }
    }

    private void makeMeVisible() {
        setX(0.0f);
        setY(0.0f);
    }

    public void rearrange(int i, int i2, int i3, int i4) {
        if (i2 != 0 && i != 0 && i3 != 0 && i4 != 0) {
            setX((getX() / ((float) i3)) * ((float) i));
            setY((getY() / ((float) i4)) * ((float) i2));
        }
    }

    /* access modifiers changed from: package-private */
    public void drawHandles(Canvas canvas) {
        canvas.drawCircle(this.resizor.x, this.resizor.y, getBigRadius(), this.paintHandlesBorder);
        canvas.drawCircle(this.resizor.x, this.resizor.y, getBigRadius(), this.dragID == 0 ? this.paintHandlesHighlight : this.paintHandles);
        canvas.drawArc(new RectF(this.rotator.x - getBigRadius(), this.rotator.y - getBigRadius(), this.rotator.x + getBigRadius(), this.rotator.y + getBigRadius()), 75.0f, 120.0f, false, this.paintHandleRotateBorder);
        canvas.drawArc(new RectF(this.rotator.x - getBigRadius(), this.rotator.y - getBigRadius(), this.rotator.x + getBigRadius(), this.rotator.y + getBigRadius()), 75.0f, 120.0f, false, this.paintHandleRotate);
        if (enoughRoomWidthor()) {
            canvas.drawCircle(this.widthor.x, this.widthor.y, this.smallBallRadius, this.paintHandlesBorder);
            canvas.drawCircle(this.widthor.x, this.widthor.y, this.smallBallRadius, this.dragID == 2 ? this.paintHandlesHighlight : this.paintHandles);
        }
        if (enoughRoomHeightor()) {
            canvas.drawCircle(this.heightor.x, this.heightor.y, this.smallBallRadius, this.paintHandlesBorder);
            canvas.drawCircle(this.heightor.x, this.heightor.y, this.smallBallRadius, this.dragID == 3 ? this.paintHandlesHighlight : this.paintHandles);
        }
    }

    public void tempDisableRotations(boolean z, boolean z2, boolean z3) {
        this.tempDisablePerspective = z3;
        this.tempDisableRot = z;
        this.tempDisable3DRots = z2;
        if (z) {
            rotateShape(this.angle);
        }
        invalidate();
    }

    public void restoreRotations() {
        this.tempDisable3DRots = false;
        this.tempDisablePerspective = false;
        if (this.tempDisableRot) {
            this.tempDisableRot = false;
            rotateShape(this.angle);
        }
        invalidate();
    }

    private static Bitmap getBitmapFromAsset(Context context, String str) {
        try {
            InputStream open = context.getAssets().open(str);
            new BitmapFactory.Options();
            Bitmap decodeStream = BitmapFactory.decodeStream(open);
            open.close();
            return decodeStream;
        } catch (IOException unused) {
            return null;
        }
    }

    public void setDims(float f, float f2) {
        if (this.width_f != f || this.height_f != f2) {
            this.width_f = Math.max((float) this.min_width, f);
            this.height_f = Math.max((float) this.min_height, f2);
            requestLayout();
            fullRedraw();
        }
    }

    public class HandleBall {
        PointF point = new PointF();

        public HandleBall(int i) {
        }

        public float getX() {
            return this.point.x;
        }

        public float getY() {
            return this.point.y;
        }

        public void setX(float f) {
            this.point.x = f;
        }

        public void setY(float f) {
            this.point.y = f;
        }
    }

    /* access modifiers changed from: package-private */
    public void setNewImgSrc(ImageSource imageSource, int i) {
        ImageSource copy = this.imgSource.copy();
        this.bmpMasks = null;
        this.imgSource = imageSource;
        this.shapeType = i;
        if (!commonFuncs.compareStrings(copy.getPath(), imageSource.getPath()) || copy.isAssetFolder() != imageSource.isAssetFolder()) {
            this.currBitmap = null;
        }
        this.need_redraw = true;
    }

    /* access modifiers changed from: package-private */
    public void setNewImgCropFromBundle(Bundle bundle) {
        CropInfo cropInfo = new CropInfo(bundle);
        this.bitmapPortion = cropInfo.getPortion();
        this.bitmapInRotation = cropInfo.getRot();
        this.circularCrop = cropInfo.isCircular();
        this.flipHor = cropInfo.isFlipH();
        this.flipVer = cropInfo.isFlipV();
        this.need_redraw = true;
    }

    /* access modifiers changed from: package-private */
    @Deprecated
    public void setNewImgSrc(int i, String str, int i2) {
        if (str == null || str.isEmpty()) {
            setNewImgSrc(new ImageSource(), this.shapeType);
        } else if (i == 1) {
            setNewImgSrc(new ImageSource(str, true), i2);
        } else if (i == 2) {
            setNewImgSrc(new ImageSource(str), i2);
        }
    }

    private Bundle geometryToBundle(float f, float f2, float f3, float f4, int i) {
        Bundle bundle = new Bundle();
        bundle.putBoolean(appStateConstants.OBJECT_GEOMETRY_ONLY, true);
        bundle.putString(appStateConstants.SHAPE_REFERENCE, this.reference);
        bundle.putString(appStateConstants.SHAPE_ROTATION, String.valueOf(i));
        bundle.putInt("shapeX", (int) f);
        bundle.putInt("shapeY", (int) f2);
        bundle.putString(appStateConstants.SHAPE_WIDTH, String.valueOf(f3));
        bundle.putString(appStateConstants.SHAPE_HEIGHT, String.valueOf(f4));
        bundle.putInt("shapeOldContainerWidth", MainActivity.helperClass.getContainerWidth());
        bundle.putInt("shapeOldContainerHeight", MainActivity.helperClass.getContainerHeight());
        return bundle;
    }

    public Bundle saveToBundle() {
        Bundle bundle = new Bundle();
        bundle.putString(appStateConstants.SHAPE_REFERENCE, this.reference);
        bundle.putString(appStateConstants.SHAPE_ROTATION, String.valueOf(this.angle));
        bundle.putInt("shapeX", (int) getX());
        bundle.putInt("shapeY", (int) getY());
        bundle.putString(appStateConstants.SHAPE_WIDTH, String.valueOf(this.width_f));
        bundle.putString(appStateConstants.SHAPE_HEIGHT, String.valueOf(this.height_f));
        bundle.putInt("shapeOldContainerWidth", MainActivity.helperClass.getContainerWidth());
        bundle.putInt("shapeOldContainerHeight", MainActivity.helperClass.getContainerHeight());
        bundle.putInt(appStateConstants.SHAPE_IMAGE_SHAPE_TYPE, this.shapeType);
        bundle.putBoolean(appStateConstants.OBJECT_HIDDEN, this.hidden && !this.tmpHidden);
        bundle.putBoolean(appStateConstants.OBJECT_LOCKED, this.locked);
        bundle.putBoolean(appStateConstants.SHAPE_IMAGE_SRC_V2, true);
        bundle.putBundle(appStateConstants.SHAPE_IMAGE_SRC, this.imgSource.toBundle());
        bundle.putBundle(appStateConstants.SHAPE_IMAGE_CROP_INFO, CropInfo.makeBundle(getBitmapPortion(false), getBitmapInRotation(), isBitmapCircularCrop(), this.flipHor, this.flipVer));
        bundle.putInt(appStateConstants.SHAPE_SHADOW_COLOR, this.shadow_color);
        bundle.putString(appStateConstants.SHAPE_SHADOW_RADIUS, String.valueOf(this.shadow_radius));
        bundle.putInt(appStateConstants.SHAPE_SHADOW_DX, this.shadow_dx);
        bundle.putInt(appStateConstants.SHAPE_SHADOW_DY, this.shadow_dy);
        bundle.putBoolean(appStateConstants.SHAPE_SHADOW_ENABLED, this.shadow_enabled.booleanValue());
        bundle.putInt(appStateConstants.SHAPE_INNER_COLOR, this.shadow_inner_color);
        bundle.putInt(appStateConstants.SHAPE_INNER_RADIUS, this.shadow_inner_radius);
        bundle.putInt(appStateConstants.SHAPE_INNER_DX, this.shadow_inner_dx);
        bundle.putInt(appStateConstants.SHAPE_INNER_DY, this.shadow_inner_dy);
        bundle.putBoolean(appStateConstants.SHAPE_INNER_ENABLED, this.shadow_inner_enabled.booleanValue());
        bundle.putBoolean(appStateConstants.SHAPE_EMBOSS_ENABLED, isEmbossEnabled());
        bundle.putInt(appStateConstants.SHAPE_EMBOSS_LIGHT_ANGLE, getEmbossLightAngle());
        bundle.putInt(appStateConstants.SHAPE_EMBOSS_INTENSITY, getEmbossIntensity());
        bundle.putInt(appStateConstants.SHAPE_EMBOSS_AMBIENT, getEmbossAmbient());
        bundle.putInt(appStateConstants.SHAPE_EMBOSS_HARDNESS, getEmbossHardness());
        bundle.putInt(appStateConstants.SHAPE_EMBOSS_BEVEL, getEmbossBevel());
        bundle.putBoolean(appStateConstants.SHAPE_STROKE_ENABLED, this.strokeEnabled);
        bundle.putInt(appStateConstants.SHAPE_STROKE_WIDTH, this.strokeRadius);
        bundle.putInt(appStateConstants.SHAPE_STROKE_COLOR, this.strokeColor);
        bundle.putBoolean(appStateConstants.SHAPE_COLOR_OVERLAY_ENABLED, this.colorOverlayEnabled);
        bundle.putInt(appStateConstants.SHAPE_COLOR_OVERLAY_COLOR, this.colorOverlayColor);
        bundle.putInt(appStateConstants.SHAPE_COLOR_OVERLAY_FILL_TYPE, this.colorOverlayFillType);
        bundle.putString(appStateConstants.SHAPE_COLOR_OVERLAY_GRADIENT, this.colorOverlayGradient.convertToStringV2());
        bundle.putInt(appStateConstants.SHAPE_ROTATION_X, this.RotationX);
        bundle.putInt(appStateConstants.SHAPE_ROTATION_Y, this.RotationY);
        bundle.putBoolean(appStateConstants.SHAPE_REMOVE_COLOR_ENABLED, isRemoveColorEnabled());
        ArrayList arrayList = new ArrayList();
        Iterator<ColorTolerance> it = this.removeColorColors.iterator();
        while (it.hasNext()) {
            ColorTolerance next = it.next();
            arrayList.add(String.valueOf(next.c));
            arrayList.add(String.valueOf(next.t));
        }
        bundle.putStringArrayList(appStateConstants.SHAPE_REMOVE_COLOR_CT, arrayList);
        bundle.putInt(appStateConstants.SHAPE_REMOVE_COLOR_BLUR, getRemoveColorBlur());
        bundle.putInt(appStateConstants.SHAPE_OPACITY, getShapeOpacity());
        bundle.putBoolean(appStateConstants.SHAPE_OPACITY_SHADOW_INCLUDE, isShapeOpacityShadowInclude());
        bundle.putBoolean(appStateConstants.SHAPE_PERSPECTIVE_ENABLED, isPerspectiveEnabled());
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P1X, (int) (this.perspectivePoint1.x * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P2X, (int) (this.perspectivePoint2.x * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P3X, (int) (this.perspectivePoint3.x * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P4X, (int) (this.perspectivePoint4.x * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P1Y, (int) (this.perspectivePoint1.y * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P2Y, (int) (this.perspectivePoint2.y * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P3Y, (int) (this.perspectivePoint3.y * 1000.0f));
        bundle.putInt(appStateConstants.SHAPE_PERSPECTIVE_P4Y, (int) (this.perspectivePoint4.y * 1000.0f));
        bundle.putBoolean(appStateConstants.SHAPE_THREE_D_ENABLED, isThreeDEnabled());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_VIEW_TYPE, getThreeDViewType());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_DEPTH, getThreeDDepth());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_DEPTH_FILL_TYPE, getThreeDDepthFillType());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_DEPTH_COLOR_FILL, getThreeDDepthColorFill());
        bundle.putString(appStateConstants.SHAPE_THREE_D_DEPTH_GRADIENT_FILL_V2, getThreeDDepthGradientFill().convertToStringV2());
        bundle.putBoolean(appStateConstants.SHAPE_THREE_D_DEPTH_COLOR_AUTOMATIC, isThreeDDepthColorAutomatic());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_DEPTH_DARKEN, getThreeDDepthDarken());
        bundle.putBoolean(appStateConstants.SHAPE_THREE_D_STOKE_INCLUDE, isThreeDStokeInclude());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_OBLIQUE_ANGLE, getThreeDObliqueAngle());
        bundle.putBoolean(appStateConstants.SHAPE_THREE_D_LIGHTING_ENABLED, isThreeDLightingEnabled());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_LIGHTING_INTENSITY, getThreeDLightingIntensity());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_LIGHTING_SHADOW, getThreeDLightingShadow());
        bundle.putInt(appStateConstants.SHAPE_THREE_D_LIGHTING_SPECULAR_HARDNESS, getThreeDLightingSpecularHardness());
        bundle.putBoolean(appStateConstants.SHAPE_BEZIER_MASK_ENABLED, this.bezierMaskEnabled);
        if (this.bezierMaskEnabled && this.bezierMaskBundle != null) {
            bundle.putBoolean(appStateConstants.SHAPE_BEZIER_MASK_IN, this.bezierMaskIn);
            bundle.putBundle(appStateConstants.SHAPE_BEZIER_MASK_DATA, this.bezierMaskBundle);
        }
        BmpPathMasks bmpPathMasks = this.bmpMasks;
        if (bmpPathMasks != null) {
            bundle.putBundle(appStateConstants.SHAPE_BMP_ERASER_MASK, bmpPathMasks.toBundle());
        }
        Bundle bundle2 = this.bezierShapeBundle;
        if (bundle2 != null) {
            bundle.putBundle(appStateConstants.SHAPE_BEZIER_DATA, bundle2);
        }
        Bundle bundle3 = this.arrowDataBundle;
        if (bundle3 != null) {
            bundle.putBundle(appStateConstants.SHAPE_ARROW_DATA, bundle3);
        }
        Bundle bundle4 = this.shapeDataBundle;
        if (bundle4 != null) {
            bundle.putBundle(appStateConstants.SHAPE_SHAPE_DATA, bundle4);
        }
        bundle.putBundle(appStateConstants.SHAPE_TEXTURE_IMAGE_SRC, this.textureSrc.toBundle());
        RectF rectF = this.texturePortion;
        int i = this.textureInRot;
        boolean z = this.textureFlipH;
        bundle.putBundle(appStateConstants.SHAPE_TEXTURE_IMAGE_CROP_INFO, CropInfo.makeBundle(rectF, i, false, z, z));
        bundle.putBoolean(appStateConstants.SHAPE_TEXTURE_MAINTAIN_ASPECT, isTextureMaintainAspect());
        bundle.putInt(appStateConstants.SHAPE_TEXTURE_SCALE, getTextureScale());
        bundle.putInt(appStateConstants.SHAPE_EFFECTS_HUE, getHue());
        bundle.putInt(appStateConstants.SHAPE_EFFECTS_SATURATION, getSaturation());
        bundle.putInt(appStateConstants.SHAPE_EFFECTS_BRIGHTNESS, getBrightness());
        bundle.putInt(appStateConstants.SHAPE_EFFECTS_CONTRAST, getContrast());
        return bundle;
    }

    public void applyBundle(Bundle bundle, boolean z) {
        ArrayList<String> arrayList;
        GradientMaker.GradientFill gradientFill;
        Bundle bundle2 = bundle;
        freezeFullRedraw();
        int i = bundle2.getInt("shapeOldContainerWidth");
        int i2 = bundle2.getInt("shapeOldContainerHeight");
        float containerWidth = ((float) MainActivity.helperClass.getContainerWidth()) / ((float) i);
        float containerHeight = ((float) MainActivity.helperClass.getContainerHeight()) / ((float) i2);
        float parseFloat = Float.parseFloat(bundle2.getString(appStateConstants.SHAPE_WIDTH));
        float parseFloat2 = Float.parseFloat(bundle2.getString(appStateConstants.SHAPE_HEIGHT));
        this.width_f = Math.max(parseFloat * containerWidth, (float) this.min_width);
        this.height_f = Math.max(parseFloat2 * containerHeight, (float) this.min_height);
        if (!z) {
            setX(((float) bundle2.getInt("shapeX")) * containerWidth);
            setY(((float) bundle2.getInt("shapeY")) * containerHeight);
        }
        rotateShape((int) Float.parseFloat(bundle2.getString(appStateConstants.SHAPE_ROTATION)));
        if (!bundle2.getBoolean(appStateConstants.OBJECT_GEOMETRY_ONLY)) {
            this.hidden = !z && bundle2.getBoolean(appStateConstants.OBJECT_HIDDEN);
            this.locked = !z && bundle2.getBoolean(appStateConstants.OBJECT_LOCKED);
            setShadow(bundle2.getBoolean(appStateConstants.SHAPE_SHADOW_ENABLED), Float.valueOf(bundle2.getString(appStateConstants.SHAPE_SHADOW_RADIUS)).floatValue(), bundle2.getInt(appStateConstants.SHAPE_SHADOW_DX), bundle2.getInt(appStateConstants.SHAPE_SHADOW_DY), bundle2.getInt(appStateConstants.SHAPE_SHADOW_COLOR));
            setInnerShadow(bundle2.getBoolean(appStateConstants.SHAPE_INNER_ENABLED), bundle2.getInt(appStateConstants.SHAPE_INNER_RADIUS), bundle2.getInt(appStateConstants.SHAPE_INNER_DX), bundle2.getInt(appStateConstants.SHAPE_INNER_DY), bundle2.getInt(appStateConstants.SHAPE_INNER_COLOR));
            setEmboss(bundle2.getBoolean(appStateConstants.SHAPE_EMBOSS_ENABLED, isEmbossEnabled()), bundle2.getInt(appStateConstants.SHAPE_EMBOSS_LIGHT_ANGLE, getEmbossLightAngle()), bundle2.getInt(appStateConstants.SHAPE_EMBOSS_INTENSITY, getEmbossIntensity()), bundle2.getInt(appStateConstants.SHAPE_EMBOSS_AMBIENT, getEmbossAmbient()), bundle2.getInt(appStateConstants.SHAPE_EMBOSS_HARDNESS, getEmbossHardness()), bundle2.getInt(appStateConstants.SHAPE_EMBOSS_BEVEL, getEmbossBevel()));
            rotate3d(bundle2.getInt(appStateConstants.SHAPE_ROTATION_X, 0), bundle2.getInt(appStateConstants.SHAPE_ROTATION_Y, 0));
            setColorOverlay(bundle2.getBoolean(appStateConstants.SHAPE_COLOR_OVERLAY_ENABLED, false), bundle2.getInt(appStateConstants.SHAPE_COLOR_OVERLAY_FILL_TYPE, 1), bundle2.getInt(appStateConstants.SHAPE_COLOR_OVERLAY_COLOR, -1), new GradientMaker.GradientFill(bundle2.getString(appStateConstants.SHAPE_COLOR_OVERLAY_GRADIENT)));
            setStroke(bundle2.getBoolean(appStateConstants.SHAPE_STROKE_ENABLED, this.strokeEnabled), bundle2.getInt(appStateConstants.SHAPE_STROKE_WIDTH, this.strokeRadius), bundle2.getInt(appStateConstants.SHAPE_STROKE_COLOR, this.strokeColor));
            setShapeOpacity(bundle2.getInt(appStateConstants.SHAPE_OPACITY, getShapeOpacity()));
            setShapeOpacityShadowInclude(bundle2.getBoolean(appStateConstants.SHAPE_OPACITY_SHADOW_INCLUDE, isShapeOpacityShadowInclude()));
            if (bundle2.getIntegerArrayList(appStateConstants.SHAPE_REMOVE_COLOR_CT) != null) {
                arrayList = bundle2.getStringArrayList(appStateConstants.SHAPE_REMOVE_COLOR_CT);
            } else if (bundle2.getInt(appStateConstants.SHAPE_REMOVE_COLOR_COLOR) == 0 || bundle2.getInt(appStateConstants.SHAPE_REMOVE_COLOR_TOLERANCE) == 0) {
                arrayList = null;
            } else {
                ArrayList<String> arrayList2 = new ArrayList<>();
                arrayList2.add(bundle2.getString(appStateConstants.SHAPE_REMOVE_COLOR_COLOR));
                arrayList2.add(bundle2.getString(appStateConstants.SHAPE_REMOVE_COLOR_TOLERANCE));
                arrayList = arrayList2;
            }
            setRemoveColorOptionsPacked(bundle2.getBoolean(appStateConstants.SHAPE_REMOVE_COLOR_ENABLED, isRemoveColorEnabled()), bundle2.getInt(appStateConstants.SHAPE_REMOVE_COLOR_BLUR, getRemoveColorBlur()), arrayList);
            setPerspectiveEnabled(bundle2.getBoolean(appStateConstants.SHAPE_PERSPECTIVE_ENABLED, isPerspectiveEnabled()));
            if (isPerspectiveEnabled()) {
                setPerspectivePoints(new PointF(((float) bundle2.getInt(appStateConstants.SHAPE_PERSPECTIVE_P1X, (int) (this.perspectivePoint1.x * 1000.0f))) / 1000.0f, ((float) bundle2.getInt(appStateConstants.SHAPE_PERSPECTIVE_P1Y, (int) (this.perspectivePoint1.y * 1000.0f))) / 1000.0f), new PointF(((float) bundle2.getInt(appStateConstants.SHAPE_PERSPECTIVE_P2X, (int) (this.perspectivePoint2.x * 1000.0f))) / 1000.0f, ((float) bundle2.getInt(appStateConstants.SHAPE_PERSPECTIVE_P2Y, (int) (this.perspectivePoint2.y * 1000.0f))) / 1000.0f), new PointF(((float) bundle2.getInt(appStateConstants.SHAPE_PERSPECTIVE_P3X, (int) (this.perspectivePoint3.x * 1000.0f))) / 1000.0f, ((float) bundle2.getInt(appStateConstants.SHAPE_PERSPECTIVE_P3Y, (int) (this.perspectivePoint3.y * 1000.0f))) / 1000.0f), new PointF(((float) bundle2.getInt(appStateConstants.SHAPE_PERSPECTIVE_P4X, (int) (this.perspectivePoint4.x * 1000.0f))) / 1000.0f, ((float) bundle2.getInt(appStateConstants.SHAPE_PERSPECTIVE_P4Y, (int) (this.perspectivePoint4.y * 1000.0f))) / 1000.0f));
            }
            set3dEnabled(bundle2.getBoolean(appStateConstants.SHAPE_THREE_D_ENABLED, isThreeDEnabled()));
            if (isThreeDEnabled()) {
                set3dViewType(bundle2.getInt(appStateConstants.SHAPE_THREE_D_VIEW_TYPE, getThreeDViewType()));
                set3dDepth(bundle2.getInt(appStateConstants.SHAPE_THREE_D_DEPTH), bundle2.getInt(appStateConstants.SHAPE_THREE_D_DEPTH_DARKEN, getThreeDDepthDarken()), getThreeDQuality(), bundle2.getBoolean(appStateConstants.SHAPE_THREE_D_STOKE_INCLUDE, isThreeDStokeInclude()));
                String string = bundle2.getString(appStateConstants.SHAPE_THREE_D_DEPTH_GRADIENT_FILL_V2);
                if (string == null) {
                    gradientFill = new GradientMaker.GradientFill(bundle2.getInt(appStateConstants.SHAPE_THREE_D_DEPTH_GRADIENT_FILL_TYPE, getThreeDDepthGradientFill().getType()), bundle2.getInt(appStateConstants.SHAPE_THREE_D_DEPTH_GRADIENT_FILL_START, getThreeDDepthGradientFill().getStartColor()), bundle2.getInt(appStateConstants.SHAPE_THREE_D_DEPTH_GRADIENT_FILL_END, getThreeDDepthGradientFill().getEndColor()));
                } else {
                    gradientFill = new GradientMaker.GradientFill(string);
                }
                set3dDepthColor(bundle2.getInt(appStateConstants.SHAPE_THREE_D_DEPTH_FILL_TYPE, getThreeDDepthFillType()), bundle2.getInt(appStateConstants.SHAPE_THREE_D_DEPTH_COLOR_FILL, getThreeDDepthColorFill()), gradientFill, bundle2.getBoolean(appStateConstants.SHAPE_THREE_D_DEPTH_COLOR_AUTOMATIC, isThreeDDepthColorAutomatic()));
                set3dLighting(bundle2.getBoolean(appStateConstants.SHAPE_THREE_D_LIGHTING_ENABLED, isThreeDLightingEnabled()), bundle2.getInt(appStateConstants.SHAPE_EMBOSS_LIGHT_ANGLE, getEmbossLightAngle()), bundle2.getInt(appStateConstants.SHAPE_THREE_D_LIGHTING_INTENSITY, getThreeDLightingIntensity()), bundle2.getInt(appStateConstants.SHAPE_THREE_D_LIGHTING_SHADOW, getThreeDLightingShadow()), bundle2.getInt(appStateConstants.SHAPE_THREE_D_LIGHTING_SPECULAR_HARDNESS, getThreeDLightingSpecularHardness()));
                int i3 = bundle2.getInt(appStateConstants.SHAPE_THREE_D_OBLIQUE_ANGLE, -1);
                if (i3 == -1) {
                    i3 = (int) Math.toDegrees(Math.atan2((double) bundle2.getInt(appStateConstants.SHAPE_THREE_D_OFFSET_X, 1), (double) bundle2.getInt(appStateConstants.SHAPE_THREE_D_OFFSET_Y, 1)));
                }
                set3dObliqueAngle(i3);
            }
            CropInfo cropInfo = new CropInfo(bundle2.getBundle(appStateConstants.SHAPE_TEXTURE_IMAGE_CROP_INFO));
            CropInfo cropInfo2 = cropInfo;
            CropInfo cropInfo3 = cropInfo2;
            setNewTextureSrc(new ImageSource(bundle2.getBundle(appStateConstants.SHAPE_TEXTURE_IMAGE_SRC)), cropInfo.getRot(), cropInfo2.getPortion(), cropInfo3.isFlipH(), cropInfo3.isFlipV());
            setTextureMaintainAspect(bundle2.getBoolean(appStateConstants.SHAPE_TEXTURE_MAINTAIN_ASPECT, false));
            setTextureScale(bundle2.getInt(appStateConstants.SHAPE_TEXTURE_SCALE, 10));
            if (!bundle2.getBoolean(appStateConstants.SHAPE_IMAGE_SRC_V2)) {
                setNewImgSrc(bundle2.getInt(appStateConstants.SHAPE_IMAGE_FILE_TYPE), bundle2.getString(appStateConstants.SHAPE_IMAGE_FILE_SRC), bundle2.getInt(appStateConstants.SHAPE_IMAGE_SHAPE_TYPE));
            } else {
                setNewImgSrc(new ImageSource(bundle2.getBundle(appStateConstants.SHAPE_IMAGE_SRC)), bundle2.getInt(appStateConstants.SHAPE_IMAGE_SHAPE_TYPE));
                setNewImgCropFromBundle(bundle2.getBundle(appStateConstants.SHAPE_IMAGE_CROP_INFO));
            }
            Bundle bundle3 = bundle2.getBundle(appStateConstants.SHAPE_BMP_ERASER_MASK);
            setBmpPathMasks(bundle3 != null ? new BmpPathMasks(bundle3) : null);
            setBezierShapeData(bundle2.getBundle(appStateConstants.SHAPE_BEZIER_DATA));
            setArrowData(bundle2.getBundle(appStateConstants.SHAPE_ARROW_DATA));
            setShapeData(bundle2.getBundle(appStateConstants.SHAPE_SHAPE_DATA));
            this.bezierMaskEnabled = bundle2.getBoolean(appStateConstants.SHAPE_BEZIER_MASK_ENABLED);
            setBezierMaskIn(bundle2.getBoolean(appStateConstants.SHAPE_BEZIER_MASK_IN, true));
            setBezierMaskBundle(bundle2.getBundle(appStateConstants.SHAPE_BEZIER_MASK_DATA));
            this.bezierMaskPath = null;
            setEffects(bundle2.getInt(appStateConstants.SHAPE_EFFECTS_HUE), bundle2.getInt(appStateConstants.SHAPE_EFFECTS_SATURATION), bundle2.getInt(appStateConstants.SHAPE_EFFECTS_BRIGHTNESS), bundle2.getInt(appStateConstants.SHAPE_EFFECTS_CONTRAST));
        }
        UnFreezeFullRedraw();
    }

    public void requestLayout() {
        if (!this.frozen) {
            super.requestLayout();
        }
    }

    public void postInvalidate() {
        if (!this.frozen) {
            super.postInvalidate();
        }
    }

    public void postInvalidate(int i, int i2, int i3, int i4) {
        if (!this.frozen) {
            super.postInvalidate(i, i2, i3, i4);
        }
    }

    public void invalidate() {
        if (!this.frozen) {
            super.invalidate();
            invalidateParent();
        }
    }

    public void invalidate(Rect rect) {
        if (!this.frozen) {
            super.invalidate(rect);
            invalidateParent();
        }
    }

    public void invalidate(int i, int i2, int i3, int i4) {
        if (!this.frozen) {
            super.invalidate(i, i2, i3, i4);
            invalidateParent();
        }
    }

    public static class ColorTolerance {
        public int c;
        public int t;

        public ColorTolerance(int i, int i2) {
            this.c = i;
            this.t = i2;
        }

        /* access modifiers changed from: package-private */
        public ColorTolerance copy() {
            return new ColorTolerance(this.c, this.t);
        }
    }
}
