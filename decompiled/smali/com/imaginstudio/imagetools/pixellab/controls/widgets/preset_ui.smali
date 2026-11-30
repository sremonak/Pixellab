.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;
.super Landroid/widget/LinearLayout;
.source "preset_ui.java"


# instance fields
.field clickableArea:Landroid/widget/ImageButton;

.field private currHeight:I

.field private currWidth:I

.field imageDisplay:Landroid/widget/ImageView;

.field labelView:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 51
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 29
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currHeight:I

    .line 30
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currWidth:I

    const/4 p1, 0x0

    .line 52
    invoke-virtual {p0, p1, p1, p1, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->init(IIIZ)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IIIZ)V
    .registers 6

    .line 55
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x1

    .line 29
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currHeight:I

    .line 30
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currWidth:I

    .line 56
    invoke-virtual {p0, p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->init(IIIZ)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)I
    .registers 1

    .line 25
    iget p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currHeight:I

    return p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)I
    .registers 1

    .line 25
    iget p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currWidth:I

    return p0
.end method


# virtual methods
.method public ForStyle()V
    .registers 4

    .line 92
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->imageDisplay:Landroid/widget/ImageView;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f0a01da

    .line 116
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f0a01d8

    .line 117
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f0801fa

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method init(IIIZ)V
    .registers 7

    .line 33
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f0d0075

    invoke-static {v0, v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f0a01d9

    .line 34
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->imageDisplay:Landroid/widget/ImageView;

    const v0, 0x7f0a01d6

    .line 35
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->clickableArea:Landroid/widget/ImageButton;

    const/4 v1, 0x1

    .line 36
    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setClickable(Z)V

    const v0, 0x7f0a01db

    .line 37
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->labelView:Landroid/widget/TextView;

    const v0, 0x7f0a01da

    if-eqz p1, :cond_4e

    if-eqz p2, :cond_4e

    .line 39
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    invoke-virtual {v1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v1

    iput p1, v1, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 40
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    invoke-virtual {p1}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    :cond_4e
    if-lez p3, :cond_55

    .line 43
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->imageDisplay:Landroid/widget/ImageView;

    invoke-virtual {p1, p3, p3, p3, p3}, Landroid/widget/ImageView;->setPadding(IIII)V

    :cond_55
    if-eqz p4, :cond_6b

    .line 46
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/FrameLayout;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f0801f8

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/FrameLayout;->setForeground(Landroid/graphics/drawable/Drawable;)V

    :cond_6b
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 122
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;->onSizeChanged(IIII)V

    .line 123
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currWidth:I

    .line 124
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->currHeight:I

    return-void
.end method

.method public setContent(Landroid/graphics/Bitmap;Landroid/view/View$OnClickListener;)V
    .registers 4

    if-eqz p1, :cond_7

    .line 59
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->imageDisplay:Landroid/widget/ImageView;

    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    .line 60
    :cond_7
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->clickableArea:Landroid/widget/ImageButton;

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setDeleteAction(Ljava/lang/Runnable;)V
    .registers 5

    const v0, 0x7f0a01d7

    .line 63
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 71
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$1;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setLabel(Ljava/lang/String;)V
    .registers 4

    .line 88
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->labelView:Landroid/widget/TextView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 89
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->labelView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setShareAction(Ljava/lang/Runnable;)V
    .registers 5

    const v0, 0x7f0a01dc

    .line 79
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 80
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$2;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;Ljava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
