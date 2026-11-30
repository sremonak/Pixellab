.class public Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;
.super Landroid/view/View;
.source "BackgroundImageHolder.java"


# instance fields
.field bounds:Landroid/graphics/Rect;

.field brightness:I

.field contrast:I

.field private currBitmap:Landroid/graphics/Bitmap;

.field hue:I

.field pntColor:Landroid/graphics/Paint;

.field pntGradient:Landroid/graphics/Paint;

.field pntImage:Landroid/graphics/Paint;

.field pntImageCircle:Landroid/graphics/Paint;

.field renderMode:Z

.field renderScaleF:F

.field saturation:I

.field private usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    .line 116
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 28
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderMode:Z

    const/high16 p2, 0x3f800000    # 1.0f

    .line 29
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderScaleF:F

    const/4 p2, 0x0

    .line 30
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    .line 98
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->brightness:I

    .line 99
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrast:I

    .line 100
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->saturation:I

    .line 101
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hue:I

    .line 103
    new-instance v0, Landroid/graphics/Rect;

    const/16 v1, 0x64

    invoke-direct {v0, p1, p1, v1, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    const/4 p1, 0x1

    .line 117
    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->setLayerType(ILandroid/graphics/Paint;)V

    .line 118
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2}, Landroid/graphics/Paint;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntColor:Landroid/graphics/Paint;

    .line 119
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntGradient:Landroid/graphics/Paint;

    .line 120
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 121
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImage:Landroid/graphics/Paint;

    .line 122
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 123
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, p1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImageCircle:Landroid/graphics/Paint;

    .line 124
    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    return-void
.end method

.method private calculateContrastColor(I)Z
    .registers 6

    .line 208
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_b

    invoke-static {v1, v1, v1}, Landroid/graphics/Color;->rgb(III)I

    move-result p1

    .line 209
    :cond_b
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    .line 210
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    .line 211
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float v0, v0

    const v3, 0x3e991687    # 0.299f

    mul-float/2addr v0, v3

    int-to-float v2, v2

    const v3, 0x3f1645a2    # 0.587f

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    int-to-float p1, p1

    const v2, 0x3de978d5    # 0.114f

    mul-float/2addr p1, v2

    add-float/2addr v0, p1

    const/high16 p1, 0x433a0000    # 186.0f

    cmpl-float p1, v0, p1

    if-lez p1, :cond_30

    const/4 p1, 0x1

    return p1

    :cond_30
    return v1
.end method

