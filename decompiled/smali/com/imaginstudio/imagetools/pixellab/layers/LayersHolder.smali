.class public Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;
.super Landroid/widget/FrameLayout;
.source "LayersHolder.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;
.implements Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;
    }
.end annotation


# static fields
.field public static final height:I

.field public static final horizontalMargin:I

.field public static final verticalMargin:I


# instance fields
.field private Enabled:Z

.field buttonsListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;

.field private selectionMode:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x4a

    .line 29
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    const/4 v0, 0x4

    .line 30
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    const/4 v0, 0x6

    .line 31
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->horizontalMargin:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 36
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 33
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    .line 37
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->setWillNotDraw(Z)V

    return-void
.end method


# virtual methods
.method addLayerObject(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V
    .registers 7

    .line 137
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    sget v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x1

    .line 138
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 139
    sget v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->horizontalMargin:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    .line 140
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    invoke-direct {v1, v2, p1, p2, v3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Z)V

    .line 141
    invoke-virtual {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setLayerActionListener(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;)V

    .line 142
    invoke-virtual {p0, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method public clickedEditButton(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Landroid/graphics/Rect;)V
    .registers 5

    .line 169
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->buttonsListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;

    if-eqz v0, :cond_7

    .line 170
    invoke-interface {v0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;->clickedQuickEditLayers(Landroid/view/View;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Landroid/graphics/Rect;)V

    :cond_7
    return-void
.end method

.method public deleteMyView(Landroid/view/View;)V
    .registers 2

    .line 176
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->removeView(Landroid/view/View;)V

    const/4 p1, 0x0

    .line 177
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->reArrangeLayers(Z)V

    return-void
.end method

.method public disable()V
    .registers 2

    const/4 v0, 0x0

    .line 198
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    .line 199
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->removeAllViews()V

    .line 200
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->Enabled:Z

    return-void
.end method

.method public dragLayerFinish(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;)V
    .registers 8

    .line 162
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v0

    .line 163
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getY()F

    move-result v3

    sget v4, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    int-to-float v5, v4

    sub-float/2addr v3, v5

    sget v5, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    add-int/2addr v5, v4

    int-to-float v4, v5

    div-float/2addr v3, v4

    const/high16 v4, 0x3f000000    # 0.5f

    add-float/2addr v3, v4

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->floor(D)D

    move-result-wide v3

    double-to-int v3, v3

    sub-int/2addr v1, v3

    const/4 v3, 0x0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 164
    iget-object v3, p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->reference:Ljava/lang/String;

    iget-object v4, p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    if-eqz v4, :cond_31

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    goto :goto_33

    :cond_31
    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    :goto_33
    invoke-virtual {v0, v3, p1, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setObjectIdInLayout(Ljava/lang/String;Landroid/view/View;IZ)V

    return-void
.end method

.method public enable()V
    .registers 2

    const/4 v0, 0x0

    .line 193
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    const/4 v0, 0x1

    .line 194
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->Enabled:Z

    .line 195
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->populateLayers()V

    return-void
.end method

.method public getSelectedReferences()Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 53
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    .line 54
    :goto_6
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_28

    .line 55
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    if-eqz v2, :cond_25

    .line 56
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    .line 57
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->isChecked()Z

    move-result v3

    if-eqz v3, :cond_25

    .line 58
    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->reference:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_25
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_28
    return-object v0
.end method

.method public isSelectionMode()Z
    .registers 2

    .line 49
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    return v0
.end method

.method public objectCountChanged()V
    .registers 2

    .line 182
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->Enabled:Z

    if-eqz v0, :cond_7

    .line 183
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->populateLayers()V

    :cond_7
    return-void
.end method

.method public objectZChange()V
    .registers 2

    const/4 v0, 0x1

    .line 189
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->reArrangeLayers(Z)V

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 2

    .line 74
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 7

    .line 147
    :try_start_0
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    .line 148
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->isInEditMode()Z

    move-result v0

    if-eqz v0, :cond_d

    .line 149
    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->setMeasuredDimension(II)V

    return-void

    .line 151
    :cond_d
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getLayerHolderScroll()Landroid/widget/ScrollView;

    move-result-object v0

    .line 152
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildCount()I

    move-result v1

    sget v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    sget v3, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    add-int/2addr v2, v3

    mul-int/2addr v1, v2

    add-int/2addr v1, v3

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v0

    goto :goto_26

    :cond_25
    const/4 v0, 0x0

    :goto_26
    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    .line 153
    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->setMeasuredDimension(II)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2d} :catch_2e

    return-void

    .line 156
    :catch_2e
    invoke-super {p0, p1, p2}, Landroid/widget/FrameLayout;->onMeasure(II)V

    return-void
.end method

.method populateLayers()V
    .registers 6

    .line 77
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->removeAllViews()V

    .line 78
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v0

    if-nez v0, :cond_c

    return-void

    :cond_c
    const/4 v1, 0x0

    move v2, v1

    .line 82
    :goto_e
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_44

    .line 85
    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    if-eqz v3, :cond_27

    .line 86
    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 87
    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    .line 88
    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    goto :goto_3c

    .line 89
    :cond_27
    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v3, :cond_3a

    .line 90
    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 91
    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    .line 92
    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    goto :goto_3c

    :cond_3a
    const/4 v3, 0x0

    move-object v4, v3

    :goto_3c
    if-eqz v3, :cond_41

    .line 95
    invoke-virtual {p0, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->addLayerObject(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    :cond_41
    add-int/lit8 v2, v2, 0x1

    goto :goto_e

    .line 98
    :cond_44
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->reArrangeLayers(Z)V

    return-void
.end method

.method reArrangeLayers(Z)V
    .registers 10

    .line 101
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v0

    if-eqz v0, :cond_9c

    .line 102
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v1

    if-nez v1, :cond_10

    goto/16 :goto_9c

    :cond_10
    const/4 v1, 0x0

    .line 105
    :goto_11
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_9c

    .line 106
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    instance-of v2, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    if-eqz v2, :cond_98

    .line 107
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    .line 108
    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const-wide/16 v4, 0xc8

    if-eqz v3, :cond_60

    .line 109
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    iget-object v6, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v6

    sub-int/2addr v3, v6

    if-ltz v3, :cond_98

    .line 111
    sget v6, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    sget v7, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    add-int/2addr v6, v7

    mul-int/2addr v3, v6

    add-int/2addr v3, v7

    int-to-float v3, v3

    .line 112
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getY()F

    move-result v6

    cmpl-float v6, v6, v3

    if-eqz v6, :cond_98

    if-eqz p1, :cond_5c

    .line 114
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->y(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_98

    .line 116
    :cond_5c
    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setY(F)V

    goto :goto_98

    .line 120
    :cond_60
    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v3, :cond_98

    .line 121
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    iget-object v6, v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v6

    sub-int/2addr v3, v6

    if-ltz v3, :cond_98

    .line 123
    sget v6, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    sget v7, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    add-int/2addr v6, v7

    mul-int/2addr v3, v6

    add-int/2addr v3, v7

    int-to-float v3, v3

    .line 124
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getY()F

    move-result v6

    cmpl-float v6, v6, v3

    if-eqz v6, :cond_98

    if-eqz p1, :cond_95

    .line 126
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/view/ViewPropertyAnimator;->y(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_98

    .line 128
    :cond_95
    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setY(F)V

    :cond_98
    :goto_98
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_11

    :cond_9c
    :goto_9c
    return-void
.end method

.method public setButtonsListener(Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;)V
    .registers 2

    .line 70
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->buttonsListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;

    return-void
.end method

.method public toggleSelectionMode()V
    .registers 4

    .line 41
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    const/4 v0, 0x0

    .line 42
    :goto_7
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_23

    .line 43
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    instance-of v1, v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    if-eqz v1, :cond_20

    .line 44
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->selectionMode:Z

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setSelectionMode(Z)V

    :cond_20
    add-int/lit8 v0, v0, 0x1

    goto :goto_7

    :cond_23
    return-void
.end method
