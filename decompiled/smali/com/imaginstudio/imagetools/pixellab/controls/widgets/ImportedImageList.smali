.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;
.super Landroid/view/View;
.source "ImportedImageList.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;,
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;
    }
.end annotation


# static fields
.field private static final margin:F


# instance fields
.field backgroundCheckers:Landroid/graphics/drawable/Drawable;

.field list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

.field listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;

.field private orientHorizontal:Z


# direct methods
.method public static synthetic $r8$lambda$fCe_-PYLIAkAR2vbpLLiZftX1rU(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;)V
    .registers 1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->updateImageList()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x8

    .line 37
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->margin:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 49
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 50
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/R$styleable;->ImportedImageList:[I

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    .line 51
    invoke-virtual {p1, p2, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p2

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->orientHorizontal:Z

    .line 52
    invoke-virtual {p1}, Landroid/content/res/TypedArray;->recycle()V

    .line 53
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f08010f

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->backgroundCheckers:Landroid/graphics/drawable/Drawable;

    .line 54
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$$ExternalSyntheticLambda0;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;)V

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private clickedAt(FF)V
    .registers 8

    .line 111
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_19

    aget-object v3, v0, v2

    .line 112
    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->bounds:Landroid/graphics/RectF;
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)Landroid/graphics/RectF;

    move-result-object v4

    invoke-virtual {v4, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v4

    if-eqz v4, :cond_16

    .line 113
    invoke-direct {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->select(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V

    return-void

    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_19
    return-void
.end method

.method private select(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V
    .registers 7

    .line 103
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_f

    aget-object v4, v0, v3

    .line 104
    invoke-virtual {v4, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->setSelected(Z)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_f
    const/4 v0, 0x1

    .line 106
    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->setSelected(Z)V

    .line 107
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;

    if-eqz v0, :cond_1a

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;->selected(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V

    .line 108
    :cond_1a
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->invalidate()V

    return-void
.end method

.method private updateImageList()V
    .registers 10

    .line 58
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->orientHorizontal:Z

    if-eqz v0, :cond_9

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getHeight()I

    move-result v0

    goto :goto_d

    :cond_9
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getWidth()I

    move-result v0

    :goto_d
    int-to-float v0, v0

    .line 59
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v1

    if-nez v1, :cond_17

    return-void

    .line 61
    :cond_17
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->size()I

    move-result v2

    const/4 v3, 0x1

    add-int/2addr v2, v3

    new-array v2, v2, [Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    .line 63
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getUsedImageInfoBg()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    move-result-object v2

    const/4 v4, 0x0

    if-eqz v2, :cond_70

    .line 65
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v5

    if-eq v5, v3, :cond_5f

    const/4 v6, 0x2

    if-eq v5, v6, :cond_4d

    const/4 v2, 0x4

    if-eq v5, v2, :cond_39

    goto :goto_70

    .line 73
    :cond_39
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    sget-object v6, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getUsedBitmapBg()Landroid/graphics/Bitmap;

    move-result-object v6

    invoke-virtual {p0, v4, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getBoundsAt(IF)Landroid/graphics/RectF;

    move-result-object v7

    invoke-direct {v5, p0, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    aput-object v5, v2, v4

    goto :goto_70

    .line 70
    :cond_4d
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v2

    invoke-virtual {p0, v4, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getBoundsAt(IF)Landroid/graphics/RectF;

    move-result-object v7

    invoke-direct {v6, p0, v2, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Landroid/graphics/RectF;)V

    aput-object v6, v5, v4

    goto :goto_70

    .line 67
    :cond_5f
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrColor()I

    move-result v2

    invoke-virtual {p0, v4, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getBoundsAt(IF)Landroid/graphics/RectF;

    move-result-object v7

    invoke-direct {v6, p0, v2, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;ILandroid/graphics/RectF;)V

    aput-object v6, v5, v4

    .line 77
    :cond_70
    :goto_70
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    aget-object v2, v2, v4

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->setSelected(Z)V

    .line 79
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_81
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 80
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 81
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v7, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getCurrBitmap()Landroid/graphics/Bitmap;

    move-result-object v4

    add-int/lit8 v7, v3, 0x1

    invoke-virtual {p0, v3, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->getBoundsAt(IF)Landroid/graphics/RectF;

    move-result-object v8

    invoke-direct {v6, p0, v4, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    aput-object v6, v5, v3

    move v3, v7

    goto :goto_81

    .line 83
    :cond_b3
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->requestLayout()V

    .line 84
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->invalidate()V

    .line 85
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->selectFirst()V

    return-void
.end method


# virtual methods
.method getBoundsAt(IF)Landroid/graphics/RectF;
    .registers 6

    .line 88
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p2, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    int-to-float p1, p1

    mul-float/2addr p1, p2

    .line 90
    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->orientHorizontal:Z

    if-eqz p2, :cond_e

    move v2, p1

    goto :goto_f

    :cond_e
    move v2, v1

    :goto_f
    if-eqz p2, :cond_12

    goto :goto_13

    :cond_12
    move v1, p1

    :goto_13
    invoke-virtual {v0, v2, v1}, Landroid/graphics/RectF;->offset(FF)V

    .line 91
    sget p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->margin:F

    invoke-virtual {v0, p1, p1}, Landroid/graphics/RectF;->inset(FF)V

    return-object v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 128
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 129
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_1a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    if-nez v0, :cond_e

    goto :goto_1a

    .line 130
    :cond_e
    array-length v1, v0

    const/4 v2, 0x0

    :goto_10
    if-ge v2, v1, :cond_1a

    aget-object v3, v0, v2

    .line 131
    invoke-virtual {v3, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;->draw(Landroid/graphics/Canvas;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_10

    :cond_1a
    :goto_1a
    return-void
.end method

.method protected onMeasure(II)V
    .registers 5

    .line 121
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 122
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->orientHorizontal:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_13

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    if-eqz p1, :cond_f

    array-length p1, p1

    mul-int v1, p1, p2

    :cond_f
    invoke-virtual {p0, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->setMeasuredDimension(II)V

    return-void

    .line 123
    :cond_13
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    if-eqz p2, :cond_1a

    array-length p2, p2

    mul-int v1, p2, p1

    :cond_1a
    invoke-virtual {p0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 97
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_12

    .line 98
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-direct {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->clickedAt(FF)V

    :cond_12
    return v1
.end method

.method public selectFirst()V
    .registers 3

    .line 40
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->list:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    if-eqz v0, :cond_e

    array-length v1, v0

    if-nez v1, :cond_8

    goto :goto_e

    :cond_8
    const/4 v1, 0x0

    .line 41
    aget-object v0, v0, v1

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->select(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V

    :cond_e
    :goto_e
    return-void
.end method

.method public setSelectListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;)V
    .registers 2

    .line 134
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$OnImageListAction;

    return-void
.end method
