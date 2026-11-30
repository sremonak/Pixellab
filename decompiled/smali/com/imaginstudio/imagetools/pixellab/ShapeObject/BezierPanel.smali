.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;
.super Landroid/view/View;
.source "BezierPanel.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;
.implements Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;
    }
.end annotation


# instance fields
.field currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

.field public customBeziers:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;",
            ">;"
        }
    .end annotation
.end field

.field defaultOffset:F

.field dx:F

.field dy:F

.field public editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

.field fingerPos:Landroid/graphics/PointF;

.field isMotionMove:Z

.field listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

.field maskMode:Z

.field maskOffsetCounter:I

.field needNotifyMaskedObject:Z

.field objectAngle:F

.field objectPivot:Landroid/graphics/PointF;

.field pntBezier:Landroid/graphics/Paint;

.field pntBezierSelected:Landroid/graphics/Paint;

.field prevX:F

.field prevY:F

.field private renderMode:Z

.field shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

.field textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

.field zoomF:F


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    .line 159
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x5

    .line 32
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->defaultOffset:F

    const/4 p1, 0x0

    .line 33
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskMode:Z

    .line 34
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->isMotionMove:Z

    const/4 v0, 0x0

    .line 50
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    .line 51
    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1}, Landroid/graphics/PointF;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    .line 98
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->renderMode:Z

    const/high16 v1, 0x3f800000    # 1.0f

    .line 103
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    const/4 v1, 0x0

    .line 111
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 118
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->addP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    .line 126
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    .line 150
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    .line 244
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevX:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevY:F

    .line 245
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dx:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dy:F

    .line 246
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->fingerPos:Landroid/graphics/PointF;

    .line 386
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskOffsetCounter:I

    .line 394
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->needNotifyMaskedObject:Z

    .line 160
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->pntBezier:Landroid/graphics/Paint;

    const/4 v2, -0x1

    .line 161
    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 162
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->pntBezier:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 163
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->pntBezier:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 164
    new-instance p1, Landroid/graphics/Paint;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->pntBezier:Landroid/graphics/Paint;

    invoke-direct {p1, v2}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->pntBezierSelected:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    .line 165
    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 166
    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method private getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
    .registers 2

    const/4 v0, 0x0

    .line 170
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    return-object v0
.end method

.method private getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
    .registers 5

    .line 174
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    .line 175
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v2, :cond_6

    goto :goto_18

    :cond_17
    const/4 v1, 0x0

    :goto_18
    if-eqz v1, :cond_1f

    if-eqz p1, :cond_1f

    .line 181
    invoke-interface {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;->doOnBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_1f
    return-object v1
.end method

.method private notifyMaskedObject()V
    .registers 3

    .line 403
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getAllPaths()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setBezierMaskPath(Ljava/util/ArrayList;)V

    .line 404
    :cond_b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    if-eqz v0, :cond_16

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getAllPaths()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setBezierMaskPath(Ljava/util/ArrayList;)V

    :cond_16
    const/4 v0, 0x0

    .line 405
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->needNotifyMaskedObject:Z

    return-void
.end method

.method private startEmpty()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
    .registers 4

    .line 319
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v2, 0x0

    .line 320
    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_6

    .line 322
    :cond_16
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;)V

    .line 323
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private startNew(FF)V
    .registers 5

    .line 328
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startEmpty()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, p1, p2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->addPointLast(Landroid/graphics/PointF;)Z

    .line 329
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    return-void
.end method


