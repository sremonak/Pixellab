.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;
.super Landroid/view/View;
.source "gradientTool_slider.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/view/View;",
        "Ljava/lang/Comparable<",
        "Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;",
        ">;"
    }
.end annotation


# instance fields
.field private _xDelta:I

.field private _yDelta:I

.field private backgroundCheckers:Landroid/graphics/drawable/Drawable;

.field private color:I

.field final handleH:I

.field final handleW:I

.field private final parentHeight:I

.field parentWidth:I

.field private position:I

.field root:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

.field private selectedHandle:Z

.field touchListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;


# direct methods
.method constructor <init>(Landroid/content/Context;IIIILandroid/graphics/drawable/Drawable;)V
    .registers 7

    .line 397
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x1a

    .line 365
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleW:I

    const/16 p1, 0xf

    .line 366
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleH:I

    const/4 p1, 0x1

    .line 375
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->selectedHandle:Z

    .line 398
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->color:I

    .line 399
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->position:I

    .line 400
    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->parentWidth:I

    .line 401
    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->parentHeight:I

    .line 402
    iput-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method private calculateContrastColor(I)I
    .registers 5

    .line 519
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    .line 520
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v1

    .line 521
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float v0, v0

    const v2, 0x3e991687    # 0.299f

    mul-float/2addr v0, v2

    int-to-float v1, v1

    const v2, 0x3f1645a2    # 0.587f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    int-to-float p1, p1

    const v1, 0x3de978d5    # 0.114f

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    const/high16 p1, 0x433a0000    # 186.0f

    cmpl-float p1, v0, p1

    if-lez p1, :cond_27

    const p1, -0xbbbbbc

    return p1

    :cond_27
    const p1, -0x333334

    return p1
.end method


# virtual methods
.method public compareTo(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;)I
    .registers 3

    .line 380
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->position:I

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result p1

    sub-int/2addr v0, p1

    return v0
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 364
    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->compareTo(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;)I

    move-result p1

    return p1
.end method

