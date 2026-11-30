.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;
.super Landroid/view/View;
.source "DrawingPanel.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;
    }
.end annotation


# static fields
.field private static final DEFAULT_TOUCH_TOLERANCE:F

.field private static final MAXP:F = 0.75f

.field private static final MINP:F = 0.25f

.field private static final TAG:Ljava/lang/String; = "DrawView"

.field private static final maxTolerance:F

.field private static final minTolerance:F = 0.1f


# instance fields
.field private TOUCH_TOLERANCE:F

.field private currBlur:I

.field private currColor:I

.field private currDashed:Z

.field private currFill:Z

.field private currNeon:Z

.field private currPenType:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

.field private currStrokeWidth:I

.field currX:F

.field currY:F

.field private drawings:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;",
            ">;"
        }
    .end annotation
.end field

.field isDrawing:Z

.field private mPaint:Landroid/graphics/Paint;

.field private mX:F

.field private mY:F

.field pntEraser:Landroid/graphics/Paint;

.field pntEraserBorder:Landroid/graphics/Paint;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x3

    .line 106
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->DEFAULT_TOUCH_TOLERANCE:F

    const/16 v0, 0xc

    .line 108
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->maxTolerance:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;II)V
    .registers 6

    .line 45
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 41
    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    .line 107
    sget p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->DEFAULT_TOUCH_TOLERANCE:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->TOUCH_TOLERANCE:F

    .line 117
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->default_pen:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currPenType:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    const/4 p1, 0x0

    .line 190
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->isDrawing:Z

    const/4 v0, 0x0

    const/4 v1, 0x1

    .line 46
    invoke-virtual {p0, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setLayerType(ILandroid/graphics/Paint;)V

    .line 47
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setFocusable(Z)V

    .line 48
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setFocusableInTouchMode(Z)V

    .line 49
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currColor:I

    .line 50
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currStrokeWidth:I

    .line 51
    invoke-virtual {p0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 52
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    .line 53
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 54
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 55
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 56
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 57
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 58
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    int-to-float p3, p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 59
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->pntEraser:Landroid/graphics/Paint;

    const/16 p3, 0xb4

    const/16 v0, 0xff

    .line 60
    invoke-static {p3, v0, v0, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 61
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->pntEraserBorder:Landroid/graphics/Paint;

    const/16 p3, 0x40

    .line 62
    invoke-static {p3, p1, p1, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 63
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->pntEraserBorder:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private getCurrDrawing()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;
    .registers 3

    .line 153
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;

    return-object v0

    :cond_19
    const/4 v0, 0x0

    return-object v0
.end method

.method private getCurrPath()Landroid/graphics/Path;
    .registers 3

    .line 150
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    if-eqz v0, :cond_1d

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getPath()Landroid/graphics/Path;

    move-result-object v0

    return-object v0

    :cond_1d
    const/4 v0, 0x0

    return-object v0
.end method

.method private touch_move(FF)V
    .registers 9

    .line 131
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object v0

    if-eqz v0, :cond_37

    .line 132
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mX:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 133
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mY:F

    sub-float v1, p2, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 134
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->TOUCH_TOLERANCE:F

    cmpl-float v0, v0, v2

    if-gez v0, :cond_20

    cmpl-float v0, v1, v2

    if-ltz v0, :cond_37

    .line 135
    :cond_20
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mX:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mY:F

    add-float v3, p1, v1

    const/high16 v4, 0x40000000    # 2.0f

    div-float/2addr v3, v4

    add-float v5, p2, v2

    div-float/2addr v5, v4

    invoke-virtual {v0, v1, v2, v3, v5}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 136
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mX:F

    .line 137
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mY:F

    :cond_37
    return-void
.end method

.method private touch_start(FF)V
    .registers 16

    .line 119
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currBlur:I

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currColor:I

    iget-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currDashed:Z

    iget-boolean v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currFill:Z

    iget-boolean v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currNeon:Z

    new-instance v8, Landroid/graphics/Path;

    invoke-direct {v8}, Landroid/graphics/Path;-><init>()V

    iget v9, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currStrokeWidth:I

    iget-object v10, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currPenType:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    move-object v2, p0

    move v11, p1

    move v12, p2

    invoke-direct/range {v1 .. v12}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;IIZZZLandroid/graphics/Path;ILcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;FF)V

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 120
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object p1

    if-eqz p1, :cond_38

    .line 121
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object p1

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 122
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object p1

    invoke-virtual {p1, v11, v12}, Landroid/graphics/Path;->moveTo(FF)V

    .line 123
    iput v11, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mX:F

    .line 124
    iput v12, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mY:F

    :cond_38
    return-void
.end method

.method private touch_up()V
    .registers 4

    .line 142
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 143
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrPath()Landroid/graphics/Path;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mX:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mY:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 145
    :cond_11
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrDrawing()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;

    move-result-object v0

    if-eqz v0, :cond_1e

    .line 146
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrDrawing()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->doneDrawing()V

    :cond_1e
    return-void
.end method


# virtual methods
.method public clearMe()V
    .registers 2

    .line 72
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    .line 73
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 74
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->invalidate()V

    :cond_10
    return-void
.end method

.method public drawingsEmpty()Z
    .registers 2

    .line 66
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    return v0
.end method

.method public getCurrStrokeWidth()I
    .registers 2

    .line 158
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currStrokeWidth:I

    return v0
.end method

.method public getSmoothness()I
    .registers 4

    .line 115
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->TOUCH_TOLERANCE:F

    const v1, 0x3dcccccd    # 0.1f

    sub-float/2addr v0, v1

    sget v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->maxTolerance:F

    sub-float/2addr v2, v1

    div-float/2addr v0, v2

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr v0, v1

    float-to-int v0, v0

    return v0
.end method

.method public isDrawing()Z
    .registers 2

    .line 69
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawingsEmpty()Z

    move-result v0

    if-nez v0, :cond_e

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getVisibility()I

    move-result v0

    if-nez v0, :cond_e

    const/4 v0, 0x1

    return v0

    :cond_e
    const/4 v0, 0x0

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 11

    .line 80
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_ce

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;

    .line 81
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->type:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->eraser:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    const/4 v5, 0x0

    if-ne v3, v4, :cond_23

    new-instance v3, Landroid/graphics/PorterDuffXfermode;

    sget-object v4, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v3, v4}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    goto :goto_24

    :cond_23
    move-object v3, v5

    :goto_24
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 82
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 83
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->isFill()Z

    move-result v2

    if-eqz v2, :cond_3f

    iget-boolean v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->stillDrawing:Z

    if-nez v2, :cond_3f

    .line 84
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 86
    :cond_3f
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->isDashed()Z

    move-result v2

    if-eqz v2, :cond_67

    .line 87
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/DashPathEffect;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getStrokeWidth()I

    move-result v4

    add-int/lit8 v4, v4, 0xa

    int-to-float v4, v4

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getStrokeWidth()I

    move-result v6

    add-int/lit8 v6, v6, 0x14

    int-to-float v6, v6

    const/4 v7, 0x2

    new-array v7, v7, [F

    const/4 v8, 0x0

    aput v4, v7, v8

    const/4 v4, 0x1

    aput v6, v7, v4

    const/4 v4, 0x0

    invoke-direct {v3, v7, v4}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 89
    :cond_67
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->isFill()Z

    move-result v3

    if-nez v3, :cond_75

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getStrokeWidth()I

    move-result v3

    int-to-float v3, v3

    goto :goto_77

    :cond_75
    const/high16 v3, 0x40800000    # 4.0f

    :goto_77
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 90
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getColor()I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 91
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->isNeon()Z

    move-result v2

    if-eqz v2, :cond_a0

    .line 92
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/BlurMaskFilter;

    const/high16 v4, 0x41300000    # 11.0f

    sget-object v6, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v3, v4, v6}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 93
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getPath()Landroid/graphics/Path;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 95
    :cond_a0
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getBlur()I

    move-result v3

    if-eqz v3, :cond_b5

    new-instance v3, Landroid/graphics/BlurMaskFilter;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getBlur()I

    move-result v4

    int-to-float v4, v4

    sget-object v6, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v3, v4, v6}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    goto :goto_b6

    :cond_b5
    move-object v3, v5

    :goto_b6
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 96
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$drawing;->getPath()Landroid/graphics/Path;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 97
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 98
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->mPaint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    goto/16 :goto_6

    .line 100
    :cond_ce
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->isDrawing:Z

    if-eqz v0, :cond_f4

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currPenType:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->eraser:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    if-ne v0, v1, :cond_f4

    .line 101
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currX:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currY:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currStrokeWidth:I

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->pntEraserBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 102
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currX:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currY:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currStrokeWidth:I

    int-to-float v2, v2

    mul-float/2addr v2, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->pntEraser:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_f4
    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .line 193
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currX:F

    .line 194
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currY:F

    .line 196
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p2

    const/4 v1, 0x1

    if-eqz p2, :cond_3e

    const/4 v2, 0x0

    if-eq p2, v1, :cond_30

    const/4 v3, 0x2

    if-eq p2, v3, :cond_1d

    const/4 p1, 0x3

    if-eq p2, p1, :cond_30

    goto :goto_46

    .line 203
    :cond_1d
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p2, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FZ)F

    move-result p1

    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p2, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FZ)F

    move-result p2

    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->touch_move(FF)V

    .line 204
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->invalidate()V

    goto :goto_46

    .line 208
    :cond_30
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->touch_up()V

    .line 209
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->isDrawing:Z

    .line 210
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->motionActionUp()V

    .line 211
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->invalidate()V

    goto :goto_46

    .line 198
    :cond_3e
    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->touch_start(FF)V

    .line 199
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->isDrawing:Z

    .line 200
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->invalidate()V

    :goto_46
    return v1
