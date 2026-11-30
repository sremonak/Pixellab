.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;
.super Landroid/widget/LinearLayout;
.source "option_toggle.java"


# instance fields
.field handle:Landroidx/appcompat/widget/SwitchCompat;

.field toggleLabel:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .registers 5

    .line 18
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 19
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0d0071

    invoke-static {p1, v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f0a0291

    .line 20
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/SwitchCompat;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->handle:Landroidx/appcompat/widget/SwitchCompat;

    const p1, 0x7f0a0290

    .line 21
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->toggleLabel:Landroid/widget/TextView;

    .line 22
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->handle:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    if-eqz p3, :cond_2f

    .line 24
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->handle:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {p1, p3}, Landroidx/appcompat/widget/SwitchCompat;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    :cond_2f
    return-void
.end method


# virtual methods
.method public getState()Z
    .registers 2

    .line 35
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->handle:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v0}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v0

    return v0
.end method

.method public setOnCheckedChange(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V
    .registers 3

    .line 28
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->handle:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/SwitchCompat;->setOnCheckedChangeListener(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    return-void
.end method

.method public setToggleLabel(Ljava/lang/String;)V
    .registers 3

    .line 38
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->toggleLabel:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public toggle(Z)V
    .registers 3

    .line 32
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->handle:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v0, p1}, Landroidx/appcompat/widget/SwitchCompat;->setChecked(Z)V

    return-void
.end method
