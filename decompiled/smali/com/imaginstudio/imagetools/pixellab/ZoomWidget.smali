.class public Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;
.super Landroid/view/View;
.source "ZoomWidget.java"

# interfaces
.implements Landroid/view/ScaleGestureDetector$OnScaleGestureListener;
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;,
        Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;
    }
.end annotation


# static fields
.field private static final MAX_ZOOM:F = 5.0f

.field private static final MIN_ZOOM:F = 1.0f

.field private static final TAG:Ljava/lang/String; = "ZoomLayout"


# instance fields
.field private bounds:Landroid/graphics/RectF;

.field private child:Landroid/view/View;

.field private dx:F

.field private dy:F

.field horScroll:Landroid/graphics/RectF;

.field horScrollArea:Landroid/graphics/RectF;

.field private lastScaleFactor:F

.field listeners:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;",
            ">;"
        }
    .end annotation
.end field

.field private mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

.field pntBg:Landroid/graphics/Paint;

.field private prevDx:F

.field private prevDy:F

.field previewQuadrant:I

.field private scale:F

.field scaleDetector:Landroid/view/ScaleGestureDetector;

.field final scrollBarPadding:F

.field final scrollBarWidth:F

.field scrollPaint:Landroid/graphics/Paint;

.field scrollPaintBorder:Landroid/graphics/Paint;

.field private startX:F

.field private startY:F

.field private toNotify:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

.field verScroll:Landroid/graphics/RectF;

.field verScrollArea:Landroid/graphics/RectF;

