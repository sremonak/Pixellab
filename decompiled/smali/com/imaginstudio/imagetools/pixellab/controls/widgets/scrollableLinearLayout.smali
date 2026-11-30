.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;
.super Landroid/widget/HorizontalScrollView;
.source "scrollableLinearLayout.java"


# instance fields
.field addHere:Landroid/widget/LinearLayout;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 17
    invoke-direct {p0, p1}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 18
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 22
    invoke-direct {p0, p1, p2}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 23
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->init()V

    return-void
.end method


# virtual methods
.method public add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V
    .registers 4

    .line 30
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v0, p1, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method init()V
    .registers 3

    .line 26
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0d004c

    invoke-static {v0, v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f0a006b

    .line 27
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->addHere:Landroid/widget/LinearLayout;

    return-void
.end method
