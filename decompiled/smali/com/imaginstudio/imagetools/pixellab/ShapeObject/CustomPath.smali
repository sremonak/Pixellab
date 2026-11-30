.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;
.super Ljava/lang/Object;
.source "CustomPath.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;
    }
.end annotation


# static fields
.field private static final ACTION_TYPE_CIRCLE:Ljava/lang/String; = "c"

.field private static final ACTION_TYPE_FILL_TYPE:Ljava/lang/String; = "f"

.field private static final ACTION_TYPE_LINETO:Ljava/lang/String; = "l"

.field private static final ACTION_TYPE_OVAL:Ljava/lang/String; = "o"

.field private static final ACTION_TYPE_QUADTO:Ljava/lang/String; = "q"

.field private static final ACTION_TYPE_RECT:Ljava/lang/String; = "r"


# instance fields
.field public actions:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;",
            ">;"
        }
    .end annotation
.end field

.field cache:Landroid/graphics/Path;

.field defaultDirection:Landroid/graphics/Path$Direction;

.field fillType:I

.field listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;

.field syncFrozen:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 29
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    .line 32
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncFrozen:Z

    .line 59
    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->defaultDirection:Landroid/graphics/Path$Direction;

    return-void
.end method

.method public constructor <init>(Landroid/os/Bundle;)V
    .registers 3

    .line 363
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    .line 28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v0, 0x0

    .line 29
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    .line 32
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncFrozen:Z

    .line 59
    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->defaultDirection:Landroid/graphics/Path$Direction;

    if-nez p1, :cond_1d

    return-void

    .line 365
    :cond_1d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->freezeSync()V

    .line 366
    const-string v0, "PtD"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    if-eqz p1, :cond_30

    .line 369
    :try_start_28
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->applyArrayData(Ljava/util/ArrayList;)V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_28 .. :try_end_2b} :catch_2c

    goto :goto_30

    :catch_2c
    move-exception p1

    .line 371
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 374
    :cond_30
    :goto_30
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->unfreezeSync()V

    return-void
.end method

