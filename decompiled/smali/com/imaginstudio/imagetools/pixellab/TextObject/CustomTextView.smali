.class public Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;
.super Landroid/widget/TextView;
.source "CustomTextView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;,
        Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;
    }
.end annotation


# static fields
.field public static final FILL_TYPE_COLOR:I = 0x1

.field public static final FILL_TYPE_GRADIENT:I = 0x2


# instance fields
.field additionalHeightSpace:I

.field additionalWidthSpace:I

.field arcChord:F

.field arcHeight:F

.field boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field private canvasStore:Ljava/util/WeakHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/WeakHashMap<",
            "Ljava/lang/String;",
            "Landroid/util/Pair<",
            "Landroid/graphics/Canvas;",
            "Landroid/graphics/Bitmap;",
            ">;>;"
        }
    .end annotation
.end field

.field colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field curveCenter:Landroid/graphics/PointF;

.field public curveDegree:I

.field curvePaint:Landroid/text/TextPaint;

.field curveRadian:D

.field curveRadius:F

.field private curveText:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;

.field defaultColor:I

.field public drawMaskListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;

.field embossFilter:Landroid/graphics/EmbossMaskFilter;

.field fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field private frozen:Z

.field gradient_bounds:Landroid/graphics/Rect;

.field inPaddingLeft:I

.field inPaddingRight:I

.field private includeEmbossInStroke:Z

.field public inner_color:I

.field public inner_dx:F

.field public inner_dy:F

.field inner_enabled:Z

.field public inner_r:F

.field public isCurved:Z

.field italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field private justifyAlign:Z

.field private letterSpacing:I

.field private maxDim:I

.field offsetY:I

.field private originalText:Ljava/lang/String;

.field path:Landroid/graphics/Path;

.field pathDirection:Landroid/graphics/Path$Direction;

.field public spacing:I

.field public strokeColor:I

.field public strokeFillType:I

.field public strokeGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field public strokeWidth:F

.field public stroke_enabled:Z

.field private tempBitmap:Landroid/graphics/Bitmap;

.field private tempCanvas:Landroid/graphics/Canvas;

.field textWidthLength:F

.field private textureShader:Landroid/graphics/BitmapShader;

.field tmpBottom:I

.field tmpLeft:I

.field tmpRight:I

.field tmpTop:I

.field public tmp_drawing3DDepth:Z

.field unCurvedText:Ljava/lang/String;

.field underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field public userMaxWidth:D

.field public userTextSize:F

