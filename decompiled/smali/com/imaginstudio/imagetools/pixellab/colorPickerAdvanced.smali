.class public Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;
.super Landroid/app/AlertDialog;
.source "colorPickerAdvanced.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;
    }
.end annotation


# instance fields
.field acceptHex:Landroid/widget/ImageButton;

.field bValue:Landroid/widget/EditText;

.field currBlueVal:I

.field currGreenVal:I

.field currRedVal:I

.field dialogLayout:Landroid/view/View;

.field gValue:Landroid/widget/EditText;

.field hexValue:Landroid/widget/EditText;

.field justifiedEdit:Z

.field newColorButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

.field private onClickListener:Landroid/content/DialogInterface$OnClickListener;

.field private final onColorSelectedListener:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;

.field rValue:Landroid/widget/EditText;


# direct methods
.method protected constructor <init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;)V
    .registers 12

    .line 38
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 32
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->justifiedEdit:Z

    .line 33
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currRedVal:I

    .line 34
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currGreenVal:I

    .line 35
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    .line 190
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$6;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    .line 39
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->onColorSelectedListener:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;

    .line 40
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p3

    const v1, 0x7f0d0032

    const/4 v2, 0x0

    .line 41
    invoke-virtual {p3, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    .line 42
    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->setView(Landroid/view/View;)V

    const p3, 0x104000a

    .line 43
    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v2, -0x1

    invoke-virtual {p0, v2, p3, v1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    const/high16 p3, 0x1040000

    .line 44
    invoke-virtual {p1, p3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v1, -0x2

    invoke-virtual {p0, v1, p1, p3}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 45
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a01f2

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->rValue:Landroid/widget/EditText;

    .line 46
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a0157

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->gValue:Landroid/widget/EditText;

    .line 47
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a00bc

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->bValue:Landroid/widget/EditText;

    .line 48
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a016c

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->hexValue:Landroid/widget/EditText;

    .line 49
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a000d

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->acceptHex:Landroid/widget/ImageButton;

    .line 50
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->rValue:Landroid/widget/EditText;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$1;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 70
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->gValue:Landroid/widget/EditText;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$2;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 90
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->bValue:Landroid/widget/EditText;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 110
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->hexValue:Landroid/widget/EditText;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 130
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->acceptHex:Landroid/widget/ImageButton;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V

    invoke-virtual {p1, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 150
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a00fc

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    .line 152
    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v1, 0x28

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dpToPixels(I)I

    move-result v2

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dpToPixels(I)I

    move-result v1

    invoke-direct {p3, v2, v1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v1, 0x3

    .line 153
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dpToPixels(I)I

    move-result v1

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    const/16 v1, 0x11

    .line 154
    iput v1, p3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 155
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x1

    move v5, p2

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;-><init>(Landroid/content/Context;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->newColorButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    .line 156
    invoke-virtual {p1, v2, v0, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 158
    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->setRGBFields(I)V

    .line 159
    invoke-direct {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->updateHexField(I)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)I
    .registers 1

    .line 24
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->getCurrentColor()I

    move-result p0

    return p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;I)V
    .registers 2

    .line 24
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->updateHexField(I)V

    return-void
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;
    .registers 1

    .line 24
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->onColorSelectedListener:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;

    return-object p0
.end method

.method private getCurrentColor()I
    .registers 4

    .line 223
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currRedVal:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currGreenVal:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    return v0
.end method

.method private updateHexField(I)V
    .registers 5

    const/4 v0, 0x1

    .line 162
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->justifiedEdit:Z

    .line 165
    :try_start_3
    const-string v1, "%06X"

    const v2, 0xffffff

    and-int/2addr p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p1, v0, v2

    invoke-static {v1, v0}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_16} :catch_17

    goto :goto_18

    :catch_17
    const/4 p1, 0x0

    :goto_18
    if-eqz p1, :cond_2c

    .line 170
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->hexValue:Landroid/widget/EditText;

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 171
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->hexValue:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    .line 173
    :cond_2c
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->newColorButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currRedVal:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currGreenVal:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    invoke-static {v0, v1, v2}, Landroid/graphics/Color;->rgb(III)I

    move-result v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton;->setDisplayColor(I)V

    return-void
.end method


# virtual methods
.method commitEditTextValue(Landroid/widget/EditText;)I
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_3d

    .line 204
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    if-nez v1, :cond_a

    goto :goto_3d

    .line 210
    :cond_a
    :try_start_a
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_16} :catch_18

    const/4 v2, 0x1

    goto :goto_1a

    :catch_18
    move v1, v0

    move v2, v1

    :goto_1a
    const/16 v3, 0xff

    if-eqz v2, :cond_22

    if-ltz v1, :cond_22

    if-le v1, v3, :cond_3c

    .line 215
    :cond_22
    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 216
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 217
    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-interface {v0}, Landroid/text/Editable;->length()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setSelection(I)V

    :cond_3c
    return v1

    :cond_3d
    :goto_3d
    return v0
.end method

.method dpToPixels(I)I
    .registers 4

    .line 176
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->dialogLayout:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 177
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method setRGBFields(I)V
    .registers 3

    .line 183
    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currRedVal:I

    .line 184
    invoke-static {p1}, Landroid/graphics/Color;->green(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currGreenVal:I

    .line 185
    invoke-static {p1}, Landroid/graphics/Color;->blue(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    .line 186
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->gValue:Landroid/widget/EditText;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currGreenVal:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 187
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->bValue:Landroid/widget/EditText;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 188
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->rValue:Landroid/widget/EditText;

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currRedVal:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method updateHexField()V
    .registers 2

    .line 180
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->getCurrentColor()I

    move-result v0

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->updateHexField(I)V

    return-void
.end method
