package com.imaginstudio.imagetools.pixellab.TextObject;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.BlurMaskFilter;
import android.graphics.Camera;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.EmbossMaskFilter;
import android.graphics.LinearGradient;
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
import android.graphics.Typeface;
import android.graphics.Xfermode;
import android.os.Bundle;
import android.text.TextPaint;
import android.view.ViewGroup;
import androidx.core.view.ViewCompat;
import com.imaginstudio.imagetools.pixellab.AbstractComponent;
import com.imaginstudio.imagetools.pixellab.CustomMotionEvent;
import com.imaginstudio.imagetools.pixellab.GradientMaker;
import com.imaginstudio.imagetools.pixellab.Image.CropInfo;
import com.imaginstudio.imagetools.pixellab.ImageInfo.ImageSource;
import com.imaginstudio.imagetools.pixellab.MainActivity;
import com.imaginstudio.imagetools.pixellab.ShapeObject.DrawingPanelRenderer;
import com.imaginstudio.imagetools.pixellab.ShapeObject.customBezier;
import com.imaginstudio.imagetools.pixellab.TextObject.CustomTextView;
import com.imaginstudio.imagetools.pixellab.appStateConstants;
import com.imaginstudio.imagetools.pixellab.commonFuncs;
import com.imaginstudio.imagetools.pixellab.controls.functions.interval;
import com.imaginstudio.imagetools.pixellab.controls.functions.spansIntervals;
import com.imaginstudio.imagetools.pixellab.font.customTypeface;
import java.util.ArrayList;
import java.util.Iterator;

public class TextComponent extends AbstractComponent {
    public static final int FILL_TYPE_COLOR = 1;
    public static final int FILL_TYPE_GRADIENT = 2;
    public static final int threeD_TYPE_OBLIQUE = 3;
    public static final int threeD_TYPE_PERSPECTIVE = 1;
    int DRAG_ID_MAX_WIDTHER = 1;
    int DRAG_ID_RESIZER = 4;
    int DRAG_ID_ROTATE = 3;
    int DRAG_ID_WHOLE = 2;
    private int EmbossAmbient = 50;
    private int EmbossBevel = 30;
    private boolean EmbossEnabled = false;
    private int EmbossHardness = 40;
    private boolean EmbossIncludeStroke = false;
    private int EmbossIntensity = 60;
    private int EmbossLightAngle = 90;
    OnSelectEventListener SelectListener;
    public int angle = 0;
    public int assigned_id;
    private float background_addHorizontalL = 0.0f;
    private float background_addHorizontalR = 0.0f;
    private float background_addVerticalB = 0.0f;
    private float background_addVerticalT = 0.0f;
    private int background_border_radius = 0;
    private int background_color = Color.argb(180, 0, 0, 0);
    private int background_fill_type = 1;
    GradientMaker.GradientFill background_usedGradient = new GradientMaker.GradientFill();
    public Bundle bezierMaskBundle = null;
    public boolean bezierMaskEnabled = true;
    public boolean bezierMaskIn = true;
    /* access modifiers changed from: private */
    public ArrayList<Path> bezierMaskPath = null;
    /* access modifiers changed from: private */
    public RectF bezierMaskRect = new RectF();
    float bigBallRadius = commonFuncs.dpToPx(10);
    private Bitmap bitmap_3d_cache = null;
    private Bitmap bitmap_cache = null;
    private Bitmap bitmap_cache_reflection = null;
    private Bitmap bitmap_shadow_3d = null;
    private Bitmap bitmap_shadow_outer = null;
    private Bitmap bitmap_shadow_outer_reflection = null;
    int bottom_padding = 0;
    final float clickTolerance = commonFuncs.dpToPx(2);
    float dX;
    float dY;
    final long doubleClickDuration = 300;
    float downX = 0.0f;
    float downY = 0.0f;
    private int dragID = -1;
    int fill_type = 1;
    private final float floatPrecision = 1000.0f;
    private boolean frozen;
    boolean hasInnerShadow = false;
    private boolean hidden = false;
    private boolean isBackgroundEnabled;
    boolean isCurved = false;
    private boolean isSelected = true;
    long lastClick = 0;
    private OnTextNotifyLayers layersListener;
    int left_padding = 0;
    private boolean locked = false;
    private Matrix mMatrix;
    PointF maxWidther = new PointF();
    private boolean need_redraw = true;
    private boolean neverEdited = true;
    int oldAngle;
    float oldMaxW;
    float oldPosX;
    float oldPosY;
    float oldTextSize;
    private boolean outer_glow_enabled = false;
    private int outer_shadow_color = ViewCompat.MEASURED_STATE_MASK;
    private int outer_shadow_dx = 0;
    private int outer_shadow_dy = 0;
    private Boolean outer_shadow_enabled = false;
    private int outer_shadow_padding = 0;
    private float outer_shadow_radius = 10.0f;
    Paint paint = new Paint(1);
    Paint paintHandleRotate = new Paint(1);
    Paint paintHandleRotateBorder = new Paint(1);
    Paint paintHandles = new Paint(1);
    Paint paintHandlesBorder = new Paint(1);
    Paint paintHandlesHighlight = new Paint(1);
    Paint paintSelected = new Paint(1);
    Paint paintSelectedBg = new Paint(1);
    Paint paintSelectedBorder = new Paint(1);
    private boolean perspectiveEnabled = false;
    public PointF perspectivePoint1 = new PointF(0.0f, 0.0f);
    public PointF perspectivePoint2 = new PointF(1.0f, 0.0f);
    public PointF perspectivePoint3 = new PointF(1.0f, 1.0f);
    public PointF perspectivePoint4 = new PointF(0.0f, 1.0f);
    float previousX;
    float previousY;
    public String reference = "0";
    public boolean reflectionEnabled = false;
    public int reflection_dy = 0;
    boolean renderMode = false;
    float renderScaleF = 1.0f;
    PointF resizer = new PointF();
    int right_padding = 0;
    PointF rotator = new PointF();
    private int shadow_3d_color = ViewCompat.MEASURED_STATE_MASK;
    private boolean shadow_3d_enabled = false;
    private int shadow_3d_expand = 10;
    private int shadow_3d_radius = 25;
    private int shadow_3d_transparency = 40;
    private boolean tempDisable3DRots;
    private boolean tempDisablePerspective;
    private boolean tempDisableRot;
    CustomTextView textDraw;
    public int textHeight = 0;
    private int textOpacity = 100;
    private boolean textOpacityShadowInclude = false;
    private int textRotationX = 0;
    private int textRotationY = 0;
    public int textWidth = 0;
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
    int threeDLightingShadow = 40;
    int threeDLightingSpecularHardness = 50;
    int threeDObliqueAngle = 45;
    int threeDQuality = 1;
    boolean threeDStokeInclude = true;
    int threeDViewType = 1;
    Canvas tmpCanvas = new Canvas();
    private boolean tmpHidden = false;
    float[] tmpPointPost = new float[2];
    float[] tmpPointPre = new float[2];
    int top_padding = 0;
    GradientMaker.GradientFill usedGradient = new GradientMaker.GradientFill();
    PointF viewCenter = new PointF();

    public interface OnSelectEventListener {
        void onEvent_SelectText(int i);

        void onEvent_TextGeometryChanged(Bundle bundle, String str);

        void onEvent_doubleTapText();
    }

    public interface OnTextNotifyLayers {
        void selectionChanged(boolean z);

        void textChanged();
    }

    private void invalidateParent() {
    }

    public void setRenderMode(boolean z, float f) {
        this.renderMode = z;
        this.renderScaleF = f;
        unloadBitmaps();
        this.need_redraw = true;
    }

    public void setInPadding(int i, int i2) {
        this.textDraw.inPaddingLeft = i;
        this.textDraw.inPaddingRight = i2;
        this.textDraw.updatePaddings();
        fullRedraw();
        requestLayout();
    }

    public int getInPaddingLeft() {
        return this.textDraw.inPaddingLeft;
    }

    public int getInPaddingRight() {
        return this.textDraw.inPaddingRight;
    }

    public void relativeScale(float f) {
        setTextSize(getTextSize() * f);
    }

    public boolean isPerspectiveEnabled() {
        return this.perspectiveEnabled;
    }

    public void setLayersListener(OnTextNotifyLayers onTextNotifyLayers) {
        this.layersListener = onTextNotifyLayers;
    }

    public boolean isShadow_3d_enabled() {
        return this.shadow_3d_enabled;
    }

    public int getShadow_3d_color() {
        return this.shadow_3d_color;
    }

    public int getShadow_3d_transparency() {
        return this.shadow_3d_transparency;
    }

    public int getShadow_3d_radius() {
        return this.shadow_3d_radius;
    }

    public int getShadow_3d_expand() {
        return this.shadow_3d_expand;
    }

    public int getThreeDObliqueAngle() {
        return this.threeDObliqueAngle;
    }

    public void set3dObliqueAngle(int i) {
        this.threeDObliqueAngle = i;
        fullRedraw();
    }

    public void setShadow_3d_expand(int i) {
        this.shadow_3d_expand = i;
        fullRedrawUpdateParent();
    }

    public void setShadow3d(boolean z, int i, int i2, int i3, int i4) {
        this.shadow_3d_enabled = z;
        this.shadow_3d_color = i;
        this.shadow_3d_transparency = i2;
        this.shadow_3d_radius = i3;
        this.shadow_3d_expand = i4;
        fullRedraw();
    }

    public void setShadow_3d_enabled(boolean z) {
        this.shadow_3d_enabled = z;
        fullRedrawUpdateParent();
    }

    public void setShadow_3d_color(int i) {
        this.shadow_3d_color = i;
        invalidate();
    }

    public void setShadow_3d_transparency(int i) {
        this.shadow_3d_transparency = i;
        invalidate();
    }

    public void setShadow_3d_radius(int i) {
        this.shadow_3d_radius = i;
        fullRedrawUpdateParent();
    }

    public int getStrokeRadius() {
        return (int) this.textDraw.strokeWidth;
    }

    public Typeface getMainFont() {
        interval lastAttr = this.textDraw.fontsIds.getLastAttr();
        if (lastAttr != null) {
            return lastAttr.getFont().getTypeface();
        }
        return null;
    }

    public spansIntervals getFonts() {
        return this.textDraw.fontsIds;
    }

    public spansIntervals getColors() {
        return this.textDraw.colorIds.copy();
    }

    public spansIntervals getBolds() {
        return this.textDraw.boldIds.copy();
    }

    public spansIntervals getItalics() {
        return this.textDraw.italicIds.copy();
    }