.field private wordSpacing:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 8

    .line 172
    invoke-direct {p0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 62
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->embossFilter:Landroid/graphics/EmbossMaskFilter;

    const/4 v1, 0x0

    .line 63
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingLeft:I

    .line 64
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingRight:I

    .line 66
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpLeft:I

    .line 67
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpTop:I

    .line 68
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpRight:I

    .line 69
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpBottom:I

    .line 106
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawMaskListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;

    const/16 v2, 0x64

    .line 108
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->maxDim:I

    .line 109
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->justifyAlign:Z

    const/high16 v2, -0x1000000

    .line 111
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->defaultColor:I

    .line 113
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    .line 114
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    .line 115
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    .line 116
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    .line 117
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    .line 119
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    const/high16 v3, 0x41a00000    # 20.0f

    .line 124
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userTextSize:F

    const-wide/high16 v3, -0x4010000000000000L    # -1.0

    .line 126
    iput-wide v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    .line 127
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->spacing:I

    const/high16 v3, 0x40800000    # 4.0f

    .line 128
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    .line 132
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeColor:I

    .line 133
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const/4 v3, 0x1

    .line 134
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeFillType:I

    .line 135
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->gradient_bounds:Landroid/graphics/Rect;

    const/high16 v4, 0x40400000    # 3.0f

    .line 138
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_r:F

    const/4 v4, 0x0

    .line 139
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dx:F

    .line 140
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dy:F

    .line 141
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_color:I

    .line 144
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    .line 145
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    .line 163
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    .line 164
    const-string v2, ""

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    .line 165
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;-><init>(Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$1;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveText:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;

    .line 166
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->includeEmbossInStroke:Z

    .line 167
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textureShader:Landroid/graphics/BitmapShader;

    .line 169
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    .line 776
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmp_drawing3DDepth:Z

    .line 174
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->maxDim:I

    .line 175
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->canvasStore:Ljava/util/WeakHashMap;

    if-nez p2, :cond_91

    .line 176
    new-instance p2, Ljava/util/WeakHashMap;

    invoke-direct {p2}, Ljava/util/WeakHashMap;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->canvasStore:Ljava/util/WeakHashMap;

    .line 180
    :cond_91
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMinWidth(I)V

    .line 182
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->scaledDensity:F

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userTextSize:F

    mul-float/2addr p1, p2

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateTextSize(F)V

    .line 183
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f110147

    invoke-virtual {p1, p2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateText(Ljava/lang/String;)V

    .line 185
    invoke-virtual {p0, v3, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLayerType(ILandroid/graphics/Paint;)V

    .line 186
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setIncludeFontPadding(Z)V

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;)Z
    .registers 1

    .line 51
    iget-boolean p0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    return p0
.end method

.method private applyColorToCurve()V
    .registers 3

    .line 778
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmp_drawing3DDepth:Z

    if-nez v0, :cond_16

    .line 779
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getLastAttr()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    move-result-object v0

    if-eqz v0, :cond_15

    .line 781
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getColor()I

    move-result v0

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setColor(I)V

    :cond_15
    return-void

    .line 784
    :cond_16
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getTextColors()Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setColor(I)V

    return-void
.end method

.method private applyFontToCurve()V
    .registers 4

    .line 767
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getTextLength()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->isCoverAll(I)Z

    move-result v0

    .line 768
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getTextLength()I

    move-result v2

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->isCoverAll(I)Z

    move-result v1

    .line 769
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v2, v0}, Landroid/text/TextPaint;->setFakeBoldText(Z)V

    .line 770
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    if-eqz v1, :cond_20

    const/high16 v1, -0x41800000    # -0.25f

    goto :goto_21

    :cond_20
    const/4 v1, 0x0

    :goto_21
    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextSkewX(F)V

    .line 771
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getLastAttr()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    move-result-object v0

    if-eqz v0, :cond_39

    .line 773
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getFont()Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    :cond_39
    return-void
.end method

.method private drawCurvedText(Landroid/graphics/Canvas;)V
    .registers 9

    .line 732
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 761
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    invoke-virtual {v1}, Landroid/text/TextPaint;->getShader()Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 762
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveText:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->getSpacedText()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->path:Landroid/graphics/Path;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    if-gez v0, :cond_2e

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-float v0, v0

    goto :goto_2f

    :cond_2e
    const/4 v0, 0x0

    :goto_2f
    move v5, v0

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    const/4 v4, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawTextOnPath(Ljava/lang/String;Landroid/graphics/Path;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method private drawStuff(Landroid/graphics/Canvas;)V
    .registers 3

    .line 716
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 718
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz v0, :cond_f

    .line 719
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawCurvedText(Landroid/graphics/Canvas;)V

    return-void

    .line 723
    :cond_f
    invoke-super {p0, p1}, Landroid/widget/TextView;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method private generateTempCanvas(FF)V
    .registers 7

    .line 960
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getWidth()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getHeight()I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v0, v2, v3

    const/4 v0, 0x1

    aput-object v1, v2, v0

    const-string v0, "%dx%d"

    invoke-static {v0, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    .line 961
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->canvasStore:Ljava/util/WeakHashMap;

    invoke-virtual {v1, v0}, Ljava/util/WeakHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/util/Pair;

    if-eqz v1, :cond_36

    .line 963
    iget-object p1, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Canvas;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    .line 964
    iget-object p1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast p1, Landroid/graphics/Bitmap;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempBitmap:Landroid/graphics/Bitmap;

    return-void

    .line 966
    :cond_36
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1}, Landroid/graphics/Canvas;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    .line 967
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p1

    float-to-int v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    float-to-int v2, v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempBitmap:Landroid/graphics/Bitmap;

    .line 968
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v2, v1}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 969
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/Canvas;->scale(FF)V

    .line 970
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->canvasStore:Ljava/util/WeakHashMap;

    new-instance p2, Landroid/util/Pair;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempBitmap:Landroid/graphics/Bitmap;

    invoke-direct {p2, v1, v2}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v0, p2}, Ljava/util/WeakHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method static varargs maxList([F)I
    .registers 5

    const/4 v0, 0x0

    .line 72
    aget v0, p0, v0

    const/4 v1, 0x1

    .line 73
    :goto_4
    array-length v2, p0

    if-ge v1, v2, :cond_11

    .line 74
    aget v2, p0, v1

    cmpl-float v3, v2, v0

    if-lez v3, :cond_e

    move v0, v2

    :cond_e
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_11
    float-to-int p0, v0

    return p0
.end method

.method private removeSpans(Landroid/text/SpannableString;)V
    .registers 7

    .line 390
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v1}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;

    .line 391
    array-length v1, v0

    move v3, v2

    :goto_13
    if-ge v3, v1, :cond_1d

    aget-object v4, v0, v3

    .line 392
    invoke-virtual {p1, v4}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 394
    :cond_1d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {p1, v2, v0, v1}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/style/ForegroundColorSpan;

    .line 395
    array-length v1, v0

    move v3, v2

    :goto_2f
    if-ge v3, v1, :cond_39

    aget-object v4, v0, v3

    .line 396
    invoke-virtual {p1, v4}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_2f

    .line 398
    :cond_39
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Landroid/text/style/StyleSpan;

    invoke-virtual {p1, v2, v0, v1}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/style/StyleSpan;

    .line 399
    array-length v1, v0

    move v3, v2

    :goto_4b
    if-ge v3, v1, :cond_55

    aget-object v4, v0, v3

    .line 400
    invoke-virtual {p1, v4}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_4b

    .line 402
    :cond_55
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Landroid/text/style/UnderlineSpan;

    invoke-virtual {p1, v2, v0, v1}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/style/UnderlineSpan;

    .line 403
    array-length v1, v0

    :goto_66
    if-ge v2, v1, :cond_70

    aget-object v3, v0, v2

    .line 404
    invoke-virtual {p1, v3}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_66

    :cond_70
    return-void
.end method

.method public static useNewLetterSpacing()Z
    .registers 1

    const/4 v0, 0x1

    return v0
.end method


# virtual methods
.method applyJustifyAlign()V
    .registers 2

    .line 256
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    .line 257
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyJustifyAlign(Landroid/text/SpannableString;)V

    return-void
.end method

.method applyJustifyAlign(Landroid/text/SpannableString;)V
    .registers 13

    .line 261
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Landroid/text/style/ScaleXSpan;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v1}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/style/ScaleXSpan;

    .line 262
    array-length v1, v0

    move v3, v2

    :goto_13
    if-ge v3, v1, :cond_1d

    aget-object v4, v0, v3

    .line 263
    invoke-virtual {p1, v4}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_13

    .line 265
    :cond_1d
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->justifyAlign:Z

    if-eqz v0, :cond_be

    .line 267
    :try_start_21
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getLayout()Landroid/text/Layout;

    move-result-object v0

    move v1, v2

    move v3, v1

    .line 270
    :goto_27
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getLineCount()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    if-ge v1, v4, :cond_be

    .line 271
    invoke-virtual {v0, v1}, Landroid/text/Layout;->getLineEnd(I)I

    move-result v4

    add-int/lit8 v5, v3, 0x1

    move v7, v2

    move v6, v5

    :goto_37
    add-int/lit8 v8, v4, -0x1

    const/16 v9, 0x20

    if-ge v6, v8, :cond_4c

    .line 274
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v8

    invoke-interface {v8, v6}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    if-ne v8, v9, :cond_49

    add-int/lit8 v7, v7, 0x1

    :cond_49
    add-int/lit8 v6, v6, 0x1

    goto :goto_37

    .line 278
    :cond_4c
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getLayout()Landroid/text/Layout;

    move-result-object v10

    invoke-virtual {v10}, Landroid/text/Layout;->getPaint()Landroid/text/TextPaint;

    move-result-object v10

    invoke-static {v6, v3, v4, v10}, Landroid/text/Layout;->getDesiredWidth(Ljava/lang/CharSequence;IILandroid/text/TextPaint;)F

    move-result v3

    .line 279
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getCompoundPaddingLeft()I

    move-result v10

    sub-int/2addr v6, v10

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getCompoundPaddingRight()I

    move-result v10

    sub-int/2addr v6, v10

    int-to-float v6, v6

    sub-float/2addr v6, v3

    int-to-float v3, v7

    .line 280
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v7

    const-string v10, " "

    invoke-virtual {v7, v10}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    mul-float/2addr v3, v7

    div-float/2addr v6, v3

    const/high16 v3, 0x3f800000    # 1.0f

    add-float/2addr v6, v3

    cmpl-float v3, v6, v3

    if-lez v3, :cond_9b

    :goto_80
    if-ge v5, v8, :cond_9b

    .line 283
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3, v5}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v3

    if-ne v3, v9, :cond_98

    .line 284
    new-instance v3, Landroid/text/style/ScaleXSpan;

    invoke-direct {v3, v6}, Landroid/text/style/ScaleXSpan;-><init>(F)V

    add-int/lit8 v7, v5, 0x1

    const/16 v10, 0x21

    invoke-virtual {p1, v3, v5, v7, v10}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V
    :try_end_98
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_98} :catch_9f

    :cond_98
    add-int/lit8 v5, v5, 0x1

    goto :goto_80

    :cond_9b
    add-int/lit8 v1, v1, 0x1

    move v3, v4

    goto :goto_27

    :catch_9f
    move-exception v0

    .line 291
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const-class v3, Landroid/text/style/ScaleXSpan;

    invoke-virtual {p1, v2, v1, v3}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/text/style/ScaleXSpan;

    .line 292
    array-length v3, v1

    :goto_b1
    if-ge v2, v3, :cond_bb

    aget-object v4, v1, v2

    .line 293
    invoke-virtual {p1, v4}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_b1

    .line 295
    :cond_bb
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 298
    :cond_be
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->invalidate()V

    return-void
