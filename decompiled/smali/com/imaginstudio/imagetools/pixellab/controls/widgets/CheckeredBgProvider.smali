.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;
.super Landroid/view/View;
.source "CheckeredBgProvider.java"


# instance fields
.field private backgroundCheckers:Landroid/graphics/drawable/Drawable;

.field private bounds:Landroid/graphics/Rect;

.field pntCheckers:Landroid/graphics/Paint;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 65
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 22
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->pntCheckers:Landroid/graphics/Paint;

    .line 66
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 70
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 22
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->pntCheckers:Landroid/graphics/Paint;

    .line 71
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->init()V

    return-void
.end method

.method static drawGrid(Landroid/graphics/Rect;Landroid/graphics/Canvas;ILandroid/graphics/Paint;)V
    .registers 15

    .line 42
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 43
    invoke-virtual {p1, p0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/Rect;)Z

    const/4 v1, -0x1

    .line 44
    invoke-virtual {p1, v1}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 45
    iget v1, p0, Landroid/graphics/Rect;->left:I

    int-to-float v1, v1

    iget v2, p0, Landroid/graphics/Rect;->top:I

    int-to-float v2, v2

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    const/4 v6, 0x0

    move v7, v6

    :goto_15
    mul-int v8, v7, p2

    .line 47
    invoke-virtual {p0}, Landroid/graphics/Rect;->height()I

    move-result v1

    if-ge v8, v1, :cond_4d

    move v9, v6

    :goto_1e
    mul-int v1, v9, p2

    .line 48
    invoke-virtual {p0}, Landroid/graphics/Rect;->width()I

    move-result v2

    if-ge v1, v2, :cond_4a

    add-int v2, v1, p2

    add-int v3, v8, p2

    .line 53
    rem-int/lit8 v4, v9, 0x2

    const/4 v5, 0x1

    if-nez v4, :cond_31

    move v4, v5

    goto :goto_32

    :cond_31
    move v4, v6

    :goto_32
    rem-int/lit8 v10, v7, 0x2

    if-nez v10, :cond_37

    goto :goto_38

    :cond_37
    move v5, v6

    :goto_38
    if-ne v4, v5, :cond_47

    int-to-float v1, v1

    int-to-float v4, v8

    int-to-float v2, v2

    int-to-float v3, v3

    move v0, v3

    move v3, v2

    move v2, v4

    move v4, v0

    move-object v0, p1

    move-object v5, p3

    .line 54
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_47
    add-int/lit8 v9, v9, 0x1

    goto :goto_1e

    :cond_4a
    add-int/lit8 v7, v7, 0x1

    goto :goto_15

    .line 58
    :cond_4d
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method


# virtual methods
.method init()V
    .registers 3

    .line 61
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f08010f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    .line 62
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->pntCheckers:Landroid/graphics/Paint;

    const-string v1, "#b1b1b1"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 4

    .line 33
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 34
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_17

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->bounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_17

    .line 35
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    .line 36
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_17
    return-void
.end method

.method public setBounds(Landroid/graphics/Rect;)V
    .registers 3

    if-eqz p1, :cond_c

    .line 26
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p1}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->bounds:Landroid/graphics/Rect;

    .line 27
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CheckeredBgProvider;->invalidate()V

    :cond_c
    return-void
.end method
