.class public Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;
.super Landroidx/appcompat/app/AlertDialog;
.source "export_image_dialog.java"


# instance fields
.field customDims:Landroid/widget/LinearLayout;

.field dialogLayout:Landroid/view/View;

.field format:Landroid/widget/Spinner;

.field public gallerySaveButton:Landroid/widget/Button;

.field public heightVal:Landroid/widget/EditText;

.field quality:Landroid/widget/Spinner;

.field public shareButton:Landroid/widget/Button;

.field public widthVal:Landroid/widget/EditText;


# direct methods
.method public constructor <init>(Landroid/content/Context;IIZIIZ)V
    .registers 16

    .line 42
    invoke-direct {p0, p1}, Landroidx/appcompat/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 43
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0d007f

    const/4 v1, 0x0

    .line 44
    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v2, p0

    .line 45
    invoke-virtual/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->setView(Landroid/view/View;IIII)V

    .line 47
    iget-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v0, 0x7f0a006f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/ads/AdView;

    const/16 v0, 0x8

    .line 48
    invoke-virtual {p1, v0}, Lcom/google/android/gms/ads/AdView;->setVisibility(I)V

    .line 51
    new-instance v0, Lcom/google/android/gms/ads/AdRequest$Builder;

    invoke-direct {v0}, Lcom/google/android/gms/ads/AdRequest$Builder;-><init>()V

    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdRequest$Builder;->build()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v0

    .line 52
    invoke-virtual {p1, v0}, Lcom/google/android/gms/ads/AdView;->loadAd(Lcom/google/android/gms/ads/AdRequest;)V

    .line 53
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V

    invoke-virtual {p1, v0}, Lcom/google/android/gms/ads/AdView;->setAdListener(Lcom/google/android/gms/ads/AdListener;)V

    .line 68
    iget-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v0, 0x7f0a0125

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    .line 69
    iget-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v0, 0x7f0a02fa

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->widthVal:Landroid/widget/EditText;

    .line 70
    iget-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v0, 0x7f0a016b

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->heightVal:Landroid/widget/EditText;

    .line 71
    iget-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v0, 0x7f0a0155

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->format:Landroid/widget/Spinner;

    const/4 v0, 0x1

    if-eqz p7, :cond_77

    .line 73
    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 75
    :cond_77
    iget-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const p7, 0x7f0a01e8

    invoke-virtual {p1, p7}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->quality:Landroid/widget/Spinner;

    .line 76
    new-instance p7, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;

    invoke-direct {p7, p0, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;II)V

    invoke-virtual {p1, p7}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    if-nez p4, :cond_94

    .line 116
    sget p1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_DEFAULT:I

    invoke-direct {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->applyRes(III)V

    goto :goto_a2

    .line 118
    :cond_94
    invoke-direct {p0, p5, p6}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->setDims(II)V

    .line 119
    iget-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 120
    iget-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->quality:Landroid/widget/Spinner;

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 123
    :goto_a2
    iget-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const p2, 0x7f0a0204

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->gallerySaveButton:Landroid/widget/Button;

    .line 124
    iget-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const p2, 0x7f0a0203

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, v2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->shareButton:Landroid/widget/Button;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V
    .registers 4

    .line 31
    invoke-direct {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->applyRes(III)V

    return-void
.end method

.method private applyRes(III)V
    .registers 6

    .line 146
    const-string v0, ""

    if-lt p2, p3, :cond_2d

    int-to-float p3, p3

    int-to-float v1, p1

    int-to-float p2, p2

    div-float/2addr v1, p2

    mul-float/2addr p3, v1

    float-to-int p2, p3

    .line 149
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->widthVal:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 150
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->heightVal:Landroid/widget/EditText;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_2d
    int-to-float p2, p2

    int-to-float v1, p1

    int-to-float p3, p3

    div-float/2addr v1, p3

    mul-float/2addr p2, v1

    float-to-int p2, p2

    .line 155
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->widthVal:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 156
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->heightVal:Landroid/widget/EditText;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setDims(II)V
    .registers 6

    .line 142
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->widthVal:Landroid/widget/EditText;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 143
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->heightVal:Landroid/widget/EditText;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public getSelectedFormat()Landroid/graphics/Bitmap$CompressFormat;
    .registers 3

    .line 171
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->format:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    return-object v0

    :cond_c
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    return-object v0
.end method

.method public onStart()V
    .registers 4

    .line 162
    invoke-super {p0}, Landroidx/appcompat/app/AlertDialog;->onStart()V

    .line 163
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-eqz v0, :cond_1b

    .line 164
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-virtual {v0, v1, v2}, Landroid/view/Window;->setLayout(II)V

    .line 165
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    :cond_1b
    return-void
.end method

.method public setOnGalleryButtonClicked(Landroid/view/View$OnClickListener;)V
    .registers 3

    .line 127
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->gallerySaveButton:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnShareButtonClicked(Landroid/view/View$OnClickListener;)V
    .registers 3

    .line 139
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->shareButton:Landroid/widget/Button;

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public setOnSocialMediaShare(Landroid/view/View$OnClickListener;)V
    .registers 6

    .line 130
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0a0232

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    .line 131
    :goto_c
    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v2

    if-gt v1, v2, :cond_20

    .line 132
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 133
    instance-of v3, v2, Landroid/widget/ImageButton;

    if-eqz v3, :cond_1d

    .line 134
    invoke-virtual {v2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    :cond_20
    return-void
.end method
