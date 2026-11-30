.class public Lcom/imaginstudio/imagetools/pixellab/controls/TopBar;
.super Landroid/widget/LinearLayout;
.source "TopBar.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 19
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 20
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/TopBar;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 24
    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 25
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/TopBar;->init()V

    return-void
.end method


# virtual methods
.method init()V
    .registers 3

    .line 16
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/TopBar;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0d008e

    invoke-static {v0, v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/TopBar;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    return-void
.end method