    public spansIntervals getUnders() {
        return this.textDraw.underIds.copy();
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

    @Deprecated
    public void setNewTextureSrc(String str) {
        if (str == null || str.isEmpty()) {
            this.textureSrc = new ImageSource();
        } else {
            this.textureSrc = new ImageSource(str);
        }
        this.textureBmb = null;
        fullRedraw();
    }

    public void removeTexture() {
        this.textureBmb = null;
        this.textureSrc = new ImageSource();
        fullRedraw();
    }

    public boolean getOuterGlowEnabled() {
        return this.outer_glow_enabled;
    }

    public float getZoomFactor() {
        return MainActivity.helperClass.getZoomFactor();
    }

    public void setTouchEventListener(OnSelectEventListener onSelectEventListener) {
        this.SelectListener = onSelectEventListener;
    }

    public void hideTemp() {
        if (!this.hidden) {
            this.tmpHidden = true;
            setHidden(true);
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

    /* access modifiers changed from: package-private */
    public void init(Context context) {
        this.paintSelected.setColor(-1);
        this.paintSelected.setStyle(Paint.Style.STROKE);
        this.paintSelected.setStrokeWidth(commonFuncs.dpToPx(1));
        this.paintSelectedBorder.setColor(Color.argb(70, 0, 0, 0));
        this.paintSelectedBorder.setStyle(Paint.Style.STROKE);
        this.paintSelectedBorder.setStrokeWidth(commonFuncs.dpToPx(2));
        this.paintSelectedBg.setColor(Color.argb(40, 255, 255, 255));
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
        CustomTextView customTextView = new CustomTextView(context, Math.max(MainActivity.helperClass.getContainerHeight(), MainActivity.helperClass.getContainerWidth()) * 2);
        this.textDraw = customTextView;
        customTextView.setLayoutParams(new ViewGroup.LayoutParams(-2, -2));
        this.textDraw.setTypeface(Typeface.DEFAULT);
        this.mMatrix = new Matrix();
        this.paint = new Paint();
    }

    public TextComponent(Context context, int i, String str) {
        super(context);
        init(context);
        this.reference = str;
        setColorFill(i);
    }

    /* JADX INFO: super call moved to the top of the method (can break code semantics) */
    public TextComponent(Context context, Bundle bundle, boolean z, String str) {
        super(context);
        Bundle bundle2 = bundle;
        boolean z2 = z;
        init(context);
        if (z2 || bundle2.getString(appStateConstants.TEXT_REFERENCE) == null) {
            this.reference = str;
        } else {
            this.reference = bundle2.getString(appStateConstants.TEXT_REFERENCE);
        }
        this.neverEdited = false;
        applyBundle(bundle2, z2);
    }

    public int getEmbossAmbient() {
        return this.EmbossAmbient;
    }

    public boolean isEmbossIncludeStroke() {
        return this.EmbossIncludeStroke;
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

    public void setEmbossIncludeStroke(boolean z) {
        this.EmbossIncludeStroke = z;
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

    public void setColors(spansIntervals spansintervals) {
        if (spansintervals != null) {
            this.fill_type = 1;
            this.textDraw.getPaint().setShader((Shader) null);
            this.textDraw.colorIds = spansintervals;
        }
    }

    public void updateSpans(boolean z) {
        this.textDraw.applySpans();
        if (!z) {
            this.textDraw.invalidate();
            fullRedraw();
            return;
        }
        this.textDraw.textUpdated();
        requestLayout();
        fullRedraw();
    }

    public void setFonts(spansIntervals spansintervals) {
        if (spansintervals != null) {
            this.textDraw.fontsIds = spansintervals;
        }
    }

    public void setBolds(spansIntervals spansintervals) {
        if (spansintervals != null) {
            this.textDraw.boldIds = spansintervals;
        }
    }

    public void setItalics(spansIntervals spansintervals) {
        if (spansintervals != null) {
            this.textDraw.italicIds = spansintervals;
        }
    }

    public void setUnders(spansIntervals spansintervals) {
        if (spansintervals != null) {
            this.textDraw.underIds = spansintervals;
        }
    }

    public void setColorFill(int i) {
        setColorFill(i, 0, this.textDraw.getTextLength());
    }

    public void setColorFill(int i, int i2, int i3) {
        this.fill_type = 1;
        this.textDraw.getPaint().setShader((Shader) null);
        this.textDraw.setColorToSelection(i, i2, i3);
        this.textDraw.invalidate();
        fullRedraw();
    }

    public void setGradientFill(GradientMaker.GradientFill gradientFill) {
        this.fill_type = 2;
        this.usedGradient = gradientFill != null ? gradientFill.copy() : null;
        fullRedraw();
    }

    public GradientMaker.GradientFill getGradientFill() {
        return this.usedGradient;
    }

    public void setTextFont(spansIntervals spansintervals) {
        this.textDraw.setFonts(spansintervals);
        requestLayout();
        fullRedraw();
    }

    public void setTextFont(Bundle bundle) {
        if (bundle != null) {
            setTextFont(bundleToFontIntervals(bundle));
        }
    }

    /* JADX WARNING: Code restructure failed: missing block: B:7:?, code lost:
        return android.graphics.Typeface.createFromFile(r3);
     */
    /* JADX WARNING: Code restructure failed: missing block: B:8:?, code lost:
        return android.graphics.Typeface.DEFAULT;
     */
    /* JADX WARNING: Failed to process nested try/catch */
    /* JADX WARNING: Missing exception handler attribute for start block: B:4:0x000f */
    public Typeface createFontFromPath(String str) {
        return Typeface.createFromAsset(getContext().getAssets(), str);
    }

    public int getFill_type() {
        return this.fill_type;
    }

    public void setFill_type(int i) {
        this.fill_type = i;
    }

    public boolean isSpaceWords() {
        return this.textDraw.isWordSpacing();
    }

    public void setSpaceWords(boolean z) {
        this.textDraw.setWordSpacing(z);
        fullRedraw();
        requestLayout();
    }

    public void setLetterSpacing(int i) {
        this.textDraw.setLetterSpace(i);
        fullRedraw();
        requestLayout();
    }

    public int getLetterSpacing() {
        return this.textDraw.getLetterSpace();
    }

    public int getTextRotationX() {
        return this.textRotationX;
    }

    public int getTextRotationY() {
        return this.textRotationY;
    }

    public void rotate3d(int i, int i2) {
        this.textRotationX = i;
        this.textRotationY = i2;
        fullRedraw();
    }

    public void fullRedraw() {
        this.need_redraw = true;
        if (!this.frozen) {
            invalidate();
        }
    }

    public void freezeFullRedraw() {
        this.frozen = true;
    }

    public void UnFreezeFullRedraw() {
        this.frozen = false;
        requestLayout();
        this.textDraw.invalidate();
        fullRedraw();
    }

    private void fullRedrawUpdateParent() {
        fullRedraw();
    }

    public void setOuterShadowColor(int i) {
        this.outer_shadow_color = i;
        invalidate();
    }

    public void setOuterShadow(boolean z, boolean z2, float f, int i, int i2, int i3) {
        this.outer_shadow_enabled = Boolean.valueOf(z);
        if (z) {
            this.outer_glow_enabled = z2;
            this.outer_shadow_radius = f;
            this.outer_shadow_color = i3;
            this.outer_shadow_dx = i;
            this.outer_shadow_dy = i2;
            this.outer_shadow_padding = (int) (Math.ceil((double) f) * 2.0d);
            if (f < 1.0f) {
                this.outer_shadow_padding = 0;
            }
        }
        fullRedraw();
    }

    public float getOuter_shadow_radius() {
        return this.outer_shadow_radius;
    }

    public int getOuter_shadow_dx() {
        return this.outer_shadow_dx;
    }

    public int getOuter_shadow_dy() {
        return this.outer_shadow_dy;
    }

    public int getOuter_shadow_color() {
        return this.outer_shadow_color;
    }

    public int getOuterShadowColor() {
        return this.outer_shadow_color;
    }

    public boolean getOuterShadowEnabled() {
        return this.outer_shadow_enabled.booleanValue();
    }

    public void setInnerShadow(boolean z, float f, float f2, float f3, int i) {
        this.hasInnerShadow = z;
        this.textDraw.setInnerShadow(z, f, f2, f3, i);
        fullRedraw();
    }

    public void clearInnerShadow() {
        this.hasInnerShadow = false;
        this.textDraw.setInnerShadow(false, 0.0f, 0.0f, 0.0f, -1);
        fullRedraw();
    }

    public int getInnerColor() {
        return this.textDraw.inner_color;
    }

    public boolean getInnerEnabled() {
        return this.textDraw.inner_enabled;
    }

    public int getInnerRadius() {
        return (int) this.textDraw.inner_r;
    }

    public int getInnerDx() {
        return (int) this.textDraw.inner_dx;
    }

    public int getInnerDy() {
        return (int) this.textDraw.inner_dy;
    }

    public void setStroke(boolean z, float f, int i, int i2, GradientMaker.GradientFill gradientFill) {
        this.textDraw.setStrokeFill(z, f, i, i2, gradientFill);
        requestLayout();
        fullRedraw();
    }

    public void clearStroke() {
        this.textDraw.clearStroke();
        requestLayout();
        fullRedraw();
    }

    public int getStrokeColor() {
        return this.textDraw.strokeColor;
    }

    public boolean getStrokeEnabled() {
        return this.textDraw.stroke_enabled;
    }

    public int getStrokeFillType() {
        return this.textDraw.strokeFillType;
    }

    public GradientMaker.GradientFill getStrokeGradient() {
        return this.textDraw.strokeGradient;
    }

    public void setCurve(int i) {
        this.isCurved = i != 0;
        this.textDraw.setCurve(i);
        fullRedraw();
        requestLayout();
    }

    public int getCurve() {
        return this.textDraw.curveDegree;
    }

    public void selectMe() {
        OnSelectEventListener onSelectEventListener = this.SelectListener;
        if (onSelectEventListener != null && !this.isSelected) {
            onSelectEventListener.onEvent_SelectText(this.assigned_id);
        }
    }

    /* access modifiers changed from: package-private */
    public void clicked() {
        OnSelectEventListener onSelectEventListener;
        if (System.currentTimeMillis() - this.lastClick <= 300 && (onSelectEventListener = this.SelectListener) != null) {
            onSelectEventListener.onEvent_doubleTapText();
        }
        this.lastClick = System.currentTimeMillis();
    }

    /* JADX WARNING: Code restructure failed: missing block: B:11:0x0032, code lost:
        if (r4 != 3) goto L_0x02f8;
     */
    public boolean OnCustomTouchEvent(CustomMotionEvent customMotionEvent) {
        if (!this.locked && (!isHidden() || this.isSelected)) {
            float rawX = customMotionEvent.getRawX();
            float rawY = customMotionEvent.getRawY();
            float relX = customMotionEvent.getRelX();
            float relY = customMotionEvent.getRelY();
            int action = customMotionEvent.getAction() & 255;
            if (action != 0) {
                if (action != 1) {
                    if (action == 2) {
                        int i = this.dragID;
                        if (i == this.DRAG_ID_WHOLE) {
                            this.dX = (rawX - this.previousX) / getZoomFactor();
                            this.dY = (rawY - this.previousY) / getZoomFactor();
                            setX(MainActivity.helperClass.snapPosX(getX() + this.dX, ((float) this.textWidth) * 0.5f, true));
                            setY(MainActivity.helperClass.snapPosY(getY() + this.dY, ((float) this.textHeight) * 0.5f, true));
                            this.previousX = rawX;
                            this.previousY = rawY;
                        } else if (i == this.DRAG_ID_ROTATE) {
                            float angleThreePoints = commonFuncs.getAngleThreePoints(this.rotator.x, this.rotator.y, ((float) this.textWidth) * 0.5f, ((float) this.textHeight) * 0.5f, relX, relY);
                            if (Math.abs(angleThreePoints) >= 1.0f) {
                                rotateText(((float) this.angle) - angleThreePoints, true);
                            }
                        } else if (i == this.DRAG_ID_MAX_WIDTHER) {
                            commonFuncs.rotateAroundFloat(0.0f, 0.0f, ((float) this.textWidth) * 0.5f, ((float) this.textHeight) * 0.5f, this.angle, this.tmpPointPre);
                            if (this.angle == 0) {
                                relX = MainActivity.helperClass.snapPosX(relX + getX(), false) - getX();
                            }
                            setMax(relX);
                            this.textDraw.measure(0, 0);
                            if (this.angle != 0) {
                                commonFuncs.rotateAroundFloat(0.0f, 0.0f, ((float) this.textDraw.getMeasuredWidth()) * 0.5f, ((float) this.textDraw.getMeasuredHeight()) * 0.5f, this.angle, this.tmpPointPost);
                                setX(getX() + (this.tmpPointPre[0] - this.tmpPointPost[0]));
                                setY(getY() + (this.tmpPointPre[1] - this.tmpPointPost[1]));
                            }
                        } else if (i == this.DRAG_ID_RESIZER) {
                            int i2 = this.textWidth;
                            commonFuncs.rotateAroundFloat((float) i2, 0.0f, ((float) i2) * 0.5f, ((float) this.textHeight) * 0.5f, this.angle, this.tmpPointPre);
                            float textSize = getTextSize();
                            int i3 = this.textWidth;
                            setTextSize(textSize * Math.min(relY / ((float) this.textHeight), ((-relX) + ((float) i3)) / ((float) i3)));
                            if (this.resizeListener != null) {
                                this.resizeListener.resized();
                            }
                            this.textDraw.measure(0, 0);
                            commonFuncs.rotateAroundFloat((float) this.textDraw.getMeasuredWidth(), 0.0f, ((float) this.textDraw.getMeasuredWidth()) * 0.5f, ((float) this.textDraw.getMeasuredHeight()) * 0.5f, this.angle, this.tmpPointPost);
                            setX(getX() + (this.tmpPointPre[0] - this.tmpPointPost[0]));
                            setY(getY() + (this.tmpPointPre[1] - this.tmpPointPost[1]));
                        }
                    }
                }
                if (Math.abs(this.downX - rawX) <= this.clickTolerance && Math.abs(this.downY - rawY) <= this.clickTolerance) {
                    clicked();
                }
                MainActivity.helperClass.motionActionUp();
                if (!(getX() == this.oldPosX && getY() == this.oldPosY && ((float) this.textDraw.userMaxWidth) == this.oldMaxW && this.angle == this.oldAngle && getTextSize() == this.oldTextSize)) {
                    if (this.dragID == this.DRAG_ID_ROTATE && this.rotationListener != null) {
                        this.rotationListener.rotated(this.angle);
                    } else if (this.dragID != this.DRAG_ID_RESIZER || this.resizeListener == null) {
                        OnSelectEventListener onSelectEventListener = this.SelectListener;
                        if (onSelectEventListener != null) {
                            onSelectEventListener.onEvent_TextGeometryChanged(geometryToBundle(this.oldPosX, this.oldPosY, this.oldMaxW, this.oldTextSize, this.oldAngle), this.reference);
                        }
                    } else {
                        this.resizeListener.resized();
                    }
                }
                this.dragID = -1;
                invalidate();
            } else {
                this.downX = rawX;
                this.downY = rawY;
                this.dX = 0.0f;
                this.dY = 0.0f;
                this.previousX = rawX;
                this.previousY = rawY;
                this.oldMaxW = (float) this.textDraw.userMaxWidth;
                this.oldTextSize = getTextSize();
                this.oldPosX = getX();
                this.oldPosY = getY();
                this.oldAngle = this.angle;
                boolean z = relX >= 0.0f && relX <= ((float) this.textWidth) && relY >= 0.0f && relY <= ((float) this.textHeight);
                if (!this.isSelected && !z) {
                    return false;
                }
                if (!this.isCurved && relY >= 0.0f && relY <= ((float) this.textHeight) && Math.abs(this.maxWidther.x - relX) <= ((float) (getBigRadius() * 2))) {
                    this.dragID = this.DRAG_ID_MAX_WIDTHER;
                } else if (!this.isCurved && dist(relX, relY, this.resizer) <= ((float) getBigRadius()) * 1.5f) {
                    this.dragID = this.DRAG_ID_RESIZER;
                } else if (z) {
                    this.dragID = this.DRAG_ID_WHOLE;
                } else if (dist(relX, relY, this.rotator) <= ((float) (getBigRadius() * 2))) {
                    this.dragID = this.DRAG_ID_ROTATE;
                }
                OnSelectEventListener onSelectEventListener2 = this.SelectListener;
                if (onSelectEventListener2 != null && !this.isSelected) {
                    onSelectEventListener2.onEvent_SelectText(this.assigned_id);
                }
                invalidate();
            }
            return true;
        }
        return false;
    }

    /* access modifiers changed from: package-private */
    public float dist(float f, float f2, PointF pointF) {
        return (float) Math.sqrt((double) (((f - pointF.x) * (f - pointF.x)) + ((f2 - pointF.y) * (f2 - pointF.y))));
    }

    public void setTextAlign(int i) {
        this.textDraw.setGravity(i);
        requestLayout();
        fullRedraw();
    }

    public void setJustify(boolean z) {
        this.textDraw.setJustifyAlign(z);
        requestLayout();
        fullRedraw();
    }

    public int getTextAlign() {
        return this.textDraw.getGravity();
    }

    public boolean getTextJustify() {
        return this.textDraw.isJustifyAlign();
    }

    public void updateBackground(boolean z, int i, int i2, GradientMaker.GradientFill gradientFill, float f, float f2, float f3, float f4, int i3) {
        this.isBackgroundEnabled = z;
        if (z) {
            this.background_fill_type = i;
            this.background_usedGradient = gradientFill != null ? gradientFill.copy() : null;
            this.background_color = i2;
            this.background_addHorizontalL = f;
            this.background_addHorizontalR = f2;
            this.background_addVerticalT = f3;
            this.background_addVerticalB = f4;
            this.background_border_radius = i3;
        }
        invalidate();
    }

    public int getBackground_color() {
        return this.background_color;
    }

    public float getBackground_addHorizontalL() {
        return this.background_addHorizontalL;
    }

    public float getBackground_addHorizontalR() {
        return this.background_addHorizontalR;
    }

    public float getBackground_addVerticalT() {
        return this.background_addVerticalT;
    }

    public float getBackground_addVerticalB() {
        return this.background_addVerticalB;
    }

    public int getBackground_border_radius() {
        return this.background_border_radius;
    }

    public GradientMaker.GradientFill getBackground_usedGradient() {
        return this.background_usedGradient;
    }

    public int getBackground_usedType() {
        return this.background_fill_type;
    }

    public boolean getBackground_enabled() {
        return this.isBackgroundEnabled;
    }

    private void restoreTextStyle(int i, boolean z) {
        if (this.fill_type == 1) {
            this.fill_type = 1;
            this.textDraw.getPaint().setShader((Shader) null);
            this.textDraw.setTextColor(i);
            this.textDraw.getPaint().setColor(i);
        }
        this.textDraw.stroke_enabled = z;
        this.textDraw.restoreColorSpans();
    }

    /* access modifiers changed from: package-private */
    public void applyCamera(Canvas canvas, Camera camera) {
        camera.getMatrix(this.mMatrix);
        this.mMatrix.preTranslate(-this.viewCenter.x, -this.viewCenter.y);
        this.mMatrix.postTranslate(this.viewCenter.x, this.viewCenter.y);
        canvas.concat(this.mMatrix);
    }

    /* access modifiers changed from: package-private */
    public float getRenderScaleF() {
        if (this.renderMode) {
            return this.renderScaleF;
        }
        return 1.0f;
    }

    /* access modifiers changed from: package-private */
    public int getBigRadius() {
        return (int) Math.min(((float) Math.min(this.textHeight, this.textWidth)) * 0.45f, this.bigBallRadius);
    }

    public void tempDisableRotations(boolean z, boolean z2, boolean z3) {
        this.tempDisablePerspective = z3;
        this.tempDisableRot = z;
        this.tempDisable3DRots = z2;
        if (z) {
            rotateText(this.angle);
        }
        invalidate();
    }

    public void restoreRotations() {
        this.tempDisable3DRots = false;
        this.tempDisablePerspective = false;
        if (this.tempDisableRot) {
            this.tempDisableRot = false;
            rotateText(this.angle);
        }
        invalidate();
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

    public RectF getBoundsRect() {
        return new RectF(getX(), getY(), getX() + ((float) this.textWidth), getY() + ((float) this.textHeight));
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
        this.bezierMaskRect.set(getX(), getY(), getX() + ((float) this.textWidth), getY() + ((float) this.textHeight));
        fullRedraw();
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

    /* access modifiers changed from: protected */
    public void onDraw(Canvas canvas) {
        boolean z;
        int i;
        int i2;
        int i3;
        float f;
        float f2;
        float f3;
        Canvas canvas2 = canvas;
        int i4 = this.textWidth;
        if (i4 <= 0) {
            i4 = 1;
        }
        this.textWidth = i4;
        int i5 = this.textHeight;
        if (i5 <= 0) {
            i5 = 1;
        }
        this.textHeight = i5;
        this.viewCenter.set(((float) i4) * 0.5f, ((float) i5) * 0.5f);
        int max = Math.max(1, commonFuncs.dpToPxInt(this.threeDDepth));
        updateHandlePos();
        this.paint.setAntiAlias(true);
        this.paint.setDither(true);
        this.paint.setStrokeJoin(Paint.Join.ROUND);
        this.paint.setStrokeWidth(1.0f);
        this.paint.setStyle(Paint.Style.FILL);
        this.paint.setColor(Color.parseColor("#40FFFFFF"));
        this.paint.setStyle(Paint.Style.STROKE);
        this.paint.setColor(Color.parseColor("#007de3"));
        CustomTextView customTextView = this.textDraw;
        customTextView.layout(0, 0, this.textWidth + customTextView.getPaddingRight(), this.textHeight);
        canvas2.save();
        if (!this.perspectiveEnabled || this.tempDisablePerspective) {
            z = true;
            f = 1.0f;
            i3 = 3;
            i2 = 0;
            i = 2;
        } else {
            Matrix matrix = new Matrix();
            int i6 = this.textWidth;
            int i7 = this.textHeight;
            f = 1.0f;
            i3 = 3;
            i2 = 0;
            i = 2;
            z = true;
            matrix.setPolyToPoly(new float[]{0.0f, 0.0f, (float) i6, 0.0f, (float) i6, (float) i7, 0.0f, (float) i7}, 0, new float[]{this.perspectivePoint1.x * ((float) this.textWidth), this.perspectivePoint1.y * ((float) this.textHeight), this.perspectivePoint2.x * ((float) this.textWidth), this.perspectivePoint2.y * ((float) this.textHeight), this.perspectivePoint3.x * ((float) this.textWidth), this.perspectivePoint3.y * ((float) this.textHeight), this.perspectivePoint4.x * ((float) this.textWidth), this.perspectivePoint4.y * ((float) this.textHeight)}, 0, 4);
            canvas2.concat(matrix);
        }
        Camera camera = new Camera();
        camera.rotateY((float) clipAngle(this.textRotationY));
        camera.rotateX((float) clipAngle(this.textRotationX));
        Camera camera2 = new Camera();
        camera2.rotateY((float) clipAngle(this.textRotationY));
        camera2.rotateX((float) clipAngle(this.textRotationX));
        float f4 = (float) max;
        camera2.translate(0.0f, 0.0f, f4);
        canvas2.save();
        applyCamera(canvas2, camera);
        if (this.isBackgroundEnabled && !this.hidden) {
            boolean z2 = z;
            Paint paint2 = new Paint(z2 ? 1 : 0);
            paint2.setDither(z2);
            paint2.setStyle(Paint.Style.FILL);
            RectF rectF = new RectF(-this.background_addHorizontalL, -this.background_addVerticalT, ((float) this.textWidth) + this.background_addHorizontalR, ((float) this.textHeight) + this.background_addVerticalB);
            int i8 = this.background_fill_type;
            if (i8 == 1) {
                paint2.setColor(this.background_color);
                if (Color.alpha(this.background_color) == 255) {
                    applyAlphaToPaint(paint2);
                }
            } else if (i8 == i) {
                paint2.setShader(this.background_usedGradient.getShader(rectF));
                if (!this.background_usedGradient.hasAlpha()) {
                    applyAlphaToPaint(paint2);
                }
            }
            if (this.threeDEnabled) {
                canvas2.restore();
                canvas2.save();
                applyCamera(canvas2, camera2);
            }
            int i9 = this.background_border_radius;
            canvas2.drawRoundRect(rectF, (float) i9, (float) i9, paint2);
            if (this.threeDEnabled) {
                canvas2.restore();
                canvas2.save();
                applyCamera(canvas2, camera);
            }
        }
        if (this.textureSrc.checkValid() && this.textureBmb == null) {
            loadTexture();
        }
        if (this.textureBmb == null || !this.textureSrc.checkValid()) {
            this.textDraw.setTextureShader((BitmapShader) null);
        } else {
            BitmapShader bitmapShader = new BitmapShader(this.textureBmb, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
            Matrix matrix2 = new Matrix();
            float width = ((float) this.textWidth) / ((float) this.textureBmb.getWidth());
            float height = ((float) this.textHeight) / ((float) this.textureBmb.getHeight());
            if (this.textureMaintainAspect) {
                matrix2.preScale(width, height);
            } else {
                matrix2.preScale(Math.min(width, height), Math.min(width, height));
            }
            int i10 = this.textureScale;
            matrix2.postScale(((float) i10) / 10.0f, ((float) i10) / 10.0f);
            bitmapShader.setLocalMatrix(matrix2);
            this.textDraw.setTextureShader(bitmapShader);
        }
        if ((this.need_redraw && this.dragID != this.DRAG_ID_WHOLE) || this.renderMode) {
            this.bitmap_cache = Bitmap.createBitmap((int) (((float) this.textWidth) * getRenderScaleF()), (int) (((float) this.textHeight) * getRenderScaleF()), Bitmap.Config.ARGB_8888);
            this.tmpCanvas.drawColor(i2, PorterDuff.Mode.CLEAR);
            this.tmpCanvas.setBitmap(this.bitmap_cache);
            this.tmpCanvas.save();
            this.tmpCanvas.scale(getRenderScaleF(), getRenderScaleF());
            this.paint.setFilterBitmap(true);
            this.paint.setDither(true);
            this.textDraw.setMaskFilter(getCurrEmbossEffect());
            this.textDraw.setIncludeEmbossInStroke(isEmbossIncludeStroke());
            this.textDraw.gradient_bounds = null;
            if (this.fill_type == 2) {
                this.textDraw.removeColorSpans();
            }
            this.textDraw.drawMaskListener = null;
            if (this.bezierMaskEnabled) {
                if (this.bezierMaskPath == null) {
                    recreateBezierMaskPath();
                }
                if (this.bezierMaskPath != null && commonFuncs.isValidRect(this.bezierMaskRect)) {
                    final Paint paint3 = new Paint(1);
                    paint3.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
                    this.textDraw.drawMaskListener = new CustomTextView.onFinishDraw() {
                        public void done(Canvas canvas) {
                            canvas.save();
                            canvas.scale(((float) TextComponent.this.textWidth) / TextComponent.this.bezierMaskRect.width(), ((float) TextComponent.this.textHeight) / TextComponent.this.bezierMaskRect.height());
                            canvas.translate(-TextComponent.this.bezierMaskRect.left, -TextComponent.this.bezierMaskRect.top);
                            if (TextComponent.this.bezierMaskIn) {
                                Iterator it = TextComponent.this.bezierMaskPath.iterator();
                                while (it.hasNext()) {
                                    canvas.drawPath((Path) it.next(), paint3);
                                }
                            } else {
                                canvas.drawPath(commonFuncs.invertPath((ArrayList<Path>) TextComponent.this.bezierMaskPath, TextComponent.this.bezierMaskRect.left, TextComponent.this.bezierMaskRect.top, TextComponent.this.bezierMaskRect.right, TextComponent.this.bezierMaskRect.bottom), paint3);
                            }
                            canvas.restore();
                        }
                    };
                }
            }
            this.textDraw.draw(this.tmpCanvas);
            if (this.bitmap_cache != null && (this.fill_type == 2 || ((this.threeDEnabled && this.threeDDepthFillType == 2) || ((this.textDraw.stroke_enabled && this.textDraw.strokeFillType == 2) || this.reflectionEnabled || this.shadow_3d_enabled)))) {
                this.top_padding = getBitmapTopPadding(this.bitmap_cache);
                this.bottom_padding = getBitmapBottomPadding(this.bitmap_cache);
            }
            Rect rect = new Rect(0, 0, this.textWidth, this.textHeight);
            if (this.bitmap_cache != null && (this.fill_type == 2 || ((this.threeDEnabled && this.threeDDepthFillType == 2) || (this.textDraw.stroke_enabled && this.textDraw.strokeFillType == 2)))) {
                rect = new Rect(this.textDraw.getPaddingLeft(), (int) (((float) this.top_padding) / getRenderScaleF()), ((int) (((float) this.bitmap_cache.getWidth()) / getRenderScaleF())) - this.textDraw.getPaddingRight(), (int) (((float) (this.bitmap_cache.getHeight() - this.bottom_padding)) / getRenderScaleF()));
                if (this.fill_type == 2 || this.textDraw.strokeFillType == 2) {
                    if (this.fill_type == 2) {
                        this.textDraw.setBlack();
                        this.textDraw.getPaint().setShader(this.usedGradient.getShader(rect));
                    }
                    if (this.textDraw.strokeFillType == 2) {
                        this.textDraw.gradient_bounds = new Rect(rect.left, rect.top, rect.right, rect.bottom);
                    }
                    this.tmpCanvas.drawColor(0, PorterDuff.Mode.CLEAR);
                    this.textDraw.draw(this.tmpCanvas);
                }
            }
            this.textDraw.setIncludeEmbossInStroke(true);
            try {
                this.tmpCanvas.restore();
            } catch (IllegalStateException unused) {
            }
            if (this.threeDEnabled) {
                this.bitmap_3d_cache = Bitmap.createBitmap((int) (((float) this.textWidth) * getRenderScaleF()), (int) (((float) this.textHeight) * getRenderScaleF()), Bitmap.Config.ARGB_8888);
                Canvas canvas3 = new Canvas(this.bitmap_3d_cache);
                canvas3.scale(getRenderScaleF(), getRenderScaleF());
                canvas3.drawColor(0, PorterDuff.Mode.CLEAR);
                int color = this.textDraw.getPaint().getColor();
                boolean strokeEnabled = getStrokeEnabled();
                if (!this.threeDStokeInclude) {
                    this.textDraw.stroke_enabled = false;
                }
                this.textDraw.setMaskFilter(getCurr3DEmbossEffect());
                if (!this.threeDDepthColorAutomatic) {
                    this.textDraw.removeColorSpans();
                    this.textDraw.setTextureShader((BitmapShader) null);
                    int i11 = this.threeDDepthFillType;
                    if (i11 == 1) {
                        this.textDraw.tmp_drawing3DDepth = true;
                        this.textDraw.getPaint().setShader((Shader) null);
                        this.textDraw.setTextColor(this.threeDDepthColorFill);
                        this.textDraw.getPaint().setColor(this.threeDDepthColorFill);
                    } else if (i11 == 2) {
                        this.textDraw.getPaint().setShader(this.threeDDepthGradientFill.getShader(rect));
                    }
                }
                this.textDraw.draw(canvas3);
                this.textDraw.tmp_drawing3DDepth = false;
                restoreTextStyle(color, strokeEnabled);
                this.bitmap_3d_cache = blurMask(this.bitmap_3d_cache);
            }
            this.textDraw.drawMaskListener = null;
            if (this.outer_shadow_enabled.booleanValue()) {
                this.bitmap_shadow_outer = updateOuter_Shadow(this.bitmap_cache, getRenderScaleF());
            }
            if (this.shadow_3d_enabled) {
                this.left_padding = getBitmapLeftPadding(this.bitmap_cache);
                int bitmapRightPadding = getBitmapRightPadding(this.bitmap_cache);
                this.right_padding = bitmapRightPadding;
                this.bitmap_shadow_3d = createShadow3d((int) (((float) this.textWidth) - (((float) (this.left_padding + bitmapRightPadding)) / getRenderScaleF())), max, getRenderScaleF());
            }
            if (this.reflectionEnabled) {
                this.bitmap_cache_reflection = flipBitmap(this.bitmap_cache);
                if (this.outer_shadow_enabled.booleanValue()) {
                    this.bitmap_shadow_outer_reflection = flipBitmap(this.bitmap_shadow_outer);
                }
            }
            this.textDraw.setMaskFilter((EmbossMaskFilter) null);
            this.need_redraw = false;
        }
        if (!this.hidden) {
            if (this.shadow_3d_enabled) {
                draw3dShadow(canvas2, camera, max, getRenderScaleF());
            }
            if (this.threeDEnabled) {
                Paint paint4 = new Paint();
                paint4.setAntiAlias(true);
                paint4.setDither(true);
                paint4.setFilterBitmap(true);
                applyAlphaToPaint(paint4);
                paint4.setColorFilter(new PorterDuffColorFilter(Color.argb((int) ((((float) this.threeDDepthDarken) / 100.0f) * 220.0f), 0, 0, 0), PorterDuff.Mode.SRC_ATOP));
                float max2 = f / ((float) Math.max(this.threeDQuality, 1));
                int ceil = (int) Math.ceil((double) (f4 / max2));
                Rect rect2 = new Rect(0, 0, this.bitmap_3d_cache.getWidth(), this.bitmap_3d_cache.getHeight());
                Rect rect3 = new Rect(0, 0, this.textWidth, this.textHeight);
                int i12 = this.threeDViewType;
                if (i12 == 1) {
                    canvas2.restore();
                    if (this.outer_shadow_enabled.booleanValue()) {
                        canvas2.save();
                        applyCamera(canvas2, camera2);
                        Paint paint5 = new Paint();
                        paint5.setColorFilter(new PorterDuffColorFilter(solidColor(this.outer_shadow_color), PorterDuff.Mode.SRC_ATOP));
                        paint5.setFilterBitmap(true);
                        paint5.setDither(true);
                        paint5.setAlpha(Color.alpha(this.outer_shadow_color));
                        if (isTextOpacityShadowInclude()) {
                            applyAlphaToPaint(paint5);
                        }
                        canvas2.save();
                        canvas2.translate((float) this.outer_shadow_dx, (float) this.outer_shadow_dy);
                        Bitmap bitmap = this.bitmap_shadow_outer;
                        f3 = -1.0f;
                        Rect rect4 = new Rect(0, 0, this.bitmap_shadow_outer.getWidth(), this.bitmap_shadow_outer.getHeight());
                        int i13 = this.outer_shadow_padding;
                        f2 = max2;
                        canvas2.drawBitmap(bitmap, rect4, new Rect(-i13, -i13, this.textWidth + i13, this.textHeight + i13), paint5);
                        canvas2.restore();
                        canvas2.restore();
                    } else {
                        f2 = max2;
                        f3 = -1.0f;
                    }
                    for (int i14 = 0; i14 < ceil; i14++) {
                        canvas2.save();
                        camera2.translate(0.0f, 0.0f, f2 * f3);
                        applyCamera(canvas2, camera2);
                        canvas2.drawBitmap(this.bitmap_3d_cache, rect2, rect3, paint4);
                        canvas2.restore();
                    }
                    canvas2.save();
                    applyCamera(canvas2, camera);
                } else if (i12 == i3) {
                    canvas2.save();
                    PointF pointF = new PointF(((float) Math.cos(Math.toRadians((double) this.threeDObliqueAngle))) * f4, ((float) Math.sin(Math.toRadians((double) this.threeDObliqueAngle))) * -1.0f * f4);
                    PointF invertVector = invertVector(divideVector(pointF, ceil));
                    canvas2.translate(pointF.x, pointF.y);
                    if (this.outer_shadow_enabled.booleanValue()) {
                        Paint paint6 = new Paint();
                        paint6.setColorFilter(new PorterDuffColorFilter(solidColor(this.outer_shadow_color), PorterDuff.Mode.SRC_ATOP));
                        paint6.setFilterBitmap(true);
                        paint6.setAlpha(Color.alpha(this.outer_shadow_color));
                        if (isTextOpacityShadowInclude()) {
                            applyAlphaToPaint(paint6);
                        }
                        paint6.setDither(true);
                        canvas2.save();
                        canvas2.translate((float) this.outer_shadow_dx, (float) this.outer_shadow_dy);
                        Bitmap bitmap2 = this.bitmap_shadow_outer;
                        Rect rect5 = new Rect(0, 0, this.bitmap_shadow_outer.getWidth(), this.bitmap_shadow_outer.getHeight());
                        int i15 = this.outer_shadow_padding;
                        canvas2.drawBitmap(bitmap2, rect5, new Rect(-i15, -i15, this.textWidth + i15, this.textHeight + i15), paint6);
                        canvas2.restore();
                    }
                    for (int i16 = 0; i16 < ceil; i16++) {
                        canvas2.translate(invertVector.x, invertVector.y);
                        canvas2.drawBitmap(this.bitmap_3d_cache, (Rect) null, rect3, paint4);
                    }
                    canvas2.restore();
                }
            }
            if (this.reflectionEnabled && !this.threeDEnabled) {
                canvas2.save();
                canvas2.translate(0.0f, (((float) (this.bitmap_cache.getHeight() - (this.bottom_padding * 2))) / getRenderScaleF()) + ((float) this.reflection_dy));
                if (this.outer_shadow_enabled.booleanValue()) {
                    Paint paint7 = new Paint();
                    paint7.setColorFilter(new PorterDuffColorFilter(solidColor(this.outer_shadow_color), PorterDuff.Mode.SRC_ATOP));
                    paint7.setFilterBitmap(true);
                    paint7.setDither(true);
                    paint7.setAlpha(Color.alpha(this.outer_shadow_color));
                    if (isTextOpacityShadowInclude()) {
                        applyAlphaToPaint(paint7);
                    }
                    canvas2.save();
                    canvas2.translate((float) this.outer_shadow_dx, (float) this.outer_shadow_dy);
                    Bitmap bitmap3 = this.bitmap_shadow_outer_reflection;
                    Rect rect6 = new Rect(0, 0, this.bitmap_shadow_outer.getWidth(), this.bitmap_shadow_outer.getHeight());
                    int i17 = this.outer_shadow_padding;
                    canvas2.drawBitmap(bitmap3, rect6, new Rect(-i17, -i17, this.textWidth + i17, this.textHeight + i17), paint7);
                    canvas2.restore();
                }
                canvas2.restore();
            }
            this.paint.setColorFilter((ColorFilter) null);
            this.paint.setXfermode((Xfermode) null);
            this.paint.setFilterBitmap(true);
            if (this.outer_shadow_enabled.booleanValue() && !this.threeDEnabled) {
                Paint paint8 = new Paint();
                paint8.setColorFilter(new PorterDuffColorFilter(solidColor(this.outer_shadow_color), PorterDuff.Mode.SRC_ATOP));
                paint8.setAlpha(Color.alpha(this.outer_shadow_color));
                paint8.setFilterBitmap(true);
                paint8.setDither(true);
                if (isTextOpacityShadowInclude()) {
                    applyAlphaToPaint(paint8);
                }
                canvas2.save();
                canvas2.translate((float) this.outer_shadow_dx, (float) this.outer_shadow_dy);
                Bitmap bitmap4 = this.bitmap_shadow_outer;
                Rect rect7 = new Rect(0, 0, this.bitmap_shadow_outer.getWidth(), this.bitmap_shadow_outer.getHeight());
                int i18 = this.outer_shadow_padding;
                canvas2.drawBitmap(bitmap4, rect7, new Rect(-i18, -i18, this.textWidth + i18, this.textHeight + i18), paint8);
                canvas2.restore();
            }
            if (this.reflectionEnabled) {
                canvas2.save();
                canvas2.translate(0.0f, (((float) (this.bitmap_cache.getHeight() - (this.bottom_padding * 2))) / getRenderScaleF()) + ((float) this.reflection_dy));
                this.paint.setFilterBitmap(true);
                this.paint.setDither(true);
                applyAlphaToPaint(this.paint);
                canvas2.drawBitmap(this.bitmap_cache_reflection, new Rect(0, 0, this.bitmap_cache.getWidth(), this.bitmap_cache.getHeight()), new Rect(0, 0, this.textWidth, this.textHeight), this.paint);
                resetAlphaToPaint(this.paint);
                canvas2.restore();
            }
            this.paint.setFilterBitmap(true);
            this.paint.setDither(true);
            this.paint.setAntiAlias(true);
            applyAlphaToPaint(this.paint);
            canvas2.drawBitmap(this.bitmap_cache, (Rect) null, new Rect(0, 0, this.textWidth, this.textHeight), this.paint);
            resetAlphaToPaint(this.paint);
        }
        canvas2.restore();
        canvas2.restore();
        if (this.isSelected && !this.renderMode) {
            canvas2.drawRect(0.0f, 0.0f, (float) this.textWidth, (float) this.textHeight, this.paintSelectedBg);
            canvas.drawRect(0.0f, 0.0f, (float) this.textWidth, (float) this.textHeight, this.paintSelectedBorder);
            canvas.drawRect(0.0f, 0.0f, (float) this.textWidth, (float) this.textHeight, this.paintSelected);
        }
        drawHandles(canvas);
    }

    /* access modifiers changed from: package-private */
    public int solidColor(int i) {
        return Color.argb(255, Color.red(i), Color.green(i), Color.blue(i));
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
                this.textureBmb = commonFuncs.cropRotBitmap(commonFuncs.getBitmapFromPath(this.textureSrc.getPath(), commonFuncs.getInSampleSize(dimensionsFromPath[0], i, (int) (((float) this.textWidth) * getRenderScaleF()), (int) (((float) this.textHeight) * getRenderScaleF()))), this.texturePortion, this.textureInRot, this.textureFlipH, this.textureFlipV);
            } catch (Exception unused) {
                this.textureBmb = null;
            }
        }
    }

    public void setPerspectiveEnabled(boolean z) {
        this.perspectiveEnabled = z;
        invalidate();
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

    public TextPaint getUsedTextPaint() {
        return this.textDraw.getPaint();
    }

    public int getTextOpacity() {
        return this.textOpacity;
    }

    public void setTextOpacity(int i) {
        this.textOpacity = i;
        invalidate();
    }

    public boolean isTextOpacityShadowInclude() {
        return this.textOpacityShadowInclude;
    }

    public void setTextOpacityShadowInclude(boolean z) {
        this.textOpacityShadowInclude = z;
        invalidate();
    }

    private void applyAlphaToPaint(Paint paint2) {
        paint2.setAlpha((int) ((((float) this.textOpacity) / 100.0f) * 255.0f));
    }

    private void resetAlphaToPaint(Paint paint2) {
        paint2.setAlpha(255);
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

    public GradientMaker.GradientFill getThreeDDepthGradientFill() {
        return this.threeDDepthGradientFill;
    }

    private int clipAngle(int i) {
        if (this.tempDisable3DRots) {
            return 0;
        }
        if (this.threeDEnabled) {
            int i2 = this.threeDViewType;
            if (i2 == 3) {
                return 0;
            }
            if (i2 == 1) {
                if (i > 90) {
                    return 90;
                }
                if (i < -90) {
                    return -90;
                }
            }
        }
        return i;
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

    public int getThreeDViewType() {
        return this.threeDViewType;
    }

    private Bitmap drawWithMask(Bitmap bitmap, Path path, int i, float f) {
        Bitmap createBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        Paint paint2 = new Paint();
        paint2.setFilterBitmap(true);
        paint2.setDither(true);
        paint2.setAntiAlias(true);
        paint2.setColor(-1);
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint2);
        canvas.save();
        canvas.scale(f, f);
        float f2 = (float) i;
        canvas.translate(f2, f2);
        paint2.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.CLEAR));
        canvas.drawPath(path, paint2);
        canvas.restore();
        return createBitmap;
    }

    private static int getBitmapLeftPadding(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[height];
        int i = 0;
        while (i < width) {
            Bitmap bitmap2 = bitmap;
            bitmap2.getPixels(iArr, 0, 1, i, 0, 1, height);
            for (int i2 = 0; i2 < height; i2++) {
                if (Color.alpha(iArr[i2]) != 0) {
                    return i;
                }
            }
            i++;
            bitmap = bitmap2;
        }
        return -1;
    }

    private static int getBitmapRightPadding(Bitmap bitmap) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[height];
        int i = width - 1;
        while (i >= 0) {
            Bitmap bitmap2 = bitmap;
            bitmap2.getPixels(iArr, 0, 1, i, 0, 1, height);
            for (int i2 = 0; i2 < height; i2++) {
                if (Color.alpha(iArr[i2]) != 0) {
                    return width - (i + 1);
                }
            }
            i--;
            bitmap = bitmap2;
        }
        return -1;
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

    private EmbossMaskFilter getCurrEmbossEffect() {
        double radians = Math.toRadians((double) this.EmbossLightAngle);
        if (!this.EmbossEnabled) {
            return null;
        }
        return new EmbossMaskFilter(new float[]{(float) (Math.cos(radians) * -1.0d), (float) Math.sin(radians), ((float) this.EmbossIntensity) / 100.0f}, ((float) this.EmbossAmbient) / 100.0f, (((float) this.EmbossHardness) * 6.0f) / 100.0f, (((float) this.EmbossBevel) * 5.0f) / 100.0f);
    }

    private EmbossMaskFilter getCurr3DEmbossEffect() {
        double radians = Math.toRadians((double) this.EmbossLightAngle);
        if (!this.threeDLightingEnabled) {
            return null;
        }
        return new EmbossMaskFilter(new float[]{(float) (Math.cos(radians) * -1.0d), (float) Math.sin(radians), ((float) this.threeDLightingIntensity) / 100.0f}, ((float) (100 - this.threeDLightingShadow)) / 100.0f, (((float) this.threeDLightingSpecularHardness) * 6.0f) / 100.0f, 2.5f);
    }

    private Bitmap flipBitmap(Bitmap bitmap) {
        float height = (((float) bitmap.getHeight()) / ((float) this.bitmap_cache.getHeight())) * ((float) this.top_padding);
        float height2 = (((float) bitmap.getHeight()) / ((float) this.bitmap_cache.getHeight())) * ((float) this.bottom_padding);
        Bitmap createBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        canvas.scale(1.0f, -1.0f, (float) (bitmap.getWidth() / 2), (float) (bitmap.getHeight() / 2));
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, (Paint) null);
        Paint paint2 = new Paint();
        paint2.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.DST_IN));
        paint2.setShader(new LinearGradient(0.0f, height, 0.0f, ((float) bitmap.getHeight()) - height2, Color.argb(0, 255, 255, 255), Color.argb(140, 255, 255, 255), Shader.TileMode.CLAMP));
        canvas.drawRect(0.0f, height, (float) bitmap.getWidth(), ((float) bitmap.getHeight()) - height2, paint2);
        return createBitmap;
    }

    private void draw3dShadow(Canvas canvas, Camera camera, int i, float f) {
        Camera camera2 = new Camera();
        camera2.rotateY((float) clipAngle(this.textRotationY));
        camera2.rotateX((float) (clipAngle(this.textRotationX) + 90));
        camera2.translate(0.0f, ((float) i) - this.viewCenter.y, this.viewCenter.y - (((float) this.bottom_padding) / f));
        canvas.restore();
        canvas.save();
        applyCamera(canvas, camera2);
        Paint paint2 = new Paint(1);
        paint2.setColorFilter(new PorterDuffColorFilter(this.shadow_3d_color, PorterDuff.Mode.SRC_ATOP));
        paint2.setAlpha((int) ((((float) this.shadow_3d_transparency) / 100.0f) * 255.0f));
        if (isTextOpacityShadowInclude()) {
            applyAlphaToPaint(paint2);
        }
        paint2.setDither(true);
        paint2.setFilterBitmap(true);
        int dpToPxInt = this.shadow_3d_radius + commonFuncs.dpToPxInt(this.shadow_3d_expand);
        canvas.save();
        canvas.translate(((float) this.left_padding) / f, 0.0f);
        float f2 = (float) (-dpToPxInt);
        canvas.drawBitmap(this.bitmap_shadow_3d, (Rect) null, new RectF(f2, f2, ((float) (this.textWidth + dpToPxInt)) - (((float) (this.left_padding + this.right_padding)) / f), (float) (i + dpToPxInt)), paint2);
        canvas.restore();
        canvas.restore();
        canvas.save();
        applyCamera(canvas, camera);
    }

    public void setReflection(boolean z, int i) {
        this.reflectionEnabled = z;
        this.reflection_dy = i;
        fullRedraw();
    }

    public void setMax(float f) {
        float f2;
        this.textDraw.userMaxWidth = (double) f;
        if (f <= 0.0f) {
            this.textDraw.userMaxWidth = -1.0d;
            f2 = 2.1474836E9f;
        } else {
            f2 = Math.max(f, (float) (this.textDraw.getPaddingRight() + this.textDraw.getPaddingLeft()));
        }
        this.textDraw.setMaxWidth((int) f2);
        fullRedraw();
        requestLayout();
    }

    private Bitmap createShadow3d(int i, int i2, float f) {
        int dpToPxInt = commonFuncs.dpToPxInt(this.shadow_3d_expand);
        int dpToPxInt2 = (this.shadow_3d_radius + commonFuncs.dpToPxInt(this.shadow_3d_expand)) * 2;
        Bitmap createBitmap = Bitmap.createBitmap((int) (((float) (i + dpToPxInt2)) * f), (int) (((float) (dpToPxInt2 + i2)) * f), Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        Paint paint2 = new Paint();
        paint2.setDither(true);
        paint2.setAntiAlias(true);
        float max = Math.max(0.1f, (float) this.shadow_3d_radius);
        int i3 = dpToPxInt * 2;
        RectF rectF = new RectF(0.0f, 0.0f, (float) (i + i3), (float) (i2 + i3));
        paint2.setMaskFilter(new BlurMaskFilter(max, BlurMaskFilter.Blur.NORMAL));
        paint2.setColor(ViewCompat.MEASURED_STATE_MASK);
        canvas.scale(f, f);
        int i4 = this.shadow_3d_radius;
        canvas.translate((float) i4, (float) i4);
        canvas.drawRect(rectF, paint2);
        return createBitmap;
    }

    public Bitmap updateOuter_Shadow(Bitmap bitmap, float f) {
        Bitmap bitmap2;
        if (this.outer_shadow_radius < 1.0f) {
            return bitmap;
        }
        int i = this.textWidth;
        int i2 = this.outer_shadow_padding;
        Bitmap createBitmap = Bitmap.createBitmap((int) (((float) (i + (i2 * 2))) * f), (int) (((float) (this.textHeight + (i2 * 2))) * f), Bitmap.Config.ARGB_8888);
        float f2 = this.outer_shadow_radius;
        float f3 = (f2 / 2.0f) * f;
        if (this.outer_glow_enabled) {
            int i3 = (int) f3;
            Bitmap addPadding = addPadding(bitmap, i3);
            dilate(addPadding, i3);
            bitmap2 = addPadding.extractAlpha();
        } else {
            f3 = f2 * f;
            bitmap2 = bitmap.extractAlpha();
        }
        Canvas canvas = new Canvas(createBitmap);
        Paint paint2 = new Paint();
        paint2.setDither(true);
        paint2.setAntiAlias(true);
        paint2.setMaskFilter(new BlurMaskFilter(f3, BlurMaskFilter.Blur.NORMAL));
        Rect rect = new Rect(0, 0, bitmap2.getWidth(), bitmap2.getHeight());
        rect.offset((int) ((((float) createBitmap.getWidth()) / 2.0f) - rect.exactCenterX()), (int) ((((float) createBitmap.getHeight()) / 2.0f) - rect.exactCenterY()));
        canvas.drawBitmap(bitmap2, (Rect) null, rect, paint2);
        return createBitmap;
    }

    public Bitmap dilate(Bitmap bitmap, int i) {
        int width = bitmap.getWidth();
        int height = bitmap.getHeight();
        int[] iArr = new int[(width * height)];
        bitmap.getPixels(iArr, 0, width, 0, 0, width, height);
        for (int i2 = 0; i2 < height; i2++) {
            for (int i3 = 0; i3 < width; i3++) {
                int i4 = (i2 * width) + i3;
                int alpha = Color.alpha(iArr[i4]);
                int min = Math.min(i2 + i, height - 1);
                int i5 = alpha;
                for (int max = Math.max(i2 - i, 0); max <= min; max++) {
                    i5 = Math.max(i5, Color.alpha(iArr[(max * width) + i3]));
                    if (i5 == 255) {
                        break;
                    }
                }
                iArr[i4] = Color.argb(alpha, i5, 255, 255);
            }
        }
        for (int i6 = 0; i6 < height; i6++) {
            for (int i7 = 0; i7 < width; i7++) {
                int i8 = i6 * width;
                int i9 = i8 + i7;
                int red = Color.red(iArr[i9]);
                int min2 = Math.min(i7 + i, width - 1);
                int i10 = red;
                for (int max2 = Math.max(i7 - i, 0); max2 <= min2; max2++) {
                    i10 = Math.max(i10, Color.red(iArr[i8 + max2]));
                    if (i10 == 255) {
                        break;
                    }
                }
                iArr[i9] = Color.argb(255, red, i10, 255);
            }
        }
        for (int i11 = 0; i11 < height; i11++) {
            for (int i12 = 0; i12 < width; i12++) {
                int i13 = (i11 * width) + i12;
                iArr[i13] = Color.argb(Color.green(iArr[i13]), 255, 255, 255);
            }
        }
        bitmap.setPixels(iArr, 0, width, 0, 0, width, height);
        return bitmap;
    }

    /* access modifiers changed from: package-private */
    public Bitmap addPadding(Bitmap bitmap, int i) {
        int i2 = i * 2;
        Bitmap createBitmap = Bitmap.createBitmap(bitmap.getWidth() + i2, bitmap.getHeight() + i2, Bitmap.Config.ARGB_8888);
        new Canvas(createBitmap).drawBitmap(bitmap, (Rect) null, new Rect(i, i, bitmap.getWidth() + i, bitmap.getHeight() + i), (Paint) null);
        return createBitmap;
    }

    public Bitmap blurMask(Bitmap bitmap) {
        Bitmap createBitmap = Bitmap.createBitmap(bitmap.getWidth(), bitmap.getHeight(), Bitmap.Config.ARGB_8888);
        Paint paint2 = new Paint(1);
        paint2.setAntiAlias(true);
        paint2.setDither(true);
        Canvas canvas = new Canvas();
        canvas.setBitmap(createBitmap);
        paint2.setMaskFilter(new BlurMaskFilter(2.0f, BlurMaskFilter.Blur.INNER));
        canvas.drawBitmap(bitmap.extractAlpha(), 0.0f, 0.0f, paint2);
        paint2.setXfermode(new PorterDuffXfermode(PorterDuff.Mode.SRC_IN));
        canvas.drawBitmap(bitmap, 0.0f, 0.0f, paint2);
        return createBitmap;
    }

    /* access modifiers changed from: protected */
    public void onMeasure(int i, int i2) {
        this.textDraw.measure(0, 0);
        this.textWidth = this.textDraw.getMeasuredWidth();
        int measuredHeight = this.textDraw.getMeasuredHeight();
        this.textHeight = measuredHeight;
        setMeasuredDimension(this.textWidth, measuredHeight);
        setPivotX(((float) this.textWidth) / 2.0f);
        setPivotY(((float) this.textHeight) / 2.0f);
    }

    private void updateHandlePos() {
        this.maxWidther.x = (float) this.textWidth;
        this.maxWidther.y = ((float) this.textHeight) * 0.5f;
        this.rotator.x = ((float) this.textWidth) * 0.5f;
        this.rotator.y = ((float) this.textHeight) + (((float) getBigRadius()) * 0.5f);
        this.resizer.y = (float) this.textHeight;
    }

    private void drawHandles(Canvas canvas) {
        if (this.isSelected && !this.isCurved && !this.renderMode) {
            canvas.drawCircle(this.maxWidther.x, this.maxWidther.y, ((float) getBigRadius()) * 0.7f, this.paintHandlesBorder);
            canvas.drawCircle(this.maxWidther.x, this.maxWidther.y, ((float) getBigRadius()) * 0.7f, this.dragID == this.DRAG_ID_MAX_WIDTHER ? this.paintHandlesHighlight : this.paintHandles);
            canvas.drawCircle(this.resizer.x, this.resizer.y, ((float) getBigRadius()) * 0.7f, this.paintHandlesBorder);
            canvas.drawCircle(this.resizer.x, this.resizer.y, ((float) getBigRadius()) * 0.7f, this.dragID == this.DRAG_ID_RESIZER ? this.paintHandlesHighlight : this.paintHandles);
            canvas.drawArc(new RectF(this.rotator.x - ((float) getBigRadius()), this.rotator.y - ((float) getBigRadius()), this.rotator.x + ((float) getBigRadius()), this.rotator.y + ((float) getBigRadius())), 30.0f, 120.0f, false, this.paintHandleRotateBorder);
            canvas.drawArc(new RectF(this.rotator.x - ((float) getBigRadius()), this.rotator.y - ((float) getBigRadius()), this.rotator.x + ((float) getBigRadius()), this.rotator.y + ((float) getBigRadius())), 30.0f, 120.0f, false, this.paintHandleRotate);
        }
    }

    public void setTextSize(float f) {
        if (f <= 0.0f) {
            f = 1.0f;
        }
        this.textDraw.updateTextSize(f);
        requestLayout();
        fullRedraw();
    }

    public float getTextSize() {
        return this.textDraw.userTextSize;
    }

    public void rotateText(int i) {
        rotateText((float) i, false);
    }

    private void rotateText(float f, boolean z) {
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
    }

    public boolean isSelected() {
        return this.isSelected;
    }

    public void toggleSelect(boolean z) {
        if (z != this.isSelected) {
            this.isSelected = z;
            OnTextNotifyLayers onTextNotifyLayers = this.layersListener;
            if (onTextNotifyLayers != null) {
                onTextNotifyLayers.selectionChanged(z);
            }
            invalidate();
        }
    }

    public String returnText() {
        return this.textDraw.returnActualText();
    }

    public void setBold(int i, int i2) {
        this.textDraw.setBoldToSelection(i, i2);
        this.textDraw.textUpdated();
        requestLayout();
        fullRedraw();
    }

    public void setItalic(int i, int i2) {
        this.textDraw.setItalicToSelection(i, i2);
        this.textDraw.textUpdated();
        requestLayout();
        fullRedraw();
    }

    public void setUnderline(int i, int i2) {
        this.textDraw.setUnderToSelection(i, i2);
        this.textDraw.textUpdated();
        requestLayout();
        fullRedraw();
    }

    public void clearStyles(int i, int i2) {
        this.textDraw.clearStyles(i, i2);
        this.textDraw.textUpdated();
        requestLayout();
        fullRedraw();
    }

    public void setLineSpacing(int i) {
        this.textDraw.setLineSpacing((float) i, 1.0f);
        this.textDraw.spacing = i;
        requestLayout();
        fullRedraw();
    }

    public int getLineSpacing() {
        return this.textDraw.spacing;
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
        if (i2 != 0 && i != 0) {
            if (i3 == 0) {
                i3 = i;
            }
            if (i4 == 0) {
                i4 = i2;
            }
            setX((getX() / ((float) i3)) * ((float) i));
            setY((getY() / ((float) i4)) * ((float) i2));
        }
    }

    /* access modifiers changed from: protected */
    public void dispatchDraw(Canvas canvas) {
        canvas.setDrawFilter(new PaintFlagsDrawFilter(1, 1));
        super.dispatchDraw(canvas);
    }

    public boolean isNeverEdited() {
        return this.neverEdited;
    }

    public void setText(String str, boolean z) {
        setText(str, z, -1);
    }

    public void setText(String str, boolean z, int i) {
        int countLines = countLines(this.textDraw.returnActualText());
        int lineCount = this.textDraw.getLineCount();
        this.textDraw.updateText(str, i);
        this.neverEdited = false;
        if (lineCount == countLines) {
            this.textDraw.userMaxWidth = -1.0d;
            this.textDraw.setMaxWidth(Integer.MAX_VALUE);
        }
        this.textDraw.measure(0, 0);
        this.textWidth = this.textDraw.getMeasuredWidth();
        this.textHeight = this.textDraw.getMeasuredHeight();
        if (z) {
            float containerWidth = ((float) MainActivity.helperClass.getContainerWidth()) - getX();
            if (((float) this.textWidth) > containerWidth) {
                this.textDraw.userMaxWidth = (double) containerWidth;
                this.textDraw.setMaxWidth((int) containerWidth);
            }
        }
        OnTextNotifyLayers onTextNotifyLayers = this.layersListener;
        if (onTextNotifyLayers != null) {
            onTextNotifyLayers.textChanged();
        }
        requestLayout();
        fullRedraw();
    }

    /* access modifiers changed from: package-private */
    public int countLines(String str) {
        int i = 0;
        int i2 = 1;
        while (true) {
            i = str.indexOf("\n", i) + 1;
            if (i == 0) {
                return i2;
            }
            i2++;
        }
    }

    private Point rotatePoint(Point point, Point point2, double d) {
        double d2 = d * 0.017453292519943295d;
        double cos = Math.cos(d2);
        double sin = Math.sin(d2);
        Point point3 = new Point();
        point3.x = (int) Math.floor(((((double) (point.x - point2.x)) * cos) - (((double) (point.y - point2.y)) * sin)) + ((double) point2.x));
        point3.y = (int) Math.floor((sin * ((double) (point.x - point2.x))) + (cos * ((double) (point.y - point2.y))) + ((double) point2.y));
        return point3;
    }

    /* access modifiers changed from: package-private */
    public Bundle styleIntervalsToBundle(spansIntervals spansintervals) {
        Bundle bundle = new Bundle();
        int i = 1;
        for (interval next : spansintervals.getIntervals()) {
            Bundle bundle2 = new Bundle();
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_START, next.getStart());
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_END, next.getEnd());
            bundle.putBundle("interval" + i, bundle2);
            i++;
        }
        return bundle;
    }

    /* access modifiers changed from: package-private */
    public Bundle colorIntervalsToBundle(spansIntervals spansintervals) {
        Bundle bundle = new Bundle();
        int i = 1;
        for (interval next : spansintervals.getIntervals()) {
            Bundle bundle2 = new Bundle();
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_START, next.getStart());
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_END, next.getEnd());
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_COLOR, next.getColor());
            bundle.putBundle("interval" + i, bundle2);
            i++;
        }
        return bundle;
    }

    public static Bundle fontIntervalsToBundle(spansIntervals spansintervals) {
        Bundle bundle = new Bundle();
        int i = 1;
        for (interval next : spansintervals.getIntervals()) {
            Bundle bundle2 = new Bundle();
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_START, next.getStart());
            bundle2.putInt(appStateConstants.TEXTS_SPANS_INTERVALS_END, next.getEnd());
            bundle2.putString(appStateConstants.TEXTS_SPANS_INTERVALS_FONT, next.getFont().getPath());
            bundle.putBundle("interval" + i, bundle2);
            i++;
        }
        return bundle;
    }

    /* access modifiers changed from: package-private */
    public spansIntervals bundleToStyleIntervals(Bundle bundle) {
        if (bundle == null) {
            return null;
        }
        spansIntervals spansintervals = new spansIntervals();
        for (String str : bundle.keySet()) {
            if (bundle.get(str) instanceof Bundle) {
                Bundle bundle2 = bundle.getBundle(str);
                spansintervals.addIntervalNoCheck(new interval(bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_START, 0), bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_END, 0)));
            }
        }
        return spansintervals;
    }

    /* access modifiers changed from: package-private */
    public spansIntervals bundleToColorIntervals(Bundle bundle) {
        if (bundle == null) {
            return null;
        }
        spansIntervals spansintervals = new spansIntervals();
        for (String str : bundle.keySet()) {
            if (bundle.get(str) instanceof Bundle) {
                Bundle bundle2 = bundle.getBundle(str);
                spansintervals.addIntervalNoCheck(new interval(bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_START, 0), bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_END, 0), bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_COLOR, ViewCompat.MEASURED_STATE_MASK)));
            }
        }
        return spansintervals;
    }

    /* access modifiers changed from: package-private */
    public spansIntervals bundleToFontIntervals(Bundle bundle) {
        Bundle bundle2;
        if (bundle == null) {
            return null;
        }
        spansIntervals spansintervals = new spansIntervals();
        for (String str : bundle.keySet()) {
            if ((bundle.get(str) instanceof Bundle) && (bundle2 = bundle.getBundle(str)) != null) {
                int i = bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_START, 0);
                int i2 = bundle2.getInt(appStateConstants.TEXTS_SPANS_INTERVALS_END, 0);
                String string = bundle2.getString(appStateConstants.TEXTS_SPANS_INTERVALS_FONT);
                if (string == null) {
                    string = "";
                }
                spansintervals.addIntervalNoCheck(new interval(i, i2, new customTypeface(string, createFontFromPath(string))));
            }
        }
        return spansintervals;
    }

    private Bundle geometryToBundle(float f, float f2, float f3, float f4, int i) {
        Bundle bundle = new Bundle();
        bundle.putBoolean(appStateConstants.OBJECT_GEOMETRY_ONLY, true);
        bundle.putString(appStateConstants.TEXT_REFERENCE, this.reference);
        bundle.putInt("shapeX", (int) f);
        bundle.putInt("shapeY", (int) f2);
        bundle.putInt("shapeOldContainerWidth", MainActivity.helperClass.getContainerWidth());
        bundle.putInt("shapeOldContainerHeight", MainActivity.helperClass.getContainerHeight());
        bundle.putInt(appStateConstants.TEXT_MAX_WIDTH, (int) f3);
        bundle.putString(appStateConstants.TEXT_TEXT_SIZE, String.valueOf(f4));
        bundle.putString(appStateConstants.TEXT_ROTATION, String.valueOf(i));
        return bundle;
    }

    public Bundle saveToBundle() {
        Bundle bundle = new Bundle();
        bundle.putString(appStateConstants.TEXT_REFERENCE, this.reference);
        bundle.putInt("shapeX", (int) getX());
        bundle.putInt("shapeY", (int) getY());
        bundle.putInt("shapeOldContainerWidth", MainActivity.helperClass.getContainerWidth());
        bundle.putInt("shapeOldContainerHeight", MainActivity.helperClass.getContainerHeight());
        bundle.putInt(appStateConstants.TEXT_MAX_WIDTH, (int) this.textDraw.userMaxWidth);
        bundle.putString(appStateConstants.TEXT_TEXT_SIZE, String.valueOf(getTextSize()));
        bundle.putString(appStateConstants.TEXT_ROTATION, String.valueOf(this.angle));
        bundle.putBoolean(appStateConstants.OBJECT_HIDDEN, this.hidden);
        bundle.putBoolean(appStateConstants.OBJECT_LOCKED, this.locked);
        bundle.putString(appStateConstants.TEXT_TEXT_STRING, returnText());
        bundle.putBundle(appStateConstants.TEXT_TEXT_FONT, fontIntervalsToBundle(this.textDraw.fontsIds));
        bundle.putBundle(appStateConstants.TEXT_BOLD, styleIntervalsToBundle(this.textDraw.boldIds));
        bundle.putBundle(appStateConstants.TEXT_ITALIC, styleIntervalsToBundle(this.textDraw.italicIds));
        bundle.putBundle(appStateConstants.TEXT_UNDER, styleIntervalsToBundle(this.textDraw.underIds));
        bundle.putInt(appStateConstants.TEXT_ALIGNMENT, getTextAlign());
        bundle.putInt(appStateConstants.TEXT_LETTER_SPACING, getLetterSpacing());
        bundle.putBoolean(appStateConstants.TEXT_LETTER_SPACE_WORDS, this.textDraw.isWordSpacing());
        bundle.putBoolean(appStateConstants.TEXT_JUSTIFY, getTextJustify());
        bundle.putInt(appStateConstants.TEXT_LINE_SPACING, getLineSpacing());
        bundle.putBoolean(appStateConstants.TEXT_BG_ENABLED, getBackground_enabled());
        bundle.putInt(appStateConstants.TEXT_BG_COLOR, this.background_color);
        bundle.putString(appStateConstants.TEXT_BG_GRADIENT_V2, this.background_usedGradient.convertToStringV2());
        bundle.putInt(appStateConstants.TEXT_BG_FILL_TYPE, this.background_fill_type);
        bundle.putInt(appStateConstants.TEXT_BG_PADDING_LEFT, (int) this.background_addHorizontalL);
        bundle.putInt(appStateConstants.TEXT_BG_PADDING_RIGHT, (int) this.background_addHorizontalR);
        bundle.putInt(appStateConstants.TEXT_BG_PADDING_TOP, (int) this.background_addVerticalT);
        bundle.putInt(appStateConstants.TEXT_BG_PADDING_BOTTOM, (int) this.background_addVerticalB);
        bundle.putInt(appStateConstants.TEXT_BG_BORDER_RADIUS, this.background_border_radius);
        bundle.putBoolean(appStateConstants.TEXT_STROKE_ENABLED, getStrokeEnabled());
        bundle.putString(appStateConstants.TEXT_STROKE_WIDTH, String.valueOf(this.textDraw.strokeWidth));
        bundle.putInt(appStateConstants.TEXT_STROKE_COLOR, getStrokeColor());
        bundle.putInt(appStateConstants.TEXT_STROKE_FILL_TYPE, getStrokeFillType());
        bundle.putString(appStateConstants.TEXT_STROKE_GRADIENT_V2, getStrokeGradient().convertToStringV2());
        bundle.putBoolean(appStateConstants.TEXT_INNER_ENABLED, getInnerEnabled());
        bundle.putString(appStateConstants.TEXT_INNER_RADIUS, String.valueOf(this.textDraw.inner_r));
        bundle.putInt(appStateConstants.TEXT_INNER_COLOR, getInnerColor());
        bundle.putString(appStateConstants.TEXT_INNER_DX, String.valueOf(this.textDraw.inner_dx));
        bundle.putString(appStateConstants.TEXT_INNER_DY, String.valueOf(this.textDraw.inner_dy));
        bundle.putBoolean(appStateConstants.TEXT_OUTER_ENABLED, getOuterShadowEnabled());
        bundle.putBoolean(appStateConstants.TEXT_OUTER_GLOW_ENABLED, getOuterGlowEnabled());
        bundle.putString(appStateConstants.TEXT_OUTER_RADIUS, String.valueOf(this.outer_shadow_radius));
        bundle.putInt(appStateConstants.TEXT_OUTER_COLOR, getOuterShadowColor());
        bundle.putInt(appStateConstants.TEXT_OUTER_DX, this.outer_shadow_dx);
        bundle.putInt(appStateConstants.TEXT_OUTER_DY, this.outer_shadow_dy);
        bundle.putInt(appStateConstants.TEXT_ROTATION_X, this.textRotationX);
        bundle.putInt(appStateConstants.TEXT_ROTATION_Y, this.textRotationY);
        bundle.putBundle(appStateConstants.TEXT_TEXT_COLOR, colorIntervalsToBundle(this.textDraw.colorIds));
        bundle.putBoolean(appStateConstants.TEXT_EMBOSS_ENABLED, isEmbossEnabled());
        bundle.putInt(appStateConstants.TEXT_EMBOSS_LIGHT_ANGLE, getEmbossLightAngle());
        bundle.putInt(appStateConstants.TEXT_EMBOSS_INTENSITY, getEmbossIntensity());
        bundle.putInt(appStateConstants.TEXT_EMBOSS_AMBIENT, getEmbossAmbient());
        bundle.putInt(appStateConstants.TEXT_EMBOSS_HARDNESS, getEmbossHardness());
        bundle.putInt(appStateConstants.TEXT_EMBOSS_BEVEL, getEmbossBevel());
        bundle.putBoolean(appStateConstants.TEXT_EMBOSS_INCLUDE_STROKE, isEmbossIncludeStroke());
        bundle.putBoolean(appStateConstants.TEXT_THREE_D_ENABLED, isThreeDEnabled());
        bundle.putInt(appStateConstants.TEXT_THREE_D_VIEW_TYPE, getThreeDViewType());
        bundle.putInt(appStateConstants.TEXT_THREE_D_DEPTH, getThreeDDepth());
        bundle.putInt(appStateConstants.TEXT_THREE_D_DEPTH_FILL_TYPE, getThreeDDepthFillType());
        bundle.putInt(appStateConstants.TEXT_THREE_D_DEPTH_COLOR_FILL, getThreeDDepthColorFill());
        bundle.putString(appStateConstants.TEXT_THREE_D_DEPTH_GRADIENT_FILL_V2, getThreeDDepthGradientFill().convertToStringV2());
        bundle.putBoolean(appStateConstants.TEXT_THREE_D_DEPTH_COLOR_AUTOMATIC, isThreeDDepthColorAutomatic());
        bundle.putInt(appStateConstants.TEXT_THREE_D_DEPTH_DARKEN, getThreeDDepthDarken());
        bundle.putBoolean(appStateConstants.TEXT_THREE_D_STOKE_INCLUDE, isThreeDStokeInclude());
        bundle.putInt(appStateConstants.TEXT_THREE_D_OBLIQUE_ANGLE, getThreeDObliqueAngle());
        bundle.putBoolean(appStateConstants.TEXT_THREE_D_LIGHTING_ENABLED, isThreeDLightingEnabled());
        bundle.putInt(appStateConstants.TEXT_THREE_D_LIGHTING_INTENSITY, getThreeDLightingIntensity());
        bundle.putInt(appStateConstants.TEXT_THREE_D_LIGHTING_SHADOW, getThreeDLightingShadow());
        bundle.putInt(appStateConstants.TEXT_THREE_D_LIGHTING_SPECULAR_HARDNESS, getThreeDLightingSpecularHardness());
        bundle.putInt(appStateConstants.TEXT_OPACITY, getTextOpacity());
        bundle.putBoolean(appStateConstants.TEXT_OPACITY_SHADOW_INCLUDE, isTextOpacityShadowInclude());
        bundle.putBoolean(appStateConstants.TEXT_THREE_D_SHADOW_ENABLED, isShadow_3d_enabled());
        bundle.putInt(appStateConstants.TEXT_THREE_D_SHADOW_COLOR, getShadow_3d_color());
        bundle.putInt(appStateConstants.TEXT_THREE_D_SHADOW_TRANSPARENCY, getShadow_3d_transparency());
        bundle.putInt(appStateConstants.TEXT_THREE_D_SHADOW_BLUR, getShadow_3d_radius());
        bundle.putInt(appStateConstants.TEXT_THREE_D_SHADOW_EXPAND, getShadow_3d_expand());
        bundle.putBoolean(appStateConstants.TEXT_PERSPECTIVE_ENABLED, isPerspectiveEnabled());
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P1X, (int) (this.perspectivePoint1.x * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P2X, (int) (this.perspectivePoint2.x * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P3X, (int) (this.perspectivePoint3.x * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P4X, (int) (this.perspectivePoint4.x * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P1Y, (int) (this.perspectivePoint1.y * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P2Y, (int) (this.perspectivePoint2.y * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P3Y, (int) (this.perspectivePoint3.y * 1000.0f));
        bundle.putInt(appStateConstants.TEXT_PERSPECTIVE_P4Y, (int) (this.perspectivePoint4.y * 1000.0f));
        bundle.putString(appStateConstants.TEXT_TEXT_GRADIENT_V2, this.usedGradient.convertToStringV2());
        bundle.putInt(appStateConstants.TEXT_TEXT_FILL_TYPE, this.fill_type);
        bundle.putInt(appStateConstants.TEXT_TEXT_CURVE, getCurve());
        bundle.putBoolean(appStateConstants.TEXT_REFLECTION_ENABLED, this.reflectionEnabled);
        bundle.putInt(appStateConstants.TEXT_REFLECTION_OFFSET, this.reflection_dy);
        bundle.putBoolean(appStateConstants.TEXT_TEXTURE_IMAGE_SRC_V2, true);
        bundle.putBundle(appStateConstants.TEXT_TEXTURE_IMAGE_SRC, this.textureSrc.toBundle());
        bundle.putBundle(appStateConstants.TEXT_TEXTURE_IMAGE_CROP_INFO, CropInfo.makeBundle(this.texturePortion, this.textureInRot, false, this.textureFlipH, this.textureFlipV));
        bundle.putBoolean(appStateConstants.TEXT_TEXTURE_MAINTAIN_ASPECT, isTextureMaintainAspect());
        bundle.putInt(appStateConstants.TEXT_TEXTURE_SCALE, getTextureScale());
        bundle.putBoolean(appStateConstants.TEXT_BEZIER_MASK_ENABLED, this.bezierMaskEnabled);
        if (this.bezierMaskEnabled && this.bezierMaskBundle != null) {
            bundle.putBoolean(appStateConstants.TEXT_BEZIER_MASK_IN, this.bezierMaskIn);
            bundle.putBundle(appStateConstants.TEXT_BEZIER_MASK_DATA, this.bezierMaskBundle);
        }
        bundle.putInt(appStateConstants.TEXT_PADDING_LEFT, getInPaddingLeft());
        bundle.putInt(appStateConstants.TEXT_PADDING_RIGHT, getInPaddingRight());
        return bundle;
    }

    public void applyBundle(Bundle bundle, boolean z) {
        applyBundle(bundle, z, false);
    }

    public void applyBundle(Bundle bundle, boolean z, boolean z2) {
        GradientMaker.GradientFill gradientFill;
        GradientMaker.GradientFill gradientFill2;
        GradientMaker.GradientFill gradientFill3;
        GradientMaker.GradientFill gradientFill4;
        Bundle bundle2 = bundle;
        freezeFullRedraw();
        int i = bundle.getInt("shapeOldContainerWidth");
        int i2 = bundle.getInt("shapeOldContainerHeight");
        float containerWidth = ((float) MainActivity.helperClass.getContainerWidth()) / ((float) i);
        float containerHeight = ((float) MainActivity.helperClass.getContainerHeight()) / ((float) i2);
        if (!z && !z2) {
            setX(((float) bundle.getInt("shapeX")) * containerWidth);
            setY(((float) bundle.getInt("shapeY")) * containerHeight);
        }
        if (!z2) {
            setTextSize(Float.valueOf(bundle.getString(appStateConstants.TEXT_TEXT_SIZE)).floatValue() * containerHeight);
            float f = ((float) bundle.getInt(appStateConstants.TEXT_MAX_WIDTH)) * containerWidth;
            if (f <= 0.0f) {
                f = -1.0f;
            }
            setMax(f);
        }
        rotateText((int) Float.parseFloat(bundle.getString(appStateConstants.TEXT_ROTATION)));
        if (!bundle.getBoolean(appStateConstants.OBJECT_GEOMETRY_ONLY)) {
            if (!z && !z2) {
                this.hidden = bundle.getBoolean(appStateConstants.OBJECT_HIDDEN);
                this.locked = bundle.getBoolean(appStateConstants.OBJECT_LOCKED);
            }
            set3dEnabled(bundle.getBoolean(appStateConstants.TEXT_THREE_D_ENABLED, isThreeDEnabled()));
            if (isThreeDEnabled()) {
                set3dViewType(bundle.getInt(appStateConstants.TEXT_THREE_D_VIEW_TYPE, getThreeDViewType()));
                set3dDepth(bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH), bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH_DARKEN, getThreeDDepthDarken()), getThreeDQuality(), bundle.getBoolean(appStateConstants.TEXT_THREE_D_STOKE_INCLUDE, isThreeDStokeInclude()));
                String string = bundle.getString(appStateConstants.TEXT_THREE_D_DEPTH_GRADIENT_FILL_V2);
                if (string == null) {
                    gradientFill4 = new GradientMaker.GradientFill(bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH_GRADIENT_FILL_TYPE, getThreeDDepthGradientFill().getType()), bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH_GRADIENT_FILL_START, getThreeDDepthGradientFill().getStartColor()), bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH_GRADIENT_FILL_END, getThreeDDepthGradientFill().getEndColor()));
                } else {
                    gradientFill4 = new GradientMaker.GradientFill(string);
                }
                set3dDepthColor(bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH_FILL_TYPE, getThreeDDepthFillType()), bundle.getInt(appStateConstants.TEXT_THREE_D_DEPTH_COLOR_FILL, getThreeDDepthColorFill()), gradientFill4, bundle.getBoolean(appStateConstants.TEXT_THREE_D_DEPTH_COLOR_AUTOMATIC, isThreeDDepthColorAutomatic()));
                set3dLighting(bundle.getBoolean(appStateConstants.TEXT_THREE_D_LIGHTING_ENABLED, isThreeDLightingEnabled()), bundle.getInt(appStateConstants.TEXT_EMBOSS_LIGHT_ANGLE, getEmbossLightAngle()), bundle.getInt(appStateConstants.TEXT_THREE_D_LIGHTING_INTENSITY, getThreeDLightingIntensity()), bundle.getInt(appStateConstants.TEXT_THREE_D_LIGHTING_SHADOW, getThreeDLightingShadow()), bundle.getInt(appStateConstants.TEXT_THREE_D_LIGHTING_SPECULAR_HARDNESS, getThreeDLightingSpecularHardness()));
                int i3 = bundle.getInt(appStateConstants.TEXT_THREE_D_OBLIQUE_ANGLE, -1);
                if (i3 == -1) {
                    i3 = (int) Math.toDegrees(Math.atan2((double) bundle.getInt(appStateConstants.TEXT_THREE_D_OFFSET_X, 1), (double) bundle.getInt(appStateConstants.TEXT_THREE_D_OFFSET_Y, 1)));
                }
                set3dObliqueAngle(i3);
            }
            setPerspectiveEnabled(bundle.getBoolean(appStateConstants.TEXT_PERSPECTIVE_ENABLED, isPerspectiveEnabled()));
            if (isPerspectiveEnabled()) {
                setPerspectivePoints(new PointF(((float) bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P1X, (int) (this.perspectivePoint1.x * 1000.0f))) / 1000.0f, ((float) bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P1Y, (int) (this.perspectivePoint1.y * 1000.0f))) / 1000.0f), new PointF(((float) bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P2X, (int) (this.perspectivePoint2.x * 1000.0f))) / 1000.0f, ((float) bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P2Y, (int) (this.perspectivePoint2.y * 1000.0f))) / 1000.0f), new PointF(((float) bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P3X, (int) (this.perspectivePoint3.x * 1000.0f))) / 1000.0f, ((float) bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P3Y, (int) (this.perspectivePoint3.y * 1000.0f))) / 1000.0f), new PointF(((float) bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P4X, (int) (this.perspectivePoint4.x * 1000.0f))) / 1000.0f, ((float) bundle.getInt(appStateConstants.TEXT_PERSPECTIVE_P4Y, (int) (this.perspectivePoint4.y * 1000.0f))) / 1000.0f));
            }
            setEmboss(bundle.getBoolean(appStateConstants.TEXT_EMBOSS_ENABLED, isEmbossEnabled()), bundle.getInt(appStateConstants.TEXT_EMBOSS_LIGHT_ANGLE, getEmbossLightAngle()), bundle.getInt(appStateConstants.TEXT_EMBOSS_INTENSITY, getEmbossIntensity()), bundle.getInt(appStateConstants.TEXT_EMBOSS_AMBIENT, getEmbossAmbient()), bundle.getInt(appStateConstants.TEXT_EMBOSS_HARDNESS, getEmbossHardness()), bundle.getInt(appStateConstants.TEXT_EMBOSS_BEVEL, getEmbossBevel()));
            setEmbossIncludeStroke(bundle.getBoolean(appStateConstants.TEXT_EMBOSS_INCLUDE_STROKE, isEmbossIncludeStroke()));
            setTextOpacity(bundle.getInt(appStateConstants.TEXT_OPACITY, getTextOpacity()));
            setTextOpacityShadowInclude(bundle.getBoolean(appStateConstants.TEXT_OPACITY_SHADOW_INCLUDE, isTextOpacityShadowInclude()));
            if (!bundle.getBoolean(appStateConstants.TEXT_TEXTURE_IMAGE_SRC_V2)) {
                setNewTextureSrc(bundle.getString(appStateConstants.TEXT_TEXTURE_IMAGE_PATH));
            } else {
                CropInfo cropInfo = new CropInfo(bundle.getBundle(appStateConstants.TEXT_TEXTURE_IMAGE_CROP_INFO));
                CropInfo cropInfo2 = cropInfo;
                CropInfo cropInfo3 = cropInfo2;
                CropInfo cropInfo4 = cropInfo3;
                setNewTextureSrc(new ImageSource(bundle.getBundle(appStateConstants.TEXT_TEXTURE_IMAGE_SRC)), cropInfo2.getRot(), cropInfo3.getPortion(), cropInfo4.isFlipH(), cropInfo4.isFlipV());
            }
            setTextureMaintainAspect(bundle.getBoolean(appStateConstants.TEXT_TEXTURE_MAINTAIN_ASPECT, isTextureMaintainAspect()));
            setTextureScale(bundle.getInt(appStateConstants.TEXT_TEXTURE_SCALE, getTextureScale()));
            setColors(bundleToColorIntervals(bundle.getBundle(appStateConstants.TEXT_TEXT_COLOR)));
            setFonts(bundleToFontIntervals(bundle.getBundle(appStateConstants.TEXT_TEXT_FONT)));
            setBolds(bundleToStyleIntervals(bundle.getBundle(appStateConstants.TEXT_BOLD)));
            setItalics(bundleToStyleIntervals(bundle.getBundle(appStateConstants.TEXT_ITALIC)));
            setUnders(bundleToStyleIntervals(bundle.getBundle(appStateConstants.TEXT_UNDER)));
            setLineSpacing(bundle.getInt(appStateConstants.TEXT_LINE_SPACING));
            setSpaceWords(bundle.getBoolean(appStateConstants.TEXT_LETTER_SPACE_WORDS));
            setTextAlign(bundle.getInt(appStateConstants.TEXT_ALIGNMENT));
            setJustify(bundle.getBoolean(appStateConstants.TEXT_JUSTIFY));
            if (!z2) {
                setText(bundle.getString(appStateConstants.TEXT_TEXT_STRING), false);
            } else {
                setText(returnText(), false, bundle.getString(appStateConstants.TEXT_TEXT_STRING).length());
            }
            String string2 = bundle.getString(appStateConstants.TEXT_BG_GRADIENT_V2);
            if (string2 == null) {
                gradientFill = new GradientMaker.GradientFill(bundle.getInt(appStateConstants.TEXT_BG_GRADIENT_TYPE), bundle.getInt(appStateConstants.TEXT_BG_GRADIENT_START_COLOR), bundle.getInt(appStateConstants.TEXT_BG_GRADIENT_END_COLOR));
            } else {
                gradientFill = new GradientMaker.GradientFill(string2);
            }
            float f2 = ((float) bundle.getInt(appStateConstants.TEXT_BG_PADDING_RIGHT)) * containerHeight;
            float f3 = ((float) bundle.getInt(appStateConstants.TEXT_BG_PADDING_TOP)) * containerHeight;
            float f4 = ((float) bundle.getInt(appStateConstants.TEXT_BG_PADDING_BOTTOM)) * containerHeight;
            float f5 = f3;
            float f6 = f4;
            updateBackground(bundle.getBoolean(appStateConstants.TEXT_BG_ENABLED), bundle.getInt(appStateConstants.TEXT_BG_FILL_TYPE), bundle.getInt(appStateConstants.TEXT_BG_COLOR), gradientFill, ((float) bundle.getInt(appStateConstants.TEXT_BG_PADDING_LEFT)) * containerWidth, f2, f5, f6, bundle.getInt(appStateConstants.TEXT_BG_BORDER_RADIUS));
            String string3 = bundle.getString(appStateConstants.TEXT_STROKE_GRADIENT_V2);
            if (string3 == null) {
                gradientFill2 = new GradientMaker.GradientFill(bundle.getInt(appStateConstants.TEXT_STROKE_GRADIENT_TYPE, getStrokeGradient().getType()), bundle.getInt(appStateConstants.TEXT_STROKE_GRADIENT_START, getStrokeGradient().getStartColor()), bundle.getInt(appStateConstants.TEXT_STROKE_GRADIENT_END, getStrokeGradient().getEndColor()));
            } else {
                gradientFill2 = new GradientMaker.GradientFill(string3);
            }
            setShadow3d(bundle.getBoolean(appStateConstants.TEXT_THREE_D_SHADOW_ENABLED, isShadow_3d_enabled()), bundle.getInt(appStateConstants.TEXT_THREE_D_SHADOW_COLOR, getShadow_3d_color()), bundle.getInt(appStateConstants.TEXT_THREE_D_SHADOW_TRANSPARENCY, getShadow_3d_transparency()), bundle.getInt(appStateConstants.TEXT_THREE_D_SHADOW_BLUR, getShadow_3d_radius()), bundle.getInt(appStateConstants.TEXT_THREE_D_SHADOW_EXPAND, getShadow_3d_expand()));
            setStroke(bundle.getBoolean(appStateConstants.TEXT_STROKE_ENABLED, false), Float.valueOf(bundle.getString(appStateConstants.TEXT_STROKE_WIDTH)).floatValue(), bundle.getInt(appStateConstants.TEXT_STROKE_FILL_TYPE, getStrokeFillType()), bundle.getInt(appStateConstants.TEXT_STROKE_COLOR, getStrokeColor()), gradientFill2);
            setInnerShadow(bundle.getBoolean(appStateConstants.TEXT_INNER_ENABLED), Float.valueOf(bundle.getString(appStateConstants.TEXT_INNER_RADIUS)).floatValue(), Float.valueOf(bundle.getString(appStateConstants.TEXT_INNER_DX)).floatValue(), Float.valueOf(bundle.getString(appStateConstants.TEXT_INNER_DY)).floatValue(), bundle.getInt(appStateConstants.TEXT_INNER_COLOR));
            setOuterShadow(bundle.getBoolean(appStateConstants.TEXT_OUTER_ENABLED), bundle.getBoolean(appStateConstants.TEXT_OUTER_GLOW_ENABLED), Float.valueOf(bundle.getString(appStateConstants.TEXT_OUTER_RADIUS)).floatValue(), bundle.getInt(appStateConstants.TEXT_OUTER_DX), bundle.getInt(appStateConstants.TEXT_OUTER_DY), bundle.getInt(appStateConstants.TEXT_OUTER_COLOR));
            rotate3d(bundle.getInt(appStateConstants.TEXT_ROTATION_X), bundle.getInt(appStateConstants.TEXT_ROTATION_Y));
            String string4 = bundle.getString(appStateConstants.TEXT_TEXT_GRADIENT_V2);
            if (string4 == null) {
                gradientFill3 = new GradientMaker.GradientFill(bundle.getInt(appStateConstants.TEXT_TEXT_GRADIENT_TYPE), bundle.getInt(appStateConstants.TEXT_TEXT_GRADIENT_START_COLOR), bundle.getInt(appStateConstants.TEXT_TEXT_GRADIENT_END_COLOR));
            } else {
                gradientFill3 = new GradientMaker.GradientFill(string4);
            }
            setGradientFill(gradientFill3);
            this.fill_type = bundle.getInt(appStateConstants.TEXT_TEXT_FILL_TYPE);
            setCurve(bundle.getInt(appStateConstants.TEXT_TEXT_CURVE));
            setReflection(bundle.getBoolean(appStateConstants.TEXT_REFLECTION_ENABLED), bundle.getInt(appStateConstants.TEXT_REFLECTION_OFFSET));
            this.bezierMaskEnabled = bundle.getBoolean(appStateConstants.TEXT_BEZIER_MASK_ENABLED);
            setBezierMaskIn(bundle.getBoolean(appStateConstants.TEXT_BEZIER_MASK_IN, true));
            setBezierMaskBundle(bundle.getBundle(appStateConstants.TEXT_BEZIER_MASK_DATA));
            this.bezierMaskPath = null;
            setLetterSpacing(bundle.getInt(appStateConstants.TEXT_LETTER_SPACING));
            setInPadding((int) (((float) bundle.getInt(appStateConstants.TEXT_PADDING_LEFT, 0)) * containerWidth), (int) (((float) bundle.getInt(appStateConstants.TEXT_PADDING_RIGHT, 0)) * containerWidth));
        }
        UnFreezeFullRedraw();
        this.textDraw.requestLayout();
    }

    /* access modifiers changed from: package-private */
    public void unloadBitmaps() {
        this.textureBmb = null;
        this.bitmap_cache = null;
        this.bitmap_shadow_outer = null;
        this.bitmap_shadow_3d = null;
        this.bitmap_shadow_outer_reflection = null;
        this.bitmap_cache_reflection = null;
        this.bitmap_3d_cache = null;
        this.need_redraw = true;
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

    public static Bitmap renderPreview(Bundle bundle, Context context, int i) {
        TextComponent textComponent = new TextComponent(context, 0, "0");
        textComponent.applyBundle(bundle, false, true);
        textComponent.setTextSize((float) i);
        textComponent.setText("SAMPLE", false);
        textComponent.measure(0, 0);
        textComponent.setRenderMode(true, 1.0f);
        int measuredHeight = textComponent.getMeasuredHeight();
        int measuredWidth = textComponent.getMeasuredWidth();
        textComponent.layout(0, 0, measuredWidth, measuredHeight);
        Bitmap createBitmap = Bitmap.createBitmap(measuredWidth * 2, measuredHeight * 2, Bitmap.Config.ARGB_8888);
        Canvas canvas = new Canvas(createBitmap);
        canvas.translate(((float) measuredWidth) / 2.0f, ((float) measuredHeight) / 2.0f);
        textComponent.draw(canvas);
        Rect autoCropBound = DrawingPanelRenderer.getAutoCropBound(createBitmap);
        if (autoCropBound.right == -1 || autoCropBound.left == -1 || autoCropBound.top == -1 || autoCropBound.bottom == -1) {
            return null;
        }
        return DrawingPanelRenderer.autoCropBitmap(createBitmap, autoCropBound);
    }
}
