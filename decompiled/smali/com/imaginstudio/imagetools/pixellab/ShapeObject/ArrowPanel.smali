.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;
.super Landroid/view/View;
.source "ArrowPanel.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead2;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead7;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead6;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead5;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead4;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead3;
    }
.end annotation


# static fields
.field public static final defaultArrowMultiplier:I = 0x2

.field public static final defaultMiddleSize:I


# instance fields
.field PathBounds:Landroid/graphics/RectF;

.field beginArrowMultiplier:F

.field public changedGeometry:Z

.field dragged:Landroid/graphics/PointF;

.field dx:F

.field dy:F

.field public editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

.field end:Landroid/graphics/PointF;

.field endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

.field endArrowMultiplier:F

.field endPath:Landroid/graphics/Path;

.field farthest:Landroid/graphics/PointF;

.field public fillAlpha:I

.field public fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

.field handleRad:F

.field listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;

.field middle:Landroid/graphics/PointF;

.field middlePath:Landroid/graphics/Path;

.field middleSize:F

.field needUpdateEnd:Z

.field needUpdateMiddle:Z

.field needUpdateStart:Z

.field origin:Landroid/graphics/PointF;

.field pntArrow:Landroid/graphics/Paint;

.field pntArrowStroke:Landroid/graphics/Paint;

.field pntHandles:Landroid/graphics/Paint;

.field pntHandlesStroke:Landroid/graphics/Paint;

.field prevX:F

.field prevY:F

.field renderMode:Z

.field start:Landroid/graphics/PointF;

.field startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

.field startPath:Landroid/graphics/Path;

.field public strokeAlpha:I

