.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;
.super Ljava/lang/Object;
.source "DrawingPanelRenderer.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static autoCropBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;
    .registers 7

    .line 87
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 88
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 89
    iget v2, p1, Landroid/graphics/Rect;->left:I

    neg-int v2, v2

    int-to-float v2, v2

    iget p1, p1, Landroid/graphics/Rect;->top:I

    neg-int p1, p1

    int-to-float p1, p1

    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x2

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    invoke-virtual {v1, p0, v2, p1, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    return-object v0
.end method

.method public static getAutoCropBound(Landroid/graphics/Bitmap;)Landroid/graphics/Rect;
    .registers 5

    .line 80
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->getBitmapTopPadding(Landroid/graphics/Bitmap;)I

    move-result v0

    .line 81
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->getBitmapLeftPadding(Landroid/graphics/Bitmap;)I

    move-result v1

    .line 82
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->getBitmapBottomPadding(Landroid/graphics/Bitmap;)I

    move-result v2

    .line 83
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->getBitmapRightPadding(Landroid/graphics/Bitmap;)I

    move-result p0

    .line 84
    new-instance v3, Landroid/graphics/Rect;

    invoke-direct {v3, v1, v0, p0, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v3
.end method

.method private static getBitmapBottomPadding(Landroid/graphics/Bitmap;)I
    .registers 9

    .line 59
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 60
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    .line 61
    new-array v1, v3, [I

    add-int/lit8 v0, v0, -0x1

    move v5, v0

    :goto_d
    if-ltz v5, :cond_37

    const/4 v4, 0x0

    const/4 v7, 0x1

    const/4 v2, 0x0

    move v6, v3

    move-object v0, p0

    .line 63
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 p0, 0x0

    :goto_18
    if-ge p0, v3, :cond_33

    .line 64
    aget v2, v1, p0

    .line 65
    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    if-eqz v2, :cond_30

    add-int/lit8 v5, v5, 0x1

    .line 66
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    if-ge v5, p0, :cond_2b

    return v5

    :cond_2b
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    return p0

    :cond_30
    add-int/lit8 p0, p0, 0x1

    goto :goto_18

    :cond_33
    add-int/lit8 v5, v5, -0x1

    move-object p0, v0

    goto :goto_d

    :cond_37
    const/4 p0, -0x1

    return p0
.end method

.method public static getBitmapFromDrawing(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;I)Landroid/graphics/Bitmap;
    .registers 5

    .line 73
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getWidth()I

    move-result v0

    mul-int/2addr v0, p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getHeight()I

    move-result v1

    mul-int/2addr v1, p1

    sget-object v2, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v0, v1, v2}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 74
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float p1, p1

    .line 75
    invoke-virtual {v1, p1, p1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 76
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->draw(Landroid/graphics/Canvas;)V

    return-object v0
.end method

.method private static getBitmapLeftPadding(Landroid/graphics/Bitmap;)I
    .registers 11

    .line 31
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 32
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    .line 33
    new-array v2, v8, [I

    const/4 v9, 0x0

    move v5, v9

    :goto_c
    if-ge v5, v0, :cond_2e

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v1, p0

    .line 35
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move p0, v9

    :goto_17
    if-ge p0, v8, :cond_2a

    .line 36
    aget v3, v2, p0

    .line 37
    invoke-static {v3}, Landroid/graphics/Color;->alpha(I)I

    move-result v3

    if-eqz v3, :cond_27

    add-int/lit8 v5, v5, -0x1

    if-lez v5, :cond_26

    return v5

    :cond_26
    return v9

    :cond_27
    add-int/lit8 p0, p0, 0x1

    goto :goto_17

    :cond_2a
    add-int/lit8 v5, v5, 0x1

    move-object p0, v1

    goto :goto_c

    :cond_2e
    const/4 p0, -0x1

    return p0
.end method

.method private static getBitmapRightPadding(Landroid/graphics/Bitmap;)I
    .registers 10

    .line 45
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    .line 46
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    .line 47
    new-array v2, v8, [I

    add-int/lit8 v0, v0, -0x1

    move v5, v0

    :goto_d
    if-ltz v5, :cond_37

    const/4 v6, 0x0

    const/4 v7, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x1

    move-object v1, p0

    .line 49
    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    const/4 p0, 0x0

    :goto_18
    if-ge p0, v8, :cond_33

    .line 50
    aget v0, v2, p0

    .line 51
    invoke-static {v0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    if-eqz v0, :cond_30

    add-int/lit8 v5, v5, 0x1

    .line 52
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    if-ge v5, p0, :cond_2b

    return v5

    :cond_2b
    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p0

    return p0

    :cond_30
    add-int/lit8 p0, p0, 0x1

    goto :goto_18

    :cond_33
    add-int/lit8 v5, v5, -0x1

    move-object p0, v1

    goto :goto_d

    :cond_37
    const/4 p0, -0x1

    return p0
.end method

.method private static getBitmapTopPadding(Landroid/graphics/Bitmap;)I
    .registers 11

    .line 17
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 18
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v8

    .line 19
    new-array v1, v3, [I

    const/4 v9, 0x0

    move v5, v9

    :goto_c
    if-ge v5, v8, :cond_2e

    const/4 v4, 0x0

    const/4 v7, 0x1

    const/4 v2, 0x0

    move v6, v3

    move-object v0, p0

    .line 21
    invoke-virtual/range {v0 .. v7}, Landroid/graphics/Bitmap;->getPixels([IIIIIII)V

    move p0, v9

    :goto_17
    if-ge p0, v3, :cond_2a

    .line 22
    aget v2, v1, p0

    .line 23
    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    if-eqz v2, :cond_27

    add-int/lit8 v5, v5, -0x1

    if-lez v5, :cond_26

    return v5

    :cond_26
    return v9

    :cond_27
    add-int/lit8 p0, p0, 0x1

    goto :goto_17

    :cond_2a
    add-int/lit8 v5, v5, 0x1

    move-object p0, v0

    goto :goto_c

    :cond_2e
    const/4 p0, -0x1

    return p0
.end method
