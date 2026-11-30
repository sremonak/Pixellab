.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
.super Ljava/lang/Object;
.source "customBezier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;,
        Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;
    }
.end annotation


# static fields
.field public static final defaultStrokeWidth:I


# instance fields
.field PathBounds:Landroid/graphics/RectF;

.field public actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

.field center:Landroid/graphics/PointF;

.field public closedContour:Z

.field private controlPnt:Landroid/graphics/Paint;

.field private controlPntInverted:Landroid/graphics/Paint;

.field private controlPntLast:Landroid/graphics/Paint;

.field private controlPntRest:Landroid/graphics/Paint;

.field private controlRad:F

.field public currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

.field currRot:I

.field currScale:I

.field private directionPath:Landroid/graphics/Path;

.field public fillAlpha:I

.field private fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

.field private handlePnt:Landroid/graphics/Paint;

.field private handlePntInverted:Landroid/graphics/Paint;

.field private listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

.field needRecreate:Z

.field path:Landroid/graphics/Path;

.field public pathFillPnt:Landroid/graphics/Paint;

.field public pathStrokePnt:Landroid/graphics/Paint;

.field private pntIndicator:Landroid/graphics/Paint;

.field private pointRad:F

.field public selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

.field public strokeAlpha:I

.field public updatedGeometry:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x2

    .line 52
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->defaultStrokeWidth:I

    return-void
.end method

