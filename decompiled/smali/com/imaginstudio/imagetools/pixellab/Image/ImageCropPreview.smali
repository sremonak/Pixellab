.class public Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;
.super Landroid/view/View;
.source "ImageCropPreview.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;,
        Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;
    }
.end annotation


# instance fields
.field HandlesActive:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation
.end field

.field _lastX:F

.field _lastY:F

.field activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

.field private backgroundCheckers:Landroid/graphics/drawable/Drawable;

.field bottom:F

.field bounds:Landroid/graphics/Rect;

.field public circularCrop:Z

.field cropArea:Landroid/graphics/RectF;

.field currentlyDraggedPoint:Landroid/graphics/PointF;

.field public flipH:Z

.field public flipV:Z

.field private image:Landroid/graphics/Bitmap;

.field imgArea:Landroid/graphics/RectF;

.field imgHeight:I

.field imgWidth:I

.field left:F

.field listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

.field public lockAspect:Z

.field private minDim:F

.field padding:I

.field private pntBorder:Landroid/graphics/Paint;

.field private pntCrop:Landroid/graphics/Paint;

.field private pntCropDark:Landroid/graphics/Paint;

.field private pntDarken:Landroid/graphics/Paint;

.field private pntImage:Landroid/graphics/Paint;

.field private pntOval:Landroid/graphics/Paint;

.field right:F

.field rotation:I

.field shouldUseDarkOnBitmap:Z

.field top:F

.field touchRadius:F