.field zoomEnabled:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 102
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 33
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child:Landroid/view/View;

    const/4 v1, 0x0

    .line 34
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    .line 35
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    const/16 v0, 0xa

    .line 40
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    const/4 v0, 0x4

    .line 41
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->listeners:Ljava/util/ArrayList;

    .line 81
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->NONE:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    const/high16 v0, 0x3f800000    # 1.0f

    .line 82
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/4 v0, 0x0

    .line 83
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    const/4 v1, 0x3

    .line 85
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->previewQuadrant:I

    .line 92
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startX:F

    .line 93
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startY:F

    .line 96
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    .line 97
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    .line 98
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    .line 99
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    .line 103
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 107
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 33
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child:Landroid/view/View;

    const/4 v0, 0x0

    .line 34
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    .line 35
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    const/16 p2, 0xa

    .line 40
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    const/4 p2, 0x4

    .line 41
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    .line 47
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->listeners:Ljava/util/ArrayList;

    .line 81
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->NONE:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    const/high16 p2, 0x3f800000    # 1.0f

    .line 82
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/4 p2, 0x0

    .line 83
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    const/4 v0, 0x3

    .line 85
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->previewQuadrant:I

    .line 92
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startX:F

    .line 93
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startY:F

    .line 96
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    .line 97
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    .line 98
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    .line 99
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    .line 108
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->init(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    .line 112
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    .line 33
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child:Landroid/view/View;

    const/4 p3, 0x0

    .line 34
    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    .line 35
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    const/16 p2, 0xa

    .line 40
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    const/4 p2, 0x4

    .line 41
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    .line 47
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->listeners:Ljava/util/ArrayList;

    .line 81
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->NONE:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    const/high16 p2, 0x3f800000    # 1.0f

    .line 82
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/4 p2, 0x0

    .line 83
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    const/4 p3, 0x3

    .line 85
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->previewQuadrant:I

    .line 92
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startX:F

    .line 93
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startY:F

    .line 96
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    .line 97
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    .line 98
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    .line 99
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    .line 113
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->init(Landroid/content/Context;)V

    return-void
.end method

.method private applyScaleAndTranslation()V
    .registers 3

    .line 299
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleX(F)V

    .line 300
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setScaleY(F)V

    .line 301
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationX(F)V

    .line 302
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    invoke-virtual {v0, v1}, Landroid/view/View;->setTranslationY(F)V

    .line 303
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->invalidate()V

    return-void
.end method

.method private child()Landroid/view/View;
    .registers 2

    .line 306
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child:Landroid/view/View;

    return-object v0
.end method

.method private init(Landroid/content/Context;)V
    .registers 5

    .line 116
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->pntBg:Landroid/graphics/Paint;

    const/high16 v2, -0x1000000

    .line 118
    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 119
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->pntBg:Landroid/graphics/Paint;

    const/16 v2, 0x64

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 121
    new-instance v0, Landroid/view/ScaleGestureDetector;

    invoke-direct {v0, p1, p0}, Landroid/view/ScaleGestureDetector;-><init>(Landroid/content/Context;Landroid/view/ScaleGestureDetector$OnScaleGestureListener;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scaleDetector:Landroid/view/ScaleGestureDetector;

    .line 123
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaint:Landroid/graphics/Paint;

    .line 124
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaintBorder:Landroid/graphics/Paint;

    .line 125
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaint:Landroid/graphics/Paint;

    const-string v0, "#a6a6a6"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 126
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaintBorder:Landroid/graphics/Paint;

    const-string v0, "#69222222"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 127
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaintBorder:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 128
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaintBorder:Landroid/graphics/Paint;

    const/4 v0, 0x2

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 129
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    .line 130
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    .line 131
    invoke-virtual {p0, p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private notifyScaleChanged()V
    .registers 4

    .line 285
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;

    .line 286
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-interface {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;->zoomChanged(F)V

    goto :goto_6

    .line 288
    :cond_18
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->toNotify:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    if-eqz v0, :cond_21

    .line 289
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->updateZoom(F)V

    :cond_21
    return-void
.end method

.method private setPreviewQuadrant(FF)Z
    .registers 6

    .line 258
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->previewQuadrant:I

    .line 259
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    cmpl-float p1, p1, v1

    const/4 v1, 0x1

    if-lez p1, :cond_1d

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v2

    cmpl-float p1, p2, p1

    if-lez p1, :cond_1b

    move p1, v1

    goto :goto_2a

    :cond_1b
    const/4 p1, 0x4

    goto :goto_2a

    :cond_1d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getHeight()I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p1, v2

    cmpl-float p1, p2, p1

    if-lez p1, :cond_29

    const/4 p1, 0x2

    goto :goto_2a

    :cond_29
    const/4 p1, 0x3

    :goto_2a
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->previewQuadrant:I

    if-eq v0, p1, :cond_2f

    return v1

    :cond_2f
    const/4 p1, 0x0

    return p1
.end method


# virtual methods
.method public addListener(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;)V
    .registers 3

    .line 50
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->listeners:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method dpToPixels(I)F
    .registers 4

    .line 312
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 313
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    return p1
.end method

.method drawScrollBars(Landroid/graphics/Canvas;)V
    .registers 8

    .line 164
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_d5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    if-nez v0, :cond_a

    goto/16 :goto_d5

    .line 168
    :cond_a
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    invoke-virtual {v1, v0}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 169
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 170
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->bottom:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 171
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->right:F

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v1, v2

    iput v1, v0, Landroid/graphics/RectF;->right:F

    .line 173
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    if-lez v0, :cond_b9

    .line 174
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    sub-float/2addr v1, v2

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Landroid/graphics/RectF;->offset(FF)V

    .line 175
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    int-to-float v1, v1

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v1, v3

    sub-float/2addr v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    mul-float/2addr v0, v3

    .line 176
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->height()F

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->height()F

    move-result v4

    sub-float/2addr v3, v4

    div-float/2addr v3, v1

    div-float/2addr v3, v0

    const/high16 v0, -0x40800000    # -1.0f

    mul-float/2addr v3, v0

    .line 177
    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    mul-float/2addr v3, v4

    .line 178
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    invoke-virtual {v4, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    .line 180
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    sub-float/2addr v4, v5

    invoke-virtual {v3, v4, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 181
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v3

    invoke-virtual {v3}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v4

    invoke-virtual {v4}, Landroid/view/View;->getWidth()I

    move-result v4

    int-to-float v4, v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v4, v5

    sub-float/2addr v3, v4

    div-float/2addr v3, v1

    mul-float/2addr v3, v5

    .line 182
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    sub-float/2addr v4, v5

    div-float/2addr v4, v1

    div-float/2addr v4, v3

    mul-float/2addr v4, v0

    .line 183
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    mul-float/2addr v4, v0

    .line 184
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    invoke-virtual {v0, v4, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 187
    :cond_b9
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaintBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 188
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScroll:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 189
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaintBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 190
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScroll:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_d5
    :goto_d5
    return-void
.end method

.method public getViewOrigin()Landroid/graphics/PointF;
    .registers 7

    .line 320
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x40000000    # 2.0f

    div-float/2addr v0, v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, v1

    add-float/2addr v2, v3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->inRange(FFF)F

    move-result v0

    .line 321
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, v1

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v1

    add-float/2addr v4, v5

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v4, v1

    sub-float/2addr v2, v4

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0, v2, v3, v1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->inRange(FFF)F

    move-result v1

    .line 322
    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2, v0, v1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v2
.end method

.method public getZoomFactor()F
    .registers 2

    .line 89
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    return v0
.end method

.method inRange(FFF)F
    .registers 4

    .line 316
    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p1, p3}, Ljava/lang/Math;->min(FF)F

    move-result p1

    return p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 3

    .line 157
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 158
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    if-eqz v0, :cond_e

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    if-eqz v0, :cond_e

    .line 159
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->drawScrollBars(Landroid/graphics/Canvas;)V

    :cond_e
    return-void
.end method

.method public onScale(Landroid/view/ScaleGestureDetector;)Z
    .registers 5

    .line 271
    invoke-virtual {p1}, Landroid/view/ScaleGestureDetector;->getScaleFactor()F

    move-result p1

    .line 272
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "onScale"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ZoomLayout"

    invoke-static {v1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    .line 273
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_30

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result v0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    invoke-static {v2}, Ljava/lang/Math;->signum(F)F

    move-result v2

    cmpl-float v0, v0, v2

    if-nez v0, :cond_2d

    goto :goto_30

    .line 279
    :cond_2d
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    goto :goto_48

    .line 274
    :cond_30
    :goto_30
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    mul-float/2addr v0, p1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/high16 v1, 0x40a00000    # 5.0f

    .line 275
    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    .line 276
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->notifyScaleChanged()V

    .line 277
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->lastScaleFactor:F

    :goto_48
    const/4 p1, 0x1

    return p1
.end method

.method public onScaleBegin(Landroid/view/ScaleGestureDetector;)Z
    .registers 3

    .line 265
    const-string p1, "ZoomLayout"

    const-string v0, "onScaleBegin"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    const/4 p1, 0x1

    return p1
.end method

.method public onScaleEnd(Landroid/view/ScaleGestureDetector;)V
    .registers 3

    .line 295
    const-string p1, "ZoomLayout"

    const-string v0, "onScaleEnd"

    invoke-static {p1, v0}, Landroid/util/Log;->i(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 7

    .line 136
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 137
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    if-nez p3, :cond_e

    .line 138
    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    .line 140
    :cond_e
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    if-nez p3, :cond_19

    .line 141
    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    .line 143
    :cond_19
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    if-nez p3, :cond_24

    .line 144
    new-instance p3, Landroid/graphics/RectF;

    invoke-direct {p3}, Landroid/graphics/RectF;-><init>()V

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    .line 146
    :cond_24
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->bounds:Landroid/graphics/RectF;

    int-to-float p1, p1

    int-to-float p2, p2

    const/4 p4, 0x0

    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 147
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getHeight()I

    move-result p2

    int-to-float p2, p2

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    sub-float/2addr p2, p3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getWidth()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, p4, p2, p3, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 148
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    const/high16 v0, 0x40000000    # 2.0f

    mul-float/2addr p3, v0

    add-float/2addr p2, p3

    invoke-virtual {p1, p2, p4}, Landroid/graphics/RectF;->inset(FF)V

    .line 149
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->horScrollArea:Landroid/graphics/RectF;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    neg-float p2, p2

    invoke-virtual {p1, p4, p2}, Landroid/graphics/RectF;->offset(FF)V

    .line 151
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getWidth()I

    move-result p2

    int-to-float p2, p2

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    sub-float/2addr p2, p3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getWidth()I

    move-result p3

    int-to-float p3, p3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, p2, p4, p3, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 152
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarWidth:F

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    mul-float/2addr p3, v0

    add-float/2addr p2, p3

    invoke-virtual {p1, p4, p2}, Landroid/graphics/RectF;->inset(FF)V

    .line 153
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->verScrollArea:Landroid/graphics/RectF;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scrollBarPadding:F

    neg-float p2, p2

    invoke-virtual {p1, p2, p4}, Landroid/graphics/RectF;->offset(FF)V

    return-void
.end method

.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 7

    .line 326
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    if-eqz p1, :cond_ef

    .line 328
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    const/high16 v0, 0x3f800000    # 1.0f

    const/4 v1, 0x1

    if-eqz p1, :cond_54

    if-eq p1, v1, :cond_47

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2e

    const/4 v2, 0x5

    if-eq p1, v2, :cond_18

    goto :goto_81

    .line 346
    :cond_18
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->ZOOM:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    .line 347
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-direct {p0, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setPreviewQuadrant(FF)Z

    move-result p1

    if-eqz p1, :cond_81

    .line 348
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->invalidate()V

    goto :goto_81

    .line 340
    :cond_2e
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->DRAG:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    if-ne p1, v2, :cond_81

    .line 341
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startX:F

    sub-float/2addr p1, v2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    .line 342
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startY:F

    sub-float/2addr p1, v2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    goto :goto_81

    .line 355
    :cond_47
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->NONE:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    .line 356
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    .line 357
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    goto :goto_81

    .line 330
    :cond_54
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    cmpl-float p1, p1, v0

    if-lez p1, :cond_70

    .line 331
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->DRAG:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    .line 332
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    sub-float/2addr p1, v2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startX:F

    .line 333
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    sub-float/2addr p1, v2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->startY:F

    .line 335
    :cond_70
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-direct {p0, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setPreviewQuadrant(FF)Z

    move-result p1

    if-eqz p1, :cond_81

    .line 336
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->invalidate()V

    .line 361
    :cond_81
    :goto_81
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scaleDetector:Landroid/view/ScaleGestureDetector;

    invoke-virtual {p1, p2}, Landroid/view/ScaleGestureDetector;->onTouchEvent(Landroid/view/MotionEvent;)Z

    .line 363
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->DRAG:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    if-ne p1, p2, :cond_92

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    cmpl-float p1, p1, v0

    if-gez p1, :cond_98

    :cond_92
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->mode:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;->ZOOM:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$Mode;

    if-ne p1, p2, :cond_ee

    .line 364
    :cond_98
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    invoke-interface {p1, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 366
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getWidth()I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object p2

    invoke-virtual {p2}, Landroid/view/View;->getWidth()I

    move-result p2

    int-to-float p2, p2

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr p2, v0

    sub-float/2addr p1, p2

    const/high16 p2, 0x40000000    # 2.0f

    div-float/2addr p1, p2

    mul-float/2addr p1, v0

    .line 367
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/View;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    div-float/2addr v2, v3

    sub-float/2addr v0, v2

    div-float/2addr v0, p2

    mul-float/2addr v0, v3

    .line 369
    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    neg-float v2, p1

    invoke-static {p2, v2}, Ljava/lang/Math;->max(FF)F

    move-result p2

    invoke-static {p2, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    .line 370
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    neg-float p2, v0

    invoke-static {p1, p2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    .line 372
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->applyScaleAndTranslation()V

    :cond_ee
    return v1

    :cond_ef
    const/4 p1, 0x0

    return p1
.end method

.method public resetZoom(Z)V
    .registers 5

    .line 222
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    const/high16 v1, 0x3f800000    # 1.0f

    cmpl-float v0, v0, v1

    const/4 v2, 0x0

    if-nez v0, :cond_15

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_15

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    cmpl-float v0, v0, v2

    if-eqz v0, :cond_61

    .line 223
    :cond_15
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    .line 224
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->notifyScaleChanged()V

    .line 225
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    .line 226
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    .line 227
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    .line 228
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    .line 229
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$2;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    .line 249
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Landroid/view/animation/AccelerateDecelerateInterpolator;

    invoke-direct {v1}, Landroid/view/animation/AccelerateDecelerateInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_61
    if-eqz p1, :cond_67

    const/4 p1, 0x0

    .line 252
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->toggleZoom(Z)V

    :cond_67
    return-void
.end method

.method public setChild(Landroid/view/View;)V
    .registers 2

    .line 309
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child:Landroid/view/View;

    return-void
.end method

.method public setNotifyOnChange(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;)V
    .registers 2

    .line 69
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->toNotify:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    return-void
.end method

.method public setZoomLevel(F)V
    .registers 4

    .line 193
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    .line 194
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->notifyScaleChanged()V

    .line 195
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDx:F

    .line 196
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->prevDy:F

    const/4 p1, 0x0

    .line 197
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    .line 198
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    .line 199
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->child()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    .line 219
    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dx:F

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->dy:F

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->scale:F

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    new-instance v0, Landroid/view/animation/AccelerateInterpolator;

    invoke-direct {v0}, Landroid/view/animation/AccelerateInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public toggleZoom(Z)V
    .registers 3

    .line 58
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    .line 59
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    if-eq p1, v0, :cond_10

    .line 61
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->toNotify:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    if-eqz v0, :cond_d

    .line 62
    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->setZoomOn(Z)V

    .line 64
    :cond_d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->invalidate()V

    :cond_10
    return-void
.end method

.method public toggleZoom()Z
    .registers 2

    .line 54
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->toggleZoom(Z)V

    .line 55
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->zoomEnabled:Z

    return v0
.end method