.method dpToPixels(I)I
    .registers 4

    .line 389
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 390
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method drawStripes(Landroid/graphics/Rect;Landroid/graphics/Canvas;II)V
    .registers 15

    .line 525
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    invoke-virtual {p2, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 526
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v2

    mul-int/2addr v1, v2

    add-int/2addr v0, v1

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const-wide v1, 0x3fe921fb54442d18L    # 0.7853981633974483

    .line 528
    invoke-static {v1, v2}, Ljava/lang/Math;->cos(D)D

    move-result-wide v3

    double-to-float v3, v3

    .line 529
    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    double-to-float v1, v1

    .line 530
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    int-to-float v2, p3

    div-float/2addr p1, v2

    .line 531
    new-instance v9, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v9, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 532
    invoke-direct {p0, p4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->calculateContrastColor(I)I

    move-result p4

    invoke-virtual {v9, p4}, Landroid/graphics/Paint;->setColor(I)V

    mul-int/lit8 p4, p3, 0x2

    int-to-float p4, p4

    div-float p4, v0, p4

    .line 533
    invoke-virtual {v9, p4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    :goto_4c
    if-ge v2, p3, :cond_74

    .line 535
    new-instance p4, Landroid/graphics/PointF;

    int-to-float v4, v2

    mul-float/2addr v4, p1

    const/4 v5, 0x0

    invoke-direct {p4, v5, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 536
    new-instance v4, Landroid/graphics/PointF;

    iget v5, p4, Landroid/graphics/PointF;->x:F

    mul-float v6, v0, v3

    add-float/2addr v5, v6

    iget v6, p4, Landroid/graphics/PointF;->y:F

    mul-float v7, v0, v1

    add-float/2addr v6, v7

    invoke-direct {v4, v5, v6}, Landroid/graphics/PointF;-><init>(FF)V

    .line 537
    iget v5, p4, Landroid/graphics/PointF;->x:F

    iget v6, p4, Landroid/graphics/PointF;->y:F

    iget v7, v4, Landroid/graphics/PointF;->x:F

    iget v8, v4, Landroid/graphics/PointF;->y:F

    move-object v4, p2

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_4c

    :cond_74
    return-void
.end method

.method public getColor()I
    .registers 2

    .line 413
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->color:I

    return v0
.end method

.method public getPosition()I
    .registers 2

    .line 406
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->position:I

    return v0
.end method

.method public invalidate()V
    .registers 1

    .line 472
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->invalidateOuterParent()V

    .line 473
    invoke-super {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method invalidateOuterParent()V
    .registers 2

    .line 466
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    instance-of v0, v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_23

    .line 467
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/ViewParent;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {v0}, Landroid/view/ViewGroup;->invalidate()V

    :cond_23
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .line 477
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 478
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 479
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->getClipBounds(Landroid/graphics/Rect;)Z

    const/4 v1, 0x6

    .line 480
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v2

    neg-int v2, v2

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v3

    neg-int v3, v3

    invoke-virtual {v0, v2, v3}, Landroid/graphics/Rect;->inset(II)V

    .line 481
    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    .line 483
    new-instance v0, Landroid/graphics/Paint;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 484
    new-instance v3, Landroid/graphics/Path;

    invoke-direct {v3}, Landroid/graphics/Path;-><init>()V

    const/4 v4, 0x0

    .line 485
    invoke-virtual {v3, v4, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 486
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {v3, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 487
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getWidth()I

    move-result v5

    int-to-float v5, v5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getHeight()I

    move-result v6

    iget v7, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleH:I

    sub-int/2addr v6, v7

    int-to-float v6, v6

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 488
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getHeight()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 489
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getHeight()I

    move-result v5

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleH:I

    sub-int/2addr v5, v6

    int-to-float v5, v5

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 490
    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 492
    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->selectedHandle:Z

    const/16 v5, 0xff

    if-eqz v4, :cond_83

    .line 493
    sget-object v4, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 494
    const-string v4, "#ff9800"

    invoke-static {v4}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v4

    invoke-virtual {v0, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 495
    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 496
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 497
    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 500
    :cond_83
    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, -0xbbbbbc

    .line 501
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 502
    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v1, 0x2

    .line 503
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 504
    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const/4 v1, -0x1

    .line 505
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 506
    invoke-virtual {v0, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 507
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 508
    invoke-virtual {p1, v3, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 511
    new-instance v1, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getHeight()I

    move-result v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleH:I

    sub-int/2addr v4, v5

    const/4 v5, 0x0

    invoke-direct {v1, v5, v5, v3, v4}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 512
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v3

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->dpToPixels(I)I

    move-result v2

    invoke-virtual {v1, v3, v2}, Landroid/graphics/Rect;->inset(II)V

    .line 513
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, v1}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 514
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 515
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->color:I

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 516
    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 3

    .line 542
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 543
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleW:I

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->parentHeight:I

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 426
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    float-to-int v0, v0

    .line 427
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v1

    float-to-int v1, v1

    .line 428
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->root:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    if-nez v2, :cond_16

    .line 429
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->root:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    .line 431
    :cond_16
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    const/4 v2, 0x1

    if-eqz p1, :cond_6b

    if-eq p1, v2, :cond_63

    const/4 v1, 0x2

    if-eq p1, v1, :cond_25

    goto :goto_82

    .line 441
    :cond_25
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 442
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->_xDelta:I

    sub-int/2addr v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->parentWidth:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleW:I

    sub-int/2addr v1, v3

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    .line 445
    iget v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    int-to-float v0, v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->parentWidth:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->handleW:I

    sub-int/2addr v1, v3

    int-to-float v1, v1

    div-float/2addr v0, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->position:I

    const/16 v0, -0xfa

    .line 446
    iput v0, p1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 447
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 448
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->requestLayout()V

    .line 449
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->touchListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;

    if-eqz p1, :cond_5f

    .line 450
    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;->onHandleMoveEvent()V

    .line 452
    :cond_5f
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->invalidate()V

    goto :goto_82

    .line 455
    :cond_63
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->touchListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;

    if-eqz p1, :cond_82

    .line 456
    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;->onHandleDoneEvent()V

    goto :goto_82

    .line 433
    :cond_6b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout$LayoutParams;

    .line 434
    iget v3, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    sub-int/2addr v0, v3

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->_xDelta:I

    .line 435
    iget p1, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    sub-int/2addr v1, p1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->_yDelta:I

    .line 436
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->touchListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;

    if-eqz p1, :cond_82

    .line 437
    invoke-interface {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;->onHandleTouchEvent(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;)V

    .line 461
    :cond_82
    :goto_82
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->root:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;

    if-eqz p1, :cond_89

    .line 462
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->invalidate()V

    :cond_89
    return v2
.end method

.method public setColor(I)V
    .registers 2

    .line 416
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->color:I

    .line 417
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->invalidate()V

    return-void
.end method

.method public setPosition(I)V
    .registers 2

    .line 410
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->position:I

    return-void
.end method

.method setTouchListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;)V
    .registers 2

    .line 393
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->touchListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;

    return-void
.end method

.method public toggleSelect(Z)V
    .registers 2

    .line 421
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->selectedHandle:Z

    .line 422
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->invalidate()V

    return-void
.end method