.end method

.method public restoreOptions()V
    .registers 2

    .line 218
    sget v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->DEFAULT_TOUCH_TOLERANCE:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->TOUCH_TOLERANCE:F

    .line 219
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->default_pen:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currPenType:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    return-void
.end method

.method public setCurrBlur(I)V
    .registers 2

    .line 165
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currBlur:I

    return-void
.end method

.method public setCurrColor(I)V
    .registers 2

    .line 162
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currColor:I

    return-void
.end method

.method public setCurrDashed(Z)V
    .registers 2

    .line 169
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currDashed:Z

    return-void
.end method

.method public setCurrFill(Z)V
    .registers 2

    .line 173
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currFill:Z

    return-void
.end method

.method public setCurrNeon(Z)V
    .registers 2

    .line 177
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currNeon:Z

    return-void
.end method

.method public setCurrPenType(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;)V
    .registers 2

    .line 128
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currPenType:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    return-void
.end method

.method public setCurrStrokeWidth(I)V
    .registers 2

    .line 181
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->currStrokeWidth:I

    return-void
.end method

.method public setSmoothness(I)V
    .registers 4

    .line 112
    sget v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->maxTolerance:F

    const v1, 0x3dcccccd    # 0.1f

    sub-float/2addr v0, v1

    int-to-float p1, p1

    mul-float/2addr v0, p1

    const/high16 p1, 0x42c80000    # 100.0f

    div-float/2addr v0, p1

    add-float/2addr v0, v1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->TOUCH_TOLERANCE:F

    return-void
.end method

.method public undo()V
    .registers 3

    .line 185
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_13

    .line 186
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->drawings:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->remove(I)Ljava/lang/Object;

    .line 187
    :cond_13
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->invalidate()V

    return-void
.end method