.method private addActionToPath(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;)V
    .registers 8

    .line 94
    instance-of v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;

    if-eqz v0, :cond_1e

    .line 95
    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;

    .line 96
    iget-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->isMoveTo:Z

    if-eqz v0, :cond_14

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->x:F

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->y:F

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Path;->moveTo(FF)V

    return-void

    .line 97
    :cond_14
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->x:F

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->y:F

    invoke-virtual {v0, v1, p1}, Landroid/graphics/Path;->lineTo(FF)V

    return-void

    .line 98
    :cond_1e
    instance-of v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    if-eqz v0, :cond_32

    .line 99
    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    .line 100
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->x1:F

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->y1:F

    iget v3, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->x2:F

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->y2:F

    invoke-virtual {v0, v1, v2, v3, p1}, Landroid/graphics/Path;->quadTo(FFFF)V

    return-void

    .line 101
    :cond_32
    instance-of v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;

    if-eqz v0, :cond_46

    .line 102
    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;

    .line 103
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->x:F

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->y:F

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;->rad:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->defaultDirection:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2, p1, v3}, Landroid/graphics/Path;->addCircle(FFFLandroid/graphics/Path$Direction;)V

    return-void

    .line 104
    :cond_46
    instance-of v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;

    if-eqz v0, :cond_5c

    .line 105
    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;

    .line 106
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->left:F

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->top:F

    iget v3, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->right:F

    iget v4, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->bottom:F

    iget-object v5, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;->direction:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    return-void

    .line 107
    :cond_5c
    instance-of v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;

    if-eqz v0, :cond_6b

    .line 108
    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;

    .line 109
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;->rectF:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->defaultDirection:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, p1, v1}, Landroid/graphics/Path;->addOval(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    :cond_6b
    return-void
.end method

.method private applyArrayData(Ljava/util/ArrayList;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v7, 0x0

    move v8, v7

    .line 331
    :goto_2
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v8, v0, :cond_1ab

    .line 332
    invoke-virtual {p1, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v3, -0x1

    sparse-switch v2, :sswitch_data_1ac

    goto :goto_5b

    :sswitch_1a
    const-string v2, "r"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23

    goto :goto_5b

    :cond_23
    const/4 v3, 0x5

    goto :goto_5b

    :sswitch_25
    const-string v2, "q"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2e

    goto :goto_5b

    :cond_2e
    const/4 v3, 0x4

    goto :goto_5b

    :sswitch_30
    const-string v2, "o"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_39

    goto :goto_5b

    :cond_39
    const/4 v3, 0x3

    goto :goto_5b

    :sswitch_3b
    const-string v2, "l"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_44

    goto :goto_5b

    :cond_44
    const/4 v3, 0x2

    goto :goto_5b

    :sswitch_46
    const-string v2, "f"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4f

    goto :goto_5b

    :cond_4f
    const/4 v3, 0x1

    goto :goto_5b

    :sswitch_51
    const-string v2, "c"

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_5a

    goto :goto_5b

    :cond_5a
    move v3, v7

    :goto_5b
    packed-switch v3, :pswitch_data_1c6

    add-int/lit8 v8, v8, 0x1

    goto :goto_2

    .line 350
    :pswitch_61
    iget-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;

    add-int/lit8 v2, v8, 0x2

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    add-int/lit8 v3, v8, 0x3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    add-int/lit8 v4, v8, 0x4

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    add-int/lit8 v5, v8, 0x5

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    add-int/lit8 v6, v8, 0x1

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->stringToDirection(Ljava/lang/String;)Landroid/graphics/Path$Direction;

    move-result-object v6

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFFFLandroid/graphics/Path$Direction;)V

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f0

    .line 346
    :pswitch_a9
    iget-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    add-int/lit8 v2, v8, 0x2

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    add-int/lit8 v3, v8, 0x3

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    add-int/lit8 v4, v8, 0x4

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    add-int/lit8 v5, v8, 0x5

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    add-int/lit8 v6, v8, 0x1

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->stringToBool(Ljava/lang/String;)Z

    move-result v6

    move-object v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFFFZ)V

    invoke-virtual {v9, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_f0
    add-int/lit8 v8, v8, 0x6

    goto/16 :goto_2

    .line 354
    :pswitch_f4
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;

    new-instance v3, Landroid/graphics/RectF;

    add-int/lit8 v4, v8, 0x1

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    add-int/lit8 v5, v8, 0x2

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    add-int/lit8 v6, v8, 0x3

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-static {v6}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v6

    add-int/lit8 v9, v8, 0x4

    invoke-virtual {p1, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v9

    invoke-direct {v3, v4, v5, v6, v9}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-direct {v2, p0, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;Landroid/graphics/RectF;)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x5

    goto/16 :goto_2

    .line 342
    :pswitch_137
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;

    add-int/lit8 v3, v8, 0x2

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    add-int/lit8 v4, v8, 0x3

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    add-int/lit8 v5, v8, 0x1

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->stringToBool(Ljava/lang/String;)Z

    move-result v5

    invoke-direct {v2, p0, v3, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFZ)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a7

    :pswitch_166
    add-int/lit8 v0, v8, 0x1

    .line 334
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->setFillType(I)V

    add-int/lit8 v8, v8, 0x2

    goto/16 :goto_2

    .line 338
    :pswitch_179
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;

    add-int/lit8 v3, v8, 0x1

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    add-int/lit8 v4, v8, 0x2

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-static {v4}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v4

    add-int/lit8 v5, v8, 0x3

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v5}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v5

    invoke-direct {v2, p0, v3, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFF)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1a7
    add-int/lit8 v8, v8, 0x4

    goto/16 :goto_2

    :cond_1ab
    return-void

    :sswitch_data_1ac
    .sparse-switch
        0x63 -> :sswitch_51
        0x66 -> :sswitch_46
        0x6c -> :sswitch_3b
        0x6f -> :sswitch_30
        0x71 -> :sswitch_25
        0x72 -> :sswitch_1a
    .end sparse-switch

    :pswitch_data_1c6
    .packed-switch 0x0
        :pswitch_179
        :pswitch_166
        :pswitch_137
        :pswitch_f4
        :pswitch_a9
        :pswitch_61
    .end packed-switch
.end method

.method private copyActions()Ljava/util/ArrayList;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;",
            ">;"
        }
    .end annotation

    .line 198
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    .line 199
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_25

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;

    .line 200
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;->copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_25
    return-object v0
.end method

.method private setFillType(I)V
    .registers 3

    .line 152
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    const/4 v0, 0x1

    if-ne p1, v0, :cond_c

    .line 153
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    sget-object v0, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {p1, v0}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    :cond_c
    return-void
.end method

.method private syncPath(Z)V
    .registers 5

    .line 74
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncFrozen:Z

    if-eqz v0, :cond_5

    goto :goto_61

    .line 76
    :cond_5
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;

    if-eqz v0, :cond_1d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x3

    if-ge v0, v1, :cond_1d

    .line 77
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;->countChanged(I)V

    :cond_1d
    if-nez p1, :cond_24

    .line 79
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 80
    :cond_24
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_30

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    sget-object v2, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, v2}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    :cond_30
    if-eqz p1, :cond_4b

    .line 83
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_61

    .line 84
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->addActionToPath(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;)V

    return-void

    .line 88
    :cond_4b
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_51
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_61

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;

    .line 89
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->addActionToPath(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;)V

    goto :goto_51

    :cond_61
    :goto_61
    return-void
.end method


