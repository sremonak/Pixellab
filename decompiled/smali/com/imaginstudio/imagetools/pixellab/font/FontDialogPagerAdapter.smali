.class public Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;
.super Landroidx/fragment/app/FragmentPagerAdapter;
.source "FontDialogPagerAdapter.java"


# instance fields
.field private context:Landroid/content/Context;

.field private final refToText:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;


# direct methods
.method constructor <init>(Landroidx/fragment/app/FragmentManager;Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V
    .registers 4

    .line 18
    invoke-direct {p0, p1}, Landroidx/fragment/app/FragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    .line 19
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;->context:Landroid/content/Context;

    .line 20
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;->refToText:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    return-void
.end method


# virtual methods
.method public getCount()I
    .registers 2

    const/4 v0, 0x3

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .registers 3

    .line 25
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;->refToText:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->newInstance(ILcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    move-result-object p1

    return-object p1
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .registers 3

    if-eqz p1, :cond_1f

    const/4 v0, 0x1

    if-eq p1, v0, :cond_15

    const/4 v0, 0x2

    if-eq p1, v0, :cond_b

    .line 34
    const-string p1, "null"

    return-object p1

    .line 32
    :cond_b
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;->context:Landroid/content/Context;

    const v0, 0x7f110195

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 31
    :cond_15
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;->context:Landroid/content/Context;

    const v0, 0x7f1101ce

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 30
    :cond_1f
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/FontDialogPagerAdapter;->context:Landroid/content/Context;

    const v0, 0x7f1101cc

    invoke-virtual {p1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method
