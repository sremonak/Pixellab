.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;
.super Landroid/widget/RelativeLayout;
.source "gradientTool_slider.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;
    }
.end annotation


# static fields
.field static final handleHDp:I = 0xf

.field static final handleWDp:I = 0x1a


# instance fields
.field backgroundCheckers:Landroid/graphics/drawable/Drawable;

.field bgGradient:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;

.field private colorHandles:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;",
            ">;"
        }
    .end annotation
.end field

.field colors:[I

.field private gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

.field final gridSquare:I

.field final handleH:I

.field final handleW:I

.field lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

.field pnGridBlack:Landroid/graphics/Paint;

.field pnGridWhite:Landroid/graphics/Paint;

.field positions:[F

.field private sliderControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 152
    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/16 p1, 0x1a

    .line 39
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->handleW:I

    const/16 p1, 0xf

    .line 40
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->handleH:I

    const/4 p1, 0x5

    .line 41
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gridSquare:I

    const/4 p1, 0x0

    .line 44
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    .line 46
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    .line 48
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    .line 153
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->pnGridBlack:Landroid/graphics/Paint;

    .line 154
    const-string v0, "#bdbdbd"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 155
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->pnGridWhite:Landroid/graphics/Paint;

    const/4 p2, -0x1

    .line 156
    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 157
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->bgGradient:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;

    .line 158
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 159
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f08010f

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;
    .registers 1

    .line 36
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    return-object p0
.end method


# virtual methods
.method public addNewColor()V
    .registers 12

    .line 239
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v0, :cond_9f

    .line 240
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v0

    .line 241
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getColor()I

    move-result v1

    const/16 v2, 0x1f4

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-gt v0, v2, :cond_16

    move v2, v3

    goto :goto_17

    :cond_16
    move v2, v4

    :goto_17
    if-eqz v2, :cond_1c

    const/16 v5, 0x3e8

    goto :goto_1d

    :cond_1c
    move v5, v4

    :goto_1d
    sub-int v6, v5, v0

    .line 246
    invoke-static {v6}, Ljava/lang/Math;->abs(I)I

    move-result v6

    .line 247
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getChildCount()I

    move-result v7

    if-eqz v2, :cond_5e

    move v2, v4

    move v8, v6

    move v6, v5

    move v5, v2

    :goto_2d
    if-ge v4, v7, :cond_93

    .line 251
    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    .line 252
    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v10

    if-le v10, v0, :cond_5b

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v10

    sub-int/2addr v10, v0

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    if-gt v10, v8, :cond_5b

    .line 253
    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v2

    .line 254
    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v5

    sub-int/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    .line 256
    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getColor()I

    move-result v6

    move v8, v5

    move v5, v6

    move v6, v2

    move v2, v3

    :cond_5b
    add-int/lit8 v4, v4, 0x1

    goto :goto_2d

    :cond_5e
    move v2, v4

    move v8, v6

    move v6, v5

    move v5, v2

    :goto_62
    if-ge v4, v7, :cond_93

    .line 262
    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getChildAt(I)Landroid/view/View;

    move-result-object v9

    check-cast v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    .line 263
    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v10

    if-ge v10, v0, :cond_90

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v10

    sub-int/2addr v10, v0

    invoke-static {v10}, Ljava/lang/Math;->abs(I)I

    move-result v10

    if-gt v10, v8, :cond_90

    .line 264
    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v2

    .line 265
    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v5

    sub-int/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    .line 267
    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getColor()I

    move-result v6

    move v8, v5

    move v5, v6

    move v6, v2

    move v2, v3

    :cond_90
    add-int/lit8 v4, v4, 0x1

    goto :goto_62

    :cond_93
    add-int/2addr v6, v0

    .line 271
    div-int/lit8 v6, v6, 0x2

    if-eqz v2, :cond_9c

    .line 272
    invoke-virtual {p0, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->averageTwoColors(II)I

    move-result v1

    :cond_9c
    invoke-virtual {p0, v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->addNewColor(II)V

    :cond_9f
    return-void
.end method

.method addNewColor(II)V
    .registers 10

    .line 193
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getHeight()I

    move-result v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    move v2, p1

    move v3, p2

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;-><init>(Landroid/content/Context;IIIILandroid/graphics/drawable/Drawable;)V

    .line 194
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/4 p2, 0x0

    .line 195
    iput p2, p1, Landroid/widget/RelativeLayout$LayoutParams;->topMargin:I

    .line 198
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getWidth()I

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->handleW:I

    sub-int/2addr v1, v2

    mul-int/2addr v1, v3

    int-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    float-to-int v1, v1

    iput v1, p1, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    const/16 v1, -0xfa

    .line 199
    iput v1, p1, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 200
    iput v1, p1, Landroid/widget/RelativeLayout$LayoutParams;->bottomMargin:I

    .line 201
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v1, :cond_3a

    .line 202
    invoke-virtual {v1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    .line 204
    :cond_3a
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    .line 205
    invoke-virtual {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setTouchListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle$OnHandleTouchListener;)V

    .line 206
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 207
    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 208
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientChanged()V

    return-void
.end method

.method averageTwoColors(II)I
    .registers 7

    .line 276
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    invoke-static {p2}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    add-int/2addr v0, v1

    div-int/lit8 v0, v0, 0x2

    .line 277
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v1

    invoke-static {p2}, Landroid/graphics/Color;->red(I)I

    move-result v2

    add-int/2addr v1, v2

    div-int/lit8 v1, v1, 0x2

    .line 278
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v2

    invoke-static {p2}, Landroid/graphics/Color;->green(I)I

    move-result v3

    add-int/2addr v2, v3

    div-int/lit8 v2, v2, 0x2

    .line 279
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    invoke-static {p2}, Landroid/graphics/Color;->blue(I)I

    move-result p2

    add-int/2addr p1, p2

    div-int/lit8 p1, p1, 0x2

    .line 276
    invoke-static {v0, v1, v2, p1}, Landroid/graphics/Color;->argb(IIII)I

    move-result p1

    return p1
.end method

.method public connectControls(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->sliderControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    return-void
.end method

.method public connectPreview(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;)V
    .registers 2

    .line 85
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    return-void
.end method

.method dpToPixels(I)I
    .registers 4

    .line 179
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 180
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method drawGrid(Landroid/graphics/Rect;Landroid/graphics/Canvas;)V
    .registers 13

    const/4 v0, 0x0

    move v1, v0

    .line 164
    :goto_2
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gridSquare:I

    mul-int/2addr v2, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-ge v2, v3, :cond_4e

    move v2, v0

    .line 165
    :goto_c
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gridSquare:I

    mul-int/2addr v3, v2

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v4

    if-ge v3, v4, :cond_4b

    .line 167
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gridSquare:I

    mul-int v4, v2, v3

    mul-int v5, v1, v3

    add-int/2addr v3, v4

    .line 169
    iget v6, p1, Landroid/graphics/Rect;->right:I

    invoke-static {v3, v6}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 170
    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gridSquare:I

    add-int/2addr v6, v5

    iget v7, p1, Landroid/graphics/Rect;->bottom:I

    invoke-static {v6, v7}, Ljava/lang/Math;->min(II)I

    move-result v6

    .line 171
    rem-int/lit8 v7, v2, 0x2

    const/4 v8, 0x1

    if-nez v7, :cond_32

    move v7, v8

    goto :goto_33

    :cond_32
    move v7, v0

    .line 172
    :goto_33
    rem-int/lit8 v9, v1, 0x2

    if-nez v9, :cond_38

    goto :goto_39

    :cond_38
    move v8, v0

    .line 173
    :goto_39
    new-instance v9, Landroid/graphics/Rect;

    invoke-direct {v9, v4, v5, v3, v6}, Landroid/graphics/Rect;-><init>(IIII)V

    if-ne v7, v8, :cond_43

    .line 174
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->pnGridBlack:Landroid/graphics/Paint;

    goto :goto_45

    :cond_43
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->pnGridWhite:Landroid/graphics/Paint;

    :goto_45
    invoke-virtual {p2, v9, v3}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/Rect;Landroid/graphics/Paint;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_4b
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_4e
    return-void
.end method

.method public flipPositions()V
    .registers 7

    .line 70
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v0, :cond_42

    .line 71
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    .line 72
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    check-cast v2, Landroid/widget/RelativeLayout$LayoutParams;

    .line 73
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v3

    rsub-int v3, v3, 0x3e8

    .line 74
    invoke-virtual {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setPosition(I)V

    .line 75
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getWidth()I

    move-result v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->handleW:I

    sub-int/2addr v4, v5

    mul-int/2addr v4, v3

    int-to-float v3, v4

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v3, v4

    float-to-int v3, v3

    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    const/16 v3, -0xfa

    .line 76
    iput v3, v2, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 77
    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_a

    .line 79
    :cond_3c
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->requestLayout()V

    .line 80
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientChanged()V

    :cond_42
    return-void
.end method

.method gradientChanged()V
    .registers 6

    .line 223
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 224
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    .line 225
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    .line 227
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_20
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    .line 228
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getColor()I

    move-result v4

    aput v4, v3, v1

    .line 229
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v2, v4

    aput v2, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_20

    .line 232
    :cond_43
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->bgGradient:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->updateGradient([I[F)V

    .line 233
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->sliderControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    if-eqz v0, :cond_53

    .line 234
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->selectionChanged()V

    .line 236
    :cond_53
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientDoneEditing()V

    return-void
.end method

.method gradientColorsChanged()V
    .registers 6

    .line 211
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [I

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    .line 212
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    new-array v0, v0, [F

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    .line 214
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    :goto_1b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    .line 215
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getColor()I

    move-result v4

    aput v4, v3, v1

    .line 216
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x447a0000    # 1000.0f

    div-float/2addr v2, v4

    aput v2, v3, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1b

    .line 219
    :cond_3e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->bgGradient:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$backgroundDrawableHolder;->updateGradient([I[F)V

    .line 220
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientDoneEditing()V

    return-void
.end method

.method public gradientDoneEditing()V
    .registers 4

    .line 58
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    if-eqz v0, :cond_15

    .line 59
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colors:[I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->positions:[F

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->setColors([I[F)V

    .line 60
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->post(Ljava/lang/Runnable;)Z

    :cond_15
    return-void
.end method

.method public initializeColors([I[F)V
    .registers 4

    .line 89
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$2;

    invoke-direct {v0, p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;[I[F)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onHandleDoneEvent()V
    .registers 1

    return-void
.end method

.method public onHandleMoveEvent()V
    .registers 1

    .line 345
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientChanged()V

    return-void
.end method

.method public onHandleTouchEvent(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;)V
    .registers 4

    if-eqz p1, :cond_1d

    .line 330
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v0, :cond_a

    const/4 v1, 0x0

    .line 331
    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    :cond_a
    const/4 v0, 0x1

    .line 333
    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    .line 334
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    .line 335
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->bringToFront()V

    .line 336
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->requestLayout()V

    .line 337
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->sliderControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    if-eqz p1, :cond_1d

    .line 338
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->selectionChanged()V

    :cond_1d
    return-void
.end method

.method public removeCurrentColor()V
    .registers 3

    .line 353
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getChildCount()I

    move-result v0

    const/4 v1, 0x2

    if-le v0, v1, :cond_2f

    .line 354
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 355
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->removeView(Landroid/view/View;)V

    .line 356
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getChildCount()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    .line 357
    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    .line 358
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->bringToFront()V

    .line 359
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->requestLayout()V

    .line 360
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->gradientChanged()V

    :cond_2f
    return-void
.end method

.method selectLeft()V
    .registers 7

    .line 305
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v0, :cond_58

    .line 308
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v0

    .line 309
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/16 v2, 0x3e9

    const/4 v3, 0x0

    :cond_11
    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    .line 310
    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v5

    if-ge v5, v0, :cond_11

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v5

    sub-int/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-gt v5, v2, :cond_11

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eq v4, v5, :cond_11

    .line 311
    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    move-object v3, v4

    goto :goto_11

    :cond_3d
    if-eqz v3, :cond_58

    .line 316
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    const/4 v0, 0x1

    .line 317
    invoke-virtual {v3, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    .line 318
    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    .line 319
    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->bringToFront()V

    .line 320
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->requestLayout()V

    .line 321
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->sliderControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    if-eqz v0, :cond_58

    .line 322
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->selectionChanged()V

    :cond_58
    return-void
.end method

.method selectRight()V
    .registers 7

    .line 282
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v0, :cond_58

    .line 285
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v0

    .line 286
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->colorHandles:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/16 v2, 0x3e9

    const/4 v3, 0x0

    :cond_11
    :goto_11
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    .line 287
    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v5

    if-le v5, v0, :cond_11

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v5

    sub-int/2addr v5, v0

    invoke-static {v5}, Ljava/lang/Math;->abs(I)I

    move-result v5

    if-gt v5, v2, :cond_11

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eq v4, v5, :cond_11

    .line 288
    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getPosition()I

    move-result v2

    sub-int/2addr v2, v0

    invoke-static {v2}, Ljava/lang/Math;->abs(I)I

    move-result v2

    move-object v3, v4

    goto :goto_11

    :cond_3d
    if-eqz v3, :cond_58

    .line 293
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    const/4 v0, 0x1

    .line 294
    invoke-virtual {v3, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->toggleSelect(Z)V

    .line 295
    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    .line 296
    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->bringToFront()V

    .line 297
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->requestLayout()V

    .line 298
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->sliderControls:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;

    if-eqz v0, :cond_58

    .line 299
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_controls;->selectionChanged()V

    :cond_58
    return-void
.end method

.method setCurrentColorPosition(I)V
    .registers 5

    .line 183
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    if-eqz v0, :cond_2a

    .line 184
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout$LayoutParams;

    .line 185
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {v1, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setPosition(I)V

    .line 186
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->getWidth()I

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->handleW:I

    sub-int/2addr v1, v2

    mul-int/2addr v1, p1

    int-to-float p1, v1

    const/high16 v1, 0x447a0000    # 1000.0f

    div-float/2addr p1, v1

    float-to-int p1, p1

    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->leftMargin:I

    const/16 p1, -0xfa

    .line 187
    iput p1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 188
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->lastSelectedHandle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorHandle;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    .line 189
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_slider;->requestLayout()V

    :cond_2a
    return-void
.end method