# virtual methods
.method public addAfterSelected()V
    .registers 2

    .line 199
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$2;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public addFromStringArrayList(Ljava/util/ArrayList;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/os/Bundle;)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Landroid/graphics/RectF;",
            "Landroid/graphics/RectF;",
            "Landroid/os/Bundle;",
            ")V"
        }
    .end annotation

    if-eqz p1, :cond_45

    if-eqz p2, :cond_45

    if-eqz p3, :cond_45

    .line 375
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->isValidRect(Landroid/graphics/RectF;)Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-static {p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->isValidRect(Landroid/graphics/RectF;)Z

    move-result v0

    if-nez v0, :cond_13

    goto :goto_45

    .line 376
    :cond_13
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startEmpty()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v1

    if-eqz p4, :cond_1d

    .line 378
    invoke-virtual {v1, p4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setStyleFromBundle(Landroid/os/Bundle;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    goto :goto_20

    .line 380
    :cond_1d
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setStyleForMask()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    .line 382
    :goto_20
    iget p4, p2, Landroid/graphics/RectF;->left:F

    neg-float v3, p4

    iget p4, p2, Landroid/graphics/RectF;->top:F

    neg-float v4, p4

    iget v5, p3, Landroid/graphics/RectF;->left:F

    iget v6, p3, Landroid/graphics/RectF;->top:F

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p4

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    div-float v7, p4, v0

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result p3

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result p2

    div-float v8, p3, p2

    move-object v2, p1

    invoke-virtual/range {v1 .. v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->dataFromStringArrayList(Ljava/util/ArrayList;FFFFFF)V

    .line 383
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    :cond_45
    :goto_45
    return-void
.end method

.method public addNew()V
    .registers 3

    .line 424
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskMode:Z

    if-eqz v0, :cond_1e

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-nez v0, :cond_d

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    if-nez v1, :cond_d

    goto :goto_1e

    :cond_d
    if-eqz v0, :cond_14

    .line 425
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBoundsRect()Landroid/graphics/RectF;

    move-result-object v0

    goto :goto_1a

    :cond_14
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBoundsRect()Landroid/graphics/RectF;

    move-result-object v0

    :goto_1a
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startNewDefaultForMask(Landroid/graphics/RectF;)V

    return-void

    :cond_1e
    :goto_1e
    const/4 v0, 0x0

    .line 424
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startNewDefault(Z)V

    return-void
.end method

.method public clearMe()V
    .registers 3

    .line 129
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    const/4 v0, 0x0

    .line 130
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskOffsetCounter:I

    .line 131
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->addP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    const/4 v0, 0x0

    .line 132
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    .line 133
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->restoreRotations()V

    .line 134
    :cond_16
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v1, :cond_1d

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->restoreRotations()V

    .line 135
    :cond_1d
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 136
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 137
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v1, :cond_28

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->unhideTemp()V

    .line 138
    :cond_28
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v0, 0x0

    .line 139
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    .line 140
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    invoke-virtual {v1, v0, v0}, Landroid/graphics/PointF;->set(FF)V

    return-void
.end method

.method public closeSelected()V
    .registers 2

    .line 511
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$5;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    .line 517
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->reportActionability()V

    .line 518
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    return-void
.end method

.method public commitTransform(Z)V
    .registers 4

    .line 630
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    .line 631
    invoke-virtual {v1, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->commitTransforms(Z)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public copySelected()V
    .registers 4

    .line 430
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    if-nez v0, :cond_7

    return-void

    :cond_7
    const/high16 v1, 0x40000000    # 2.0f

    .line 432
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->defaultOffset:F

    mul-float/2addr v2, v1

    invoke-virtual {v0, p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->copy(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;F)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    .line 433
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v1

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 434
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectMe()V

    .line 435
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 436
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    .line 437
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    return-void
.end method

.method public defaultOnSelected()V
    .registers 2

    .line 211
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$3;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public divideNext()V
    .registers 2

    .line 496
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$4;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method getAllPaths()Ljava/util/ArrayList;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Path;",
            ">;"
        }
    .end annotation

    .line 396
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 397
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    .line 398
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getPath()Landroid/graphics/Path;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_25
    return-object v0
.end method

.method public getBitmapFromBezierPanel(I)Landroid/graphics/Bitmap;
    .registers 7

    .line 37
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 38
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    mul-int/2addr v1, p1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    mul-int/2addr v2, p1

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 39
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float p1, p1

    .line 40
    invoke-virtual {v2, p1, p1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 41
    iget p1, v0, Landroid/graphics/Rect;->left:I

    mul-int/lit8 p1, p1, -0x1

    int-to-float p1, p1

    iget v0, v0, Landroid/graphics/Rect;->top:I

    mul-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    invoke-virtual {v2, p1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 p1, 0x1

    .line 42
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->toggleRenderMode(Z)V

    .line 43
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->draw(Landroid/graphics/Canvas;)V

    .line 44
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->toggleRenderMode(Z)V

    return-object v1
.end method

.method public initiate()V
    .registers 3

    const/4 v0, 0x0

    .line 88
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    .line 89
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    invoke-virtual {v1, v0, v0}, Landroid/graphics/PointF;->set(FF)V

    const/4 v0, 0x0

    .line 90
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setVisibility(I)V

    .line 91
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public initiateMaskMode(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V
    .registers 10

    if-nez p1, :cond_6

    if-nez p2, :cond_6

    goto/16 :goto_cc

    :cond_6
    const/4 v0, 0x0

    .line 54
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    .line 55
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    invoke-virtual {v1, v0, v0}, Landroid/graphics/PointF;->set(FF)V

    const/4 v0, 0x0

    .line 56
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setVisibility(I)V

    .line 57
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->shapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 58
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->textReference:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/high16 v1, 0x3f000000    # 0.5f

    const/4 v2, 0x1

    if-eqz p2, :cond_38

    .line 60
    invoke-virtual {p2, v0, v2, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->tempDisableRotations(ZZZ)V

    .line 61
    iget v3, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    int-to-float v3, v3

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    .line 62
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v4

    iget v5, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v5

    iget v6, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    mul-float/2addr v6, v1

    add-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/PointF;->set(FF)V

    :cond_38
    if-eqz p1, :cond_59

    .line 65
    invoke-virtual {p1, v0, v2, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->tempDisableRotations(ZZZ)V

    .line 66
    iget v3, p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    int-to-float v3, v3

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    .line 67
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v4

    iget v5, p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v5, v5

    mul-float/2addr v5, v1

    add-float/2addr v4, v5

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v5

    iget v6, p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v6, v6

    mul-float/2addr v6, v1

    add-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/PointF;->set(FF)V

    .line 69
    :cond_59
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    .line 70
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskMode:Z

    if-eqz p2, :cond_66

    .line 71
    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBoundsRect()Landroid/graphics/RectF;

    move-result-object v1

    goto :goto_6a

    :cond_66
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBoundsRect()Landroid/graphics/RectF;

    move-result-object v1

    :goto_6a
    if-eqz p2, :cond_6f

    .line 72
    iget-object p1, p2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierMaskBundle:Landroid/os/Bundle;

    goto :goto_71

    :cond_6f
    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bezierMaskBundle:Landroid/os/Bundle;

    :goto_71
    if-eqz p1, :cond_b6

    .line 74
    const-string p2, "BcR2"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    if-eqz v2, :cond_b6

    invoke-virtual {p1}, Landroid/os/Bundle;->size()I

    move-result v2

    const/4 v3, 0x2

    if-ge v2, v3, :cond_83

    goto :goto_b6

    .line 77
    :cond_83
    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->arrToRectF(Ljava/util/ArrayList;)Landroid/graphics/RectF;

    move-result-object v2

    .line 78
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_93
    :goto_93
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b9

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 79
    invoke-virtual {p2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_93

    const-string v5, "st"

    invoke-virtual {v4, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v5

    if-nez v5, :cond_93

    .line 80
    invoke-virtual {p1, v4}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v4

    const/4 v5, 0x0

    invoke-virtual {p0, v4, v2, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->addFromStringArrayList(Ljava/util/ArrayList;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/os/Bundle;)V

    goto :goto_93

    .line 75
    :cond_b6
    :goto_b6
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startNewDefaultForMask(Landroid/graphics/RectF;)V

    .line 84
    :cond_b9
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_cc

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->selectBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_cc
    :goto_cc
    return-void
.end method

.method public isCurrBezierClosed()Z
    .registers 2

    .line 207
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 208
    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public notifySelectionChanged()V
    .registers 4

    .line 418
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    .line 419
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    if-eqz v1, :cond_13

    if-eqz v0, :cond_13

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    invoke-interface {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;->selectionChanged(I)V

    .line 420
    :cond_13
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 9

    .line 221
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 222
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_1a

    .line 223
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 224
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, v0, v2, v3}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 227
    :cond_1a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_20
    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_54

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    .line 228
    invoke-virtual {v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->drawPath(Landroid/graphics/Canvas;)V

    .line 229
    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->renderMode:Z

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-nez v3, :cond_43

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    sget-object v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    if-ne v3, v6, :cond_3d

    move v3, v4

    goto :goto_3e

    :cond_3d
    move v3, v5

    :goto_3e
    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    invoke-virtual {v2, p1, v3, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->drawPathPoints(Landroid/graphics/Canvas;ZZF)V

    .line 230
    :cond_43
    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->renderMode:Z

    if-nez v3, :cond_20

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    sget-object v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    if-ne v3, v6, :cond_4e

    move v5, v4

    :cond_4e
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    invoke-virtual {v2, p1, v5, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->drawPathPoints(Landroid/graphics/Canvas;ZZF)V

    goto :goto_20

    .line 233
    :cond_54
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_5d

    .line 234
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_5d
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    .line 250
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_a

    move v0, v1

    goto :goto_b

    :cond_a
    const/4 v0, 0x0

    :goto_b
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->isMotionMove:Z

    .line 251
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->fingerPos:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v4

    invoke-virtual {v0, v3, v4}, Landroid/graphics/PointF;->set(FF)V

    .line 252
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectAngle:F

    const/4 v3, 0x0

    cmpl-float v4, v0, v3

    if-eqz v4, :cond_2e

    .line 253
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->fingerPos:Landroid/graphics/PointF;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->objectPivot:Landroid/graphics/PointF;

    const/high16 v6, -0x40800000    # -1.0f

    mul-float/2addr v0, v6

    invoke-static {v4, v5, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->fingerPos:Landroid/graphics/PointF;

    .line 255
    :cond_2e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->fingerPos:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    .line 256
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->fingerPos:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    .line 257
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_41

    invoke-direct {p0, v0, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startNew(FF)V

    .line 258
    :cond_41
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v5

    if-nez v5, :cond_48

    return v1

    .line 260
    :cond_48
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-eqz p1, :cond_82

    if-eq p1, v1, :cond_6c

    if-eq p1, v2, :cond_57

    const/4 v0, 0x3

    if-eq p1, v0, :cond_6c

    goto/16 :goto_ec

    .line 285
    :cond_57
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevX:F

    sub-float p1, v0, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dx:F

    .line 286
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevY:F

    sub-float v2, v4, v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dy:F

    .line 287
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevX:F

    .line 288
    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevY:F

    .line 289
    invoke-virtual {v5, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->dragCurrent(FF)V

    goto/16 :goto_ec

    .line 294
    :cond_6c
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setX(F)V

    .line 295
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setY(F)V

    .line 296
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->resetDragTarget()V

    .line 297
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->motionActionUp()V

    .line 298
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->needNotifyMaskedObject:Z

    if-eqz p1, :cond_ec

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifyMaskedObject()V

    goto :goto_ec

    .line 262
    :cond_82
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->moveB:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    if-ne p1, v2, :cond_b9

    .line 263
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    .line 264
    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    invoke-virtual {v2, v0, v4, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectPoint(FFF)Z

    move-result v6

    if-eqz v6, :cond_8e

    if-eq v2, v5, :cond_8e

    const/4 p1, 0x0

    .line 265
    iput-object p1, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 267
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    if-eqz p1, :cond_b4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v5

    invoke-interface {p1, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;->selectionChanged(I)V

    :cond_b4
    move-object v5, v2

    .line 271
    :cond_b5
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setDragWhole()V

    goto :goto_e4

    .line 272
    :cond_b9
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    if-ne p1, v2, :cond_cd

    .line 273
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    invoke-virtual {v5, v0, v4, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectPoint(FFF)Z

    .line 274
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    invoke-virtual {v5, v0, v4, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setDragTarget(FFF)V

    .line 275
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->reportActionability()V

    goto :goto_e4

    .line 277
    :cond_cd
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1, v0, v4}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-virtual {v5, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->addPointLast(Landroid/graphics/PointF;)Z

    move-result p1

    if-eqz p1, :cond_dc

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->reportActionability()V

    goto :goto_df

    .line 278
    :cond_dc
    invoke-direct {p0, v0, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startNew(FF)V

    .line 279
    :goto_df
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->currP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    invoke-virtual {v5, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setDragTarget(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;)V

    .line 281
    :goto_e4
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevX:F

    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prevY:F

    .line 282
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dx:F

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->dy:F

    :cond_ec
    :goto_ec
    return v1
.end method

.method public openSelected()V
    .registers 2

    .line 523
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$6;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    .line 529
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->reportActionability()V

    .line 530
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    return-void
.end method

.method public pathChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 2

    .line 410
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    .line 411
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->isMotionMove:Z

    if-eqz p1, :cond_b

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->needNotifyMaskedObject:Z

    return-void

    .line 413
    :cond_b
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifyMaskedObject()V

    return-void
.end method

.method public pathsToBundle(Z)Landroid/os/Bundle;
    .registers 9

    .line 306
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    if-eqz v0, :cond_5b

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_5b

    .line 307
    :cond_b
    new-instance v0, Landroid/os/Bundle;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    .line 309
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :goto_1d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5a

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    .line 310
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 311
    invoke-virtual {v3, v4, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->addToArrayList(Ljava/util/ArrayList;Z)V

    if-eqz p1, :cond_4f

    .line 312
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "st"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->styleToBundle()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v0, v5, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_4f
    add-int/lit8 v3, v2, 0x1

    .line 313
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2, v4}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    move v2, v3

    goto :goto_1d

    :cond_5a
    return-object v0

    :cond_5b
    :goto_5b
    const/4 p1, 0x0

    return-object p1
.end method

.method public prepareEdit(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V
    .registers 2

    .line 114
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    return-void
.end method

.method public removeSelected()V
    .registers 4

    .line 186
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    if-nez v0, :cond_7

    goto :goto_4e

    .line 188
    :cond_7
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskMode:Z

    if-eqz v1, :cond_13

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getCount()I

    move-result v1

    const/4 v2, 0x3

    if-ge v1, v2, :cond_13

    goto :goto_4e

    .line 189
    :cond_13
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x2

    if-ge v1, v2, :cond_24

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->count()I

    move-result v1

    if-lt v1, v2, :cond_4e

    .line 190
    :cond_24
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->removeSelected()Z

    move-result v1

    if-nez v1, :cond_4e

    .line 191
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 192
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_48

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->selectBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    .line 193
    :cond_48
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    .line 194
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    :cond_4e
    :goto_4e
    return-void
.end method

.method public removeSelectedBezier()V
    .registers 4

    .line 470
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_a

    goto :goto_40

    .line 471
    :cond_a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_40

    add-int/lit8 v1, v0, -0x1

    if-ltz v1, :cond_1c

    goto :goto_2a

    .line 473
    :cond_1c
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    add-int/lit8 v2, v0, 0x1

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 474
    :goto_2a
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectMe()V

    .line 475
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 476
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    .line 477
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifyMaskedObject()V

    :cond_40
    :goto_40
    return-void
.end method

.method public removeSelectedPoint()V
    .registers 1

    .line 490
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->removeSelected()V

    .line 491
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->reportActionability()V

    return-void
.end method

.method reportActionability()V
    .registers 9

    .line 505
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezier()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    .line 506
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    if-eqz v1, :cond_29

    if-nez v0, :cond_b

    goto :goto_29

    .line 507
    :cond_b
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getCount()I

    move-result v2

    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v5, 0x1

    const/4 v6, 0x0

    if-ne v3, v4, :cond_1b

    move v3, v5

    goto :goto_1c

    :cond_1b
    move v3, v6

    :goto_1c
    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->moveB:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    if-ne v4, v7, :cond_25

    goto :goto_26

    :cond_25
    move v5, v6

    :goto_26
    invoke-interface {v1, v2, v3, v0, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;->pathChanged(IZZZ)V

    :cond_29
    :goto_29
    return-void
.end method

.method public restoreOptions()V
    .registers 1

    .line 144
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->clearMe()V

    return-void
.end method

.method public rotateBezier(I)V
    .registers 3

    .line 620
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$14;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$14;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public scaleBezier(I)V
    .registers 3

    .line 610
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$13;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$13;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method selectBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V
    .registers 5

    .line 239
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    if-eq v1, p1, :cond_18

    const/4 v2, 0x0

    .line 240
    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_6

    .line 241
    :cond_18
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectMe()V

    goto :goto_6

    :cond_1c
    return-void
.end method

.method public selectNextBezier()V
    .registers 4

    const/4 v0, 0x0

    .line 457
    :goto_1
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_36

    .line 458
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v1, :cond_33

    .line 460
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 461
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectMe()V

    .line 465
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    return-void

    :cond_33
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_36
    return-void
.end method

.method public selectPrevBezier()V
    .registers 4

    .line 443
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-lez v0, :cond_35

    .line 444
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v1, :cond_32

    .line 446
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v2, 0x0

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 447
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selectMe()V

    .line 451
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    return-void

    :cond_32
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    :cond_35
    return-void
.end method

.method public setCurrMode(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;)V
    .registers 2

    .line 483
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->currMode:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    .line 484
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->reportActionability()V

    .line 485
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    return-void
.end method

.method public setFill(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 5

    .line 546
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$8;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public setFillOpacity(I)V
    .registers 3

    .line 535
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$7;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$7;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public setListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;)V
    .registers 2

    .line 155
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    return-void
.end method

.method public setStroke(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 5

    .line 584
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;

    invoke-direct {v0, p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$11;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public setStrokeCap(Landroid/graphics/Paint$Cap;)V
    .registers 3

    .line 599
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$12;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$12;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;Landroid/graphics/Paint$Cap;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public setStrokeOpacity(I)V
    .registers 3

    .line 573
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$10;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$10;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public setStrokeWidth(I)V
    .registers 3

    .line 561
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$9;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$9;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;I)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getSelectedBezierAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$SelectedBezierAction;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    return-void
.end method

.method public startNewDefault(Z)V
    .registers 11

    const/4 v0, 0x0

    if-eqz p1, :cond_99

    .line 333
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz p1, :cond_99

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierShapeBundle:Landroid/os/Bundle;

    if-eqz p1, :cond_99

    .line 334
    new-instance p1, Landroid/graphics/RectF;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v1

    int-to-float v1, v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-direct {p1, v3, v3, v1, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 335
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bezierShapeBundle:Landroid/os/Bundle;

    if-eqz v1, :cond_99

    .line 337
    const-string v2, "BcR2"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    if-eqz v3, :cond_99

    invoke-virtual {v1}, Landroid/os/Bundle;->size()I

    move-result v3

    const/4 v4, 0x2

    if-lt v3, v4, :cond_99

    .line 338
    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->arrToRectF(Ljava/util/ArrayList;)Landroid/graphics/RectF;

    move-result-object v3

    .line 339
    invoke-virtual {v1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_44
    :goto_44
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_79

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 340
    invoke-virtual {v2, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_44

    const-string v6, "st"

    invoke-virtual {v5, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-nez v7, :cond_44

    .line 341
    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1, v5}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {p0, v7, v3, p1, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->addFromStringArrayList(Ljava/util/ArrayList;Landroid/graphics/RectF;Landroid/graphics/RectF;Landroid/os/Bundle;)V

    goto :goto_44

    .line 344
    :cond_79
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_8c

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->selectBezier(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    .line 345
    :cond_8c
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;

    if-eqz p1, :cond_95

    .line 346
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;->dragP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;->updateMode(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$BezierMode;)V

    .line 348
    :cond_95
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    return-void

    .line 353
    :cond_99
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getWidth()I

    move-result p1

    .line 354
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getHeight()I

    move-result v1

    .line 355
    new-instance v2, Landroid/graphics/PointF;

    int-to-float p1, p1

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float v4, p1, v3

    int-to-float v1, v1

    mul-float/2addr v1, v3

    invoke-direct {v2, v4, v1}, Landroid/graphics/PointF;-><init>(FF)V

    move v1, v0

    move v3, v1

    :goto_af
    add-int/lit8 v4, v1, 0x1

    const/16 v5, 0x64

    if-ge v1, v5, :cond_f1

    if-nez v3, :cond_f1

    .line 360
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->customBeziers:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_bd
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_ed

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    .line 361
    invoke-virtual {v3, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->isStillDefault(Landroid/graphics/PointF;F)Z

    move-result v3

    if-eqz v3, :cond_bd

    .line 362
    iget v1, v2, Landroid/graphics/PointF;->x:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->defaultOffset:F

    add-float/2addr v1, v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getWidth()I

    move-result v3

    int-to-float v3, v3

    rem-float/2addr v1, v3

    iget v3, v2, Landroid/graphics/PointF;->y:F

    const/high16 v5, 0x40400000    # 3.0f

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->defaultOffset:F

    mul-float/2addr v6, v5

    add-float/2addr v3, v6

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->getHeight()I

    move-result v5

    int-to-float v5, v5

    rem-float/2addr v3, v5

    invoke-virtual {v2, v1, v3}, Landroid/graphics/PointF;->set(FF)V

    move v3, v0

    goto :goto_ef

    :cond_ed
    const/4 v1, 0x1

    move v3, v1

    :goto_ef
    move v1, v4

    goto :goto_af

    .line 369
    :cond_f1
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startEmpty()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    invoke-virtual {v0, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->doDefaultPreset(Landroid/graphics/PointF;F)V

    .line 370
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    return-void
.end method

.method public startNewDefaultForMask(Landroid/graphics/RectF;)V
    .registers 6

    if-nez p1, :cond_3

    return-void

    .line 390
    :cond_3
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->startEmpty()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setStyleForMask()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->defaultOffset:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskOffsetCounter:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->maskOffsetCounter:I

    int-to-float v2, v2

    mul-float/2addr v1, v2

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->doDefaultPresetMask(Landroid/graphics/RectF;F)V

    .line 391
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->notifySelectionChanged()V

    return-void
.end method

.method public toggleRenderMode(Z)V
    .registers 2

    .line 100
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->renderMode:Z

    return-void
.end method

.method public zoomChanged(F)V
    .registers 2

    .line 107
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->zoomF:F

    .line 108
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->invalidate()V

    return-void
.end method