.end method

.method public applySpacing()V
    .registers 2

    .line 225
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    .line 226
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpacing(Landroid/text/SpannableString;)V

    return-void
.end method

.method public applySpacing(Landroid/text/SpannableString;)V
    .registers 7

    .line 230
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const-class v1, Landroid/text/style/ScaleXSpan;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, v1}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Landroid/text/style/ScaleXSpan;

    .line 231
    array-length v1, v0

    :goto_12
    if-ge v2, v1, :cond_1c

    aget-object v3, v0, v2

    .line 232
    invoke-virtual {p1, v3}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_12

    .line 234
    :cond_1c
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->length()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_8e

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    if-eqz v0, :cond_8e

    .line 235
    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    const/16 v3, 0x21

    const/high16 v4, 0x41200000    # 10.0f

    if-nez v2, :cond_5e

    .line 236
    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result v0

    if-eqz v0, :cond_43

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLetterSpacing(F)V

    goto :goto_8e

    .line 238
    :cond_43
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    int-to-float v0, v0

    div-float/2addr v0, v4

    .line 239
    :goto_47
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v1, v2, :cond_8e

    .line 240
    new-instance v2, Landroid/text/style/ScaleXSpan;

    invoke-direct {v2, v0}, Landroid/text/style/ScaleXSpan;-><init>(F)V

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {p1, v2, v1, v4, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    add-int/lit8 v1, v1, 0x2

    goto :goto_47

    :cond_5e
    int-to-float v0, v0

    div-float/2addr v0, v4

    const/high16 v2, 0x3f800000    # 1.0f

    add-float/2addr v0, v2

    .line 245
    :goto_63
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->length()I

    move-result v2

    if-ge v1, v2, :cond_8e

    .line 246
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v2

    .line 247
    invoke-static {v2}, Ljava/lang/Character;->isSpaceChar(C)Z

    move-result v4

    if-nez v4, :cond_81

    invoke-static {v2}, Ljava/lang/Character;->isWhitespace(C)Z

    move-result v2

    if-eqz v2, :cond_8b

    :cond_81
    new-instance v2, Landroid/text/style/ScaleXSpan;

    invoke-direct {v2, v0}, Landroid/text/style/ScaleXSpan;-><init>(F)V

    add-int/lit8 v4, v1, 0x1

    invoke-virtual {p1, v2, v1, v4, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    :cond_8b
    add-int/lit8 v1, v1, 0x1

    goto :goto_63

    .line 252
    :cond_8e
    :goto_8e
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    return-void
.end method

.method public applySpans()V
    .registers 9

    .line 335
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    .line 337
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpacing(Landroid/text/SpannableString;)V

    .line 339
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->removeSpans(Landroid/text/SpannableString;)V

    .line 341
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_16
    :goto_16
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_66

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 342
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v4

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetStart(I)I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 343
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v4

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v5

    invoke-virtual {p0, v4, v5, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetEnd(III)I

    move-result v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 344
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-ge v3, v5, :cond_16

    if-lt v4, v3, :cond_16

    .line 345
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getFont()Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-direct {v5, v2}, Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;-><init>(Landroid/graphics/Typeface;)V

    const/16 v2, 0x22

    invoke-virtual {v0, v5, v3, v4, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_16

    .line 348
    :cond_66
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_70
    :goto_70
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    const/16 v4, 0x21

    if-eqz v2, :cond_bb

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 349
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetStart(I)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 350
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v6

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v7

    invoke-virtual {p0, v6, v7, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetEnd(III)I

    move-result v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 351
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v7

    invoke-interface {v7}, Ljava/lang/CharSequence;->length()I

    move-result v7

    if-ge v5, v7, :cond_70

    if-lt v6, v5, :cond_70

    .line 352
    new-instance v7, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getColor()I

    move-result v2

    invoke-direct {v7, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v0, v7, v5, v6, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_70

    .line 355
    :cond_bb
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_c5
    :goto_c5
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_10b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 356
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetStart(I)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 357
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v6

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v2

    invoke-virtual {p0, v6, v2, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetEnd(III)I

    move-result v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 358
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-ge v5, v6, :cond_c5

    if-lt v2, v5, :cond_c5

    .line 359
    new-instance v6, Landroid/text/style/StyleSpan;

    const/4 v7, 0x1

    invoke-direct {v6, v7}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v0, v6, v5, v2, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_c5

    .line 363
    :cond_10b
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_115
    :goto_115
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15b

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 364
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetStart(I)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 365
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v6

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v2

    invoke-virtual {p0, v6, v2, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetEnd(III)I

    move-result v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 366
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-ge v5, v6, :cond_115

    if-lt v2, v5, :cond_115

    .line 367
    new-instance v6, Landroid/text/style/StyleSpan;

    const/4 v7, 0x2

    invoke-direct {v6, v7}, Landroid/text/style/StyleSpan;-><init>(I)V

    invoke-virtual {v0, v6, v5, v2, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_115

    .line 371
    :cond_15b
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_165
    :goto_165
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1aa

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 372
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v5

    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetStart(I)I

    move-result v5

    invoke-static {v3, v5}, Ljava/lang/Math;->max(II)I

    move-result v5

    .line 373
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v6

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v2

    invoke-virtual {p0, v6, v2, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetEnd(III)I

    move-result v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    invoke-static {v2, v6}, Ljava/lang/Math;->min(II)I

    move-result v2

    .line 374
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-ge v5, v6, :cond_165

    if-lt v2, v5, :cond_165

    .line 375
    new-instance v6, Landroid/text/style/UnderlineSpan;

    invoke-direct {v6}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-virtual {v0, v6, v5, v2, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_165

    :cond_1aa
    return-void
.end method

.method public clearStroke()V
    .registers 2

    const/4 v0, 0x0

    .line 457
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    .line 458
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    return-void
.end method

.method public clearStyles(II)V
    .registers 4

    .line 812
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->removeInterval(II)V

    .line 813
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->removeInterval(II)V

    .line 814
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->removeInterval(II)V

    .line 815
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    return-void
.end method

.method public createFontFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;
    .registers 4

    .line 871
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 873
    :try_start_2
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_e} :catch_f

    return-object p1

    .line 876
    :catch_f
    :try_start_f
    invoke-static {p1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_13} :catch_13

    :catch_13
    return-object v0
.end method

.method protected dispatchDraw(Landroid/graphics/Canvas;)V
    .registers 2

    .line 490
    invoke-super {p0, p1}, Landroid/widget/TextView;->dispatchDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;)V
    .registers 8

    .line 686
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->embossFilter:Landroid/graphics/EmbossMaskFilter;

    if-eqz v0, :cond_64

    const/16 v0, 0x9

    .line 687
    new-array v0, v0, [F

    .line 688
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v1, 0x0

    .line 689
    aget v1, v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    const/4 v3, 0x4

    .line 690
    aget v0, v0, v3

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 692
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getHeight()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v0, v2

    float-to-int v0, v0

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v0, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 693
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 694
    invoke-super {p0, v1}, Landroid/widget/TextView;->draw(Landroid/graphics/Canvas;)V

    .line 695
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->extractAlpha()Landroid/graphics/Bitmap;

    move-result-object v1

    .line 696
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 697
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->embossFilter:Landroid/graphics/EmbossMaskFilter;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const/4 v3, 0x1

    .line 698
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setDither(Z)V

    .line 699
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 700
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 701
    new-instance v3, Landroid/graphics/BitmapShader;

    sget-object v4, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v5, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {v3, v0, v4, v5}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v0, 0x0

    .line 702
    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    goto :goto_67

    .line 704
    :cond_64
    invoke-super {p0, p1}, Landroid/widget/TextView;->draw(Landroid/graphics/Canvas;)V

    .line 707
    :goto_67
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawMaskListener:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;

    if-eqz v0, :cond_6e

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$onFinishDraw;->done(Landroid/graphics/Canvas;)V

    :cond_6e
    return-void
.end method

.method public freeze()V
    .registers 2

    const/4 v0, 0x1

    .line 975
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    return-void
.end method

.method public getLetterSpace()I
    .registers 2

    .line 200
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    return v0
.end method

.method public getTextLength()I
    .registers 2

    .line 443
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    return v0

    :cond_9
    const/4 v0, 0x0

    return v0
.end method

.method public invalidate()V
    .registers 2

    .line 1000
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0}, Landroid/widget/TextView;->invalidate()V

    :cond_7
    return-void
.end method

.method public invalidate(IIII)V
    .registers 6

    .line 1010
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->invalidate(IIII)V

    :cond_7
    return-void
.end method

.method public invalidate(Landroid/graphics/Rect;)V
    .registers 3

    .line 1005
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0, p1}, Landroid/widget/TextView;->invalidate(Landroid/graphics/Rect;)V

    :cond_7
    return-void
.end method

.method public isJustifyAlign()Z
    .registers 2

    .line 824
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->justifyAlign:Z

    return v0
.end method

.method public isWordSpacing()Z
    .registers 2

    .line 203
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    return v0
.end method

.method negativePart(F)F
    .registers 4

    const/4 v0, 0x0

    cmpl-float v1, p1, v0

    if-ltz v1, :cond_6

    return v0

    .line 190
    :cond_6
    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    return p1
.end method

.method public offsetEnd(III)I
    .registers 5

    .line 386
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    if-eqz v0, :cond_13

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    if-nez v0, :cond_13

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result v0

    if-nez v0, :cond_13

    sub-int/2addr p2, p1

    mul-int/lit8 p2, p2, 0x2

    add-int/2addr p3, p2

    return p3

    :cond_13
    return p2
.end method

.method public offsetStart(I)I
    .registers 3

    .line 382
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    if-eqz v0, :cond_12

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    if-nez v0, :cond_12

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result v0

    if-nez v0, :cond_12

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, -0x1

    :cond_12
    return p1
.end method

.method public onDraw(Landroid/graphics/Canvas;)V
    .registers 18

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 496
    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    if-nez v2, :cond_b

    .line 497
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyJustifyAlign()V

    :cond_b
    const/16 v2, 0x9

    .line 500
    new-array v2, v2, [F

    .line 501
    invoke-virtual {v1}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v3, 0x0

    .line 503
    aget v4, v2, v3

    const/high16 v5, 0x3f800000    # 1.0f

    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/4 v6, 0x4

    .line 504
    aget v2, v2, v6

    invoke-static {v5, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 506
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 507
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setDither(Z)V

    .line 509
    iget-boolean v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    const/high16 v7, -0x1000000

    const/4 v8, 0x0

    if-eqz v5, :cond_13c

    .line 510
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v5}, Landroid/text/TextPaint;->getMaskFilter()Landroid/graphics/MaskFilter;

    move-result-object v5

    .line 511
    iget-boolean v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->includeEmbossInStroke:Z

    if-nez v9, :cond_4f

    .line 512
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v9

    invoke-virtual {v9, v8}, Landroid/text/TextPaint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 514
    :cond_4f
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->freeze()V

    .line 515
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->removeColorSpans()V

    .line 516
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getCurrentTextColor()I

    move-result v9

    .line 517
    new-instance v10, Landroid/text/TextPaint;

    invoke-direct {v10}, Landroid/text/TextPaint;-><init>()V

    .line 518
    invoke-virtual {v10, v6}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 519
    invoke-virtual {v10, v6}, Landroid/text/TextPaint;->setDither(Z)V

    .line 520
    invoke-virtual {v10, v6}, Landroid/text/TextPaint;->setFilterBitmap(Z)V

    .line 522
    new-instance v11, Landroid/text/TextPaint;

    invoke-direct {v11}, Landroid/text/TextPaint;-><init>()V

    .line 524
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 525
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 527
    sget-object v12, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v10, v12}, Landroid/text/TextPaint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 528
    sget-object v12, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v10, v12}, Landroid/text/TextPaint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 529
    sget-object v12, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v10, v12}, Landroid/text/TextPaint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 531
    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeFillType:I

    const/4 v13, 0x2

    if-ne v12, v13, :cond_94

    iget-object v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->gradient_bounds:Landroid/graphics/Rect;

    if-eqz v12, :cond_94

    move v12, v7

    goto :goto_96

    :cond_94
    iget v12, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeColor:I

    .line 533
    :goto_96
    invoke-virtual {v0, v12}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextColor(I)V

    .line 535
    iget v14, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    invoke-virtual {v10, v14}, Landroid/text/TextPaint;->setStrokeWidth(F)V

    .line 536
    invoke-virtual {v10, v12}, Landroid/text/TextPaint;->setColor(I)V

    .line 541
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/TextObject/superCanvas;

    invoke-direct {v12}, Lcom/imaginstudio/imagetools/pixellab/TextObject/superCanvas;-><init>()V

    .line 549
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result v14

    int-to-float v14, v14

    mul-float/2addr v14, v4

    float-to-int v14, v14

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredHeight()I

    move-result v15

    int-to-float v15, v15

    mul-float/2addr v15, v2

    float-to-int v15, v15

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v14, v15, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 550
    invoke-virtual {v12, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/superCanvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 551
    invoke-virtual {v12, v4, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/superCanvas;->scale(FF)V

    .line 554
    invoke-virtual {v10, v8}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 555
    iget v14, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeFillType:I

    if-ne v14, v13, :cond_db

    iget-object v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->gradient_bounds:Landroid/graphics/Rect;

    if-eqz v13, :cond_db

    const/16 v13, 0xff

    .line 556
    invoke-virtual {v10, v13}, Landroid/text/TextPaint;->setAlpha(I)V

    .line 557
    iget-object v13, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iget-object v14, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->gradient_bounds:Landroid/graphics/Rect;

    invoke-virtual {v13, v14}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/Rect;)Landroid/graphics/Shader;

    move-result-object v13

    invoke-virtual {v10, v13}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 559
    :cond_db
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v13

    invoke-virtual {v13, v10}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 562
    iget-boolean v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz v10, :cond_f4

    .line 563
    new-instance v10, Landroid/text/TextPaint;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v13

    invoke-direct {v10, v13}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    .line 564
    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyFontToCurve()V

    .line 568
    :cond_f4
    invoke-direct {v0, v12}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawStuff(Landroid/graphics/Canvas;)V

    .line 569
    new-instance v10, Landroid/graphics/Paint;

    invoke-direct {v10}, Landroid/graphics/Paint;-><init>()V

    .line 570
    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 571
    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setDither(Z)V

    .line 572
    invoke-virtual {v10, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 573
    new-instance v12, Landroid/graphics/RectF;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result v13

    int-to-float v13, v13

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredHeight()I

    move-result v14

    int-to-float v14, v14

    const/4 v15, 0x0

    invoke-direct {v12, v15, v15, v13, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v1, v3, v8, v12, v10}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 575
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->recycle()V

    .line 577
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v3

    invoke-virtual {v3, v11}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 580
    invoke-virtual {v0, v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextColor(I)V

    .line 582
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->restoreColorSpans()V

    .line 583
    iget-boolean v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->includeEmbossInStroke:Z

    if-nez v3, :cond_133

    .line 584
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v3

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 587
    :cond_133
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->unfreeze()V

    .line 588
    invoke-super {v0}, Landroid/widget/TextView;->invalidate()V

    .line 589
    invoke-super {v0}, Landroid/widget/TextView;->requestLayout()V

    .line 591
    :cond_13c
    iget-boolean v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz v3, :cond_151

    .line 592
    new-instance v3, Landroid/text/TextPaint;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-direct {v3, v5}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    .line 593
    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyFontToCurve()V

    .line 594
    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyColorToCurve()V

    .line 596
    :cond_151
    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3}, Landroid/text/TextPaint;-><init>()V

    .line 598
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textureShader:Landroid/graphics/BitmapShader;

    if-eqz v5, :cond_16a

    .line 599
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 600
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textureShader:Landroid/graphics/BitmapShader;

    invoke-virtual {v5, v9}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 603
    :cond_16a
    invoke-direct/range {p0 .. p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawStuff(Landroid/graphics/Canvas;)V

    .line 605
    iget-object v5, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textureShader:Landroid/graphics/BitmapShader;

    if-eqz v5, :cond_178

    .line 606
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v5

    invoke-virtual {v5, v3}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 609
    :cond_178
    iget-boolean v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_enabled:Z

    if-eqz v3, :cond_260

    .line 610
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->freeze()V

    .line 611
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->removeColorSpans()V

    .line 612
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getCurrentTextColor()I

    move-result v3

    .line 613
    new-instance v5, Landroid/text/TextPaint;

    invoke-direct {v5}, Landroid/text/TextPaint;-><init>()V

    .line 614
    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setAntiAlias(Z)V

    .line 615
    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setDither(Z)V

    .line 616
    invoke-virtual {v5, v6}, Landroid/text/TextPaint;->setFilterBitmap(Z)V

    .line 617
    new-instance v9, Landroid/text/TextPaint;

    invoke-direct {v9}, Landroid/text/TextPaint;-><init>()V

    .line 619
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 620
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v10

    invoke-virtual {v5, v10}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 621
    invoke-virtual {v5, v8}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 624
    invoke-direct {v0, v4, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->generateTempCanvas(FF)V

    .line 626
    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_color:I

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextColor(I)V

    .line 627
    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_color:I

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 628
    invoke-virtual {v5, v8}, Landroid/text/TextPaint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 629
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 631
    iget-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz v2, :cond_1d3

    .line 632
    new-instance v2, Landroid/text/TextPaint;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    .line 633
    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyFontToCurve()V

    .line 636
    :cond_1d3
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawStuff(Landroid/graphics/Canvas;)V

    .line 638
    invoke-virtual {v0, v7}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextColor(I)V

    .line 639
    invoke-virtual {v5, v7}, Landroid/text/TextPaint;->setColor(I)V

    .line 641
    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->DST_OUT:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v4}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 642
    new-instance v2, Landroid/graphics/BlurMaskFilter;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_r:F

    sget-object v7, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v2, v4, v7}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 644
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v2}, Landroid/graphics/Canvas;->save()I

    .line 645
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dx:F

    iget v7, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dy:F

    invoke-virtual {v2, v4, v7}, Landroid/graphics/Canvas;->translate(FF)V

    .line 646
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v2

    invoke-virtual {v2, v5}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 648
    iget-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz v2, :cond_21b

    .line 649
    new-instance v2, Landroid/text/TextPaint;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    .line 650
    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyFontToCurve()V

    .line 653
    :cond_21b
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->drawStuff(Landroid/graphics/Canvas;)V

    .line 656
    :try_start_220
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    invoke-virtual {v2}, Landroid/graphics/Canvas;->restore()V
    :try_end_225
    .catch Ljava/lang/IllegalStateException; {:try_start_220 .. :try_end_225} :catch_225

    .line 661
    :catch_225
    new-instance v2, Landroid/graphics/Paint;

    invoke-direct {v2}, Landroid/graphics/Paint;-><init>()V

    .line 662
    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 663
    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setDither(Z)V

    .line 664
    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 667
    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempBitmap:Landroid/graphics/Bitmap;

    new-instance v5, Landroid/graphics/Rect;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getWidth()I

    move-result v6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getHeight()I

    move-result v7

    const/4 v10, 0x0

    invoke-direct {v5, v10, v10, v6, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {v1, v4, v8, v5, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    .line 668
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tempCanvas:Landroid/graphics/Canvas;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v10, v2}, Landroid/graphics/Canvas;->drawColor(ILandroid/graphics/PorterDuff$Mode;)V

    .line 671
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v1

    invoke-virtual {v1, v9}, Landroid/text/TextPaint;->set(Landroid/text/TextPaint;)V

    .line 672
    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextColor(I)V

    .line 673
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->restoreColorSpans()V

    .line 674
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->unfreeze()V

    .line 675
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->invalidate()V

    :cond_260
    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 6

    .line 681
    invoke-super/range {p0 .. p5}, Landroid/widget/TextView;->onLayout(ZIIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 4

    .line 951
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->onMeasure(II)V

    .line 952
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz p1, :cond_2b

    .line 953
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->arcChord:F

    float-to-int p1, p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingLeft()I

    move-result p2

    add-int/2addr p1, p2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingRight()I

    move-result p2

    add-int/2addr p1, p2

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->additionalWidthSpace:I

    add-int/2addr p1, p2

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->arcHeight:F

    float-to-int p2, p2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->additionalHeightSpace:I

    add-int/2addr p2, v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingTop()I

    move-result v0

    add-int/2addr p2, v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingBottom()I

    move-result v0

    add-int/2addr p2, v0

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMeasuredDimension(II)V

    return-void

    .line 955
    :cond_2b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredWidth()I

    move-result p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMeasuredDimension(II)V

    return-void
.end method

.method public postInvalidate()V
    .registers 2

    .line 990
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0}, Landroid/widget/TextView;->postInvalidate()V

    :cond_7
    return-void
.end method

.method public postInvalidate(IIII)V
    .registers 6

    .line 995
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/TextView;->postInvalidate(IIII)V

    :cond_7
    return-void
.end method

.method printRect(Landroid/graphics/Rect;I)V
    .registers 5

    .line 331
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "line : "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " : Left : "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p1, Landroid/graphics/Rect;->left:I

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", top : "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p1, Landroid/graphics/Rect;->top:I

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", right : "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p1, Landroid/graphics/Rect;->right:I

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ", bottom : "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "justify"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method public removeColorSpans()V
    .registers 6

    .line 413
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    .line 415
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const-class v2, Landroid/text/style/ForegroundColorSpan;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/text/style/ForegroundColorSpan;

    .line 416
    array-length v2, v1

    :goto_18
    if-ge v3, v2, :cond_22

    aget-object v4, v1, v3

    .line 417
    invoke-virtual {v0, v4}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :cond_22
    return-void
.end method

.method public requestLayout()V
    .registers 2

    .line 985
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0}, Landroid/widget/TextView;->requestLayout()V

    :cond_7
    return-void
.end method

.method public restoreColorSpans()V
    .registers 7

    .line 421
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    .line 423
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_10
    :goto_10
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 424
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v3

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetStart(I)I

    move-result v3

    const/4 v4, 0x0

    invoke-static {v4, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 425
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v4

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v5

    invoke-virtual {p0, v4, v5, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetEnd(III)I

    move-result v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    .line 426
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v5

    invoke-interface {v5}, Ljava/lang/CharSequence;->length()I

    move-result v5

    if-ge v3, v5, :cond_10

    .line 427
    new-instance v5, Landroid/text/style/ForegroundColorSpan;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getColor()I

    move-result v2

    invoke-direct {v5, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    const/16 v2, 0x21

    invoke-virtual {v0, v5, v3, v4, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_10

    :cond_5a
    return-void
.end method

.method public returnActualText()Ljava/lang/String;
    .registers 2

    .line 440
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    return-object v0
.end method

.method public setBlack()V
    .registers 6

    .line 788
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    new-instance v1, Landroid/text/style/ForegroundColorSpan;

    const/high16 v2, -0x1000000

    invoke-direct {v1, v2}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getTextLength()I

    move-result v2

    const/16 v3, 0x21

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v2, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    return-void
.end method

.method public setBoldToSelection(II)V
    .registers 5

    .line 795
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-direct {v1, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->addInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V

    .line 796
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    return-void
.end method

.method public setColorToSelection(III)V
    .registers 6

    .line 791
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-direct {v1, p2, p3, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(III)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->addInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V

    .line 792
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    return-void
.end method

.method public setCurve(I)V
    .registers 10

    if-eqz p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    .line 885
    :goto_5
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    .line 887
    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_23

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    if-nez v0, :cond_23

    .line 888
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-nez v0, :cond_20

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    int-to-float v0, v0

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v0, v2

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLetterSpacing(F)V

    goto :goto_23

    .line 889
    :cond_20
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLetterSpacing(F)V

    .line 892
    :cond_23
    :goto_23
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    if-eqz p1, :cond_31

    const-wide/high16 v2, -0x4010000000000000L    # -1.0

    .line 895
    iput-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    const p1, 0x7fffffff

    .line 896
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMaxWidth(I)V

    .line 898
    :cond_31
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz p1, :cond_199

    .line 899
    new-instance p1, Landroid/text/TextPaint;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/text/TextPaint;-><init>(Landroid/graphics/Paint;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    .line 900
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applyFontToCurve()V

    .line 901
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveText:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    invoke-virtual {p1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->setText(Ljava/lang/String;I)V

    .line 903
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveText:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->getSpacedText()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->unCurvedText:Ljava/lang/String;

    .line 905
    new-instance p1, Landroid/graphics/Paint$FontMetricsInt;

    invoke-direct {p1}, Landroid/graphics/Paint$FontMetricsInt;-><init>()V

    .line 906
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->getFontMetricsInt(Landroid/graphics/Paint$FontMetricsInt;)I

    .line 907
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->path:Landroid/graphics/Path;

    .line 909
    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->pathDirection:Landroid/graphics/Path$Direction;

    .line 910
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->unCurvedText:Ljava/lang/String;

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textWidthLength:F

    .line 914
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    invoke-static {v0}, Ljava/lang/Math;->abs(I)I

    move-result v0

    int-to-double v2, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v2

    iput-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadian:D

    .line 915
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textWidthLength:F

    float-to-double v4, v0

    div-double/2addr v4, v2

    double-to-float v0, v4

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadius:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v0, v4

    const-wide/high16 v4, 0x4000000000000000L    # 2.0

    div-double/2addr v2, v4

    .line 916
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->arcChord:F

    .line 917
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadius:F

    add-float/2addr v0, v1

    iget-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadian:D

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float v2, v3, v2

    mul-float/2addr v0, v2

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->arcHeight:F

    .line 919
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    if-lez v0, :cond_b7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    mul-int/lit8 v0, v0, 0x2

    neg-int v0, v0

    goto :goto_cb

    :cond_b7
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->top:I

    neg-int v0, v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    add-int/2addr v0, v2

    mul-int/lit8 v0, v0, 0x2

    :goto_cb
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->additionalWidthSpace:I

    int-to-float v0, v0

    .line 920
    iget-wide v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadian:D

    div-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->sin(D)D

    move-result-wide v6

    double-to-float v2, v6

    mul-float/2addr v0, v2

    float-to-int v0, v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->additionalWidthSpace:I

    .line 922
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v0}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v0

    iget v0, v0, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v2

    iget v2, v2, Landroid/graphics/Paint$FontMetricsInt;->top:I

    sub-int/2addr v0, v2

    int-to-float v0, v0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    if-gez v2, :cond_104

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    int-to-float v1, v1

    iget-wide v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadian:D

    div-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v6

    double-to-float v2, v6

    sub-float v2, v3, v2

    mul-float/2addr v1, v2

    :cond_104
    add-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->additionalHeightSpace:I

    .line 924
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadius:F

    iget p1, p1, Landroid/graphics/Paint$FontMetricsInt;->top:I

    int-to-float p1, p1

    sub-float/2addr v0, p1

    float-to-int p1, v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingTop()I

    move-result v0

    add-int/2addr p1, v0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetY:I

    .line 926
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    if-gez p1, :cond_149

    .line 927
    sget-object p1, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->pathDirection:Landroid/graphics/Path$Direction;

    .line 929
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadius:F

    neg-float p1, p1

    float-to-int p1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetY:I

    int-to-float p1, p1

    .line 930
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->arcHeight:F

    float-to-int v0, v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingTop()I

    move-result v1

    add-int/2addr v0, v1

    int-to-float v0, v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curvePaint:Landroid/text/TextPaint;

    invoke-virtual {v1}, Landroid/text/TextPaint;->getFontMetricsInt()Landroid/graphics/Paint$FontMetricsInt;

    move-result-object v1

    iget v1, v1, Landroid/graphics/Paint$FontMetricsInt;->bottom:I

    int-to-float v1, v1

    iget-wide v6, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadian:D

    div-double/2addr v6, v4

    invoke-static {v6, v7}, Ljava/lang/Math;->cos(D)D

    move-result-wide v4

    double-to-float v2, v4

    sub-float/2addr v3, v2

    mul-float/2addr v1, v3

    add-float/2addr v0, v1

    add-float/2addr p1, v0

    float-to-int p1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetY:I

    const/16 p1, -0x5a

    goto :goto_14b

    :cond_149
    const/16 p1, 0x5a

    .line 933
    :goto_14b
    new-instance v0, Landroid/graphics/PointF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->arcChord:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingRight()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingLeft()I

    move-result v2

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->additionalWidthSpace:I

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingLeft:I

    int-to-float v3, v2

    sub-float/2addr v1, v3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingRight:I

    int-to-float v3, v3

    sub-float/2addr v1, v3

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    int-to-float v2, v2

    add-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->offsetY:I

    int-to-float v2, v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveCenter:Landroid/graphics/PointF;

    .line 934
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->path:Landroid/graphics/Path;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveCenter:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveRadius:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->pathDirection:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v0, v2, v3, v4}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 936
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    int-to-float p1, p1

    .line 937
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveCenter:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveCenter:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, p1, v1, v2}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 938
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->path:Landroid/graphics/Path;

    invoke-virtual {p1, v0}, Landroid/graphics/Path;->transform(Landroid/graphics/Matrix;)V

    .line 943
    :cond_199
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->requestLayout()V

    .line 944
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->postInvalidate()V

    return-void
.end method

.method public setFonts(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
    .registers 2

    .line 807
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    .line 808
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    return-void
.end method

.method public setIncludeEmbossInStroke(Z)V
    .registers 2

    .line 728
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->includeEmbossInStroke:Z

    return-void
.end method

.method public setInnerShadow(ZFFFI)V
    .registers 6

    .line 476
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_enabled:Z

    if-eqz p1, :cond_13

    const p1, 0x3dcccccd    # 0.1f

    .line 479
    invoke-static {p2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_r:F

    .line 480
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dx:F

    .line 481
    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_dy:F

    .line 482
    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inner_color:I

    .line 484
    :cond_13
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->invalidate()V

    return-void
.end method

.method public setItalicToSelection(II)V
    .registers 5

    .line 799
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-direct {v1, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->addInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V

    .line 800
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    return-void
.end method

.method public setJustifyAlign(Z)V
    .registers 2

    .line 827
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->justifyAlign:Z

    if-eqz p1, :cond_8

    const/4 p1, 0x0

    .line 829
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLetterSpace(I)V

    :cond_8
    return-void
.end method

.method public setLetterSpace(I)V
    .registers 3

    if-eqz p1, :cond_5

    const/4 v0, 0x0

    .line 211
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->justifyAlign:Z

    .line 214
    :cond_5
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    if-eqz v0, :cond_b

    if-nez p1, :cond_15

    :cond_b
    if-eq v0, p1, :cond_15

    .line 215
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    .line 216
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateText(Ljava/lang/String;)V

    return-void

    .line 219
    :cond_15
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    .line 220
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpacing()V

    return-void
.end method

.method public setLineSpacing(FF)V
    .registers 3

    .line 194
    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->setLineSpacing(FF)V

    .line 195
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updatePaddings()V

    return-void
.end method

.method public setMaskFilter(Landroid/graphics/EmbossMaskFilter;)V
    .registers 4

    .line 55
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_9

    .line 56
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->embossFilter:Landroid/graphics/EmbossMaskFilter;

    return-void

    .line 58
    :cond_9
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaint()Landroid/text/TextPaint;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/text/TextPaint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    return-void
.end method

.method public setStrokeFill(ZFIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 6

    .line 461
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    if-eqz p1, :cond_14

    const/4 p1, 0x0

    cmpl-float p1, p2, p1

    if-nez p1, :cond_c

    const p2, 0x3dcccccd    # 0.1f

    .line 463
    :cond_c
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    .line 464
    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeColor:I

    .line 465
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeFillType:I

    .line 466
    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 471
    :cond_14
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updatePaddings()V

    return-void
.end method

.method public setTextureShader(Landroid/graphics/BitmapShader;)V
    .registers 2

    .line 820
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textureShader:Landroid/graphics/BitmapShader;

    return-void
.end method

.method public setUnderToSelection(II)V
    .registers 5

    .line 803
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-direct {v1, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(II)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->addInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V

    .line 804
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    return-void
.end method

.method public setWordSpacing(Z)V
    .registers 2

    .line 206
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    .line 207
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateText(Ljava/lang/String;)V

    return-void
.end method

.method public textUpdated()V
    .registers 2

    .line 432
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->isCurved:Z

    if-eqz v0, :cond_9

    .line 433
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->curveDegree:I

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setCurve(I)V

    .line 435
    :cond_9
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->requestLayout()V

    .line 436
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->postInvalidate()V

    return-void
.end method

.method public unfreeze()V
    .registers 2

    const/4 v0, 0x0

    .line 979
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->frozen:Z

    return-void
.end method

.method updateEnds(II)V
    .registers 4

    .line 324
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->updateEnds(II)V

    .line 325
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->colorIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->updateEnds(II)V

    .line 326
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->boldIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->updateEnds(II)V

    .line 327
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->italicIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->updateEnds(II)V

    .line 328
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->underIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->updateEnds(II)V

    return-void
.end method

.method public updatePaddings()V
    .registers 11

    .line 81
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingLeft()I

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpLeft:I

    sub-int/2addr v0, v1

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    const/high16 v2, 0x3f000000    # 0.5f

    const/4 v3, 0x0

    if-eqz v1, :cond_12

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    mul-float/2addr v1, v2

    goto :goto_13

    :cond_12
    move v1, v3

    :goto_13
    const/4 v4, 0x2

    new-array v5, v4, [F

    const/4 v6, 0x0

    aput v1, v5, v6

    const/4 v1, 0x1

    const/high16 v7, 0x40a00000    # 5.0f

    aput v7, v5, v1

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->maxList([F)I

    move-result v5

    add-int/2addr v0, v5

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingLeft:I

    add-int/2addr v0, v5

    .line 82
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingRight()I

    move-result v5

    iget v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpRight:I

    sub-int/2addr v5, v8

    iget-boolean v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    if-eqz v8, :cond_35

    iget v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    mul-float/2addr v8, v2

    goto :goto_36

    :cond_35
    move v8, v3

    :goto_36
    new-array v9, v4, [F

    aput v8, v9, v6

    aput v7, v9, v1

    invoke-static {v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->maxList([F)I

    move-result v7

    add-int/2addr v5, v7

    iget v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingRight:I

    add-int/2addr v5, v7

    .line 83
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingTop()I

    move-result v7

    iget v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpTop:I

    sub-int/2addr v7, v8

    iget-boolean v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    if-eqz v8, :cond_53

    iget v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    mul-float/2addr v8, v2

    goto :goto_54

    :cond_53
    move v8, v3

    :goto_54
    new-array v9, v1, [F

    aput v8, v9, v6

    invoke-static {v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->maxList([F)I

    move-result v8

    add-int/2addr v7, v8

    .line 84
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->getPaddingBottom()I

    move-result v8

    iget v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpBottom:I

    sub-int/2addr v8, v9

    iget-boolean v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->stroke_enabled:Z

    if-eqz v9, :cond_6c

    iget v9, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->strokeWidth:F

    mul-float/2addr v9, v2

    goto :goto_6d

    :cond_6c
    move v9, v3

    :goto_6d
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->spacing:I

    int-to-float v2, v2

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->negativePart(F)F

    move-result v2

    new-array v4, v4, [F

    aput v9, v4, v6

    aput v2, v4, v1

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->maxList([F)I

    move-result v1

    add-int/2addr v8, v1

    .line 86
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpLeft:I

    .line 87
    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpTop:I

    .line 88
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpRight:I

    .line 89
    iput v8, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->tmpBottom:I

    .line 91
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->inPaddingLeft:I

    if-lez v1, :cond_8e

    const/high16 v1, 0x3f800000    # 1.0f

    goto :goto_8f

    :cond_8e
    move v1, v3

    :goto_8f
    neg-int v2, v0

    int-to-float v2, v2

    invoke-static {v6, v6, v6, v6}, Landroid/graphics/Color;->argb(IIII)I

    move-result v4

    invoke-virtual {p0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setShadowLayer(FFFI)V

    .line 93
    invoke-virtual {p0, v0, v7, v5, v8}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setPadding(IIII)V

    .line 99
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    return-void
.end method

.method public updateText(Ljava/lang/String;)V
    .registers 3

    .line 321
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateText(Ljava/lang/String;I)V

    return-void
.end method

.method public updateText(Ljava/lang/String;I)V
    .registers 4

    const/4 v0, -0x1

    if-eq p2, v0, :cond_4

    goto :goto_a

    .line 302
    :cond_4
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    :goto_a
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p0, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->updateEnds(II)V

    .line 304
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    .line 306
    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->letterSpacing:I

    if-eqz p2, :cond_3e

    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z

    if-eqz p2, :cond_1c

    goto :goto_3e

    .line 310
    :cond_1c
    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result p2

    if-nez p2, :cond_32

    .line 311
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->originalText:Ljava/lang/String;

    const-string p2, ".(?=.)"

    const-string v0, "$0\u200a"

    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    sget-object p2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    goto :goto_4d

    .line 312
    :cond_32
    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result p2

    if-eqz p2, :cond_4d

    .line 313
    sget-object p2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    goto :goto_4d

    .line 307
    :cond_3e
    :goto_3e
    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->useNewLetterSpacing()Z

    move-result p2

    if-eqz p2, :cond_48

    const/4 p2, 0x0

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setLetterSpacing(F)V

    .line 308
    :cond_48
    sget-object p2, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 316
    :cond_4d
    :goto_4d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->applySpans()V

    .line 317
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    return-void
.end method

.method public updateTextSize(F)V
    .registers 8

    .line 446
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userTextSize:F

    float-to-double v0, v0

    const/4 v2, 0x0

    .line 447
    invoke-virtual {p0, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setTextSize(IF)V

    .line 448
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userTextSize:F

    .line 449
    iget-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    const-wide/high16 v4, -0x4010000000000000L    # -1.0

    cmpl-double v4, v2, v4

    if-eqz v4, :cond_1a

    float-to-double v4, p1

    div-double/2addr v4, v0

    mul-double/2addr v2, v4

    .line 451
    iput-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->userMaxWidth:D

    double-to-int p1, v2

    .line 452
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->setMaxWidth(I)V

    .line 454
    :cond_1a
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->textUpdated()V

    return-void
.end method
