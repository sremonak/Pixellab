.class public Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;
.super Landroidx/fragment/app/Fragment;
.source "ShapesTab.java"


# instance fields
.field v:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 20
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method addClickListenersTo(Landroid/view/ViewGroup;)V
    .registers 5

    const/4 v0, 0x0

    .line 42
    :goto_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 43
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 44
    instance-of v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    if-eqz v2, :cond_19

    .line 45
    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    .line 46
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab$1;

    invoke-direct {v2, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->setActionEvent(Landroid/view/View$OnClickListener;)V

    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1c
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 26
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    const p3, 0x7f0d0043

    const/4 v0, 0x0

    .line 34
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const p2, 0x7f0a0231

    .line 35
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 36
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const p3, 0x7f0a0230

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    .line 37
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->addClickListenersTo(Landroid/view/ViewGroup;)V

    .line 38
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->addClickListenersTo(Landroid/view/ViewGroup;)V

    .line 39
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    return-object p1
.end method

.method public togglePanels(ZI)V
    .registers 9

    .line 57
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    if-eqz v0, :cond_76

    const v1, 0x7f0a0231

    .line 58
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 59
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const v2, 0x7f0a0230

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    .line 60
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const v3, 0x7f0a02be

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    .line 61
    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_GALLERY:I

    const/16 v4, 0x8

    const/4 v5, 0x0

    if-eq p2, v3, :cond_2b

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_STICKER:I

    if-ne p2, v3, :cond_29

    goto :goto_2b

    :cond_29
    move v3, v4

    goto :goto_2c

    :cond_2b
    :goto_2b
    move v3, v5

    :goto_2c
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 62
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const v3, 0x7f0a02af

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_BEZIER:I

    if-ne p2, v3, :cond_3e

    move v3, v5

    goto :goto_3f

    :cond_3e
    move v3, v4

    :goto_3f
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 63
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const v3, 0x7f0a02b0

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_SHAPE:I

    if-ne p2, v3, :cond_51

    move v3, v5

    goto :goto_52

    :cond_51
    move v3, v4

    :goto_52
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    .line 64
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->v:Landroid/view/View;

    const v3, 0x7f0a02ae

    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_ARROW:I

    if-ne p2, v3, :cond_64

    move p2, v5

    goto :goto_65

    :cond_64
    move p2, v4

    :goto_65
    invoke-virtual {v2, p2}, Landroid/view/View;->setVisibility(I)V

    if-nez p1, :cond_6c

    move p2, v5

    goto :goto_6d

    :cond_6c
    move p2, v4

    .line 65
    :goto_6d
    invoke-virtual {v0, p2}, Landroid/view/View;->setVisibility(I)V

    if-eqz p1, :cond_73

    move v4, v5

    .line 66
    :cond_73
    invoke-virtual {v1, v4}, Landroid/view/View;->setVisibility(I)V

    :cond_76
    return-void
.end method
