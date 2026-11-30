.class public Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;
.super Landroidx/fragment/app/Fragment;
.source "TextTab.java"


# instance fields
.field v:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method addClickListenersTo(Landroid/view/ViewGroup;)V
    .registers 5

    const/4 v0, 0x0

    .line 50
    :goto_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 51
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 52
    instance-of v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    if-eqz v2, :cond_19

    .line 53
    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    .line 54
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab$1;

    invoke-direct {v2, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->setActionEvent(Landroid/view/View$OnClickListener;)V

    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1c
    return-void
.end method

.method public getTextStylesButtonRegion()Landroid/graphics/Rect;
    .registers 6

    .line 27
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->v:Landroid/view/View;

    const v1, 0x7f0a02e4

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_29

    const/4 v1, 0x0

    .line 29
    filled-new-array {v1, v1}, [I

    move-result-object v2

    .line 30
    invoke-virtual {v0, v2}, Landroid/view/View;->getLocationInWindow([I)V

    .line 31
    new-instance v3, Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v4

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-direct {v3, v1, v1, v4, v0}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 32
    aget v0, v2, v1

    const/4 v1, 0x1

    aget v1, v2, v1

    invoke-virtual {v3, v0, v1}, Landroid/graphics/Rect;->offset(II)V

    return-object v3

    :cond_29
    const/4 v0, 0x0

    return-object v0
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 24
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    const p3, 0x7f0d0044

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->v:Landroid/view/View;

    const p2, 0x7f0a0283

    .line 42
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 43
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->v:Landroid/view/View;

    const p3, 0x7f0a0281

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/view/ViewGroup;

    .line 44
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->addClickListenersTo(Landroid/view/ViewGroup;)V

    .line 45
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->addClickListenersTo(Landroid/view/ViewGroup;)V

    .line 46
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 p2, -0x1

    if-eq p1, p2, :cond_32

    const/4 v0, 0x1

    :cond_32
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->togglePanels(Z)V

    .line 47
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->v:Landroid/view/View;

    return-object p1
.end method

.method public togglePanels(Z)V
    .registers 7

    .line 67
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->v:Landroid/view/View;

    if-eqz v0, :cond_2a

    const v1, 0x7f0a0283

    .line 68
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 69
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->v:Landroid/view/View;

    const v2, 0x7f0a0281

    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/view/ViewGroup;

    const/4 v2, 0x0

    const/16 v3, 0x8

    if-nez p1, :cond_1f

    move v4, v2

    goto :goto_20

    :cond_1f
    move v4, v3

    .line 70
    :goto_20
    invoke-virtual {v0, v4}, Landroid/view/ViewGroup;->setVisibility(I)V

    if-eqz p1, :cond_26

    goto :goto_27

    :cond_26
    move v2, v3

    .line 71
    :goto_27
    invoke-virtual {v1, v2}, Landroid/view/ViewGroup;->setVisibility(I)V

    :cond_2a
    return-void
.end method
