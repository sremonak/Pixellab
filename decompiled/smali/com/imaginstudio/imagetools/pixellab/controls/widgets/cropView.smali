.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;
.super Landroid/view/View;
.source "cropView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;
    }
.end annotation


# instance fields
.field private _lastX:F

.field private _lastY:F

.field private bmpArea:Landroid/graphics/RectF;

.field cropArea:Landroid/graphics/RectF;

.field cropOverlayPath:Landroid/graphics/Path;

.field currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

.field draggingDist:F

.field handleRad:F

.field lowResBMP:Landroid/graphics/Bitmap;

.field path:Ljava/lang/String;

.field pntBG:Landroid/graphics/Paint;

.field private final pntBMP:Landroid/graphics/Paint;

.field private final pntBounds:Landroid/graphics/Paint;

.field pntCropOverLay:Landroid/graphics/Paint;

.field stroke:F


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    .line 52
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 38
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 p1, 0x0

    .line 41
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    .line 43
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    .line 44
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    const/4 p1, 0x5

    .line 45
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->dpToPixels(I)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    .line 46
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->dpToPixels(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->handleRad:F

    const/4 p1, 0x2

    .line 47
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->dpToPixels(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->stroke:F

    .line 53
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->path:Ljava/lang/String;

    .line 54
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBG:Landroid/graphics/Paint;

    const p2, -0x777778

    .line 55
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 56
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBMP:Landroid/graphics/Paint;

    .line 57
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 58
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setDither(Z)V

    .line 59
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    .line 60
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->stroke:F

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    const/high16 v0, -0x10000

    .line 61
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 62
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntCropOverLay:Landroid/graphics/Paint;

    const/16 p2, 0xaa

    .line 63
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 64
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    return-void
.end method


# virtual methods
.method public dpToPixels(I)F
    .registers 4

    .line 190
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 191
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method public getAspectX()I
    .registers 2

    .line 30
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public getAspectY()I
    .registers 2

    .line 34
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    float-to-int v0, v0

    return v0
.end method

.method public getCropBoundsBottom()F
    .registers 3

    .line 187
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v0, v1

    return v0
.end method

.method public getCropBoundsLeft()F
    .registers 3

    .line 178
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    return v0
.end method

.method public getCropBoundsRight()F
    .registers 3

    .line 181
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    div-float/2addr v0, v1

    return v0
.end method

.method public getCropBoundsTop()F
    .registers 3

    .line 184
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    div-float/2addr v0, v1

    return v0
.end method

.method initOrFixCropArea()V
    .registers 6

    .line 84
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_43

    .line 85
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 86
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 87
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 88
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    return-void

    .line 91
    :cond_43
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->right:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    .line 92
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v1

    const/high16 v2, 0x40c00000    # 6.0f

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v3, v2

    invoke-virtual {v0, v1, v3}, Landroid/graphics/RectF;->inset(FF)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9

    .line 69
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 70
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->getWidth()I

    move-result v0

    int-to-float v4, v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->getHeight()I

    move-result v0

    int-to-float v5, v0

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBG:Landroid/graphics/Paint;

    const/4 v2, 0x0

    const/4 v3, 0x0

    move-object v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 71
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    if-eqz p1, :cond_a2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p1

    if-eqz p1, :cond_a2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p1

    if-eqz p1, :cond_a2

    .line 72
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    new-instance v0, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    const/4 v4, 0x0

    invoke-direct {v0, v4, v4, v2, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBMP:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v0, v2, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 73
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntCropOverLay:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 74
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 75
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 76
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 77
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->handleRad:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 78
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->handleRad:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 79
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->handleRad:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 80
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->handleRad:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->pntBounds:Landroid/graphics/Paint;

    invoke-virtual {v1, p1, v0, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_a2
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 7

    .line 97
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    const/4 p3, 0x0

    if-eqz p1, :cond_96

    if-eqz p2, :cond_96

    .line 100
    :try_start_8
    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->path:Ljava/lang/String;

    invoke-static {p4, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleFromFile(Ljava/lang/String;II)I

    move-result v0

    invoke-static {p4, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->loadBitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p4

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    .line 102
    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_17} :catch_18

    goto :goto_1a

    .line 104
    :catch_18
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    .line 106
    :goto_1a
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    if-eqz p3, :cond_95

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p3

    if-eqz p3, :cond_95

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {p3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p3

    if-eqz p3, :cond_95

    int-to-float p3, p1

    .line 107
    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {p4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result p4

    int-to-float p4, p4

    div-float/2addr p3, p4

    int-to-float p4, p2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p4, v0

    invoke-static {p3, p4}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 108
    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr p3, v1

    const/4 v1, 0x0

    invoke-virtual {p4, v1, v1, v0, p3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 109
    new-instance p3, Landroid/graphics/Rect;

    const/4 p4, 0x0

    invoke-direct {p3, p4, p4, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 110
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/Rect;->centerX()I

    move-result p2

    int-to-float p2, p2

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->centerX()F

    move-result p4

    sub-float/2addr p2, p4

    invoke-virtual {p3}, Landroid/graphics/Rect;->centerY()I

    move-result p3

    int-to-float p3, p3

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->centerY()F

    move-result p4

    sub-float/2addr p3, p4

    invoke-virtual {p1, p2, p3}, Landroid/graphics/RectF;->offset(FF)V

    .line 111
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->initOrFixCropArea()V

    .line 112
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 113
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    sget-object p3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 114
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    sget-object p3, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    :cond_95
    return-void

    .line 118
    :cond_96
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->lowResBMP:Landroid/graphics/Bitmap;

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 123
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->_lastY:F

    sub-float/2addr v0, v1

    .line 124
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->_lastX:F

    sub-float/2addr v1, v2

    .line 125
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->_lastY:F

    .line 126
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->_lastX:F

    .line 127
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v2

    and-int/lit16 v2, v2, 0xff

    const/4 v3, 0x1

    if-eqz v2, :cond_e9

    if-eq v2, v3, :cond_e4

    const/4 v4, 0x2

    if-eq v2, v4, :cond_2a

    goto/16 :goto_14d

    .line 146
    :cond_2a
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$controls$widgets$cropView$draggingSides:[I

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->ordinal()I

    move-result v5

    aget v2, v2, v5

    if-eq v2, v3, :cond_ae

    if-eq v2, v4, :cond_92

    const/4 v4, 0x3

    if-eq v2, v4, :cond_76

    const/4 v4, 0x4

    if-eq v2, v4, :cond_5a

    const/4 p1, 0x5

    if-eq v2, p1, :cond_43

    goto/16 :goto_c9

    .line 160
    :cond_43
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/RectF;->offset(FF)V

    .line 161
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p1, v2}, Landroid/graphics/RectF;->contains(Landroid/graphics/RectF;)Z

    move-result p1

    if-nez p1, :cond_c9

    .line 162
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    neg-float v1, v1

    neg-float v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/RectF;->offset(FF)V

    goto :goto_c9

    .line 157
    :cond_5a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    add-float/2addr v1, v2

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Landroid/graphics/RectF;->bottom:F

    goto :goto_c9

    .line 154
    :cond_76
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    add-float/2addr v1, v2

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Landroid/graphics/RectF;->right:F

    goto :goto_c9

    .line 151
    :cond_92
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    sub-float/2addr v1, v2

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, v0, Landroid/graphics/RectF;->top:F

    goto :goto_c9

    .line 148
    :cond_ae
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    sub-float/2addr v1, v2

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, v0, Landroid/graphics/RectF;->left:F

    .line 166
    :cond_c9
    :goto_c9
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 167
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->bmpArea:Landroid/graphics/RectF;

    sget-object v1, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 168
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropOverlayPath:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    sget-object v1, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 169
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->invalidate()V

    goto :goto_14d

    .line 172
    :cond_e4
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    goto :goto_14d

    .line 129
    :cond_e9
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_101

    .line 130
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->left:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    goto :goto_14d

    .line 132
    :cond_101
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_119

    .line 133
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->right:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    goto :goto_14d

    .line 135
    :cond_119
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_131

    .line 136
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->top:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    goto :goto_14d

    .line 138
    :cond_131
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result p1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->draggingDist:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_149

    .line 139
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->bottom:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    goto :goto_14d

    .line 142
    :cond_149
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;->currentlyDragged:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    :goto_14d
    return v3
.end method