.field tmpPath:Landroid/graphics/Path;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x7

    .line 42
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    float-to-int v0, v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->defaultMiddleSize:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 6

    .line 78
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 39
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    .line 40
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    .line 41
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middle:Landroid/graphics/PointF;

    .line 44
    sget p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->defaultMiddleSize:I

    int-to-float p1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    const/high16 p1, 0x40000000    # 2.0f

    .line 45
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->beginArrowMultiplier:F

    .line 46
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowMultiplier:F

    const/4 p1, 0x6

    .line 47
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->handleRad:F

    .line 48
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandles:Landroid/graphics/Paint;

    .line 49
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandlesStroke:Landroid/graphics/Paint;

    .line 50
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    .line 51
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    .line 52
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startPath:Landroid/graphics/Path;

    .line 53
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    .line 54
    new-instance p1, Landroid/graphics/Path;

    invoke-direct {p1}, Landroid/graphics/Path;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endPath:Landroid/graphics/Path;

    .line 56
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead2;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead2;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    .line 57
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 p1, 0x0

    .line 59
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    const/4 v1, 0x0

    .line 71
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->renderMode:Z

    .line 72
    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2}, Landroid/graphics/PointF;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->origin:Landroid/graphics/PointF;

    .line 73
    new-instance v2, Landroid/graphics/PointF;

    const/high16 v3, 0x42c80000    # 100.0f

    invoke-direct {v2, v3, v3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->farthest:Landroid/graphics/PointF;

    .line 74
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    .line 75
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    .line 76
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    .line 87
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    const/4 v2, 0x0

    .line 88
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dx:F

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dy:F

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevX:F

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevY:F

    .line 132
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->PathBounds:Landroid/graphics/RectF;

    const/16 v2, 0x64

    .line 304
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    const/16 v2, 0x32

    .line 305
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    .line 79
    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->setLayerType(ILandroid/graphics/Paint;)V

    .line 80
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandles:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 81
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandlesStroke:Landroid/graphics/Paint;

    const/16 v0, 0xa0

    invoke-static {v0, v1, v1, v1}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 82
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandlesStroke:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 83
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandlesStroke:Landroid/graphics/Paint;

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 84
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 85
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;IILjava/util/ArrayList;)V
    .registers 4

    .line 38
    invoke-direct {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->updatePositions(IILjava/util/ArrayList;)V

    return-void
.end method

.method private drawPaths(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .registers 4

    .line 210
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startPath:Landroid/graphics/Path;

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 211
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 212
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endPath:Landroid/graphics/Path;

    invoke-virtual {p1, v0, p2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private getArrowHeadById(I)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;
    .registers 3

    .line 428
    :try_start_0
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->subclasses:[Ljava/lang/Class;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;
    :try_end_a
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_a} :catch_b

    return-object p1

    .line 430
    :catch_b
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;-><init>()V

    return-object p1
.end method

.method public static getArrowInstances()[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;
    .registers 4

    .line 445
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->subclasses:[Ljava/lang/Class;

    array-length v0, v0

    new-array v1, v0, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_1f

    .line 448
    :try_start_8
    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->subclasses:[Ljava/lang/Class;

    aget-object v3, v3, v2

    invoke-virtual {v3}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    aput-object v3, v1, v2
    :try_end_14
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_14} :catch_15

    goto :goto_1c

    .line 450
    :catch_15
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;-><init>()V

    aput-object v3, v1, v2

    :goto_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_1f
    return-object v1
.end method

.method private getIdFromArrowHead(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)I
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_1b

    move v1, v0

    .line 436
    :goto_4
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->subclasses:[Ljava/lang/Class;

    array-length v2, v2

    if-ge v1, v2, :cond_1b

    .line 437
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->subclasses:[Ljava/lang/Class;

    aget-object v3, v3, v1

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    return v1

    :cond_18
    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_1b
    return v0
.end method

.method private getPositions(II)Ljava/util/ArrayList;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 382
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    int-to-float p1, p1

    div-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    int-to-float p2, p2

    div-float/2addr v2, p2

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    div-float/2addr v3, p1

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    div-float/2addr v3, p2

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p2

    filled-new-array {v1, v2, p1, p2}, [Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method private initDefaultStyle()V
    .registers 11

    .line 246
    sget v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->defaultMiddleSize:I

    int-to-float v0, v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    const/high16 v0, 0x40000000    # 2.0f

    .line 247
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->beginArrowMultiplier:F

    .line 248
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowMultiplier:F

    .line 249
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead2;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead2;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    .line 250
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    .line 251
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    sget v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    sget v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const-string v0, "#212121"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v6

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v7}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    const/4 v0, 0x3

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v8

    sget-object v9, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    const/4 v3, -0x1

    invoke-direct/range {v1 .. v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;-><init>(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;ILandroid/graphics/Paint$Cap;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    .line 252
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private updatePaint()V
    .registers 8

    .line 134
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->computeBounds()V

    .line 135
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_type()I

    move-result v0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_20

    .line 136
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->PathBounds:Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_30

    .line 138
    :cond_20
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 139
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_color()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 141
    :goto_30
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    int-to-double v3, v1

    const-wide v5, 0x4004666666666666L    # 2.55

    mul-double/2addr v3, v5

    double-to-int v1, v3

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 143
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_type()I

    move-result v0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-ne v0, v1, :cond_5b

    .line 144
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->PathBounds:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_6b

    .line 146
    :cond_5b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 147
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_color()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 149
    :goto_6b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    int-to-double v1, v1

    mul-double/2addr v1, v5

    double-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 150
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method private updatePositions(IILjava/util/ArrayList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p3, :cond_46

    .line 385
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x4

    if-eq v0, v1, :cond_a

    goto :goto_46

    .line 387
    :cond_a
    :try_start_a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    const/4 v1, 0x0

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    int-to-float p1, p1

    mul-float/2addr v1, p1

    const/4 v2, 0x1

    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    int-to-float p2, p2

    mul-float/2addr v2, p2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 388
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    const/4 v1, 0x2

    invoke-virtual {p3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    mul-float/2addr v1, p1

    const/4 p1, 0x3

    invoke-virtual {p3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    mul-float/2addr p1, p2

    invoke-virtual {v0, v1, p1}, Landroid/graphics/PointF;->set(FF)V
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_46} :catch_46

    :catch_46
    :cond_46
    :goto_46
    return-void
.end method


# virtual methods
.method public clearMe()V
    .registers 2

    .line 241
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->unhideTemp()V

    :cond_7
    const/4 v0, 0x0

    .line 242
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 243
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;

    return-void
.end method

.method computeBounds()V
    .registers 7

    .line 127
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    if-nez v0, :cond_3d

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    if-nez v0, :cond_3d

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    if-nez v0, :cond_3d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_type()I

    move-result v0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-eq v0, v1, :cond_20

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_type()I

    move-result v0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-ne v0, v1, :cond_3d

    .line 128
    :cond_20
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->PathBounds:Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1, v1, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 129
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->PathBounds:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startPath:Landroid/graphics/Path;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endPath:Landroid/graphics/Path;

    const/4 v4, 0x3

    new-array v4, v4, [Landroid/graphics/Path;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object v2, v4, v1

    const/4 v1, 0x2

    aput-object v3, v4, v1

    invoke-static {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->computePathsBounds(Landroid/graphics/RectF;[Landroid/graphics/Path;)V

    :cond_3d
    return-void
.end method

.method public constructFinalPath()Landroid/graphics/Path;
    .registers 3

    .line 216
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->tmpPath:Landroid/graphics/Path;

    .line 217
    sget-object v1, Landroid/graphics/Path$FillType;->WINDING:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 218
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->tmpPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startPath:Landroid/graphics/Path;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    .line 219
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->tmpPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    .line 220
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->tmpPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endPath:Landroid/graphics/Path;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    .line 221
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->tmpPath:Landroid/graphics/Path;

    return-object v0
.end method

.method public drawHandles(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .registers 6

    .line 236
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->handleRad:F

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 238
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->handleRad:F

    invoke-virtual {p1, v0, v1, v2, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public fromBundle(Landroid/os/Bundle;)V
    .registers 7

    .line 356
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v0

    .line 357
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v1

    .line 358
    const-string v2, "KIo9"

    const/16 v3, 0xc8

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v2, v4

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowMultiplier:F

    .line 359
    const-string v2, "eP5VGFx"

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v4

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->beginArrowMultiplier:F

    .line 360
    const-string v2, "Hhkf80"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    int-to-float v3, v0

    mul-float/2addr v2, v3

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    .line 361
    const-string v2, "tZP1b"

    const/4 v3, 0x0

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getArrowHeadById(I)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    move-result-object v2

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    .line 362
    const-string v2, "OgjZ25L5"

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getArrowHeadById(I)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    move-result-object v2

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    .line 363
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const-string v3, "amVtWE"

    invoke-virtual {p1, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fromBundle(Landroid/os/Bundle;)V

    .line 364
    const-string v2, "W1Ma0Tw"

    const/16 v3, 0x64

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    .line 365
    const-string v2, "hXt84b"

    const/16 v3, 0xff

    invoke-virtual {p1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    .line 366
    const-string v2, "7fQv5"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    .line 368
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;

    invoke-direct {v2, p0, v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;IILjava/util/ArrayList;)V

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public getBitmapFromBezierPanel(I)Landroid/graphics/Bitmap;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 282
    new-instance v0, Landroid/graphics/Rect;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getWidth()I

    move-result v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getHeight()I

    move-result v2

    const/4 v3, 0x0

    invoke-direct {v0, v3, v3, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 283
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    mul-int/2addr v1, p1

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v2

    mul-int/2addr v2, p1

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v2, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 284
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    int-to-float p1, p1

    .line 285
    invoke-virtual {v2, p1, p1}, Landroid/graphics/Canvas;->scale(FF)V

    .line 286
    iget p1, v0, Landroid/graphics/Rect;->left:I

    mul-int/lit8 p1, p1, -0x1

    int-to-float p1, p1

    iget v0, v0, Landroid/graphics/Rect;->top:I

    mul-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    invoke-virtual {v2, p1, v0}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 p1, 0x1

    .line 287
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->renderMode:Z

    .line 288
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->draw(Landroid/graphics/Canvas;)V

    .line 289
    iput-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->renderMode:Z

    return-object v1
.end method

.method public init()V
    .registers 1

    return-void
.end method

.method public initiate(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;)V
    .registers 3

    const/4 v0, 0x4

    .line 268
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->setVisibility(I)V

    .line 270
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v0, :cond_14

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->arrowDataBundle:Landroid/os/Bundle;

    if-eqz v0, :cond_14

    .line 271
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->arrowDataBundle:Landroid/os/Bundle;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fromBundle(Landroid/os/Bundle;)V

    goto :goto_17

    .line 273
    :cond_14
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->initDefaultStyle()V

    .line 275
    :goto_17
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;

    if-eqz p1, :cond_20

    .line 276
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;->startChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V

    :cond_20
    if-eqz p1, :cond_27

    .line 277
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;->endChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V

    :cond_27
    const/4 p1, 0x0

    .line 278
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->changedGeometry:Z

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 3

    .line 225
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 226
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->updatePaths()V

    .line 227
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->updatePaint()V

    .line 228
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v0

    if-lez v0, :cond_16

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrowStroke:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->drawPaths(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 229
    :cond_16
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntArrow:Landroid/graphics/Paint;

    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->drawPaths(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 230
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->renderMode:Z

    if-nez v0, :cond_29

    .line 231
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandlesStroke:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->drawHandles(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    .line 232
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->pntHandles:Landroid/graphics/Paint;

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->drawHandles(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V

    :cond_29
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 294
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    const/4 p1, 0x1

    .line 295
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    .line 296
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    .line 297
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 11

    .line 91
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 92
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 93
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    if-eqz p1, :cond_94

    if-eq p1, v4, :cond_8b

    if-eq p1, v3, :cond_19

    if-eq p1, v2, :cond_8b

    goto/16 :goto_b7

    .line 100
    :cond_19
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevX:F

    sub-float p1, v0, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dx:F

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevY:F

    sub-float p1, v1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dy:F

    .line 101
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevX:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevY:F

    .line 102
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    if-eqz p1, :cond_b7

    .line 103
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dx:F

    add-float/2addr v1, v2

    invoke-virtual {v0, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FZ)F

    move-result v0

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dy:F

    add-float/2addr v2, v3

    invoke-virtual {v1, v2, v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FZ)F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/PointF;->set(FF)V

    .line 104
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middle:Landroid/graphics/PointF;

    if-ne p1, v0, :cond_73

    .line 105
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dx:F

    add-float/2addr v0, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dy:F

    add-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/PointF;->set(FF)V

    .line 106
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dx:F

    add-float/2addr v0, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dy:F

    add-float/2addr v1, v2

    invoke-virtual {p1, v0, v1}, Landroid/graphics/PointF;->set(FF)V

    goto :goto_7f

    .line 108
    :cond_73
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-static {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middle:Landroid/graphics/PointF;

    .line 110
    :goto_7f
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    .line 111
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    .line 112
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    .line 113
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->changedGeometry:Z

    .line 114
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    goto :goto_b7

    .line 119
    :cond_8b
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->motionActionUp()V

    const/4 p1, 0x0

    .line 120
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    goto :goto_b7

    .line 95
    :cond_94
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevX:F

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prevY:F

    const/4 p1, 0x0

    .line 96
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dx:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dy:F

    const/high16 p1, 0x40800000    # 4.0f

    .line 97
    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->handleRad:F

    mul-float/2addr v5, p1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middle:Landroid/graphics/PointF;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    new-array v2, v2, [Landroid/graphics/PointF;

    const/4 v8, 0x0

    aput-object v6, v2, v8

    aput-object v7, v2, v4

    aput-object p1, v2, v3

    invoke-static {v0, v1, v5, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getSelected(FFFLandroid/graphics/PointF;[Landroid/graphics/PointF;)Landroid/graphics/PointF;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->dragged:Landroid/graphics/PointF;

    :cond_b7
    :goto_b7
    return v4
.end method

.method public prepareEdit(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V
    .registers 2

    .line 62
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    return-void
.end method

.method public setArrowSize(I)V
    .registers 2

    int-to-float p1, p1

    .line 183
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    const/4 p1, 0x1

    .line 184
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    .line 185
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setBeginArrowMultiplier(F)V
    .registers 2

    .line 188
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->beginArrowMultiplier:F

    const/4 p1, 0x1

    .line 189
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    .line 190
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setEndArrowHead(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V
    .registers 3

    .line 204
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;->endChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V

    .line 205
    :cond_7
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 p1, 0x1

    .line 206
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    .line 207
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setEndArrowMultiplier(F)V
    .registers 2

    .line 193
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowMultiplier:F

    const/4 p1, 0x1

    .line 194
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    .line 195
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setFill(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 6

    .line 314
    sget v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    if-ne p1, v0, :cond_11

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3ec8c8c9

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    goto :goto_15

    :cond_11
    const/16 v0, 0x64

    .line 315
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    .line 316
    :goto_15
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_color(I)V

    .line 317
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_gradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 318
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_type(I)V

    .line 319
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setFillOpacity(I)V
    .registers 2

    .line 309
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    .line 310
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setStartArrowHead(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V
    .registers 3

    .line 198
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;->startChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V

    .line 199
    :cond_7
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    const/4 p1, 0x1

    .line 200
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    .line 201
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setStroke(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 6

    .line 333
    sget v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    if-ne p1, v0, :cond_11

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    const v1, 0x3ec8c8c9

    mul-float/2addr v0, v1

    float-to-int v0, v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    goto :goto_15

    :cond_11
    const/16 v0, 0x64

    .line 334
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    .line 335
    :goto_15
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_color(I)V

    .line 336
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_gradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 337
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_type(I)V

    .line 338
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setStrokeOpacity(I)V
    .registers 2

    .line 328
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    .line 329
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public setStrokeWidth(I)V
    .registers 3

    .line 323
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_width(I)V

    .line 324
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->invalidate()V

    return-void
.end method

.method public toBundle()Landroid/os/Bundle;
    .registers 6

    .line 341
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 342
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v1

    .line 343
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v2

    .line 344
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->toBundle()Landroid/os/Bundle;

    move-result-object v3

    const-string v4, "amVtWE"

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 345
    const-string v3, "7fQv5"

    invoke-direct {p0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getPositions(II)Ljava/util/ArrayList;

    move-result-object v2

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 346
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowMultiplier:F

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    float-to-int v2, v2

    const-string v4, "KIo9"

    invoke-virtual {v0, v4, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 347
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->beginArrowMultiplier:F

    mul-float/2addr v2, v3

    float-to-int v2, v2

    const-string v3, "eP5VGFx"

    invoke-virtual {v0, v3, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 348
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    int-to-float v1, v1

    div-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Hhkf80"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 349
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getIdFromArrowHead(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)I

    move-result v1

    const-string v2, "tZP1b"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 350
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getIdFromArrowHead(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)I

    move-result v1

    const-string v2, "OgjZ25L5"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 351
    const-string v1, "W1Ma0Tw"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->strokeAlpha:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 352
    const-string v1, "hXt84b"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillAlpha:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method updatePaths()V
    .registers 8

    .line 153
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_80

    .line 154
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 155
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    invoke-static {v0, v2, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;FF)Landroid/graphics/PointF;

    move-result-object v0

    .line 156
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    invoke-static {v2, v3, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;FF)Landroid/graphics/PointF;

    move-result-object v2

    .line 157
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    const/high16 v4, 0x42b40000    # 90.0f

    invoke-static {v0, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v3

    .line 158
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    const/high16 v6, -0x3d4c0000    # -90.0f

    invoke-static {v0, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    .line 159
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    invoke-static {v2, v5, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v4

    .line 160
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    invoke-static {v2, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v2

    .line 161
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    invoke-static {v3, v5, v6, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->translatePointAlongVector(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)V

    .line 162
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    invoke-static {v0, v5, v6, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->translatePointAlongVector(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)V

    .line 163
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    invoke-static {v4, v5, v6, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->translatePointAlongVector(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)V

    .line 164
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    invoke-static {v2, v5, v6, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->translatePointAlongVector(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)V

    .line 165
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    iget v6, v3, Landroid/graphics/PointF;->x:F

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {v5, v6, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 166
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    iget v5, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {v3, v5, v0}, Landroid/graphics/Path;->lineTo(FF)V

    .line 167
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    iget v3, v4, Landroid/graphics/PointF;->x:F

    iget v4, v4, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v3, v4}, Landroid/graphics/Path;->lineTo(FF)V

    .line 168
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    iget v3, v2, Landroid/graphics/PointF;->x:F

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v3, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 169
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middlePath:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    .line 171
    :cond_80
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    if-eqz v0, :cond_a1

    .line 172
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endPath:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->isAdjustableSize()Z

    move-result v5

    if-eqz v5, :cond_98

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->endArrowMultiplier:F

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    mul-float/2addr v5, v6

    goto :goto_9a

    :cond_98
    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    :goto_9a
    invoke-static {v4, v3, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;FF)Landroid/graphics/PointF;

    move-result-object v4

    invoke-virtual {v0, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->getPath(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 174
    :cond_a1
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    if-eqz v0, :cond_c2

    .line 175
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startArrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->startPath:Landroid/graphics/Path;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->start:Landroid/graphics/PointF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->end:Landroid/graphics/PointF;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->isAdjustableSize()Z

    move-result v5

    if-eqz v5, :cond_b9

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->beginArrowMultiplier:F

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    mul-float/2addr v5, v6

    goto :goto_bb

    :cond_b9
    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->middleSize:F

    :goto_bb
    invoke-static {v4, v3, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;FF)Landroid/graphics/PointF;

    move-result-object v1

    invoke-virtual {v0, v2, v3, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->getPath(Landroid/graphics/Path;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    :cond_c2
    const/4 v0, 0x0

    .line 177
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateMiddle:Z

    .line 178
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateEnd:Z

    .line 179
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->needUpdateStart:Z

    return-void
.end method
