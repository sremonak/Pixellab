.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;
.super Landroid/widget/LinearLayout;
.source "option_label.java"


# static fields
.field public static final SUFFIX_TYPE_DEGREE:I = 0x1

.field public static final SUFFIX_TYPE_NOTHING:I = 0x3

.field public static final SUFFIX_TYPE_PERCENTAGE:I = 0x2

.field public static final SUFFIX_TYPE_PX:I = 0x5


# instance fields
.field associatedSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

.field label:Landroid/widget/TextView;

.field value:Landroid/widget/TextView;

.field valueSuffix:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;ZII)V
    .registers 9

    .line 37
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 34
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->associatedSlider:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    .line 39
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->label:Landroid/widget/TextView;

    .line 40
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->value:Landroid/widget/TextView;

    .line 41
    new-instance v0, Landroid/widget/TextView;

    invoke-direct {v0, p1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->valueSuffix:Landroid/widget/TextView;

    .line 42
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->label:Landroid/widget/TextView;

    const-string v0, "#757575"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 43
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->value:Landroid/widget/TextView;

    sget v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 44
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->valueSuffix:Landroid/widget/TextView;

    sget v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    .line 45
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->value:Landroid/widget/TextView;

    const/16 v0, 0x8

    const/4 v1, 0x0

    if-eqz p3, :cond_3d

    move v2, v1

    goto :goto_3e

    :cond_3d
    move v2, v0

    :goto_3e
    invoke-virtual {p1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 46
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->valueSuffix:Landroid/widget/TextView;

    if-eqz p3, :cond_49

    const/4 p3, 0x3

    if-eq p5, p3, :cond_49

    move v0, v1

    :cond_49
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 47
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->label:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " : "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 48
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->value:Landroid/widget/TextView;

    invoke-static {p4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p1, 0x1

    if-ne p5, p1, :cond_71

    .line 49
    const-string p1, "\u00b0"

    goto :goto_7f

    :cond_71
    const/4 p1, 0x2

    if-ne p5, p1, :cond_77

    const-string p1, "%"

    goto :goto_7f

    :cond_77
    const/4 p1, 0x5

    if-ne p5, p1, :cond_7d

    const-string p1, "px"

    goto :goto_7f

    :cond_7d
    const-string p1, ""

    .line 50
    :goto_7f
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->valueSuffix:Landroid/widget/TextView;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 51
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setOrientation(I)V

    .line 52
    new-instance p1, Ljava/text/Bidi;

    const/4 p3, -0x2

    invoke-direct {p1, p2, p3}, Ljava/text/Bidi;-><init>(Ljava/lang/String;I)V

    .line 53
    invoke-virtual {p1}, Ljava/text/Bidi;->baseIsLeftToRight()Z

    move-result p1

    if-eqz p1, :cond_98

    .line 55
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->label:Landroid/widget/TextView;

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->addView(Landroid/view/View;)V

    .line 57
    :cond_98
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->value:Landroid/widget/TextView;

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->addView(Landroid/view/View;)V

    .line 58
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->valueSuffix:Landroid/widget/TextView;

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->addView(Landroid/view/View;)V

    if-nez p1, :cond_a9

    .line 60
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->label:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->addView(Landroid/view/View;)V

    :cond_a9
    return-void
.end method


# virtual methods
.method public setDisplayText(Ljava/lang/String;)V
    .registers 3

    .line 69
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->label:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public setValue(I)V
    .registers 3

    .line 66
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->value:Landroid/widget/TextView;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