# virtual methods
.method public addCircle(FFF)V
    .registers 6

    .line 134
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionCircle;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFF)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    .line 135
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method

.method public addOval(Landroid/graphics/RectF;)V
    .registers 4

    .line 138
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionOval;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;Landroid/graphics/RectF;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    .line 139
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method

.method public addRect(FFFF)V
    .registers 11

    .line 127
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->defaultDirection:Landroid/graphics/Path$Direction;

    move-object v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    return-void
.end method

.method public addRect(FFFFLandroid/graphics/Path$Direction;)V
    .registers 14

    .line 130
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move-object v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionRect;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFFFLandroid/graphics/Path$Direction;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    .line 131
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method

.method public addRect(Landroid/graphics/RectF;)V
    .registers 5

    .line 124
    iget v0, p1, Landroid/graphics/RectF;->left:F

    iget v1, p1, Landroid/graphics/RectF;->top:F

    iget v2, p1, Landroid/graphics/RectF;->right:F

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p0, v0, v1, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->addRect(FFFF)V

    return-void
.end method

.method freezeSync()V
    .registers 2

    const/4 v0, 0x1

    .line 34
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncFrozen:Z

    return-void
.end method

.method public getInverted(Landroid/graphics/RectF;I)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;
    .registers 9

    .line 189
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;-><init>()V

    const/4 v1, 0x1

    .line 190
    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->setFillType(I)V

    .line 191
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->copyActions()Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 v1, 0x0

    .line 192
    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    .line 193
    iget v1, p1, Landroid/graphics/RectF;->left:F

    int-to-float p2, p2

    sub-float/2addr v1, p2

    iget v2, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, p2

    iget v3, p1, Landroid/graphics/RectF;->right:F

    add-float/2addr v3, p2

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    add-float v4, p1, p2

    sget-object v5, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    return-object v0
.end method

.method public getLastPoint()Landroid/graphics/PointF;
    .registers 4

    .line 161
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0}, Landroid/graphics/PointF;-><init>()V

    .line 162
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_58

    .line 163
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;

    if-eqz v1, :cond_33

    .line 164
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;

    .line 165
    iget v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->x:F

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;->y:F

    invoke-virtual {v0, v2, v1}, Landroid/graphics/PointF;->set(FF)V

    return-object v0

    .line 166
    :cond_33
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    instance-of v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    if-eqz v1, :cond_58

    .line 167
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    .line 168
    iget v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->x2:F

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->y2:F

    invoke-virtual {v0, v2, v1}, Landroid/graphics/PointF;->set(FF)V

    :cond_58
    return-object v0
.end method

.method public getPath()Landroid/graphics/Path;
    .registers 2

    .line 143
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    return-object v0
.end method

.method public isEmpty()Z
    .registers 2

    .line 121
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public lineTo(FFZ)V
    .registers 6

    .line 113
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionLineTo;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFZ)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    .line 114
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method

.method public quadTo(FFFFZ)V
    .registers 14

    .line 117
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    move-object v2, p0

    move v3, p1

    move v4, p2

    move v5, p3

    move v6, p4

    move v7, p5

    invoke-direct/range {v1 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;FFFFZ)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    .line 118
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method

.method public removeLast()V
    .registers 4

    .line 174
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-ge v0, v1, :cond_a

    return-void

    .line 177
    :cond_a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;

    .line 179
    instance-of v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    if-eqz v2, :cond_2f

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$ActionQuadTo;->first:Z

    if-nez v0, :cond_2f

    .line 180
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 181
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->removeLast()V

    return-void

    .line 183
    :cond_2f
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v1

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    const/4 v0, 0x0

    .line 184
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method

.method public reset()V
    .registers 3

    .line 62
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->cache:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 63
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;

    if-eqz v0, :cond_12

    const/4 v1, 0x0

    .line 64
    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;->countChanged(I)V

    :cond_12
    return-void
.end method

.method public set(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;)V
    .registers 3

    .line 147
    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    .line 148
    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->copyActions()Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    const/4 p1, 0x0

    .line 149
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method

.method public setOnPathChangeListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;)V
    .registers 2

    .line 57
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;

    return-void
.end method

.method public toBundle()Landroid/os/Bundle;
    .registers 5

    .line 320
    new-instance v0, Landroid/os/Bundle;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-direct {v0, v1}, Landroid/os/Bundle;-><init>(I)V

    .line 321
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 322
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->fillType:I

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const-string v3, "f"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    .line 323
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->actions:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_29
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;

    .line 324
    invoke-virtual {v3, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$PathAction;->addToArrayList(Ljava/util/ArrayList;)V

    goto :goto_29

    .line 326
    :cond_39
    const-string v2, "PtD"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-object v0
.end method

.method unfreezeSync()V
    .registers 2

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncFrozen:Z

    .line 38
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->syncPath(Z)V

    return-void
.end method
