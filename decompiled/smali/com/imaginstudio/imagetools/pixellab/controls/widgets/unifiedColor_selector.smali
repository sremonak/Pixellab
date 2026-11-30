.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;
.super Landroid/widget/LinearLayout;
.source "unifiedColor_selector.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;
    }
.end annotation


# static fields
.field private static final LAST_USED_COLOR:Ljava/lang/String; = "last_colors"

.field private static final LAST_USED_GRADIENT:Ljava/lang/String; = "last_gradients"

.field public static TYPE_COLOR:I = 0x1

.field public static TYPE_GRADIENT:I = 0x2


# instance fields
.field colorsAdded:Z

.field currColor:I

.field currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field fillType:I

.field gradientsAdded:Z

.field private isAutomatic:Z

.field mColorListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;

.field private showAutomatic:Z


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 16

    .line 84
    invoke-direct {p0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 38
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->colorsAdded:Z

    .line 39
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->gradientsAdded:Z

    .line 40
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->isAutomatic:Z

    .line 41
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->showAutomatic:Z

    .line 85
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f0d0034

    invoke-static {p1, v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 86
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->fillType:I

    .line 87
    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->currColor:I

    const/4 p1, 0x0

    if-eqz p5, :cond_22

    .line 88
    invoke-virtual {p5}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p4

    goto :goto_23

    :cond_22
    move-object p4, p1

    :goto_23
    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const p4, 0x7f0a021e

    .line 89
    invoke-virtual {p0, p4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Linfo/hoang8f/android/segmented/SegmentedGroup;

    .line 90
    const-string p5, "#e91e63"

    invoke-static {p5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p5

    const/4 v0, -0x1

    invoke-virtual {p4, p5, v0}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setTintColor(II)V

    const/4 p5, 0x1

    .line 91
    invoke-virtual {p4, p5, p1}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setLayerType(ILandroid/graphics/Paint;)V

    .line 92
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p1, 0x28

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->dpToPixels(I)I

    move-result v0

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->dpToPixels(I)I

    move-result p1

    invoke-direct {v5, v0, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 p1, 0x11

    .line 93
    iput p1, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 p1, 0xa

    .line 94
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->dpToPixels(I)I

    move-result v0

    iput v0, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 95
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->dpToPixels(I)I

    move-result p1

    iput p1, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const p1, 0x7f0a011e

    .line 96
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v4, p1

    check-cast v4, Landroid/widget/LinearLayout;

    const p1, 0x7f0a0191

    .line 97
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v6, p1

    check-cast v6, Landroid/widget/LinearLayout;

    const p1, 0x7f0a011f

    .line 98
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v7, p1

    check-cast v7, Landroid/widget/LinearLayout;

    const p1, 0x7f0a0192

    .line 99
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v8, p1

    check-cast v8, Landroid/widget/LinearLayout;

    const p1, 0x7f0a00fd

    .line 100
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v3, p1

    check-cast v3, Landroid/widget/LinearLayout;

    const p1, 0x7f0a015e

    .line 101
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p1

    move-object v2, p1

    check-cast v2, Landroid/widget/LinearLayout;

    const p1, 0x7f0a00f7

    .line 102
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    const p1, 0x7f0a015a

    .line 103
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    .line 104
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$1;

    move-object v1, p0

    invoke-direct/range {v0 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    invoke-virtual {p4, v0}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    const p4, 0x7f0a0117

    .line 134
    invoke-virtual {p0, p4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/ImageButton;

    const v0, 0x7f0a0119

    .line 135
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    .line 136
    sget v9, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {p4, v9}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 137
    sget v9, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v0, v9}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 138
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$2;

    invoke-direct {v9, p0, v6, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V

    invoke-virtual {p4, v9}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 168
    new-instance p4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$3;

    invoke-direct {p4, p0, v8, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V

    invoke-virtual {v0, p4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 p4, 0x8

    if-eqz p2, :cond_f6

    .line 194
    sget v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    if-ne p3, v0, :cond_e9

    goto :goto_f6

    .line 200
    :cond_e9
    invoke-virtual {v3, p4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 201
    invoke-virtual {p0, v7, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->insertDefaultGradients(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 202
    invoke-virtual {p0, v8, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->insertLastUsedGradients(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 203
    invoke-virtual {p1, p5}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_ff

    .line 195
    :cond_f6
    :goto_f6
    invoke-virtual {v2, p4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 196
    invoke-virtual {p0, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->insertDefaultColors(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 197
    invoke-virtual {p0, v6, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->insertLastUsedColors(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V

    :goto_ff
    if-nez p2, :cond_10d

    const p1, 0x7f0a021d

    .line 206
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 207
    invoke-virtual {p1, p4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_10d
    return-void
.end method


# virtual methods
.method dpToPixels(I)I
    .registers 4

    .line 212
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 214
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method public getCurrColor()I
    .registers 2

    .line 229
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->currColor:I

    return v0
.end method

.method public getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 2

    .line 233
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-object v0
.end method

.method public getFillType()I
    .registers 2

    .line 225
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->fillType:I

    return v0
.end method

.method public insertDefaultColors(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V
    .registers 11

    .line 237
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->defaultColors:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 240
    :try_start_12
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1
    :try_end_16
    .catch Ljava/lang/IllegalArgumentException; {:try_start_12 .. :try_end_16} :catch_18

    :goto_16
    move v5, v1

    goto :goto_1a

    :catch_18
    const/4 v1, -0x1

    goto :goto_16

    .line 245
    :goto_1a
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;-><init>(Landroid/content/Context;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V

    .line 246
    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 247
    invoke-virtual {p1, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_6

    :cond_2d
    const/4 p1, 0x1

    .line 249
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->colorsAdded:Z

    return-void
.end method

.method public insertDefaultGradients(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V
    .registers 11

    .line 283
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->defaultGradients:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 284
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->getContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v1, :cond_1f

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    goto :goto_20

    :cond_1f
    const/4 v1, 0x0

    :goto_20
    move-object v6, v1

    const/4 v7, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;-><init>(Landroid/content/Context;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V

    .line 285
    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 286
    invoke-virtual {p1, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_6

    :cond_2e
    const/4 p1, 0x1

    .line 288
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->gradientsAdded:Z

    return-void
.end method

.method public insertLastUsedColors(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V
    .registers 11

    .line 252
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 253
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    .line 255
    const-string v1, "last_colors"

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getListInt(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 256
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_3f

    .line 257
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    .line 258
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;-><init>(Landroid/content/Context;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V

    .line 259
    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 260
    invoke-virtual {p1, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1c

    :cond_3f
    return-void
.end method

.method public insertLastUsedGradients(Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V
    .registers 11

    .line 265
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 266
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    .line 268
    const-string v1, "last_gradients"

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 269
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_40

    .line 270
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 271
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->getContext()Landroid/content/Context;

    move-result-object v3

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v6, v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(Ljava/lang/String;)V

    const/4 v7, 0x0

    const/4 v4, 0x2

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;-><init>(Landroid/content/Context;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V

    .line 272
    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 273
    invoke-virtual {p1, v2, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_1c

    :cond_40
    return-void
.end method

.method public isAutomatic()Z
    .registers 2

    .line 63
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->isAutomatic:Z

    return v0
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 49
    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    .line 50
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->getType()I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->fillType:I

    .line 51
    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    if-ne v0, v1, :cond_13

    .line 52
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->getDisplayColor()I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->currColor:I

    goto :goto_29

    .line 53
    :cond_13
    sget v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-ne v0, v1, :cond_29

    .line 54
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->getDisplayGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v0

    if-eqz v0, :cond_26

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->getDisplayGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p1

    goto :goto_27

    :cond_26
    const/4 p1, 0x0

    :goto_27
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 55
    :cond_29
    :goto_29
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->reportColorChange()V

    return-void
.end method

.method public reportColorChange()V
    .registers 5

    .line 278
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->mColorListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;

    if-eqz v0, :cond_d

    .line 279
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->fillType:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->currColor:I

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-interface {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;->colorChanged(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    :cond_d
    return-void
.end method

.method public setIsAutomatic(Z)V
    .registers 3

    .line 67
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->isAutomatic:Z

    const v0, 0x7f0a00bb

    .line 68
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RadioButton;

    if-eqz p1, :cond_11

    const/4 p1, 0x1

    .line 70
    invoke-virtual {v0, p1}, Landroid/widget/RadioButton;->setChecked(Z)V

    :cond_11
    return-void
.end method

.method public setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->mColorListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;

    return-void
.end method

.method public setParamsQuietly(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 4

    .line 218
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->currColor:I

    if-eqz p3, :cond_9

    .line 219
    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p2

    goto :goto_a

    :cond_9
    const/4 p2, 0x0

    :goto_a
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 220
    sget p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const/4 p3, 0x1

    if-ne p1, p2, :cond_1e

    const p1, 0x7f0a00f7

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    invoke-virtual {p1, p3}, Landroid/widget/RadioButton;->setChecked(Z)V

    return-void

    :cond_1e
    const p1, 0x7f0a015a

    .line 221
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    invoke-virtual {p1, p3}, Landroid/widget/RadioButton;->setChecked(Z)V

    return-void
.end method

.method public setShowAutomatic(ZZ)V
    .registers 4

    .line 75
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->showAutomatic:Z

    const p1, 0x7f0a00bb

    .line 76
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    if-eqz p2, :cond_11

    const/4 v0, 0x1

    .line 78
    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    :cond_11
    const/4 v0, 0x0

    .line 80
    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setVisibility(I)V

    .line 81
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->isAutomatic:Z

    return-void
.end method
