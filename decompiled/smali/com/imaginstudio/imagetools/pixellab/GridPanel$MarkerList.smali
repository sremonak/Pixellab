.class Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;
.super Ljava/lang/Object;
.source "GridPanel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/GridPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "MarkerList"
.end annotation


# instance fields
.field first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

.field isHorizontalList:Z

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/GridPanel;Z)V
    .registers 3

    .line 311
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 308
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    .line 312
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;[F)V
    .registers 2

    .line 307
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->addRelativePos([F)V

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;)V
    .registers 1

    .line 307
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->addAfterSelected()V

    return-void
.end method

.method private add(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V
    .registers 5

    .line 391
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-nez v0, :cond_7

    .line 392
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    return-void

    .line 394
    :cond_7
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v1

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_1c

    .line 395
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iput-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    .line 396
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    return-void

    .line 398
    :cond_1c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    .line 399
    :goto_1e
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v1, :cond_33

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v2

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_33

    .line 400
    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    goto :goto_1e

    .line 402
    :cond_33
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    .line 403
    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    .line 404
    iput-object v1, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    return-void
.end method

.method private addAfterSelected()V
    .registers 5

    .line 322
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v0, :cond_15

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getContainer(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;

    move-result-object v0

    if-eq v0, p0, :cond_15

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->getLast()Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object v0

    goto :goto_19

    :cond_15
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    .line 323
    :goto_19
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    if-eqz v0, :cond_22

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v2

    goto :goto_23

    :cond_22
    const/4 v2, 0x0

    :goto_23
    if-eqz v0, :cond_30

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v3, :cond_30

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v0

    goto :goto_32

    :cond_30
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_32
    add-float/2addr v2, v0

    const/high16 v0, 0x3f000000    # 0.5f

    mul-float/2addr v2, v0

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->addRelativePos(F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object v0

    # invokes: Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectMarker(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V
    invoke-static {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->access$200(Lcom/imaginstudio/imagetools/pixellab/GridPanel;Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V

    return-void
.end method

.method private addRelativePos(F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;
    .registers 5

    .line 382
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    invoke-direct {v0, v1, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;-><init>(Lcom/imaginstudio/imagetools/pixellab/GridPanel;FZ)V

    .line 383
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->add(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V

    return-object v0
.end method

.method private varargs addRelativePos([F)V
    .registers 5

    .line 377
    array-length v0, p1

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_c

    aget v2, p1, v1

    .line 378
    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->addRelativePos(F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_c
    return-void
.end method

.method private find_r(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;
    .registers 4

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 429
    :cond_4
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getRelPos()F

    move-result v0

    cmpl-float v0, v0, p2

    if-nez v0, :cond_d

    return-object p1

    :cond_d
    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->find_r(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method checkIfValidRect()Z
    .registers 2

    .line 327
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getWidth()I

    move-result v0

    if-lez v0, :cond_12

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getHeight()I

    move-result v0

    if-lez v0, :cond_12

    const/4 v0, 0x1

    return v0

    :cond_12
    const/4 v0, 0x0

    return v0
.end method

.method public clear()V
    .registers 2

    const/4 v0, 0x0

    .line 387
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    return-void
.end method

.method public draw(Landroid/graphics/Canvas;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Landroid/graphics/Paint;Z)V
    .registers 16

    .line 409
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    if-eqz v0, :cond_b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getWidth()I

    move-result v0

    goto :goto_11

    :cond_b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getHeight()I

    move-result v0

    :goto_11
    int-to-float v0, v0

    move v6, v0

    .line 410
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    .line 411
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;

    invoke-direct {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;-><init>()V

    move-object v8, v0

    :goto_1b
    if-eqz v8, :cond_fa

    .line 413
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    move v0, v1

    goto :goto_28

    :cond_24
    invoke-virtual {v8}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v0

    :goto_28
    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    if-eqz v2, :cond_30

    invoke-virtual {v8}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v1

    :cond_30
    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    if-eqz v2, :cond_36

    move v2, v6

    goto :goto_3a

    :cond_36
    invoke-virtual {v8}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v2

    :goto_3a
    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    if-eqz v3, :cond_43

    invoke-virtual {v8}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v3

    goto :goto_44

    :cond_43
    move v3, v6

    :goto_44
    invoke-virtual {v7, v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->set(FFFF)V

    .line 414
    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX1()F

    move-result v1

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY1()F

    move-result v2

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX2()F

    move-result v3

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY2()F

    move-result v4

    move-object v0, p1

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 415
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snappedToHor:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eq v8, v0, :cond_68

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snappedToVer:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-ne v8, v0, :cond_7d

    :cond_68
    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX1()F

    move-result v1

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY1()F

    move-result v2

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX2()F

    move-result v3

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY2()F

    move-result v4

    move-object v0, p1

    move-object v5, p5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 416
    :cond_7d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-ne v8, v0, :cond_9a

    if-eqz p6, :cond_9a

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX1()F

    move-result v1

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY1()F

    move-result v2

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX2()F

    move-result v3

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY2()F

    move-result v4

    move-object v0, p1

    move-object v5, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 417
    :cond_9a
    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX1()F

    move-result v1

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY1()F

    move-result v2

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX2()F

    move-result v3

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY2()F

    move-result v4

    move-object v0, p1

    move-object v5, p2

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 418
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-boolean v1, v1, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectionEnabled:Z

    if-eqz v1, :cond_f6

    .line 419
    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX1()F

    move-result v1

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY1()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->halfCircleRad:F

    const v4, 0x3f8ccccd    # 1.1f

    mul-float/2addr v3, v4

    invoke-virtual {p1, v1, v2, v3, p3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 420
    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX1()F

    move-result v1

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY1()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->halfCircleRad:F

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 421
    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX2()F

    move-result v1

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY2()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->halfCircleRad:F

    mul-float/2addr v3, v4

    invoke-virtual {p1, v1, v2, v3, p3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 422
    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getX2()F

    move-result v1

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->getY2()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->halfCircleRad:F

    invoke-virtual {p1, v1, v2, v3, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 424
    :cond_f6
    iget-object v8, v8, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    goto/16 :goto_1b

    :cond_fa
    return-void
.end method

.method public find(F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;
    .registers 3

    .line 432
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    invoke-direct {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->find_r(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;F)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-result-object p1

    return-object p1
.end method

.method public getAtPos(FF)Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;
    .registers 7

    .line 365
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return-object v1

    .line 367
    :cond_6
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v2

    sub-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result v2

    .line 369
    :goto_f
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v3, :cond_26

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v3

    sub-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/Math;->abs(F)F

    move-result v3

    cmpg-float v2, v3, v2

    if-gtz v2, :cond_26

    .line 371
    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move v2, v3

    goto :goto_f

    .line 373
    :cond_26
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v2

    sub-float/2addr v2, p1

    invoke-static {v2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    cmpg-float p1, p1, p2

    if-gtz p1, :cond_34

    return-object v0

    :cond_34
    return-object v1
.end method

.method public getLast()Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;
    .registers 3

    .line 315
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    :goto_2
    if-eqz v0, :cond_b

    .line 316
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v1, :cond_b

    .line 317
    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    goto :goto_2

    :cond_b
    return-object v0
.end method

.method move(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;FZ)V
    .registers 5

    .line 331
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->checkIfValidRect()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_2a

    :cond_7
    const/4 v0, 0x0

    .line 332
    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->remove(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;Z)Z

    move-result v0

    if-eqz v0, :cond_2a

    if-eqz p3, :cond_11

    goto :goto_24

    .line 333
    :cond_11
    iget-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->isHorizontalList:Z

    if-eqz p3, :cond_1c

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getHeight()I

    move-result p3

    goto :goto_22

    :cond_1c
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getWidth()I

    move-result p3

    :goto_22
    int-to-float p3, p3

    div-float/2addr p2, p3

    :goto_24
    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->setPos(F)V

    .line 334
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->add(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;)V

    :cond_2a
    :goto_2a
    return-void
.end method

.method moveBy(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;F)V
    .registers 4

    .line 338
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->getAbsPos()F

    move-result v0

    add-float/2addr v0, p2

    const/4 p2, 0x0

    invoke-virtual {p0, p1, v0, p2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->move(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;FZ)V

    return-void
.end method

.method remove(Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;Z)Z
    .registers 5

    .line 343
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-ne v0, p1, :cond_a

    .line 344
    iget-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->first:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    const/4 p1, 0x0

    goto :goto_1a

    :cond_a
    :goto_a
    if-eqz v0, :cond_13

    .line 347
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eq v1, p1, :cond_13

    .line 348
    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    goto :goto_a

    :cond_13
    if-eqz v0, :cond_39

    .line 351
    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    move-object p1, v0

    :goto_1a
    if-eqz p2, :cond_37

    .line 357
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz p2, :cond_32

    .line 358
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object v0, p2, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    if-eqz v0, :cond_30

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;->next:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    :cond_30
    iput-object p1, p2, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectedMarker:Lcom/imaginstudio/imagetools/pixellab/GridPanel$Marker;

    .line 359
    :cond_32
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GridPanel$MarkerList;->this$0:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/GridPanel;->makeSureSomethingIsSelected()V
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->access$300(Lcom/imaginstudio/imagetools/pixellab/GridPanel;)V

    :cond_37
    const/4 p1, 0x1

    return p1

    :cond_39
    const/4 p1, 0x0

    return p1
.end method