.field zoomWidgetReference:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    .line 90
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 38
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    .line 39
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    .line 40
    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    const/4 p2, 0x0

    .line 41
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->lockAspect:Z

    .line 42
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->circularCrop:Z

    .line 43
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    .line 44
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    .line 51
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->image:Landroid/graphics/Bitmap;

    const/high16 v0, 0x41a00000    # 20.0f

    .line 52
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    const/high16 v0, 0x42a00000    # 80.0f

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    .line 53
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    .line 54
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    .line 55
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    const/16 v0, 0x64

    .line 56
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    .line 57
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    .line 58
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    const/16 v1, 0xe

    .line 59
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->dpToPixels(I)F

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    float-to-double v1, v1

    .line 60
    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->padding:I

    const/high16 v1, 0x40200000    # 2.5f

    .line 61
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    mul-float/2addr v2, v1

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->minDim:F

    .line 63
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->shouldUseDarkOnBitmap:Z

    .line 68
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->zoomWidgetReference:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    .line 91
    new-instance p1, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntImage:Landroid/graphics/Paint;

    .line 92
    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 93
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCrop:Landroid/graphics/Paint;

    .line 94
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 95
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCrop:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 96
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCrop:Landroid/graphics/Paint;

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->dpToPixels(I)F

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 97
    new-instance p1, Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCrop:Landroid/graphics/Paint;

    invoke-direct {p1, v2}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCropDark:Landroid/graphics/Paint;

    .line 98
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->dpToPixels(I)F

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 99
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCropDark:Landroid/graphics/Paint;

    const-string v2, "#2a2a2a"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 100
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntOval:Landroid/graphics/Paint;

    .line 101
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 102
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntOval:Landroid/graphics/Paint;

    const-string v2, "#80ff1744"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 103
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntOval:Landroid/graphics/Paint;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->dpToPixels(I)F

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 104
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntDarken:Landroid/graphics/Paint;

    .line 105
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 106
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntBorder:Landroid/graphics/Paint;

    const/16 v0, 0x3c

    .line 107
    invoke-static {v0, p2, p2, p2}, Landroid/graphics/Color;->argb(IIII)I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 108
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntBorder:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 109
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntBorder:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 110
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateAvailableHandlesPos()V

    .line 112
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f08010f

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method private drawCropper(Landroid/graphics/Canvas;)V
    .registers 5

    .line 198
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->shouldUseDarkOnBitmap:Z

    if-eqz v0, :cond_7

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCropDark:Landroid/graphics/Paint;

    goto :goto_9

    :cond_7
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCrop:Landroid/graphics/Paint;

    .line 200
    :goto_9
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->circularCrop:Z

    if-nez v1, :cond_14

    .line 201
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v2, 0x3

    invoke-virtual {p0, p1, v1, v2, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->drawGrid(Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    goto :goto_1b

    .line 203
    :cond_14
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntOval:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawOval(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 205
    :goto_1b
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 206
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntCrop:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->drawAvailableHandles(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    return-void
.end method

.method private fixCropArea()V
    .registers 8

    .line 338
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    cmpg-float v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-gez v0, :cond_10

    move v0, v1

    goto :goto_11

    :cond_10
    move v0, v2

    .line 339
    :goto_11
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    cmpg-float v3, v3, v4

    if-gez v3, :cond_1f

    move v3, v1

    goto :goto_20

    :cond_1f
    move v3, v2

    .line 340
    :goto_20
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->right:F

    cmpl-float v4, v4, v5

    if-lez v4, :cond_2e

    move v4, v1

    goto :goto_2f

    :cond_2e
    move v4, v2

    .line 341
    :goto_2f
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    cmpl-float v5, v5, v6

    if-lez v5, :cond_3c

    goto :goto_3d

    :cond_3c
    move v1, v2

    :goto_3d
    if-nez v0, :cond_47

    if-nez v3, :cond_47

    if-nez v4, :cond_47

    if-nez v1, :cond_47

    goto/16 :goto_c3

    .line 345
    :cond_47
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    .line 346
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->height()F

    move-result v5

    if-eqz v4, :cond_68

    if-eqz v0, :cond_68

    .line 348
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iput v2, v0, Landroid/graphics/RectF;->left:F

    .line 349
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    iput v2, v0, Landroid/graphics/RectF;->right:F

    goto :goto_8b

    :cond_68
    if-eqz v4, :cond_7a

    .line 351
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    iput v4, v0, Landroid/graphics/RectF;->right:F

    .line 352
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/RectF;->right:F

    sub-float/2addr v4, v2

    iput v4, v0, Landroid/graphics/RectF;->left:F

    goto :goto_8b

    :cond_7a
    if-eqz v0, :cond_8b

    .line 354
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iput v4, v0, Landroid/graphics/RectF;->left:F

    .line 355
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v2

    iput v4, v0, Landroid/graphics/RectF;->right:F

    :cond_8b
    :goto_8b
    if-eqz v1, :cond_a0

    if-eqz v3, :cond_a0

    .line 359
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 360
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    return-void

    :cond_a0
    if-eqz v1, :cond_b2

    .line 362
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 363
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v1, v5

    iput v1, v0, Landroid/graphics/RectF;->top:F

    return-void

    :cond_b2
    if-eqz v3, :cond_c3

    .line 365
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 366
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->top:F

    add-float/2addr v1, v5

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    :cond_c3
    :goto_c3
    return-void
.end method

.method private updateAvailableHandlesPos()V
    .registers 6

    .line 517
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 519
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H0:Z

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x0

    if-eqz v0, :cond_18

    .line 520
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v3, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 522
    :cond_18
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_1H:Z

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v0, :cond_2a

    .line 523
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4, v3, v1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 525
    :cond_2a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H1:Z

    if-eqz v0, :cond_3a

    .line 526
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4, v1, v3}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 528
    :cond_3a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_0H:Z

    if-eqz v0, :cond_4a

    .line 529
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v4, v2, v1}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 532
    :cond_4a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_00:Z

    if-eqz v0, :cond_5a

    .line 533
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 535
    :cond_5a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_10:Z

    if-eqz v0, :cond_6a

    .line 536
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v3, v2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 538
    :cond_6a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_11:Z

    if-eqz v0, :cond_7a

    .line 539
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 541
    :cond_7a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_01:Z

    if-eqz v0, :cond_8a

    .line 542
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_8a
    return-void
.end method

.method private useDark(Landroid/graphics/Bitmap;)Z
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x1

    const/high16 v2, -0x1000000

    .line 549
    :try_start_4
    invoke-static {p1, v1, v1, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 550
    invoke-virtual {p1, v0, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v2

    .line 551
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_f
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_f} :catch_10

    goto :goto_14

    :catch_10
    move-exception p1

    .line 554
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 556
    :goto_14
    invoke-static {v2}, Landroid/graphics/Color;->red(I)I

    move-result p1

    int-to-float p1, p1

    const v3, 0x3e991687    # 0.299f

    mul-float/2addr p1, v3

    invoke-static {v2}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    const v4, 0x3f1645a2    # 0.587f

    mul-float/2addr v3, v4

    add-float/2addr p1, v3

    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    int-to-float v2, v2

    const v3, 0x3de978d5    # 0.114f

    mul-float/2addr v2, v3

    add-float/2addr p1, v2

    const/high16 v2, 0x433a0000    # 186.0f

    cmpl-float p1, p1, v2

    if-lez p1, :cond_38

    move v0, v1

    :cond_38
    return v0
.end method


# virtual methods
.method cyclicRotate(Z)V
    .registers 4

    const/high16 v0, 0x42c80000    # 100.0f

    if-eqz p1, :cond_18

    .line 403
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    .line 404
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    .line 405
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    sub-float v1, v0, v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    .line 406
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    sub-float/2addr v0, p1

    .line 407
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    return-void

    .line 409
    :cond_18
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    .line 410
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    .line 411
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    sub-float v1, v0, v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    .line 412
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    sub-float/2addr v0, p1

    .line 413
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    return-void
.end method

.method cyclicRotateRect(Landroid/graphics/RectF;I)V
    .registers 4

    if-nez p2, :cond_3

    goto :goto_16

    :cond_3
    if-lez p2, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    .line 450
    :goto_8
    rem-int/lit16 p2, p2, 0x168

    invoke-static {p2}, Ljava/lang/Math;->abs(I)I

    move-result p2

    :goto_e
    if-lez p2, :cond_16

    .line 452
    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cyclicRotateRect(Landroid/graphics/RectF;Z)V

    add-int/lit8 p2, p2, -0x5a

    goto :goto_e

    :cond_16
    :goto_16
    return-void
.end method

.method cyclicRotateRect(Landroid/graphics/RectF;Z)V
    .registers 5

    const/high16 v0, 0x42c80000    # 100.0f

    if-eqz p2, :cond_18

    .line 432
    iget p2, p1, Landroid/graphics/RectF;->bottom:F

    .line 433
    iget v1, p1, Landroid/graphics/RectF;->right:F

    iput v1, p1, Landroid/graphics/RectF;->bottom:F

    .line 434
    iget v1, p1, Landroid/graphics/RectF;->top:F

    sub-float v1, v0, v1

    iput v1, p1, Landroid/graphics/RectF;->right:F

    .line 435
    iget v1, p1, Landroid/graphics/RectF;->left:F

    iput v1, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, p2

    .line 436
    iput v0, p1, Landroid/graphics/RectF;->left:F

    return-void

    .line 438
    :cond_18
    iget p2, p1, Landroid/graphics/RectF;->left:F

    .line 439
    iget v1, p1, Landroid/graphics/RectF;->top:F

    iput v1, p1, Landroid/graphics/RectF;->left:F

    .line 440
    iget v1, p1, Landroid/graphics/RectF;->right:F

    sub-float v1, v0, v1

    iput v1, p1, Landroid/graphics/RectF;->top:F

    .line 441
    iget v1, p1, Landroid/graphics/RectF;->bottom:F

    iput v1, p1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, p2

    .line 442
    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    return-void
.end method

.method dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F
    .registers 6

    .line 278
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget v1, p2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget v2, p2, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    iget v1, p1, Landroid/graphics/PointF;->y:F

    iget v2, p2, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, p2

    mul-float/2addr v1, p1

    add-float/2addr v0, v1

    float-to-double p1, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method dpToPixels(I)F
    .registers 4

    .line 379
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 380
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method dpToPixelsInt(I)I
    .registers 4

    .line 383
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 384
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method drawAvailableHandles(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .registers 13

    .line 267
    invoke-virtual {p2}, Landroid/graphics/Paint;->getStyle()Landroid/graphics/Paint$Style;

    move-result-object v0

    .line 268
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 269
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_56

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/PointF;

    .line 270
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p0, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getAbsolutePoint(Landroid/graphics/PointF;Landroid/graphics/RectF;)Landroid/graphics/PointF;

    move-result-object v3

    .line 271
    iget v4, v2, Landroid/graphics/PointF;->x:F

    const/high16 v5, 0x3f000000    # 0.5f

    cmpl-float v4, v4, v5

    if-eqz v4, :cond_31

    iget v2, v2, Landroid/graphics/PointF;->y:F

    cmpl-float v2, v2, v5

    if-eqz v2, :cond_31

    const/4 v2, 0x1

    goto :goto_32

    :cond_31
    const/4 v2, 0x0

    .line 272
    :goto_32
    iget v4, v3, Landroid/graphics/PointF;->x:F

    iget v5, v3, Landroid/graphics/PointF;->y:F

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    const/4 v7, 0x2

    const/4 v8, 0x3

    if-eqz v2, :cond_3e

    move v9, v7

    goto :goto_3f

    :cond_3e
    move v9, v8

    :goto_3f
    int-to-float v9, v9

    div-float/2addr v6, v9

    iget-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v4, v5, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 273
    iget v4, v3, Landroid/graphics/PointF;->x:F

    iget v3, v3, Landroid/graphics/PointF;->y:F

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    if-eqz v2, :cond_4f

    goto :goto_50

    :cond_4f
    move v7, v8

    :goto_50
    int-to-float v2, v7

    div-float/2addr v5, v2

    invoke-virtual {p1, v4, v3, v5, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_f

    .line 275
    :cond_56
    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method drawGrid(Landroid/graphics/Canvas;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V
    .registers 17

    move-object/from16 v5, p4

    .line 210
    invoke-virtual {v5}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v6

    const/4 v0, 0x1

    .line 211
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->dpToPixels(I)F

    move-result v0

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 212
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    int-to-float v1, p3

    div-float v7, v0, v1

    .line 213
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v0

    div-float v8, v0, v1

    const/high16 v9, 0x41200000    # 10.0f

    cmpl-float v0, v7, v9

    const/4 v10, 0x0

    if-lez v0, :cond_41

    move v0, v10

    :goto_23
    int-to-float v0, v0

    add-float v11, v0, v7

    .line 215
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    cmpg-float v0, v11, v0

    if-gez v0, :cond_41

    .line 216
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    add-float v1, v11, v0

    .line 217
    iget v2, p2, Landroid/graphics/RectF;->top:F

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    move v3, v1

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    float-to-int v0, v11

    move-object/from16 v5, p4

    goto :goto_23

    :cond_41
    cmpl-float v0, v8, v9

    if-lez v0, :cond_63

    :goto_45
    int-to-float v0, v10

    add-float v7, v0, v8

    .line 221
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpg-float v0, v7, v0

    if-gez v0, :cond_63

    .line 222
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    add-float v2, v7, v0

    .line 223
    iget v1, p2, Landroid/graphics/RectF;->left:F

    iget v3, p2, Landroid/graphics/RectF;->right:F

    move v4, v2

    move-object v0, p1

    move-object/from16 v5, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    float-to-int v10, v7

    goto :goto_45

    :cond_63
    move-object/from16 v5, p4

    .line 226
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method getAbsolutePoint(Landroid/graphics/PointF;Landroid/graphics/RectF;)Landroid/graphics/PointF;
    .registers 6

    .line 229
    new-instance v0, Landroid/graphics/PointF;

    iget v1, p1, Landroid/graphics/PointF;->x:F

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float/2addr v1, v2

    iget v2, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr p1, v2

    iget p2, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr p1, p2

    invoke-direct {v0, v1, p1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method public getCropBounds()Landroid/graphics/RectF;
    .registers 6

    .line 418
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_23

    .line 419
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateCropAreaPercentage()V

    .line 420
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 421
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    invoke-static {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->flipPortion(Landroid/graphics/RectF;ZZ)V

    .line 422
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    mul-int/lit8 v1, v1, -0x1

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cyclicRotateRect(Landroid/graphics/RectF;I)V

    return-object v0

    :cond_23
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImageRotation()I
    .registers 2

    .line 66
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    return v0
.end method

.method public getZoomFactor()F
    .registers 2

    .line 75
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->zoomWidgetReference:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getZoomFactor()F

    move-result v0

    return v0

    :cond_9
    const/high16 v0, 0x3f800000    # 1.0f

    return v0
.end method

.method imageUpdated()V
    .registers 8

    .line 141
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_ae

    .line 142
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

    if-eqz v0, :cond_20

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    div-int/lit8 v3, v3, 0x5a

    rem-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_1c

    const/4 v3, 0x1

    goto :goto_1d

    :cond_1c
    const/4 v3, 0x0

    :goto_1d
    invoke-interface {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;->cropSizeChanged(FFZ)V

    .line 143
    :cond_20
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 144
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    int-to-float v3, v3

    mul-float/2addr v0, v3

    const/4 v3, 0x0

    invoke-direct {v1, v3, v3, v2, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    .line 145
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v0

    int-to-float v0, v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    sub-float/2addr v0, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {v1, v0, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 147
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float/2addr v1, v2

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float/2addr v1, v3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    .line 148
    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float/2addr v3, v4

    div-float/2addr v3, v2

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    add-float/2addr v3, v4

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    .line 149
    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    mul-float/2addr v4, v5

    div-float/2addr v4, v2

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v5

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    .line 150
    invoke-virtual {v6}, Landroid/graphics/RectF;->height()F

    move-result v6

    mul-float/2addr v5, v6

    div-float/2addr v5, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v2

    invoke-direct {v0, v1, v3, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    .line 152
    :cond_ae
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->invalidate()V

    return-void
.end method

.method public maximize()V
    .registers 5

    .line 481
    const-string v0, "Test"

    const-string v1, "mylog imagecroppreview maximize"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 483
    :try_start_7
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 484
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateCropAreaPercentage()V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_11} :catch_11
    .catch Ljava/lang/Error; {:try_start_7 .. :try_end_11} :catch_11

    .line 491
    :catch_11
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

    if-eqz v0, :cond_2d

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    div-int/lit8 v3, v3, 0x5a

    rem-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_29

    const/4 v3, 0x1

    goto :goto_2a

    :cond_29
    const/4 v3, 0x0

    :goto_2a
    invoke-interface {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;->cropSizeChanged(FFZ)V

    .line 492
    :cond_2d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 165
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 166
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_9e

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_9e

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->image:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_9e

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_9e

    .line 168
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    if-eqz v0, :cond_27

    .line 169
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rectFToRect(Landroid/graphics/RectF;)Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 170
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 173
    :cond_27
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 174
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 175
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotateRect(Landroid/graphics/RectF;I)V

    .line 176
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz v1, :cond_40

    move v1, v2

    goto :goto_41

    :cond_40
    move v1, v3

    :goto_41
    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    if-eqz v4, :cond_46

    goto :goto_47

    :cond_46
    move v2, v3

    :goto_47
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->scale(FFFF)V

    .line 177
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    int-to-float v1, v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {p1, v1, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 178
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->image:Landroid/graphics/Bitmap;

    const/4 v2, 0x0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntImage:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v0, v3}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 179
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 180
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_9e

    .line 181
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 182
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 183
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->circularCrop:Z

    if-nez v1, :cond_8f

    .line 184
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    goto :goto_96

    .line 186
    :cond_8f
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    sget-object v2, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 189
    :goto_96
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->pntDarken:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 191
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->drawCropper(Landroid/graphics/Canvas;)V

    :cond_9e
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 373
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 374
    new-instance p3, Landroid/graphics/Rect;

    invoke-direct {p3}, Landroid/graphics/Rect;-><init>()V

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    const/4 p4, 0x0

    .line 375
    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/Rect;->set(IIII)V

    .line 376
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bounds:Landroid/graphics/Rect;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->padding:I

    invoke-virtual {p1, p2, p2}, Landroid/graphics/Rect;->inset(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 11

    .line 283
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->_lastY:F

    sub-float/2addr v0, v1

    .line 284
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->_lastX:F

    sub-float/2addr v1, v2

    .line 285
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->_lastY:F

    .line 286
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->_lastX:F

    .line 287
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    const/4 v3, 0x0

    if-eqz v2, :cond_16b

    .line 288
    new-instance v2, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v4

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v5

    invoke-direct {v2, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    .line 289
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v4

    const/4 v5, 0x1

    if-eqz v4, :cond_167

    if-eq v4, v5, :cond_163

    const/4 v2, 0x2

    if-eq v4, v2, :cond_3a

    goto/16 :goto_16a

    .line 294
    :cond_3a
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    if-eqz v4, :cond_14d

    .line 295
    iget v0, v4, Landroid/graphics/PointF;->x:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_47

    move v0, v5

    goto :goto_48

    :cond_47
    move v0, v3

    .line 296
    :goto_48
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    cmpl-float v1, v4, v1

    if-nez v1, :cond_52

    move v1, v5

    goto :goto_53

    :cond_52
    move v1, v3

    .line 297
    :goto_53
    new-instance v4, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v6

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0, v6, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->putInBounds(FFF)F

    move-result v6

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0, p1, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->putInBounds(FFF)F

    move-result p1

    invoke-direct {v4, v6, p1}, Landroid/graphics/PointF;-><init>(FF)V

    .line 298
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->minDim:F

    if-eqz v0, :cond_83

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    iget v7, v4, Landroid/graphics/PointF;->x:F

    goto :goto_89

    :cond_83
    iget v6, v4, Landroid/graphics/PointF;->x:F

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->left:F

    :goto_89
    sub-float/2addr v6, v7

    invoke-static {p1, v6}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 299
    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->minDim:F

    if-eqz v1, :cond_9a

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->bottom:F

    iget v4, v4, Landroid/graphics/PointF;->y:F

    sub-float/2addr v7, v4

    goto :goto_a2

    :cond_9a
    iget v4, v4, Landroid/graphics/PointF;->y:F

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v7, v7, Landroid/graphics/RectF;->top:F

    sub-float v7, v4, v7

    :goto_a2
    invoke-static {v6, v7}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 300
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    const/high16 v7, 0x3f000000    # 0.5f

    cmpl-float v6, v6, v7

    if-nez v6, :cond_c9

    .line 301
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v1, :cond_b8

    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v0, v4

    goto :goto_ba

    :cond_b8
    iget v0, p1, Landroid/graphics/RectF;->top:F

    :goto_ba
    iput v0, p1, Landroid/graphics/RectF;->top:F

    .line 302
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v1, :cond_c3

    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    goto :goto_c6

    :cond_c3
    iget v0, p1, Landroid/graphics/RectF;->top:F

    add-float/2addr v0, v4

    :goto_c6
    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    goto :goto_12e

    .line 303
    :cond_c9
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    cmpl-float v6, v6, v7

    if-nez v6, :cond_ea

    .line 304
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_d8

    iget v4, v1, Landroid/graphics/RectF;->right:F

    goto :goto_db

    :cond_d8
    iget v4, v1, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, p1

    :goto_db
    iput v4, v1, Landroid/graphics/RectF;->right:F

    .line 305
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_e5

    iget v0, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, p1

    goto :goto_e7

    :cond_e5
    iget v0, v1, Landroid/graphics/RectF;->left:F

    :goto_e7
    iput v0, v1, Landroid/graphics/RectF;->left:F

    goto :goto_12e

    .line 307
    :cond_ea
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v6}, Landroid/graphics/RectF;->width()F

    move-result v6

    .line 308
    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    div-float/2addr p1, v6

    div-float/2addr v4, v7

    .line 309
    invoke-static {p1, v4}, Ljava/lang/Math;->min(FF)F

    move-result p1

    mul-float/2addr v6, p1

    mul-float/2addr p1, v7

    .line 312
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_105

    iget v7, v4, Landroid/graphics/RectF;->right:F

    goto :goto_108

    :cond_105
    iget v7, v4, Landroid/graphics/RectF;->left:F

    add-float/2addr v7, v6

    :goto_108
    iput v7, v4, Landroid/graphics/RectF;->right:F

    .line 313
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v1, :cond_111

    iget v7, v4, Landroid/graphics/RectF;->bottom:F

    goto :goto_114

    :cond_111
    iget v7, v4, Landroid/graphics/RectF;->top:F

    add-float/2addr v7, p1

    :goto_114
    iput v7, v4, Landroid/graphics/RectF;->bottom:F

    .line 314
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_11e

    iget v0, v4, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, v6

    goto :goto_120

    :cond_11e
    iget v0, v4, Landroid/graphics/RectF;->left:F

    :goto_120
    iput v0, v4, Landroid/graphics/RectF;->left:F

    .line 315
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v1, :cond_12a

    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v1, p1

    goto :goto_12c

    :cond_12a
    iget v1, v0, Landroid/graphics/RectF;->top:F

    :goto_12c
    iput v1, v0, Landroid/graphics/RectF;->top:F

    .line 317
    :goto_12e
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

    if-eqz p1, :cond_15f

    .line 318
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateCropAreaPercentage()V

    .line 319
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    sub-float/2addr v1, v4

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    div-int/lit8 v4, v4, 0x5a

    rem-int/2addr v4, v2

    if-eqz v4, :cond_149

    move v3, v5

    :cond_149
    invoke-interface {p1, v0, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;->cropSizeChanged(FFZ)V

    goto :goto_15f

    .line 322
    :cond_14d
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getZoomFactor()F

    move-result v2

    div-float/2addr v1, v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getZoomFactor()F

    move-result v2

    div-float/2addr v0, v2

    invoke-virtual {p1, v1, v0}, Landroid/graphics/RectF;->offset(FF)V

    .line 323
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->fixCropArea()V

    .line 325
    :cond_15f
    :goto_15f
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->invalidate()V

    goto :goto_16a

    :cond_163
    const/4 p1, 0x0

    .line 328
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    goto :goto_16a

    .line 291
    :cond_167
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateCurrentlyDraggedPoint(Landroid/graphics/PointF;)V

    :goto_16a
    return v5

    :cond_16b
    return v3
.end method

.method putInBounds(FFF)F
    .registers 5

    cmpl-float v0, p1, p3

    if-lez v0, :cond_5

    return p3

    :cond_5
    cmpg-float p3, p1, p2

    if-gez p3, :cond_a

    return p2

    :cond_a
    return p1
.end method

.method rectFToRect(Landroid/graphics/RectF;)Landroid/graphics/Rect;
    .registers 8

    .line 161
    new-instance v0, Landroid/graphics/Rect;

    iget v1, p1, Landroid/graphics/RectF;->left:F

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    iget v2, p1, Landroid/graphics/RectF;->top:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    iget v3, p1, Landroid/graphics/RectF;->right:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    float-to-double v4, p1

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int p1, v4

    invoke-direct {v0, v1, v2, v3, p1}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public rotateImg(Z)V
    .registers 6

    .line 458
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_a

    move v0, v2

    goto :goto_b

    :cond_a
    move v0, v3

    :goto_b
    if-ne v0, p1, :cond_e

    goto :goto_f

    :cond_e
    move v2, v3

    .line 459
    :goto_f
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    if-eqz v2, :cond_16

    const/16 v0, 0x5a

    goto :goto_18

    :cond_16
    const/16 v0, -0x5a

    :goto_18
    add-int/2addr p1, v0

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    .line 460
    rem-int/lit16 p1, p1, 0x168

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    .line 461
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    int-to-float p1, p1

    .line 462
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    float-to-int p1, p1

    .line 463
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    .line 464
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateCropAreaPercentage()V

    .line 465
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cyclicRotate(Z)V

    .line 466
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imageUpdated()V

    return-void
.end method

.method rotateRect(Landroid/graphics/RectF;I)V
    .registers 6

    .line 155
    new-instance v0, Landroid/graphics/Matrix;

    invoke-direct {v0}, Landroid/graphics/Matrix;-><init>()V

    int-to-float p2, p2

    .line 156
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {v0, p2, v1, v2}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 157
    invoke-virtual {v0, p1}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    return-void
.end method

.method public setAspectAndLock(II)V
    .registers 6

    .line 470
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_64

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_64

    .line 471
    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    int-to-float p1, p1

    div-float/2addr v0, p1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    int-to-float p2, p2

    div-float/2addr v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 472
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    mul-float/2addr p1, v0

    mul-float/2addr v0, p2

    const/4 p2, 0x0

    invoke-virtual {v1, p2, p2, p1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 473
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    sub-float/2addr p2, v0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    sub-float/2addr v0, v1

    invoke-virtual {p1, p2, v0}, Landroid/graphics/RectF;->offset(FF)V

    .line 474
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateCropAreaPercentage()V

    .line 475
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

    const/4 p2, 0x1

    if-eqz p1, :cond_61

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    sub-float/2addr v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    div-int/lit8 v2, v2, 0x5a

    rem-int/lit8 v2, v2, 0x2

    if-eqz v2, :cond_5d

    move v2, p2

    goto :goto_5e

    :cond_5d
    const/4 v2, 0x0

    :goto_5e
    invoke-interface {p1, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;->cropSizeChanged(FFZ)V

    .line 476
    :cond_61
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->toggleLockAspect(Z)V

    :cond_64
    return-void
.end method

.method public setImage(Landroid/graphics/Bitmap;Landroid/graphics/RectF;IZZZ)V
    .registers 8

    .line 116
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    .line 117
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    .line 118
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->image:Landroid/graphics/Bitmap;

    .line 119
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->useDark(Landroid/graphics/Bitmap;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->shouldUseDarkOnBitmap:Z

    .line 120
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    .line 121
    rem-int/lit16 p3, p3, 0x168

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->rotation:I

    .line 122
    div-int/lit8 p1, p3, 0x5a

    rem-int/lit8 p1, p1, 0x2

    if-eqz p1, :cond_28

    .line 124
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    .line 125
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgWidth:I

    .line 126
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgHeight:I

    .line 128
    :cond_28
    invoke-virtual {p0, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cyclicRotateRect(Landroid/graphics/RectF;I)V

    .line 129
    invoke-static {p2, p5, p6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->flipPortion(Landroid/graphics/RectF;ZZ)V

    .line 130
    iget p1, p2, Landroid/graphics/RectF;->left:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    .line 131
    iget p1, p2, Landroid/graphics/RectF;->top:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    .line 132
    iget p1, p2, Landroid/graphics/RectF;->bottom:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F

    .line 133
    iget p1, p2, Landroid/graphics/RectF;->right:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    .line 134
    iput-boolean p4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->circularCrop:Z

    .line 135
    iput-boolean p5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    .line 136
    iput-boolean p6, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    .line 137
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imageUpdated()V

    return-void
.end method

.method public setListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;)V
    .registers 2

    .line 87
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->listener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;

    return-void
.end method

.method public setZoomWidget(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V
    .registers 2

    .line 71
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->zoomWidgetReference:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    return-void
.end method

.method public toggleLockAspect(Z)V
    .registers 3

    .line 257
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->lockAspect:Z

    if-eqz p1, :cond_b

    .line 259
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->toggleFree(Z)V

    goto :goto_11

    .line 261
    :cond_b
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->toggleAll(Z)V

    .line 263
    :goto_11
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->updateAvailableHandlesPos()V

    .line 264
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->invalidate()V

    return-void
.end method

.method updateCropAreaPercentage()V
    .registers 5

    .line 391
    :try_start_0
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->width()F

    move-result v2

    div-float/2addr v0, v2

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->putInBounds(FFF)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->left:F

    .line 392
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v3

    mul-float/2addr v0, v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v0, v3

    invoke-virtual {p0, v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->putInBounds(FFF)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->top:F

    .line 393
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v3

    mul-float/2addr v0, v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v0, v3

    invoke-virtual {p0, v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->putInBounds(FFF)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->right:F

    .line 394
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, v3

    mul-float/2addr v0, v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    div-float/2addr v0, v3

    invoke-virtual {p0, v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->putInBounds(FFF)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->bottom:F
    :try_end_5f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5f} :catch_5f
    .catch Ljava/lang/Error; {:try_start_0 .. :try_end_5f} :catch_5f

    :catch_5f
    return-void
.end method

.method updateCurrentlyDraggedPoint(Landroid/graphics/PointF;)V
    .registers 8

    const/4 v0, 0x0

    .line 232
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    .line 234
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    const/high16 v3, 0x3f000000    # 0.5f

    if-eqz v1, :cond_3a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/PointF;

    .line 235
    iget v4, v1, Landroid/graphics/PointF;->x:F

    cmpl-float v4, v4, v3

    if-eqz v4, :cond_9

    iget v4, v1, Landroid/graphics/PointF;->y:F

    cmpl-float v3, v4, v3

    if-nez v3, :cond_26

    goto :goto_9

    .line 236
    :cond_26
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p0, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getAbsolutePoint(Landroid/graphics/PointF;Landroid/graphics/RectF;)Landroid/graphics/PointF;

    move-result-object v3

    invoke-virtual {p0, v3, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result v3

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    mul-float/2addr v4, v2

    cmpg-float v2, v3, v4

    if-gtz v2, :cond_9

    .line 237
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    return-void

    .line 242
    :cond_3a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->HandlesActive:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_40
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_89

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/PointF;

    .line 243
    iget v4, v1, Landroid/graphics/PointF;->x:F

    cmpl-float v4, v4, v3

    if-nez v4, :cond_6b

    .line 244
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p0, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getAbsolutePoint(Landroid/graphics/PointF;Landroid/graphics/RectF;)Landroid/graphics/PointF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/PointF;->y:F

    iget v5, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    mul-float/2addr v5, v2

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_40

    .line 245
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    return-void

    .line 248
    :cond_6b
    iget v4, v1, Landroid/graphics/PointF;->y:F

    cmpl-float v4, v4, v3

    if-nez v4, :cond_40

    .line 249
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->cropArea:Landroid/graphics/RectF;

    invoke-virtual {p0, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getAbsolutePoint(Landroid/graphics/PointF;Landroid/graphics/RectF;)Landroid/graphics/PointF;

    move-result-object v4

    iget v4, v4, Landroid/graphics/PointF;->x:F

    iget v5, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v4, v5

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->touchRadius:F

    mul-float/2addr v5, v2

    cmpg-float v4, v4, v5

    if-gtz v4, :cond_40

    .line 250
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->currentlyDraggedPoint:Landroid/graphics/PointF;

    :cond_89
    return-void
.end method
