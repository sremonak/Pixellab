.class public Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;
.super Landroidx/fragment/app/DialogFragment;
.source "fontDialogFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;
    }
.end annotation


# instance fields
.field fo:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;

.field private previewFonts:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field private previewText:Ljava/lang/String;

.field private titleStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

.field private view:Landroid/view/View;

.field private viewPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 30
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    const/4 v0, 0x0

    .line 42
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->fo:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getResultingFonts()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object p0

    return-object p0
.end method

.method private getResultingFonts()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 3

    .line 95
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const v1, 0x7f0a0263

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    .line 96
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getFontsIds()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v0

    return-object v0
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .registers 7

    .line 120
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onActivityCreated(Landroid/os/Bundle;)V

    .line 121
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->previewFonts:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    if-eqz p1, :cond_b

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->previewText:Ljava/lang/String;

    if-nez p1, :cond_e

    .line 122
    :cond_b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->dismiss()V

    .line 124
    :cond_e
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const v0, 0x7f0a0152

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->viewPager:Landroidx/viewpager/widget/ViewPager;

    .line 125
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const v0, 0x7f0a0153

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->titleStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    .line 126
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const v0, 0x7f0a0263

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->previewFonts:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setFonts(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    .line 127
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->previewText:Ljava/lang/String;

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateText(Ljava/lang/String;)V

    .line 128
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->viewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/fragment/app/FragmentActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    invoke-virtual {v4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-direct {v1, v2, v3, v0}, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    invoke-virtual {p1, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 129
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->titleStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->setDistributeEvenly(Z)V

    .line 130
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->titleStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->viewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->setViewPager(Landroidx/viewpager/widget/ViewPager;)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 56
    invoke-super {p0, p1}, Landroidx/fragment/app/DialogFragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 4

    const p3, 0x7f0d003b

    .line 66
    invoke-virtual {p1, p3, p2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    .line 67
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p1

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    .line 68
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object p1

    invoke-virtual {p1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 p2, 0x400

    invoke-virtual {p1, p2, p2}, Landroid/view/Window;->setFlags(II)V

    .line 71
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const p2, 0x7f0a0263

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    .line 72
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const p3, 0x7f0a0264

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ScrollView;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setParentTouchInterceptor(Landroid/widget/ScrollView;)V

    .line 73
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const p2, 0x7f0a0150

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    .line 74
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    const p3, 0x7f0a014f

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    .line 75
    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;)V

    invoke-virtual {p1, p3}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 84
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$2;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;)V

    invoke-virtual {p2, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 91
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->view:Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .registers 1

    .line 107
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onDestroyView()V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 2

    return-void
.end method

.method public onStart()V
    .registers 3

    .line 45
    invoke-super {p0}, Landroidx/fragment/app/DialogFragment;->onStart()V

    .line 47
    :try_start_3
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setLayout(II)V

    .line 48
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getDialog()Landroid/app/Dialog;

    move-result-object v0

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1c} :catch_1c

    :catch_1c
    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 3

    .line 113
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/DialogFragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    return-void
.end method

.method public setInitParams(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
    .registers 3

    .line 35
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->previewText:Ljava/lang/String;

    .line 36
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->previewFonts:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    return-void
.end method

.method public setInterface(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;)V
    .registers 2

    .line 60
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->fo:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;

    return-void
.end method
