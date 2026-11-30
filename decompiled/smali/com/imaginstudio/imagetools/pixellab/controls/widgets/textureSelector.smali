.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;
.super Landroid/widget/LinearLayout;
.source "textureSelector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;
    }
.end annotation


# instance fields
.field addHere:Landroid/widget/LinearLayout;

.field selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

.field textureDelete:Landroid/widget/ImageButton;

.field textureName:Landroid/widget/TextView;

.field textureSelect:Landroid/widget/ImageButton;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZLcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZILcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V
    .registers 23

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v2, p6

    .line 37
    invoke-direct/range {p0 .. p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v3, 0x0

    .line 31
    iput-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

    .line 38
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f0d008d

    invoke-static {v3, v4, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    mul-int/lit8 v3, p5, 0xa

    if-eqz v1, :cond_1f

    .line 39
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/uniformScale;->textureSizeShapeInverse(I)I

    move-result v3

    goto :goto_23

    :cond_1f
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/uniformScale;->textureSizeInverse(I)I

    move-result v3

    .line 40
    :goto_23
    new-instance v4, Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    const/4 v5, 0x1

    .line 41
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v4, 0x7f0a0286

    .line 42
    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    iput-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureName:Landroid/widget/TextView;

    const v4, 0x7f0a0287

    .line 43
    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageButton;

    iput-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureSelect:Landroid/widget/ImageButton;

    const v4, 0x7f0a0284

    .line 44
    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageButton;

    iput-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureDelete:Landroid/widget/ImageButton;

    .line 45
    iput-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

    .line 46
    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureName:Landroid/widget/TextView;

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$1;

    invoke-direct {v6, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;)V

    invoke-virtual {v4, v6}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v4, p3

    .line 52
    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->setImagePath(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V

    .line 53
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v7

    const v8, 0x7f110181

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-direct {v4, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 54
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v6

    const v7, 0x7f11016c

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v12, 0x0

    const/4 v13, 0x3

    const/4 v11, 0x0

    invoke-direct/range {v8 .. v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 55
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v7

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$2;

    invoke-direct {v9, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V

    move/from16 v10, p4

    invoke-direct {v6, v7, v10, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 63
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v7

    const v9, 0x7f110030

    invoke-virtual {v7, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    mul-int/lit8 v14, p5, 0xa

    const/4 v15, 0x2

    const/4 v13, 0x1

    invoke-direct/range {v10 .. v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 64
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v9

    const/16 v11, 0x11

    invoke-direct {v7, v9, v5, v11, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    const/4 v3, 0x0

    .line 65
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-virtual {v7, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->toggleBubble(Ljava/lang/Boolean;)V

    .line 66
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 67
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 68
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 69
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 70
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const v3, 0x7f0a0103

    .line 71
    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/LinearLayout;

    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 72
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;

    invoke-direct {v3, v0, v1, v10, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;ZLcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V

    invoke-virtual {v7, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    return-void
.end method


# virtual methods
.method public setDeleteTextureOnClick(Landroid/view/View$OnClickListener;)V
    .registers 3

    .line 97
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureDelete:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setImagePath(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V
    .registers 5

    .line 106
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 108
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureName:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f1101c6

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_27

    .line 111
    :cond_17
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureName:Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f1101c5

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 113
    :goto_27
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->toggleDeleteButton(Z)V

    return-void
.end method

.method public setNewTextureOnClick(Landroid/view/View$OnClickListener;)V
    .registers 3

    .line 94
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureSelect:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public toggleDeleteButton(Z)V
    .registers 6

    const v0, 0x7f0a0285

    .line 100
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz p1, :cond_e

    move v3, v1

    goto :goto_f

    :cond_e
    move v3, v2

    .line 101
    :goto_f
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 102
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->textureDelete:Landroid/widget/ImageButton;

    if-eqz p1, :cond_18

    move v3, v1

    goto :goto_19

    :cond_18
    move v3, v2

    :goto_19
    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 103
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->addHere:Landroid/widget/LinearLayout;

    if-eqz p1, :cond_21

    goto :goto_22

    :cond_21
    move v1, v2

    :goto_22
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method
