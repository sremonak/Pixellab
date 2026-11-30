.class public Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;
.super Landroid/view/View;
.source "noise_bg.java"


# instance fields
.field effectAlpha:I

.field numberToRepeat:I

.field originalRes:Landroid/graphics/Bitmap;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 26
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x7

    .line 23
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->numberToRepeat:I

    const/16 p1, 0x32

    .line 24
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->effectAlpha:I

    .line 27
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 31
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x7

    .line 23
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->numberToRepeat:I

    const/16 p1, 0x32

    .line 24
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->effectAlpha:I

    .line 32
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->init()V

    return-void
.end method

.method private static getBitmapFromAsset(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .registers 3

    .line 88
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    .line 93
    :try_start_4
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 94
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x1

    .line 95
    iput-boolean v0, p1, Landroid/graphics/BitmapFactory$Options;->inDither:Z

    .line 96
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object p0
    :try_end_14
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_14} :catch_15

    return-object p0

    :catch_15
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public getEffectAlpha()I
    .registers 2

    .line 39
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->effectAlpha:I

    return v0
.end method

.method public getNumberToRepeat()I
    .registers 2

    .line 48
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->numberToRepeat:I

    return v0
.end method

.method init()V
    .registers 3

    .line 35
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "effects/noise.png"

    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getBitmapFromAsset(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->originalRes:Landroid/graphics/Bitmap;

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9

    const/16 v0, 0x9

    .line 58
    new-array v0, v0, [F

    .line 59
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getMatrix()Landroid/graphics/Matrix;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->getValues([F)V

    const/4 v1, 0x0

    .line 61
    aget v1, v0, v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    const/4 v1, 0x4

    .line 62
    aget v0, v0, v1

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    .line 64
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getWidth()I

    move-result v0

    int-to-float v0, v0

    .line 65
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getHeight()I

    move-result v1

    int-to-float v1, v1

    .line 66
    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 68
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->numberToRepeat:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->originalRes:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 71
    new-instance v6, Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-direct {v6, v1}, Landroid/graphics/Paint;-><init>(I)V

    .line 72
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->effectAlpha:I

    int-to-float v1, v1

    const/high16 v2, 0x3fc00000    # 1.5f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 73
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getHeight()I

    move-result v1

    int-to-float v5, v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 75
    new-instance p1, Landroid/graphics/BitmapShader;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->originalRes:Landroid/graphics/Bitmap;

    sget-object v3, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v4, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {p1, v2, v3, v4}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 76
    new-instance v2, Landroid/graphics/Matrix;

    invoke-direct {v2}, Landroid/graphics/Matrix;-><init>()V

    .line 77
    invoke-virtual {v2, v0, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 79
    invoke-virtual {p1, v2}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 80
    invoke-virtual {v6, p1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 82
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->effectAlpha:I

    invoke-virtual {v6, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 83
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getWidth()I

    move-result p1

    int-to-float v4, p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getHeight()I

    move-result p1

    int-to-float v5, p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public setEffectAlpha(I)V
    .registers 2

    .line 43
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->effectAlpha:I

    .line 44
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->invalidate()V

    return-void
.end method

.method public setNumberToRepeat(I)V
    .registers 2

    .line 52
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->numberToRepeat:I

    .line 53
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->invalidate()V

    return-void
.end method
