.class public Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;
.super Landroidx/fragment/app/Fragment;
.source "BgTab.java"


# instance fields
.field v:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 21
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method addClickListenersTo(Landroid/view/ViewGroup;)V
    .registers 5

    const/4 v0, 0x0

    .line 38
    :goto_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 39
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 40
    instance-of v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    if-eqz v2, :cond_19

    .line 41
    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    .line 42
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab$1;

    invoke-direct {v2, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->setActionEvent(Landroid/view/View$OnClickListener;)V

    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1c
    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    const p3, 0x7f0d003e

    const/4 v0, 0x0

    .line 30
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->v:Landroid/view/View;

    const p2, 0x7f0a00da

    .line 31
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    .line 32
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->addClickListenersTo(Landroid/view/ViewGroup;)V

    .line 33
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->v:Landroid/view/View;

    return-object p1
.end method

.method public toggleCropButton(Z)V
    .registers 4

    .line 53
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->v:Landroid/view/View;

    if-eqz v0, :cond_12

    const v1, 0x7f0a029a

    .line 54
    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    if-eqz v0, :cond_12

    .line 56
    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->setClickEnabled(Z)V

    :cond_12
    return-void
.end method
