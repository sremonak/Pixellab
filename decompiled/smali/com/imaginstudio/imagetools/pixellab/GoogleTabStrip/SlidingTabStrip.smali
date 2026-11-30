.class Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;
.super Landroid/widget/LinearLayout;
.source "SlidingTabStrip.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip$SimpleTabColorizer;
    }
.end annotation


# static fields
.field private static final DEFAULT_BOTTOM_BORDER_COLOR_ALPHA:B = 0x26t

.field private static final DEFAULT_BOTTOM_BORDER_THICKNESS_DIPS:I = 0x0

.field private static final DEFAULT_SELECTED_INDICATOR_COLOR:I = -0xcc4a1b

.field private static final SELECTED_INDICATOR_THICKNESS_DIPS:I = 0x3


# instance fields
.field private final mBottomBorderPaint:Landroid/graphics/Paint;

.field private final mBottomBorderThickness:I

.field private mCustomTabColorizer:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$TabColorizer;

.field private final mDefaultBottomBorderColor:I

.field private final mDefaultTabColorizer:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip$SimpleTabColorizer;

.field private final mSelectedIndicatorPaint:Landroid/graphics/Paint;

.field private final mSelectedIndicatorThickness:I

.field private mSelectedPosition:I

.field private mSelectionOffset:F


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 40
    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 6

    .line 44
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    .line 45
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->setWillNotDraw(Z)V

    .line 47
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->density:F

    .line 49
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    .line 50
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    const v1, 0x1010030

    const/4 v2, 0x1

    invoke-virtual {p1, v1, v0, v2}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 51
    iget p1, v0, Landroid/util/TypedValue;->data:I

    const/16 v0, 0x26

    .line 53
    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->setColorAlpha(IB)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mDefaultBottomBorderColor:I

    .line 56
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip$SimpleTabColorizer;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip$SimpleTabColorizer;-><init>(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip$1;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mDefaultTabColorizer:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip$SimpleTabColorizer;

    const v1, -0xcc4a1b

    .line 57
    filled-new-array {v1}, [I

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip$SimpleTabColorizer;->setIndicatorColors([I)V

    const/4 v0, 0x0

    mul-float/2addr v0, p2

    float-to-int v0, v0

    .line 59
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mBottomBorderThickness:I

    .line 60
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mBottomBorderPaint:Landroid/graphics/Paint;

    .line 61
    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 p1, 0x40400000    # 3.0f

    mul-float/2addr p2, p1

    float-to-int p1, p2

    .line 63
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectedIndicatorThickness:I

    .line 64
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1}, Landroid/graphics/Paint;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectedIndicatorPaint:Landroid/graphics/Paint;

    return-void
.end method

.method private static blendColors(IIF)I
    .registers 7

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float/2addr v0, p2

    .line 139
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, p2

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 140
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, p2

    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v0

    add-float/2addr v2, v3

    .line 141
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float p0, p0

    mul-float/2addr p0, p2

    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    int-to-float p1, p1

    mul-float/2addr p1, v0

    add-float/2addr p0, p1

    float-to-int p1, v1

    float-to-int p2, v2

    float-to-int p0, p0

    .line 142
    invoke-static {p1, p2, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    return p0
.end method

.method private static setColorAlpha(IB)I
    .registers 4

    .line 128
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p1, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 20

    move-object/from16 v0, p0

    .line 87
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->getHeight()I

    move-result v1

    .line 88
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->getChildCount()I

    move-result v2

    .line 89
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mCustomTabColorizer:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$TabColorizer;

    if-eqz v3, :cond_f

    goto :goto_11

    .line 91
    :cond_f
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mDefaultTabColorizer:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip$SimpleTabColorizer;

    :goto_11
    if-lez v2, :cond_84

    .line 95
    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectedPosition:I

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 96
    invoke-virtual {v2}, Landroid/view/View;->getLeft()I

    move-result v4

    .line 97
    invoke-virtual {v2}, Landroid/view/View;->getRight()I

    move-result v2

    .line 98
    iget v5, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectedPosition:I

    invoke-interface {v3, v5}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$TabColorizer;->getIndicatorColor(I)I

    move-result v5

    .line 100
    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectionOffset:F

    const/4 v7, 0x0

    cmpl-float v6, v6, v7

    if-lez v6, :cond_70

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectedPosition:I

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->getChildCount()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    if-ge v6, v7, :cond_70

    .line 101
    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectedPosition:I

    add-int/lit8 v6, v6, 0x1

    invoke-interface {v3, v6}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$TabColorizer;->getIndicatorColor(I)I

    move-result v3

    if-eq v5, v3, :cond_49

    .line 103
    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectionOffset:F

    invoke-static {v3, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->blendColors(IIF)I

    move-result v3

    move v5, v3

    .line 107
    :cond_49
    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectedPosition:I

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    .line 108
    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectionOffset:F

    invoke-virtual {v3}, Landroid/view/View;->getLeft()I

    move-result v7

    int-to-float v7, v7

    mul-float/2addr v6, v7

    iget v7, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectionOffset:F

    const/high16 v8, 0x3f800000    # 1.0f

    sub-float v9, v8, v7

    int-to-float v4, v4

    mul-float/2addr v9, v4

    add-float/2addr v6, v9

    float-to-int v4, v6

    .line 110
    invoke-virtual {v3}, Landroid/view/View;->getRight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v7, v3

    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectionOffset:F

    sub-float/2addr v8, v3

    int-to-float v2, v2

    mul-float/2addr v8, v2

    add-float/2addr v7, v8

    float-to-int v2, v7

    .line 114
    :cond_70
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectedIndicatorPaint:Landroid/graphics/Paint;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v7, v4

    .line 116
    iget v3, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectedIndicatorThickness:I

    sub-int v3, v1, v3

    int-to-float v8, v3

    int-to-float v9, v2

    int-to-float v10, v1

    iget-object v11, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectedIndicatorPaint:Landroid/graphics/Paint;

    move-object/from16 v6, p1

    invoke-virtual/range {v6 .. v11}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 121
    :cond_84
    iget v2, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mBottomBorderThickness:I

    sub-int v2, v1, v2

    int-to-float v14, v2

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->getWidth()I

    move-result v2

    int-to-float v15, v2

    int-to-float v1, v1

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mBottomBorderPaint:Landroid/graphics/Paint;

    const/4 v13, 0x0

    move-object/from16 v12, p1

    move/from16 v16, v1

    move-object/from16 v17, v2

    invoke-virtual/range {v12 .. v17}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method onViewPagerPageChanged(IF)V
    .registers 3

    .line 80
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectedPosition:I

    .line 81
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mSelectionOffset:F

    .line 82
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->invalidate()V

    return-void
.end method

.method setCustomTabColorizer(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$TabColorizer;)V
    .registers 2

    .line 68
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mCustomTabColorizer:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$TabColorizer;

    .line 69
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->invalidate()V

    return-void
.end method

.method varargs setSelectedIndicatorColors([I)V
    .registers 3

    const/4 v0, 0x0

    .line 74
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mCustomTabColorizer:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$TabColorizer;

    .line 75
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->mDefaultTabColorizer:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip$SimpleTabColorizer;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip$SimpleTabColorizer;->setIndicatorColors([I)V

    .line 76
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->invalidate()V

    return-void
.end method