.method private unloadImage()V
    .registers 2

    const/4 v0, 0x0

    .line 278
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method absolutePortion(Landroid/graphics/RectF;II)Landroid/graphics/Rect;
    .registers 9

    .line 178
    new-instance v0, Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    int-to-float p2, p2

    mul-float/2addr v1, p2

    float-to-int v1, v1

    iget v3, p1, Landroid/graphics/RectF;->top:F

    div-float/2addr v3, v2

    int-to-float p3, p3

    mul-float/2addr v3, p3

    float-to-int v3, v3

    iget v4, p1, Landroid/graphics/RectF;->right:F

    div-float/2addr v4, v2

    mul-float/2addr v4, p2

    float-to-int p2, v4

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    div-float/2addr p1, v2

    mul-float/2addr p1, p3

    float-to-int p1, p1

    invoke-direct {v0, v1, v3, p2, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public applyEffects()V
    .registers 5

    .line 89
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->brightness:I

    if-nez v0, :cond_13

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrast:I

    if-nez v1, :cond_13

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->saturation:I

    if-nez v1, :cond_13

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hue:I

    if-eqz v1, :cond_11

    goto :goto_13

    :cond_11
    const/4 v0, 0x0

    goto :goto_1d

    .line 90
    :cond_13
    :goto_13
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrast:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->saturation:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hue:I

    invoke-static {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/effects/ColorFilterGenerator;->adjustColor(IIII)Landroid/graphics/ColorFilter;

    move-result-object v0

    .line 92
    :goto_1d
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntColor:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 93
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntGradient:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 94
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImage:Landroid/graphics/Paint;

    invoke-virtual {v1, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 95
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->invalidate()V

    return-void
.end method

.method public contrastColorIsDark()Z
    .registers 3

    .line 216
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1f

    .line 219
    :try_start_9
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getColorAtTopLeft()I

    move-result v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_13} :catch_14

    goto :goto_1a

    :catch_14
    move-exception v0

    .line 222
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/high16 v0, -0x1000000

    .line 224
    :goto_1a
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->calculateContrastColor(I)Z

    move-result v0

    return v0

    .line 226
    :cond_1f
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_3e

    .line 227
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_2f

    .line 228
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->loadBitmap()V

    .line 230
    :cond_2f
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    const/4 v1, 0x0

    if-eqz v0, :cond_3d

    .line 232
    :try_start_34
    invoke-virtual {v0, v1, v1}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v0

    .line 233
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->calculateContrastColor(I)Z

    move-result v0
    :try_end_3c
    .catch Ljava/lang/Exception; {:try_start_34 .. :try_end_3c} :catch_3d

    return v0

    :catch_3d
    :cond_3d
    return v1

    .line 241
    :cond_3e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrColor()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->calculateContrastColor(I)Z

    move-result v0

    return v0
.end method

.method flipPortion(Landroid/graphics/RectF;ZZ)Landroid/graphics/RectF;
    .registers 8

    .line 184
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x42c80000    # 100.0f

    if-eqz p2, :cond_b

    iget v2, p1, Landroid/graphics/RectF;->right:F

    sub-float v2, v1, v2

    goto :goto_d

    :cond_b
    iget v2, p1, Landroid/graphics/RectF;->left:F

    :goto_d
    if-eqz p3, :cond_14

    .line 185
    iget v3, p1, Landroid/graphics/RectF;->bottom:F

    sub-float v3, v1, v3

    goto :goto_16

    :cond_14
    iget v3, p1, Landroid/graphics/RectF;->top:F

    :goto_16
    if-eqz p2, :cond_1d

    .line 186
    iget p2, p1, Landroid/graphics/RectF;->left:F

    sub-float p2, v1, p2

    goto :goto_1f

    :cond_1d
    iget p2, p1, Landroid/graphics/RectF;->right:F

    :goto_1f
    if-eqz p3, :cond_25

    .line 187
    iget p1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, p1

    goto :goto_27

    :cond_25
    iget v1, p1, Landroid/graphics/RectF;->bottom:F

    :goto_27
    invoke-direct {v0, v2, v3, p2, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public getBrightness()I
    .registers 2

    .line 44
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->brightness:I

    return v0
.end method

.method public getContrast()I
    .registers 2

    .line 53
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrast:I

    return v0
.end method

.method public getContrastColor()I
    .registers 2

    .line 246
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrastColorIsDark()Z

    move-result v0

    if-eqz v0, :cond_a

    const v0, -0xbbbbbc

    return v0

    :cond_a
    const/4 v0, -0x1

    return v0
.end method

.method public getCurrentBitmap()Landroid/graphics/Bitmap;
    .registers 3

    .line 291
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_1c

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_1c

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    if-lez v0, :cond_1c

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    return-object v0

    :cond_1c
    const/4 v0, 0x0

    return-object v0
.end method

.method public getHue()I
    .registers 2

    .line 62
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hue:I

    return v0
.end method

.method getOvalPath(Landroid/graphics/RectF;)Landroid/graphics/Path;
    .registers 9

    .line 171
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 172
    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p1, v1}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 173
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p1, Landroid/graphics/RectF;->left:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    int-to-float v2, v2

    iget v3, p1, Landroid/graphics/RectF;->top:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    int-to-float v3, v3

    iget v4, p1, Landroid/graphics/RectF;->right:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    int-to-float v4, v4

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    float-to-double v5, p1

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int p1, v5

    int-to-float p1, p1

    invoke-direct {v1, v2, v3, v4, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 174
    sget-object p1, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    return-object v0
.end method

.method getRenderScaleF()F
    .registers 2

    .line 38
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderMode:Z

    if-eqz v0, :cond_7

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderScaleF:F

    return v0

    :cond_7
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method public getSaturation()I
    .registers 2

    .line 71
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->saturation:I

    return v0
.end method

.method public getUsedImage()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;
    .registers 2

    .line 295
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    return-object v0
.end method

.method public hasTransparency()Z
    .registers 5

    .line 281
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_1a

    .line 282
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrColor()I

    move-result v0

    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    const/16 v3, 0xff

    if-eq v0, v3, :cond_19

    return v2

    :cond_19
    return v1

    .line 283
    :cond_1a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2e

    .line 284
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->hasAlpha()Z

    move-result v0

    return v0

    .line 285
    :cond_2e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v3, 0x4

    if-ne v0, v3, :cond_4c

    .line 286
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isCircular()Z

    move-result v0

    if-nez v0, :cond_4b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_4a

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->hasAlpha()Z

    move-result v0

    if-eqz v0, :cond_4a

    goto :goto_4b

    :cond_4a
    return v1

    :cond_4b
    :goto_4b
    return v2

    :cond_4c
    return v1
.end method

.method public loadBitmap()V
    .registers 10

    .line 254
    :try_start_0
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    if-eqz v0, :cond_e9

    .line 255
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderMode:Z

    .line 256
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getRenderScaleF()F

    move-result v2

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getHeight()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getRenderScaleF()F

    move-result v3

    mul-float/2addr v2, v3

    float-to-int v2, v2

    .line 257
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v3

    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/high16 v7, 0x42c80000    # 100.0f

    const/high16 v8, 0x3f800000    # 1.0f

    if-ne v3, v4, :cond_82

    .line 258
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object v3

    .line 259
    aget v4, v3, v6

    int-to-float v4, v4

    if-eqz v0, :cond_57

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion()Landroid/graphics/RectF;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v6, v7

    goto :goto_58

    :cond_57
    move v6, v8

    :goto_58
    mul-float/2addr v4, v6

    float-to-int v4, v4

    .line 260
    aget v3, v3, v5

    int-to-float v3, v3

    if-eqz v0, :cond_6b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float v8, v0, v7

    :cond_6b
    mul-float/2addr v3, v8

    float-to-int v0, v3

    .line 261
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v3

    .line 262
    invoke-static {v4, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result v0

    .line 261
    invoke-static {v3, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getBitmapFromPath(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    return-void

    .line 263
    :cond_82
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v3

    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->assets:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    if-ne v3, v4, :cond_e9

    .line 264
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-static {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromAssets(Ljava/lang/String;Landroid/content/Context;)[I

    move-result-object v3

    .line 265
    aget v4, v3, v6

    int-to-float v4, v4

    if-eqz v0, :cond_b3

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion()Landroid/graphics/RectF;

    move-result-object v6

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    div-float/2addr v6, v7

    goto :goto_b4

    :cond_b3
    move v6, v8

    :goto_b4
    mul-float/2addr v4, v6

    float-to-int v4, v4

    .line 266
    aget v3, v3, v5

    int-to-float v3, v3

    if-eqz v0, :cond_c7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion()Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float v8, v0, v7

    :cond_c7
    mul-float/2addr v3, v8

    float-to-int v0, v3

    .line 267
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v5

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v5

    .line 268
    invoke-static {v4, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result v0

    .line 267
    invoke-static {v3, v5, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->loadBitmapFromAsset(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;
    :try_end_e1
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e1} :catch_e2

    return-void

    :catch_e2
    move-exception v0

    const/4 v1, 0x0

    .line 272
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    .line 273
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_e9
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 129
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 131
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_13

    .line 132
    const-string v0, "#f44336"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    return-void

    .line 135
    :cond_13
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->shouldUnloadBitmap:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_21

    .line 136
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    .line 137
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v2, 0x0

    iput-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->shouldUnloadBitmap:Z

    .line 140
    :cond_21
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v2, 0x1

    if-ne v0, v2, :cond_40

    .line 141
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    .line 142
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntColor:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrColor()I

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 143
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntColor:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto/16 :goto_11f

    .line 144
    :cond_40
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_65

    .line 145
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    .line 146
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntGradient:Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/Rect;)Landroid/graphics/Shader;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 147
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntGradient:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    goto/16 :goto_11f

    .line 148
    :cond_65
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v2, 0x4

    if-ne v0, v2, :cond_11f

    .line 149
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    if-nez v0, :cond_75

    .line 150
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->loadBitmap()V

    .line 152
    :cond_75
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_11f

    .line 153
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 154
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipH()Z

    move-result v0

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v0, :cond_8a

    move v0, v2

    goto :goto_8b

    :cond_8a
    move v0, v3

    :goto_8b
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipV()Z

    move-result v4

    if-eqz v4, :cond_94

    goto :goto_95

    :cond_94
    move v2, v3

    :goto_95
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v4}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v4

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 155
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getRotation()I

    move-result v0

    int-to-float v0, v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->exactCenterY()F

    move-result v3

    invoke-virtual {p1, v0, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 157
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion()Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipH()Z

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipV()Z

    move-result v4

    invoke-virtual {p0, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->flipPortion(Landroid/graphics/RectF;ZZ)Landroid/graphics/RectF;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-virtual {p0, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->absolutePortion(Landroid/graphics/RectF;II)Landroid/graphics/Rect;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getRotation()I

    move-result v4

    invoke-virtual {p0, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->rotateRect(Landroid/graphics/Rect;I)Landroid/graphics/RectF;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImage:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 159
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImageCircle:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 160
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isCircular()Z

    move-result v0

    if-eqz v0, :cond_11c

    .line 161
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getRotation()I

    move-result v2

    invoke-virtual {p0, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->rotateRect(Landroid/graphics/Rect;I)Landroid/graphics/RectF;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getOvalPath(Landroid/graphics/RectF;)Landroid/graphics/Path;

    move-result-object v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->pntImageCircle:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 163
    :cond_11c
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 166
    :cond_11f
    :goto_11f
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderMode:Z

    if-eqz p1, :cond_125

    .line 167
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    :cond_125
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 198
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 199
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->bounds:Landroid/graphics/Rect;

    const/4 p4, 0x0

    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    return-void
.end method

.method rotateRect(Landroid/graphics/Rect;I)Landroid/graphics/RectF;
    .registers 6

    .line 190
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 191
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    int-to-float p2, p2

    .line 192
    invoke-virtual {p1}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->exactCenterY()F

    move-result p1

    invoke-virtual {v1, p2, v2, p1}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 193
    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    return-object v0
.end method

.method public setBrightness(I)V
    .registers 2

    .line 48
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->brightness:I

    .line 49
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->applyEffects()V

    return-void
.end method

.method public setContrast(I)V
    .registers 2

    .line 57
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrast:I

    .line 58
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->applyEffects()V

    return-void
.end method

.method public setEffectsNoUpdate(IIII)V
    .registers 5

    .line 80
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->brightness:I

    .line 81
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrast:I

    .line 82
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->saturation:I

    .line 83
    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hue:I

    .line 84
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->applyEffects()V

    return-void
.end method

.method public setHue(I)V
    .registers 2

    .line 66
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hue:I

    .line 67
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->applyEffects()V

    return-void
.end method

.method public setRenderMode(ZF)V
    .registers 3

    .line 33
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderMode:Z

    .line 34
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->renderScaleF:F

    const/4 p1, 0x0

    .line 35
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->currBitmap:Landroid/graphics/Bitmap;

    return-void
.end method

.method public setSaturation(I)V
    .registers 2

    .line 75
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->saturation:I

    .line 76
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->applyEffects()V

    return-void
.end method

.method public setUsedImage(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;)V
    .registers 2

    .line 106
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    return-void
.end method
