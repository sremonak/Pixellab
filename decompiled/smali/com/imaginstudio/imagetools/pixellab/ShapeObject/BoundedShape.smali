.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;
.super Ljava/lang/Object;
.source "BoundedShape.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;
    }
.end annotation


# instance fields
.field public activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

.field public aspectX:I

.field public aspectY:I

.field public currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

.field currentPath:Landroid/graphics/Path;

.field isPreview:Z

.field public rect_roundedCorners:I


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;Z)V
    .registers 4

    .line 30
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 14
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->rect_roundedCorners:I

    .line 18
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->rect:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    const/4 v0, 0x1

    .line 19
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    .line 20
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    .line 21
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    .line 31
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    .line 32
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->isPreview:Z

    .line 33
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->setAspect()V

    .line 34
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->setHandles()V

    .line 35
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    return-void
.end method

.method private addPointsToPath([F[FFF)V
    .registers 11

    const/4 v5, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    .line 76
    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFFZ)V

    return-void
.end method

.method private addPointsToPath([F[FFFZ)V
    .registers 11

    .line 60
    array-length v0, p1

    array-length v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_2f

    const/4 v1, 0x0

    :goto_a
    if-ge v1, v0, :cond_28

    if-nez v1, :cond_1a

    .line 64
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    aget v3, p1, v1

    mul-float/2addr v3, p3

    aget v4, p2, v1

    mul-float/2addr v4, p4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_25

    .line 67
    :cond_1a
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    aget v3, p1, v1

    mul-float/2addr v3, p3

    aget v4, p2, v1

    mul-float/2addr v4, p4

    invoke-virtual {v2, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_a

    :cond_28
    if-eqz p5, :cond_2f

    .line 71
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->close()V

    :cond_2f
    return-void
.end method

.method private setAspect()V
    .registers 5

    const/4 v0, 0x1

    .line 80
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    .line 81
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    .line 82
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/4 v2, 0x5

    const/16 v3, 0x1a

    packed-switch v1, :pswitch_data_3e

    return-void

    :pswitch_16
    const/4 v1, 0x2

    .line 106
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    .line 107
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    return-void

    :pswitch_1c
    const/4 v1, 0x3

    .line 102
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    .line 103
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    return-void

    :pswitch_22
    const/16 v0, 0x13

    .line 97
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    const/16 v0, 0x11

    .line 98
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    return-void

    :pswitch_2b
    const/16 v0, 0x9

    .line 93
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    const/4 v0, 0x7

    .line 94
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    return-void

    .line 89
    :pswitch_33
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    .line 90
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    return-void

    .line 85
    :pswitch_38
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    .line 86
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    return-void

    nop

    :pswitch_data_3e
    .packed-switch 0x1
        :pswitch_38
        :pswitch_38
        :pswitch_33
        :pswitch_2b
        :pswitch_22
        :pswitch_1c
        :pswitch_1c
        :pswitch_16
    .end packed-switch
.end method

.method private setHandles()V
    .registers 5

    .line 113
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-eq v0, v1, :cond_2a

    const/4 v3, 0x2

    if-eq v0, v3, :cond_2a

    const/4 v3, 0x3

    if-eq v0, v3, :cond_2a

    packed-switch v0, :pswitch_data_38

    .line 131
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->applyPreset1()V

    return-void

    .line 126
    :pswitch_1d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    iput-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_00:Z

    .line 127
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    iput-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_01:Z

    .line 128
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    iput-boolean v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_10:Z

    return-void

    .line 117
    :cond_2a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->toggleAll(Z)V

    .line 118
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_1H:Z

    .line 119
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->active_H1:Z

    return-void

    :pswitch_data_38
    .packed-switch 0x8
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
        :pswitch_1d
    .end packed-switch
.end method


# virtual methods
.method public getInitialArea(IIZ)Landroid/graphics/RectF;
    .registers 8

    if-eqz p1, :cond_4

    if-nez p2, :cond_6

    :cond_4
    const/4 p1, 0x1

    move p2, p1

    :cond_6
    int-to-float v0, p1

    .line 48
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    int-to-float v1, p2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 49
    new-instance v1, Landroid/graphics/RectF;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    int-to-float v2, v2

    mul-float/2addr v2, v0

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    int-to-float v3, v3

    mul-float/2addr v3, v0

    const/4 v0, 0x0

    invoke-direct {v1, v0, v0, v2, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    if-eqz p3, :cond_30

    .line 52
    iget p3, v1, Landroid/graphics/RectF;->right:F

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr p3, v0

    iput p3, v1, Landroid/graphics/RectF;->right:F

    .line 53
    iget p3, v1, Landroid/graphics/RectF;->bottom:F

    div-float/2addr p3, v0

    iput p3, v1, Landroid/graphics/RectF;->bottom:F

    .line 55
    :cond_30
    new-instance p3, Landroid/graphics/Point;

    div-int/lit8 p1, p1, 0x2

    div-int/lit8 p2, p2, 0x2

    invoke-direct {p3, p1, p2}, Landroid/graphics/Point;-><init>(II)V

    .line 56
    iget p1, p3, Landroid/graphics/Point;->x:I

    int-to-float p1, p1

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    sub-float/2addr p1, p2

    iget p2, p3, Landroid/graphics/Point;->y:I

    int-to-float p2, p2

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    sub-float/2addr p2, p3

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->offset(FF)V

    return-object v1
.end method

.method public getPath(Landroid/graphics/RectF;)Landroid/graphics/Path;
    .registers 34

    move-object/from16 v0, p0

    .line 137
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->reset()V

    .line 142
    iget-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->isPreview:Z

    const/4 v6, 0x0

    if-eqz v1, :cond_44

    .line 143
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->width()F

    move-result v1

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->height()F

    move-result v2

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    int-to-float v3, v3

    div-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 144
    new-instance v2, Landroid/graphics/RectF;

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectX:I

    int-to-float v3, v3

    mul-float/2addr v3, v1

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->aspectY:I

    int-to-float v4, v4

    mul-float/2addr v1, v4

    invoke-direct {v2, v6, v6, v3, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 145
    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sub-float/2addr v1, v3

    invoke-virtual/range {p1 .. p1}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-virtual {v2, v1, v3}, Landroid/graphics/RectF;->offset(FF)V

    move-object v7, v2

    goto :goto_46

    :cond_44
    move-object/from16 v7, p1

    .line 150
    :goto_46
    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v4

    .line 151
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v2

    aget v1, v1, v2

    const/high16 v8, 0x43340000    # 180.0f

    const v2, 0x3f6b851f    # 0.92f

    const/16 v5, 0xc

    const/4 v9, 0x4

    const/4 v10, 0x3

    const/high16 v11, 0x3ec00000    # 0.375f

    const/4 v12, 0x5

    const v13, 0x3dcccccd    # 0.1f

    const/high16 v14, 0x3e800000    # 0.25f

    const/high16 v15, 0x40000000    # 2.0f

    const/high16 v16, 0x3f400000    # 0.75f

    const v17, 0x3f4ccccd    # 0.8f

    const/high16 v18, 0x3f000000    # 0.5f

    const/high16 v19, 0x3f800000    # 1.0f

    packed-switch v1, :pswitch_data_446

    .line 301
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v7, v2}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    goto/16 :goto_443

    .line 296
    :pswitch_80
    new-array v1, v10, [F

    fill-array-data v1, :array_476

    new-array v2, v10, [F

    fill-array-data v2, :array_480

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFFZ)V

    .line 297
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2, v6, v6, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 298
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    goto/16 :goto_43a

    .line 276
    :pswitch_a1
    new-array v1, v5, [F

    fill-array-data v1, :array_48a

    new-array v2, v5, [F

    fill-array-data v2, :array_4a6

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_43a

    :pswitch_b0
    const/16 v1, 0x8

    .line 272
    new-array v1, v1, [F

    fill-array-data v1, :array_4c2

    const/16 v2, 0x8

    new-array v2, v2, [F

    fill-array-data v2, :array_4d6

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_43a

    .line 237
    :pswitch_c3
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    new-instance v5, Landroid/graphics/RectF;

    const v8, 0x3f28f5c3    # 0.66f

    mul-float/2addr v8, v4

    invoke-direct {v5, v6, v6, v3, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    sget-object v6, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v5, v6}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 238
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v5, v3, v16

    mul-float v6, v4, v17

    const v8, 0x3db851ec    # 0.09f

    mul-float/2addr v8, v3

    sget-object v9, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v5, v6, v8, v9}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    .line 239
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v5, v3, v2

    mul-float/2addr v4, v2

    const v2, 0x3d50e560    # 0.051f

    mul-float/2addr v3, v2

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v5, v4, v3, v2}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    goto/16 :goto_43a

    :pswitch_f2
    const/4 v1, 0x6

    .line 222
    new-array v1, v1, [F

    fill-array-data v1, :array_4ea

    const/4 v2, 0x6

    new-array v2, v2, [F

    fill-array-data v2, :array_4fa

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_43a

    .line 218
    :pswitch_103
    new-array v1, v12, [F

    fill-array-data v1, :array_50a

    new-array v2, v12, [F

    fill-array-data v2, :array_518

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_43a

    .line 214
    :pswitch_112
    new-array v1, v9, [F

    fill-array-data v1, :array_526

    new-array v2, v9, [F

    fill-array-data v2, :array_532

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_43a

    .line 209
    :pswitch_121
    new-array v1, v5, [F

    fill-array-data v1, :array_53e

    new-array v2, v5, [F

    fill-array-data v2, :array_55a

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_43a

    .line 200
    :pswitch_130
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v2, v3, v18

    invoke-virtual {v1, v2, v4}, Landroid/graphics/Path;->moveTo(FF)V

    .line 201
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v18, v3, v16

    const/high16 v5, 0x3f600000    # 0.875f

    mul-float v19, v4, v5

    const v5, 0x3fa8f5c2    # 1.3199999f

    mul-float v20, v3, v5

    const/16 v21, 0x0

    const/16 v23, 0x0

    move/from16 v22, v18

    move-object/from16 v17, v1

    invoke-virtual/range {v17 .. v23}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move/from16 v12, v19

    .line 202
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const/high16 v5, 0x3f200000    # 0.625f

    mul-float v20, v3, v5

    mul-float v21, v4, v13

    const v5, 0x3e4ccccd    # 0.2f

    mul-float v25, v4, v5

    move/from16 v23, v21

    const/16 v21, 0x0

    move/from16 v24, v2

    move-object/from16 v19, v1

    move/from16 v22, v2

    invoke-virtual/range {v19 .. v25}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move/from16 v20, v22

    .line 203
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v22, v3, v11

    mul-float v24, v3, v14

    const/16 v25, 0x0

    move/from16 v21, v23

    const/16 v23, 0x0

    move-object/from16 v19, v1

    invoke-virtual/range {v19 .. v25}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 204
    iget-object v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v1, -0x415c28f6    # -0.32f

    mul-float v9, v3, v1

    const/4 v10, 0x0

    move v14, v4

    move/from16 v13, v20

    move/from16 v11, v24

    invoke-virtual/range {v8 .. v14}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 205
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    goto/16 :goto_43a

    :pswitch_195
    const/16 v1, 0xa

    .line 196
    new-array v1, v1, [F

    fill-array-data v1, :array_576

    const/16 v2, 0xa

    new-array v2, v2, [F

    fill-array-data v2, :array_58e

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_43a

    .line 153
    :pswitch_1a8
    invoke-virtual {v7}, Landroid/graphics/RectF;->width()F

    move-result v1

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->rect_roundedCorners:I

    int-to-float v2, v2

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v2, v3

    mul-float/2addr v1, v2

    mul-float v1, v1, v18

    .line 154
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    sget-object v3, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v2, v7, v1, v1, v3}, Landroid/graphics/Path;->addRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Path$Direction;)V

    goto/16 :goto_443

    .line 164
    :pswitch_1c6
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    invoke-virtual {v1, v7, v2}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    goto/16 :goto_443

    .line 189
    :pswitch_1cf
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v6, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 190
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v6, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 191
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 192
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    goto/16 :goto_43a

    .line 182
    :pswitch_1e5
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v2, v3, v18

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 183
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 184
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v6, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 185
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    goto/16 :goto_43a

    .line 159
    :pswitch_1fd
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    new-instance v2, Landroid/graphics/RectF;

    iget v3, v7, Landroid/graphics/RectF;->left:F

    iget v4, v7, Landroid/graphics/RectF;->top:F

    iget v5, v7, Landroid/graphics/RectF;->right:F

    iget v6, v7, Landroid/graphics/RectF;->top:F

    invoke-virtual {v7}, Landroid/graphics/RectF;->height()F

    move-result v7

    mul-float/2addr v7, v15

    add-float/2addr v6, v7

    invoke-direct {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v1, v2, v8, v8}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    goto/16 :goto_443

    :pswitch_217
    mul-float v1, v3, v15

    div-float v1, v4, v1

    .line 288
    invoke-static {v1, v11}, Ljava/lang/Math;->min(FF)F

    move-result v11

    sub-float v1, v19, v11

    move v2, v1

    .line 289
    new-array v1, v12, [F

    const/4 v5, 0x0

    aput v11, v1, v5

    const/4 v5, 0x1

    aput v2, v1, v5

    const/4 v5, 0x2

    aput v19, v1, v5

    aput v2, v1, v10

    aput v11, v1, v9

    new-array v2, v12, [F

    fill-array-data v2, :array_5a6

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFFZ)V

    .line 290
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    new-instance v2, Landroid/graphics/RectF;

    mul-float/2addr v11, v15

    mul-float/2addr v11, v3

    invoke-direct {v2, v6, v6, v11, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/high16 v3, 0x42b40000    # 90.0f

    invoke-virtual {v1, v2, v3, v8}, Landroid/graphics/Path;->addArc(Landroid/graphics/RectF;FF)V

    .line 291
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    goto/16 :goto_43a

    :pswitch_24f
    mul-float v1, v3, v15

    div-float v1, v4, v1

    .line 281
    invoke-static {v1, v11}, Ljava/lang/Math;->min(FF)F

    move-result v1

    sub-float v1, v19, v1

    .line 282
    new-array v2, v12, [F

    const/4 v5, 0x0

    aput v6, v2, v5

    const/4 v5, 0x1

    aput v1, v2, v5

    const/4 v5, 0x2

    aput v19, v2, v5

    aput v1, v2, v10

    aput v6, v2, v9

    new-array v1, v12, [F

    fill-array-data v1, :array_5b4

    invoke-direct {v0, v2, v1, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_43a

    .line 232
    :pswitch_272
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v5, v3, v13

    mul-float v8, v4, v17

    invoke-virtual {v1, v5, v8}, Landroid/graphics/Path;->moveTo(FF)V

    .line 233
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v9, 0x3f3ae148    # 0.73f

    mul-float v22, v4, v9

    const v9, 0x3d4ccccd    # 0.05f

    mul-float v23, v3, v9

    const v9, 0x3f2b851f    # 0.67f

    mul-float v24, v4, v9

    const v9, 0x3cf5c28f    # 0.03f

    mul-float v25, v3, v9

    const v9, 0x3f19999a    # 0.6f

    mul-float v26, v4, v9

    move-object/from16 v20, v1

    move/from16 v21, v5

    invoke-virtual/range {v20 .. v26}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v1, -0x435c28f6    # -0.02f

    mul-float v10, v3, v1

    const v1, 0x3ef0a3d7    # 0.47f

    mul-float v17, v4, v1

    const v1, 0x3ca3d70a    # 0.02f

    mul-float v30, v3, v1

    const v1, 0x3e99999a    # 0.3f

    mul-float v13, v4, v1

    const v1, 0x3da3d70a    # 0.08f

    mul-float v14, v3, v1

    const v1, 0x3e570a3d    # 0.21f

    mul-float v15, v4, v1

    move/from16 v11, v17

    move/from16 v12, v30

    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v1, 0x3e6b851f    # 0.23f

    mul-float v15, v3, v1

    mul-float v11, v4, v6

    const v1, 0x3f0f5c29    # 0.56f

    mul-float v12, v3, v1

    const v1, -0x42dc28f6    # -0.04f

    mul-float v13, v4, v1

    const v1, 0x3f3ae148    # 0.73f

    mul-float v14, v3, v1

    const v1, 0x3d4ccccd    # 0.05f

    mul-float/2addr v1, v4

    move v10, v15

    move v15, v1

    invoke-virtual/range {v9 .. v15}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    move v1, v10

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v5, 0x3f6147ae    # 0.88f

    mul-float v12, v3, v5

    const v5, 0x3df5c28f    # 0.12f

    mul-float v13, v4, v5

    mul-float v14, v3, v19

    const v5, 0x3e8a3d71    # 0.27f

    mul-float v15, v4, v5

    move/from16 v16, v14

    invoke-virtual/range {v11 .. v17}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v5, 0x3f5c28f6    # 0.86f

    mul-float v13, v3, v5

    const v5, 0x3f547ae1    # 0.83f

    mul-float/2addr v5, v4

    const v6, 0x3f30a3d7    # 0.69f

    mul-float v15, v3, v6

    const v6, 0x3f63d70a    # 0.89f

    mul-float v16, v4, v6

    move v11, v14

    move/from16 v12, v24

    move v14, v5

    invoke-virtual/range {v10 .. v16}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v5, 0x3f028f5c    # 0.51f

    mul-float v11, v3, v5

    const v5, 0x3f733333    # 0.95f

    mul-float v12, v4, v5

    const v5, 0x3eae147b    # 0.34f

    mul-float v13, v3, v5

    const v5, 0x3f666666    # 0.9f

    mul-float v14, v4, v5

    mul-float v16, v4, v2

    move v15, v1

    invoke-virtual/range {v10 .. v16}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v2, 0x3e0f5c29    # 0.14f

    mul-float v26, v3, v2

    const v2, 0x3f6e147b    # 0.93f

    mul-float v27, v4, v2

    const v2, 0x3db851ec    # 0.09f

    mul-float v28, v3, v2

    const v2, 0x3f7851ec    # 0.97f

    mul-float v29, v4, v2

    const v2, 0x3f7d70a4    # 0.99f

    mul-float v31, v4, v2

    move-object/from16 v25, v1

    invoke-virtual/range {v25 .. v31}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    const v2, 0x3d23d70a    # 0.04f

    mul-float/2addr v3, v2

    const v2, 0x3f70a3d7    # 0.94f

    mul-float v22, v4, v2

    const v2, 0x3f5c28f6    # 0.86f

    mul-float v24, v4, v2

    move/from16 v25, v21

    move-object/from16 v20, v1

    move/from16 v26, v8

    move/from16 v23, v21

    move/from16 v21, v3

    invoke-virtual/range {v20 .. v26}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    goto/16 :goto_43a

    :pswitch_375
    const/4 v1, 0x7

    .line 227
    new-array v1, v1, [F

    fill-array-data v1, :array_5c2

    const/4 v2, 0x7

    new-array v2, v2, [F

    fill-array-data v2, :array_5d4

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->addPointsToPath([F[FFF)V

    goto/16 :goto_43a

    :pswitch_386
    sub-float v1, v4, v3

    div-float v2, v4, v15

    .line 259
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 260
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v5, v3, v14

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 261
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v2, v5, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 262
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v2, v6, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 263
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v5, v3, v18

    invoke-virtual {v2, v5, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 264
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 265
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v3, v3, v16

    invoke-virtual {v2, v3, v1}, Landroid/graphics/Path;->lineTo(FF)V

    .line 266
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 267
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    goto/16 :goto_43a

    :pswitch_3be
    mul-float v1, v3, v11

    .line 243
    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 244
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v5, v4, v18

    invoke-virtual {v2, v6, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 245
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v2, v1, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 246
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v8, v4, v14

    invoke-virtual {v2, v1, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 247
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    sub-float v9, v3, v1

    invoke-virtual {v2, v9, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 248
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v2, v9, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 249
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 250
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v2, v9, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 251
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v3, v4, v16

    invoke-virtual {v2, v9, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 252
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v2, v1, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 253
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v2, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 254
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    goto :goto_43a

    :pswitch_404
    sub-float v1, v3, v4

    div-float v2, v3, v15

    .line 169
    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 170
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v5, v4, v14

    invoke-virtual {v2, v6, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 171
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v2, v1, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 172
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v2, v1, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 173
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v5, v4, v18

    invoke-virtual {v2, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 174
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v2, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 175
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    mul-float v4, v4, v16

    invoke-virtual {v2, v1, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 176
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1, v6, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 177
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->close()V

    .line 306
    :goto_43a
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    iget v2, v7, Landroid/graphics/RectF;->left:F

    iget v3, v7, Landroid/graphics/RectF;->top:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Path;->offset(FF)V

    .line 308
    :goto_443
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    return-object v1

    :pswitch_data_446
    .packed-switch 0x1
        :pswitch_404
        :pswitch_3be
        :pswitch_386
        :pswitch_375
        :pswitch_272
        :pswitch_24f
        :pswitch_217
        :pswitch_1fd
        :pswitch_1e5
        :pswitch_1cf
        :pswitch_1c6
        :pswitch_1a8
        :pswitch_195
        :pswitch_130
        :pswitch_121
        :pswitch_112
        :pswitch_103
        :pswitch_f2
        :pswitch_c3
        :pswitch_b0
        :pswitch_a1
        :pswitch_80
    .end packed-switch

    :array_476
    .array-data 4
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
    .end array-data

    :array_480
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x0
    .end array-data

    :array_48a
    .array-data 4
        0x3dcccccd    # 0.1f
        0x3f000000    # 0.5f
        0x3f666666    # 0.9f
        0x3f800000    # 1.0f
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
        0x3f666666    # 0.9f
        0x3f000000    # 0.5f
        0x3dcccccd    # 0.1f
        0x0
        0x3ecccccd    # 0.4f
        0x0
    .end array-data

    :array_4a6
    .array-data 4
        0x0
        0x3ecccccd    # 0.4f
        0x0
        0x3dcccccd    # 0.1f
        0x3f000000    # 0.5f
        0x3f666666    # 0.9f
        0x3f800000    # 1.0f
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
        0x3f666666    # 0.9f
        0x3f000000    # 0.5f
        0x3dcccccd    # 0.1f
    .end array-data

    :array_4c2
    .array-data 4
        0x3e99999a    # 0.3f
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f333333    # 0.7f
        0x3e99999a    # 0.3f
        0x0
        0x0
    .end array-data

    :array_4d6
    .array-data 4
        0x0
        0x0
        0x3e99999a    # 0.3f
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f333333    # 0.7f
        0x3e99999a    # 0.3f
    .end array-data

    :array_4ea
    .array-data 4
        0x3e800000    # 0.25f
        0x3f400000    # 0.75f
        0x3f800000    # 1.0f
        0x3f400000    # 0.75f
        0x3e800000    # 0.25f
        0x0
    .end array-data

    :array_4fa
    .array-data 4
        0x0
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
    .end array-data

    :array_50a
    .array-data 4
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3f4ccccd    # 0.8f
        0x3e4ccccd    # 0.2f
        0x0
    .end array-data

    :array_518
    .array-data 4
        0x0
        0x3ec28f5c    # 0.38f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3ec28f5c    # 0.38f
    .end array-data

    :array_526
    .array-data 4
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
        0x0
    .end array-data

    :array_532
    .array-data 4
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3f000000    # 0.5f
    .end array-data

    :array_53e
    .array-data 4
        0x0
        0x3ec7ae14    # 0.39f
        0x3f147ae1    # 0.58f
        0x3f051eb8    # 0.52f
        0x3f428f5c    # 0.76f
        0x3f2b851f    # 0.67f
        0x3f800000    # 1.0f
        0x3ef5c28f    # 0.48f
        0x3f11eb85    # 0.57f
        0x3e75c28f    # 0.24f
        0x3ebd70a4    # 0.37f
        0x0
    .end array-data

    :array_55a
    .array-data 4
        0x3e3851ec    # 0.18f
        0x0
        0x3e8f5c29    # 0.28f
        0x3ea3d70a    # 0.32f
        0x3f0ccccd    # 0.55f
        0x3f19999a    # 0.6f
        0x3f800000    # 1.0f
        0x3f30a3d7    # 0.69f
        0x3f266666    # 0.65f
        0x3ee66666    # 0.45f
        0x3ec7ae14    # 0.39f
        0x3e3851ec    # 0.18f
    .end array-data

    :array_576
    .array-data 4
        0x3f000000    # 0.5f
        0x3f1c28f6    # 0.61f
        0x3f800000    # 1.0f
        0x3f333333    # 0.7f
        0x3f4ccccd    # 0.8f
        0x3f000000    # 0.5f
        0x3e4ccccd    # 0.2f
        0x3e99999a    # 0.3f
        0x0
        0x3ec7ae14    # 0.39f
    .end array-data

    :array_58e
    .array-data 4
        0x0
        0x3ec28f5c    # 0.38f
        0x3ec28f5c    # 0.38f
        0x3f1c28f6    # 0.61f
        0x3f800000    # 1.0f
        0x3f428f5c    # 0.76f
        0x3f800000    # 1.0f
        0x3f1c28f6    # 0.61f
        0x3ec28f5c    # 0.38f
        0x3ec28f5c    # 0.38f
    .end array-data

    :array_5a6
    .array-data 4
        0x0
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_5b4
    .array-data 4
        0x0
        0x0
        0x3f000000    # 0.5f
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
    .end array-data

    :array_5c2
    .array-data 4
        0x0
        0x3f800000    # 1.0f
        0x3f800000    # 1.0f
        0x3ed1eb85    # 0.41f
        0x3e051eb8    # 0.13f
        0x3e2e147b    # 0.17f
        0x0
    .end array-data

    :array_5d4
    .array-data 4
        0x0
        0x0
        0x3f4ccccd    # 0.8f
        0x3f4ccccd    # 0.8f
        0x3f800000    # 1.0f
        0x3f4ccccd    # 0.8f
        0x3f4ccccd    # 0.8f
    .end array-data
.end method

.method public setShape(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V
    .registers 3

    .line 38
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currShapeLabel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    .line 39
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->setAspect()V

    .line 40
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->activeHandles:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$handlesToggle;->toggleAll(Z)V

    .line 41
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->setHandles()V

    .line 42
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;->currentPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    return-void
.end method