.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;)V
    .registers 15

    .line 536
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    .line 42
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    const/4 v0, 0x3

    .line 43
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    const/4 v1, 0x0

    .line 44
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 45
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    .line 46
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    .line 47
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    const/4 v2, 0x0

    .line 48
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    .line 49
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    const/16 v3, 0xff

    .line 50
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    const/4 v4, 0x1

    .line 58
    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatedGeometry:Z

    const/16 v5, 0x64

    .line 84
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currScale:I

    .line 85
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currRot:I

    .line 110
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    .line 216
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->none:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    .line 332
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    .line 333
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    .line 334
    new-instance v1, Landroid/graphics/RectF;

    const/4 v6, 0x0

    const/high16 v7, 0x3f800000    # 1.0f

    invoke-direct {v1, v6, v6, v7, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->PathBounds:Landroid/graphics/RectF;

    .line 370
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->directionPath:Landroid/graphics/Path;

    .line 439
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    .line 537
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    .line 538
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    .line 539
    invoke-static {v5, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 540
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    const/4 v1, 0x2

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v5

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 541
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 542
    new-instance p1, Landroid/graphics/Paint;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    invoke-direct {p1, v5}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    .line 543
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pntIndicator:Landroid/graphics/Paint;

    .line 544
    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 545
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pntIndicator:Landroid/graphics/Paint;

    const/4 v5, 0x4

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v5

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 546
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pntIndicator:Landroid/graphics/Paint;

    const/16 v5, 0x78

    invoke-static {v5, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v5

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 547
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 548
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 549
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v6

    invoke-virtual {p1, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 550
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 551
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntLast:Landroid/graphics/Paint;

    const/16 v1, 0xc8

    .line 552
    invoke-static {v1, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 553
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntRest:Landroid/graphics/Paint;

    .line 554
    const-string v1, "#00bcd4"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 555
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    .line 556
    invoke-virtual {p1, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 557
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    const/high16 v5, 0x3fc00000    # 1.5f

    mul-float/2addr v1, v5

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 558
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    const/16 v1, 0x50

    .line 559
    invoke-static {v1, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 560
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 562
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    sget v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    invoke-static {v2, v3, v3, v3}, Landroid/graphics/Color;->argb(IIII)I

    move-result v6

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v7}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    sget v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const-string p1, "#212121"

    invoke-static {p1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v9

    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v10}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    sget v11, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->defaultStrokeWidth:I

    sget-object v12, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-direct/range {v4 .. v12}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;-><init>(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;ILandroid/graphics/Paint$Cap;)V

    iput-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    .line 563
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 564
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 565
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 566
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 567
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)F
    .registers 1

    .line 34
    iget p0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    return p0
.end method

.method static synthetic access$300(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    return-object p0
.end method

.method static synthetic access$400(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Paint;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    return-object p0
.end method

.method static synthetic access$500(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Path;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->directionPath:Landroid/graphics/Path;

    return-object p0
.end method

.method static synthetic access$600(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/Path;)Landroid/graphics/Path;
    .registers 5

    .line 34
    invoke-direct {p0, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getDirectionPointer(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/Path;)Landroid/graphics/Path;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Paint;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    return-object p0
.end method

.method static synthetic access$800(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)Landroid/graphics/Paint;
    .registers 1

    .line 34
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntLast:Landroid/graphics/Paint;

    return-object p0
.end method

.method private getDefaultElements(Landroid/graphics/PointF;F)[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;
    .registers 22

    move-object/from16 v0, p1

    .line 624
    new-instance v1, Landroid/graphics/PointF;

    iget v2, v0, Landroid/graphics/PointF;->x:F

    const v3, 0x3e99999a    # 0.3f

    mul-float v3, v3, p2

    sub-float/2addr v2, v3

    iget v4, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {v1, v2, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 625
    new-instance v2, Landroid/graphics/PointF;

    iget v4, v0, Landroid/graphics/PointF;->x:F

    add-float/2addr v4, v3

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {v2, v4, v0}, Landroid/graphics/PointF;-><init>(FF)V

    const/4 v0, 0x2

    .line 626
    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v9, v1, Landroid/graphics/PointF;->x:F

    iget v10, v2, Landroid/graphics/PointF;->y:F

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    move-object/from16 v4, p0

    invoke-direct/range {v3 .. v10}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    const/4 v4, 0x0

    aput-object v3, v0, v4

    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v1, Landroid/graphics/PointF;->x:F

    const v4, 0x3e4ccccd    # 0.2f

    mul-float v4, v4, p2

    add-float v13, v3, v4

    iget v1, v1, Landroid/graphics/PointF;->y:F

    add-float v14, v1, v4

    iget v1, v2, Landroid/graphics/PointF;->x:F

    sub-float v15, v1, v4

    iget v1, v2, Landroid/graphics/PointF;->y:F

    sub-float v16, v1, v4

    iget v1, v2, Landroid/graphics/PointF;->x:F

    iget v2, v2, Landroid/graphics/PointF;->y:F

    move-object/from16 v12, p0

    move/from16 v17, v1

    move/from16 v18, v2

    invoke-direct/range {v11 .. v18}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    const/4 v1, 0x1

    aput-object v11, v0, v1

    return-object v0
.end method

.method private getDirectionPointer(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/Path;)Landroid/graphics/Path;
    .registers 6

    if-nez p4, :cond_7

    .line 427
    new-instance p4, Landroid/graphics/Path;

    invoke-direct {p4}, Landroid/graphics/Path;-><init>()V

    .line 428
    :cond_7
    invoke-virtual {p4}, Landroid/graphics/Path;->reset()V

    .line 429
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {p4, v0, p1}, Landroid/graphics/Path;->moveTo(FF)V

    .line 430
    iget p1, p2, Landroid/graphics/PointF;->x:F

    iget p2, p2, Landroid/graphics/PointF;->y:F

    invoke-virtual {p4, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 431
    iget p1, p3, Landroid/graphics/PointF;->x:F

    iget p2, p3, Landroid/graphics/PointF;->y:F

    invoke-virtual {p4, p1, p2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 432
    invoke-virtual {p4}, Landroid/graphics/Path;->close()V

    return-object p4
.end method

.method public static getPathFromStringArrayList(Ljava/util/ArrayList;)Landroid/graphics/Path;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/graphics/Path;"
        }
    .end annotation

    .line 155
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;)V

    const/4 v1, 0x1

    .line 156
    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    .line 157
    invoke-virtual {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->dataFromStringArrayList(Ljava/util/ArrayList;)V

    .line 158
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getPath()Landroid/graphics/Path;

    move-result-object p0

    return-object p0
.end method

.method private snapX(F)F
    .registers 4

    .line 297
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FZ)F

    move-result p1

    return p1
.end method

.method private snapY(F)F
    .registers 4

    .line 300
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FZ)F

    move-result p1

    return p1
.end method

.method private updatePaint()V
    .registers 5

    .line 336
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatedGeometry:Z

    if-eqz v0, :cond_2e

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_type()I

    move-result v0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-eq v0, v1, :cond_18

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_type()I

    move-result v0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-ne v0, v1, :cond_2e

    .line 337
    :cond_18
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->PathBounds:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getBounds(Landroid/graphics/RectF;F)V

    const/4 v0, 0x0

    .line 338
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatedGeometry:Z

    .line 340
    :cond_2e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_type()I

    move-result v0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    const/4 v2, 0x0

    if-ne v0, v1, :cond_4b

    .line 341
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->PathBounds:Landroid/graphics/RectF;

    invoke-virtual {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_5b

    .line 343
    :cond_4b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 344
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_color()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 346
    :goto_5b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 348
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_type()I

    move-result v0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-ne v0, v1, :cond_7e

    .line 349
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->PathBounds:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_8e

    .line 351
    :cond_7e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 352
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_color()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 354
    :goto_8e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 355
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 356
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->applyCapOnPaint(Landroid/graphics/Paint;)V

    .line 357
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->applyCapOnPaint(Landroid/graphics/Paint;)V

    return-void
.end method

.method private updatePathRecreate()V
    .registers 10

    .line 466
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 467
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_e

    goto :goto_69

    .line 468
    :cond_e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getFirst()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$100(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object v1

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getFirst()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;
    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$100(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object v2

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->moveTo(FF)V

    .line 469
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getFirst()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$100(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object v1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$6;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V

    .line 475
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_69

    .line 476
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->fixLastPoint(Z)V

    .line 477
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v7, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-virtual/range {v2 .. v8}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 478
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    invoke-virtual {v0}, Landroid/graphics/Path;->close()V

    :cond_69
    :goto_69
    return-void
.end method


# virtual methods
.method public addPointAfterSelected()V
    .registers 9

    .line 482
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->count()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_b

    goto/16 :goto_bf

    .line 483
    :cond_b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_1c

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_1a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_20

    :cond_1a
    const/4 v0, 0x0

    goto :goto_20

    :cond_1c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :goto_20
    if-eqz v0, :cond_bf

    .line 485
    new-instance v2, Landroid/graphics/PointF;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 486
    new-instance v3, Landroid/graphics/PointF;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-direct {v3, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    .line 487
    new-instance v4, Landroid/graphics/PointF;

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    invoke-direct {v4, v5, v6}, Landroid/graphics/PointF;-><init>(FF)V

    .line 488
    new-instance v5, Landroid/graphics/PointF;

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget v7, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    invoke-direct {v5, v6, v7}, Landroid/graphics/PointF;-><init>(FF)V

    const/high16 v6, 0x3f000000    # 0.5f

    .line 489
    invoke-static {v2, v4, v5, v3, v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getPointOnCurve(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)[Landroid/graphics/PointF;

    move-result-object v2

    const/4 v3, 0x3

    .line 491
    aget-object v4, v2, v3

    iget v4, v4, Landroid/graphics/PointF;->x:F

    aget-object v3, v2, v3

    iget v3, v3, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setControlPoint1(FF)V

    const/4 v3, 0x1

    .line 492
    aget-object v4, v2, v3

    iget v4, v4, Landroid/graphics/PointF;->x:F

    aget-object v5, v2, v3

    iget v5, v5, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->setControlPoint2(FF)V

    .line 494
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    new-instance v4, Landroid/graphics/PointF;

    const/4 v5, 0x0

    aget-object v6, v2, v5

    iget v6, v6, Landroid/graphics/PointF;->x:F

    aget-object v5, v2, v5

    iget v5, v5, Landroid/graphics/PointF;->y:F

    invoke-direct {v4, v6, v5}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v5, Landroid/graphics/PointF;

    aget-object v6, v2, v1

    iget v6, v6, Landroid/graphics/PointF;->x:F

    aget-object v1, v2, v1

    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-direct {v5, v6, v1}, Landroid/graphics/PointF;-><init>(FF)V

    new-instance v1, Landroid/graphics/PointF;

    const/4 v6, 0x4

    aget-object v7, v2, v6

    iget v7, v7, Landroid/graphics/PointF;->x:F

    aget-object v2, v2, v6

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-direct {v1, v7, v2}, Landroid/graphics/PointF;-><init>(FF)V

    invoke-direct {v0, p0, v4, v5, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    .line 496
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v1, :cond_a8

    .line 497
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 498
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 500
    :cond_a8
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 501
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 502
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 503
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v1, :cond_ba

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 504
    :cond_ba
    iput-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    .line 505
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    :cond_bf
    :goto_bf
    return-void
.end method

.method public addPointLast(Landroid/graphics/PointF;)Z
    .registers 6

    .line 509
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_6

    const/4 p1, 0x0

    return p1

    .line 512
    :cond_6
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_16

    .line 513
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->add(FF)V
    invoke-static {v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$1000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;FF)V

    goto :goto_66

    .line 517
    :cond_16
    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 518
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v1, :cond_3e

    const v1, 0x3e19999a    # 0.15f

    .line 519
    invoke-static {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v1

    const v2, 0x3f59999a    # 0.85f

    .line 520
    invoke-static {v0, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    goto :goto_5c

    .line 522
    :cond_3e
    new-instance v1, Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    invoke-direct {v1, v2, v3}, Landroid/graphics/PointF;-><init>(FF)V

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v1

    const v2, 0x3f19999a    # 0.6f

    .line 526
    invoke-static {v0, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object v0

    .line 528
    :goto_5c
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    invoke-direct {v3, p0, v1, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->add(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    invoke-static {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    .line 530
    :goto_66
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 531
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    const/4 p1, 0x1

    return p1
.end method

.method public addToArrayList(Ljava/util/ArrayList;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .line 181
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$3;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;Ljava/util/ArrayList;)V

    invoke-virtual {p2, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V

    return-void
.end method

.method public close(Z)V
    .registers 3

    .line 63
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_b

    .line 64
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->fixLastPoint(Z)V

    goto :goto_e

    :cond_b
    const/4 p1, 0x0

    .line 66
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    .line 68
    :goto_e
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    .line 69
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    return-void
.end method

.method public commitTransforms(Z)V
    .registers 4

    const/4 v0, 0x0

    const/16 v1, 0x64

    if-eqz p1, :cond_a

    .line 130
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currScale:I

    .line 131
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currRot:I

    goto :goto_10

    .line 133
    :cond_a
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->scale(I)V

    .line 134
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->rotate(I)V

    :goto_10
    const/4 p1, 0x1

    .line 137
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatedGeometry:Z

    .line 138
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    if-eqz p1, :cond_1a

    invoke-interface {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;->pathChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_1a
    return-void
.end method

.method public copy(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;F)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
    .registers 5

    .line 73
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;

    invoke-direct {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;)V

    .line 74
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    .line 75
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {p1, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->copyFrom(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;F)V

    const/4 p1, 0x1

    .line 76
    iput-boolean p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    .line 77
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    iput-boolean p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    .line 78
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    move-result-object p1

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    .line 79
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    .line 80
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    return-object v0
.end method

.method public dataFromStringArrayList(Ljava/util/ArrayList;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/high16 v6, 0x3f800000    # 1.0f

    const/high16 v7, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    move-object v1, p1

    .line 161
    invoke-virtual/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->dataFromStringArrayList(Ljava/util/ArrayList;FFFFFF)V

    return-void
.end method

.method public dataFromStringArrayList(Ljava/util/ArrayList;FFFFFF)V
    .registers 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;FFFFFF)V"
        }
    .end annotation

    if-eqz p1, :cond_8e

    .line 165
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_a

    goto/16 :goto_8e

    .line 166
    :cond_a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->clear()V

    const/4 v0, 0x0

    .line 167
    :goto_10
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_88

    .line 168
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 169
    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    add-float/2addr v3, p2

    mul-float v3, v3, p6

    add-float v4, v3, p4

    add-int/lit8 v3, v0, 0x1

    .line 170
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    add-float/2addr v3, p3

    mul-float v3, v3, p7

    add-float v5, v3, p5

    add-int/lit8 v3, v0, 0x2

    .line 171
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    add-float/2addr v3, p2

    mul-float v3, v3, p6

    add-float v6, v3, p4

    add-int/lit8 v3, v0, 0x3

    .line 172
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    add-float/2addr v3, p3

    mul-float v3, v3, p7

    add-float v7, v3, p5

    add-int/lit8 v3, v0, 0x4

    .line 173
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    add-float/2addr v3, p2

    mul-float v3, v3, p6

    add-float v8, v3, p4

    add-int/lit8 v3, v0, 0x5

    .line 174
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    add-float/2addr v3, p3

    mul-float v3, v3, p7

    add-float v9, v3, p5

    move-object v3, p0

    invoke-direct/range {v2 .. v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    .line 168
    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->add(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    invoke-static {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    add-int/lit8 v0, v0, 0x6

    goto :goto_10

    :cond_88
    const/4 p1, 0x1

    .line 176
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    .line 177
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    :cond_8e
    :goto_8e
    return-void
.end method

.method doDefaultPreset(Landroid/graphics/PointF;F)V
    .registers 5

    .line 630
    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getDefaultElements(Landroid/graphics/PointF;F)[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object p1

    .line 631
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->clear()V

    .line 632
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v0, 0x0

    aget-object v1, p1, v0

    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->add(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    invoke-static {p2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    .line 633
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v1, 0x1

    aget-object p1, p1, v1

    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->add(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    invoke-static {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    .line 634
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 635
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    .line 636
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    .line 637
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    return-void
.end method

.method doDefaultPresetMask(Landroid/graphics/RectF;F)V
    .registers 15

    .line 642
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->clear()V

    .line 643
    iget v3, p1, Landroid/graphics/RectF;->left:F

    iget v0, p1, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, p2

    iget v9, p1, Landroid/graphics/RectF;->right:F

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    sub-float v11, p1, p2

    sub-float p1, v9, v3

    sub-float p2, v11, v0

    .line 644
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->add(FF)V
    invoke-static {v1, v3, v11}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$1000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;FF)V

    .line 645
    iget-object v10, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const v2, 0x3f333333    # 0.7f

    mul-float/2addr v2, p2

    add-float v4, v0, v2

    const v2, 0x3e4ccccd    # 0.2f

    mul-float/2addr v2, p1

    add-float v5, v3, v2

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float v6, p2, v2

    add-float/2addr v6, v0

    add-float v7, v9, v3

    mul-float/2addr v7, v2

    add-float v8, v0, v11

    mul-float/2addr v8, v2

    move-object v2, p0

    invoke-direct/range {v1 .. v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    move-object v5, v2

    move v2, v7

    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->add(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    invoke-static {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    .line 646
    iget-object v1, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    move v8, v9

    move v9, v4

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const v7, 0x3f4ccccd    # 0.8f

    mul-float/2addr p1, v7

    add-float/2addr v3, p1

    move v10, v8

    move v7, v6

    move v6, v3

    invoke-direct/range {v4 .. v11}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->add(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    invoke-static {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    .line 647
    iget-object p1, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const v1, 0x3fa66666    # 1.3f

    mul-float/2addr p2, v1

    add-float v7, v0, p2

    const/high16 p2, 0x41300000    # 11.0f

    mul-float/2addr v11, p2

    sub-float/2addr v11, v0

    const p2, 0x3dcccccd    # 0.1f

    mul-float v9, v11, p2

    move v11, v9

    move v8, v6

    move v6, v10

    move v10, v2

    invoke-direct/range {v4 .. v11}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FFFFFF)V

    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->add(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V
    invoke-static {p1, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$000(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)V

    .line 648
    iget-object p1, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object p1, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 p1, 0x1

    .line 649
    iput-boolean p1, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    .line 650
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    return-void
.end method

.method dragCurrent(FF)V
    .registers 7

    .line 239
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->whole:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    const/4 v2, 0x1

    if-ne v0, v1, :cond_3d

    .line 240
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapEnabled()Z

    move-result v0

    if-eqz v0, :cond_2d

    .line 241
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getCenteroid()Landroid/graphics/PointF;

    move-result-object v0

    .line 242
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    add-float/2addr v3, p1

    invoke-virtual {v1, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FZ)F

    move-result p1

    iget v1, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr p1, v1

    .line 243
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget v3, v0, Landroid/graphics/PointF;->y:F

    add-float/2addr v3, p2

    invoke-virtual {v1, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FZ)F

    move-result p2

    iget v0, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr p2, v0

    .line 248
    :cond_2d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;

    invoke-direct {v1, p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;FF)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V

    .line 260
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    .line 261
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    return-void

    .line 264
    :cond_3d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_42

    return-void

    .line 265
    :cond_42
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$7;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$customBezier$DragTarget:[I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->ordinal()I

    move-result v1

    aget v0, v0, v1

    if-eq v0, v2, :cond_c9

    const/4 v1, 0x2

    if-eq v0, v1, :cond_a8

    const/4 v1, 0x3

    if-eq v0, v1, :cond_56

    goto/16 :goto_13a

    .line 286
    :cond_56
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v0, :cond_80

    .line 287
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    add-float/2addr v1, p1

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapX(F)F

    move-result p1

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    add-float/2addr v0, p2

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapY(F)F

    move-result p2

    iput p2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    goto/16 :goto_13a

    .line 288
    :cond_80
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_13a

    .line 289
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    add-float/2addr v1, p1

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapX(F)F

    move-result p1

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    add-float/2addr v0, p2

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapY(F)F

    move-result p2

    iput p2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    goto/16 :goto_13a

    .line 281
    :cond_a8
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_b2

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_13a

    .line 282
    :cond_b2
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    add-float/2addr v1, p1

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapX(F)F

    move-result p1

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    add-float/2addr v0, p2

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapY(F)F

    move-result p2

    iput p2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    goto :goto_13a

    .line 268
    :cond_c9
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    add-float/2addr v0, p1

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapX(F)F

    move-result p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    sub-float/2addr p1, v0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    add-float/2addr v0, p2

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->snapY(F)F

    move-result p2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    sub-float/2addr p2, v0

    .line 269
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    add-float/2addr v1, p1

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    add-float/2addr v1, p2

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    .line 271
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_fd

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_10b

    .line 272
    :cond_fd
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    add-float/2addr v1, p1

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    add-float/2addr v1, p2

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    .line 274
    :cond_10b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v0, :cond_124

    .line 275
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    add-float/2addr v1, p1

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    add-float/2addr v0, p2

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    goto :goto_13a

    .line 276
    :cond_124
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_13a

    .line 277
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    add-float/2addr v1, p1

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    add-float/2addr v0, p2

    iput v0, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    .line 293
    :cond_13a
    :goto_13a
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    .line 294
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    return-void
.end method

.method public drawPath(Landroid/graphics/Canvas;)V
    .registers 4

    .line 362
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePaint()V

    .line 364
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    invoke-virtual {v0}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_15

    .line 365
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathStrokePnt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 367
    :cond_15
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pathFillPnt:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method public drawPathPoints(Landroid/graphics/Canvas;ZZF)V
    .registers 15

    const/high16 v0, 0x40400000    # 3.0f

    move v1, p4

    .line 372
    invoke-static {p4, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 374
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_10

    return-void

    .line 375
    :cond_10
    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    .line 376
    iget v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    .line 377
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v8

    .line 378
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v9

    .line 380
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    div-float v2, v8, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 381
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    div-float v2, v9, v0

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 383
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    const v2, 0x3fb33333    # 1.4f

    const/high16 v3, 0x3f800000    # 1.0f

    if-eqz p3, :cond_39

    move v4, v2

    goto :goto_3a

    :cond_39
    move v4, v3

    :goto_3a
    mul-float/2addr v4, v0

    div-float/2addr v1, v4

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    .line 384
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    if-eqz p3, :cond_43

    goto :goto_44

    :cond_43
    move v2, v3

    :goto_44
    mul-float/2addr v0, v2

    div-float/2addr v1, v0

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    if-eqz p2, :cond_10b

    .line 386
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v0, :cond_10b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eq v0, v1, :cond_10b

    .line 387
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_62

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v0, :cond_92

    .line 388
    :cond_62
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v4, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    if-eqz p3, :cond_77

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    goto :goto_79

    :cond_77
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    :goto_79
    move-object v5, v0

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 389
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    if-eqz p3, :cond_8d

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    goto :goto_8f

    :cond_8d
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    :goto_8f
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 391
    :cond_92
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-eqz v1, :cond_d0

    .line 392
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    if-eqz p3, :cond_b1

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    goto :goto_b3

    :cond_b1
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    :goto_b3
    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 393
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    if-eqz p3, :cond_ca

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    goto :goto_cc

    :cond_ca
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    :goto_cc
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_10b

    .line 394
    :cond_d0
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v1, :cond_10b

    .line 395
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    if-eqz p3, :cond_ed

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    goto :goto_ef

    :cond_ed
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    :goto_ef
    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 396
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    if-eqz p3, :cond_106

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPntInverted:Landroid/graphics/Paint;

    goto :goto_108

    :cond_106
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlPnt:Landroid/graphics/Paint;

    :goto_108
    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 400
    :cond_10b
    :goto_10b
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;

    invoke-direct {v2, p0, p3, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;ZLandroid/graphics/Canvas;)V

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V

    .line 419
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePnt:Landroid/graphics/Paint;

    invoke-virtual {v0, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 420
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->handlePntInverted:Landroid/graphics/Paint;

    invoke-virtual {v0, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 421
    iput v6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->controlRad:F

    .line 422
    iput v7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    return-void
.end method

.method public getCount()I
    .registers 2

    .line 444
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->count()I

    move-result v0

    return v0
.end method

.method public getCurrRot()I
    .registers 2

    .line 92
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currRot:I

    return v0
.end method

.method public getCurrScale()I
    .registers 2

    .line 88
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currScale:I

    return v0
.end method

.method public getFillOptions()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;
    .registers 2

    .line 55
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    return-object v0
.end method

.method public getPath()Landroid/graphics/Path;
    .registers 2

    .line 441
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    return-object v0
.end method

.method public getSelectedIndex()I
    .registers 2

    .line 147
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    :goto_4
    if-eqz v0, :cond_9

    .line 150
    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_4

    :cond_9
    const/4 v0, -0x1

    return v0
.end method

.method public isStillDefault(Landroid/graphics/PointF;F)Z
    .registers 5

    .line 142
    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->getDefaultElements(Landroid/graphics/PointF;F)[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object p1

    .line 143
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v0, 0x0

    aget-object v1, p1, v0

    invoke-virtual {p2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->contains(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)Z

    move-result p2

    if-eqz p2, :cond_1b

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    const/4 v1, 0x1

    aget-object p1, p1, v1

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->contains(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)Z

    move-result p1

    if-eqz p1, :cond_1b

    return v1

    :cond_1b
    return v0
.end method

.method public removeSelected()Z
    .registers 3

    .line 232
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->remove(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v0, 0x1

    .line 233
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    .line 234
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePath()V

    .line 235
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->isEmpty()Z

    move-result v1

    xor-int/2addr v0, v1

    return v0
.end method

.method public resetDragTarget()V
    .registers 2

    .line 306
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->none:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    return-void
.end method

.method public rotate(I)V
    .registers 4

    .line 112
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currRot:I

    sub-int v0, p1, v0

    .line 113
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currRot:I

    .line 114
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    if-nez p1, :cond_10

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getCenteroid()Landroid/graphics/PointF;

    move-result-object p1

    :cond_10
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    .line 115
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$2;

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;I)V

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V

    .line 123
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePathRecreate()V

    .line 124
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    if-eqz p1, :cond_26

    invoke-interface {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;->pathChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_26
    return-void
.end method

.method public scale(I)V
    .registers 4

    int-to-float v0, p1

    .line 96
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currScale:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    .line 97
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currScale:I

    .line 98
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    if-nez p1, :cond_11

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getCenteroid()Landroid/graphics/PointF;

    move-result-object p1

    :cond_11
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    .line 99
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$1;

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;F)V

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->iterateAndDo(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$CubicAction;)V

    .line 107
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePathRecreate()V

    .line 108
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    if-eqz p1, :cond_27

    invoke-interface {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;->pathChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_27
    return-void
.end method

.method public selectMe()V
    .registers 2

    .line 303
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->tail:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    return-void
.end method

.method public selectPoint(FFF)Z
    .registers 8

    const/high16 v0, 0x40400000    # 3.0f

    .line 218
    invoke-static {p3, v0}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 220
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getFirst()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$100(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object v0

    :goto_c
    if-eqz v0, :cond_3c

    .line 222
    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    sub-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    div-float/2addr v2, p3

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_39

    iget v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    sub-float/2addr v1, p2

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    div-float/2addr v2, p3

    mul-float/2addr v2, v3

    cmpg-float v1, v1, v2

    if-gtz v1, :cond_39

    .line 223
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    .line 224
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    if-eqz p1, :cond_37

    invoke-interface {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;->pathChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_37
    const/4 p1, 0x1

    return p1

    .line 227
    :cond_39
    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    goto :goto_c

    :cond_3c
    const/4 p1, 0x0

    return p1
.end method

.method public setDragTarget(FFF)V
    .registers 8

    .line 313
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v0, :cond_5

    return-void

    .line 314
    :cond_5
    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    const/high16 v1, 0x40400000    # 3.0f

    .line 315
    invoke-static {p3, v1}, Ljava/lang/Math;->min(FF)F

    move-result p3

    .line 316
    iget v1, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, p1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    div-float/2addr v2, p3

    const/high16 v3, 0x40000000    # 2.0f

    mul-float/2addr v2, v3

    cmpg-float v1, v1, v2

    if-gez v1, :cond_3d

    iget v0, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v0, p2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->pointRad:F

    div-float/2addr v1, p3

    mul-float/2addr v1, v3

    cmpg-float p3, v0, v1

    if-gez p3, :cond_3d

    .line 317
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->currP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    return-void

    .line 319
    :cond_3d
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->prev:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    const/4 v0, 0x0

    if-nez p3, :cond_4b

    iget-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz p3, :cond_49

    goto :goto_4b

    :cond_49
    move-object p3, v0

    goto :goto_58

    :cond_4b
    :goto_4b
    new-instance p3, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    invoke-direct {p3, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 320
    :goto_58
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    if-nez v1, :cond_74

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    if-eqz v1, :cond_85

    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->root:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    goto :goto_85

    :cond_74
    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->selected:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->next:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    :cond_85
    :goto_85
    if-nez p3, :cond_8e

    if-nez v0, :cond_8e

    .line 322
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->currP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    return-void

    :cond_8e
    if-nez p3, :cond_95

    .line 324
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->nextP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    return-void

    :cond_95
    if-nez v0, :cond_9c

    .line 326
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->prevP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    return-void

    .line 328
    :cond_9c
    iget v1, p3, Landroid/graphics/PointF;->x:F

    iget p3, p3, Landroid/graphics/PointF;->y:F

    invoke-static {v1, p3, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(FFFF)F

    move-result p3

    iget v1, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-static {v1, v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(FFFF)F

    move-result p1

    cmpg-float p1, p3, p1

    if-gez p1, :cond_b3

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->prevP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    goto :goto_b5

    :cond_b3
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->nextP:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    :goto_b5
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    return-void
.end method

.method public setDragTarget(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;)V
    .registers 2

    .line 310
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->currDrag:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    return-void
.end method

.method public setDragWhole()V
    .registers 2

    .line 308
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;->whole:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->setDragTarget(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$DragTarget;)V

    return-void
.end method

.method setStyleForMask()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
    .registers 5

    .line 204
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v2

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_width(I)V

    .line 205
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const v2, -0xbbbbbc

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setStroke_color(I)V

    .line 206
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    const/4 v2, -0x1

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->setFill_color(I)V

    const/4 v0, 0x0

    .line 207
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    const/16 v0, 0xff

    .line 208
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    .line 209
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    return-object p0
.end method

.method setStyleFromBundle(Landroid/os/Bundle;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;
    .registers 3

    .line 197
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fromBundle(Landroid/os/Bundle;)V

    .line 198
    const-string v0, "Kzd2"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    .line 199
    const-string v0, "Qs16"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    .line 200
    const-string v0, "lAc1"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->stringToBool(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    return-object p0
.end method

.method styleToBundle()Landroid/os/Bundle;
    .registers 4

    .line 190
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    .line 191
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->boolToString(Z)Ljava/lang/String;

    move-result-object v1

    const-string v2, "lAc1"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 192
    const-string v1, "Kzd2"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->fillAlpha:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 193
    const-string v1, "Qs16"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->strokeAlpha:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method

.method public updatePath()V
    .registers 12

    .line 447
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->count()I

    move-result v0

    const/4 v1, 0x2

    const/4 v2, 0x0

    if-ge v0, v1, :cond_c

    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->closedContour:Z

    .line 448
    :cond_c
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    if-eqz v0, :cond_14

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatePathRecreate()V

    goto :goto_45

    .line 450
    :cond_14
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_45

    .line 451
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->actions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->getLast()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;->access$900(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToList;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;

    move-result-object v0

    .line 452
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    invoke-virtual {v1}, Landroid/graphics/Path;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_34

    .line 453
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-virtual {v1, v3, v0}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_45

    .line 455
    :cond_34
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->path:Landroid/graphics/Path;

    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x1:F

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y1:F

    iget v7, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x2:F

    iget v8, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y2:F

    iget v9, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->x3:F

    iget v10, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$cubicToElement;->y3:F

    invoke-virtual/range {v4 .. v10}, Landroid/graphics/Path;->cubicTo(FFFFFF)V

    .line 459
    :cond_45
    :goto_45
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->needRecreate:Z

    const/4 v0, 0x0

    .line 460
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->center:Landroid/graphics/PointF;

    const/4 v0, 0x1

    .line 461
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->updatedGeometry:Z

    .line 462
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;->listener:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;

    if-eqz v0, :cond_54

    invoke-interface {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier$OnBezierListener;->pathChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/customBezier;)V

    :cond_54
    return-void
.end method
