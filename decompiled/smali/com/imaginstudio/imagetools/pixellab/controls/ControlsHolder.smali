.class public Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;
.super Landroidx/fragment/app/Fragment;
.source "ControlsHolder.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field bgButton:Landroid/widget/ImageButton;

.field bgtab:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

.field buttonArrayList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/widget/ImageButton;",
            ">;"
        }
    .end annotation
.end field

.field private callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field effectsButton:Landroid/widget/ImageButton;

.field pageAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/TabsAdapter;

.field pager:Landroidx/viewpager/widget/ViewPager;

.field selectedColor:I

.field shapeButton:Landroid/widget/ImageButton;

.field shapestab:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

.field textButton:Landroid/widget/ImageButton;

.field texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

.field themesButton:Landroid/widget/ImageButton;

.field themesTab:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

.field unselectedColor:I


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 37
    const-string v0, "#b6b6b6"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->unselectedColor:I

    .line 38
    const-string v0, "#0079ff"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->selectedColor:I

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/textContainer;
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getTextContainer()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    return-object p0
.end method

.method private getFragments()Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroidx/fragment/app/Fragment;",
            ">;"
        }
    .end annotation

    .line 150
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 151
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    .line 152
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapestab:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    .line 153
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesTab:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

    .line 154
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgtab:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    .line 155
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesTab:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 156
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 157
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapestab:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 158
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgtab:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/EffectsTab;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/EffectsTab;-><init>()V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method private getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    .registers 3

    .line 190
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    if-eqz v0, :cond_22

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_22

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    return-object v0

    :cond_22
    const/4 v0, 0x0

    return-object v0
.end method

.method private getTextContainer()Lcom/imaginstudio/imagetools/pixellab/textContainer;
    .registers 2

    .line 193
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    if-eqz v0, :cond_7

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    return-object v0

    :cond_7
    const/4 v0, 0x0

    return-object v0
.end method

.method private initTabsLogic(Landroid/view/View;)V
    .registers 3

    .line 100
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->textButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapeButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 103
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->effectsButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pager:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method


# virtual methods
.method public getTab()I
    .registers 2

    .line 70
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    return v0
.end method

.method public getTextStylesButtonRegion()Landroid/graphics/Rect;
    .registers 2

    .line 51
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    if-eqz v0, :cond_9

    .line 52
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->getTextStylesButtonRegion()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public informBgTypeChanged(Z)V
    .registers 3

    .line 64
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgtab:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    if-eqz v0, :cond_7

    .line 65
    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->toggleCropButton(Z)V

    :cond_7
    return-void
.end method

.method public informPresetsChanged()V
    .registers 2

    .line 168
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesTab:Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;

    if-eqz v0, :cond_7

    .line 169
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ThemesTab;->updateCustomProjectsVisibility()V

    :cond_7
    return-void
.end method

.method public informShapeSelectionChanged(ZI)V
    .registers 4

    .line 58
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapestab:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    if-eqz v0, :cond_7

    .line 59
    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->togglePanels(ZI)V

    :cond_7
    return-void
.end method

.method public informTextSelectionChanged(Z)V
    .registers 3

    .line 45
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    if-eqz v0, :cond_7

    .line 46
    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->togglePanels(Z)V

    :cond_7
    return-void
.end method

.method public onAttach(Landroid/app/Activity;)V
    .registers 4

    .line 177
    const-class v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    .line 178
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    .line 177
    invoke-virtual {v0, v1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v0

    if-eqz v0, :cond_10

    .line 178
    move-object v0, p1

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    :goto_11
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    .line 180
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/app/Activity;)V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 165
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pager:Landroidx/viewpager/widget/ViewPager;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6

    .line 76
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getArguments()Landroid/os/Bundle;

    move-result-object p3

    const-string v0, "currTab"

    const/4 v1, 0x0

    invoke-virtual {p3, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p3

    const v0, 0x7f0d003f

    .line 77
    invoke-virtual {p1, v0, p2, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 78
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getFragments()Ljava/util/List;

    move-result-object p2

    .line 79
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/TabsAdapter;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-direct {v0, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/TabsAdapter;-><init>(Landroidx/fragment/app/FragmentManager;Ljava/util/List;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pageAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/TabsAdapter;

    const p2, 0x7f0a02f6

    .line 80
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/viewpager/widget/ViewPager;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pager:Landroidx/viewpager/widget/ViewPager;

    .line 81
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pageAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/TabsAdapter;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 82
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p2, p3}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    const p2, 0x7f0a028b

    .line 83
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesButton:Landroid/widget/ImageButton;

    const p2, 0x7f0a0267

    .line 84
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->textButton:Landroid/widget/ImageButton;

    const p2, 0x7f0a022e

    .line 85
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapeButton:Landroid/widget/ImageButton;

    const p2, 0x7f0a00d8

    .line 86
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgButton:Landroid/widget/ImageButton;

    const p2, 0x7f0a0128

    .line 87
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->effectsButton:Landroid/widget/ImageButton;

    .line 88
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    .line 89
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 90
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->textButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 91
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapeButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 92
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 93
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->effectsButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 94
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->initTabsLogic(Landroid/view/View;)V

    .line 95
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->underLineTab(Landroid/widget/ImageButton;)V

    return-object p1
.end method

.method public onDetach()V
    .registers 2

    const/4 v0, 0x0

    .line 186
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    .line 187
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDetach()V

    return-void
.end method

.method public underLineTab(Landroid/widget/ImageButton;)V
    .registers 4

    .line 143
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->themesButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_b

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->selectedColor:I

    goto :goto_d

    :cond_b
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->unselectedColor:I

    :goto_d
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 144
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->textButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1b

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->selectedColor:I

    goto :goto_1d

    :cond_1b
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->unselectedColor:I

    :goto_1d
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 145
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapeButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2b

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->selectedColor:I

    goto :goto_2d

    :cond_2b
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->unselectedColor:I

    :goto_2d
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 146
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3b

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->selectedColor:I

    goto :goto_3d

    :cond_3b
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->unselectedColor:I

    :goto_3d
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 147
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->effectsButton:Landroid/widget/ImageButton;

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4b

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->selectedColor:I

    goto :goto_4d

    :cond_4b
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->unselectedColor:I

    :goto_4d
    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setColorFilter(I)V

    return-void
.end method
