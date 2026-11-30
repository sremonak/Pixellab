.class public Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;
.super Landroid/app/AlertDialog;
.source "imageSizeDialog.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;
    }
.end annotation


# instance fields
.field aspectX:I

.field aspectY:I

.field currHeight:I

.field currWidth:I

.field dialogLayout:Landroid/view/View;

.field private final edit_image_height:Landroid/widget/EditText;

.field private final edit_image_width:Landroid/widget/EditText;

.field keepCropSwitch:Landroidx/appcompat/widget/SwitchCompat;

.field listener:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;

.field private onClickListener:Landroid/content/DialogInterface$OnClickListener;

.field preset_spinner:Landroid/widget/Spinner;

.field private final text_aspect_info:Landroid/widget/TextView;


# direct methods
.method protected constructor <init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;)V
    .registers 9

    .line 38
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 29
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->listener:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;

    const/4 v1, 0x1

    .line 30
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    .line 31
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    .line 32
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectX:I

    .line 33
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectY:I

    .line 191
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    .line 39
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d004b

    .line 40
    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    .line 41
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->setView(Landroid/view/View;)V

    .line 42
    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->listener:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;

    const p5, 0x104000a

    .line 43
    invoke-virtual {p1, p5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p5

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v1, -0x1

    invoke-virtual {p0, v1, p5, v0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    const/high16 p5, 0x1040000

    .line 44
    invoke-virtual {p1, p5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    iget-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->onClickListener:Landroid/content/DialogInterface$OnClickListener;

    const/4 v0, -0x2

    invoke-virtual {p0, v0, p1, p5}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->setButton(ILjava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)V

    .line 45
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    .line 46
    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    .line 51
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    const p5, 0x7f0a00b3

    invoke-virtual {p1, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->preset_spinner:Landroid/widget/Spinner;

    .line 52
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    const p5, 0x7f0a017e

    invoke-virtual {p1, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->text_aspect_info:Landroid/widget/TextView;

    .line 53
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    const p5, 0x7f0a0180

    invoke-virtual {p1, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_width:Landroid/widget/EditText;

    .line 54
    iget-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    const v0, 0x7f0a017f

    invoke-virtual {p5, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Landroid/widget/EditText;

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_height:Landroid/widget/EditText;

    .line 55
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectX:I

    .line 56
    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectY:I

    .line 57
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->updateAspect()V

    .line 58
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->updateTextFieldsVal()V

    .line 59
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->preset_spinner:Landroid/widget/Spinner;

    new-instance p4, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$1;

    invoke-direct {p4, p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;)V

    invoke-virtual {p3, p4}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 70
    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$2;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;)V

    invoke-virtual {p1, p3}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 87
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$3;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;)V

    invoke-virtual {p5, p1}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 104
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a018f

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/SwitchCompat;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->keepCropSwitch:Landroidx/appcompat/widget/SwitchCompat;

    .line 105
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a0190

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p2, :cond_b7

    const/4 p2, 0x0

    goto :goto_b9

    :cond_b7
    const/16 p2, 0x8

    :goto_b9
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;I)V
    .registers 2

    .line 21
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->applyPreset(I)V

    return-void
.end method

.method private applyPreset(I)V
    .registers 5

    .line 140
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    .line 141
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    packed-switch p1, :pswitch_data_30

    move p1, v0

    move v2, v1

    goto :goto_26

    :pswitch_a
    const/16 p1, 0x5dc

    const/16 v2, 0x1f4

    goto :goto_26

    :pswitch_f
    const/16 p1, 0x848

    const/16 v2, 0x4a8

    goto :goto_26

    :pswitch_14
    const/16 p1, 0x3d5

    const/16 v2, 0x16b

    goto :goto_26

    :pswitch_19
    const/16 p1, 0x500

    const/16 v2, 0x2d0

    goto :goto_26

    :pswitch_1e
    const/16 p1, 0xa00

    const/16 v2, 0x5a0

    goto :goto_26

    :pswitch_23
    const/16 p1, 0x400

    move v2, p1

    :goto_26
    if-ne p1, v0, :cond_2c

    if-eq v2, v1, :cond_2b

    goto :goto_2c

    :cond_2b
    return-void

    .line 170
    :cond_2c
    :goto_2c
    invoke-virtual {p0, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->setSize(II)V

    return-void

    :pswitch_data_30
    .packed-switch 0x1
        :pswitch_23
        :pswitch_23
        :pswitch_1e
        :pswitch_19
        :pswitch_14
        :pswitch_f
        :pswitch_a
    .end packed-switch
.end method

.method public static asFraction(JJ)[I
    .registers 6

    .line 185
    invoke-static {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->gcm(JJ)J

    move-result-wide v0

    .line 187
    div-long/2addr p0, v0

    long-to-int p0, p0

    .line 188
    div-long/2addr p2, v0

    long-to-int p1, p2

    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0
.end method

.method public static gcm(JJ)J
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-nez v0, :cond_7

    return-wide p0

    .line 181
    :cond_7
    rem-long/2addr p0, p2

    invoke-static {p2, p3, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->gcm(JJ)J

    move-result-wide p0

    return-wide p0
.end method


# virtual methods
.method commitValue(Landroid/text/Editable;)I
    .registers 3

    const/16 v0, 0x64

    if-nez p1, :cond_5

    return v0

    .line 116
    :cond_5
    :try_start_5
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_d} :catch_d

    :catch_d
    const/4 p1, 0x1

    .line 120
    invoke-static {p1, v0}, Ljava/lang/Math;->max(II)I

    move-result p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 208
    :try_start_0
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V
    :try_end_9
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_9} :catch_a

    goto :goto_e

    :catch_a
    move-exception v0

    .line 211
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 213
    :goto_e
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method setSize(II)V
    .registers 4

    .line 131
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    .line 132
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    .line 133
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_width:Landroid/widget/EditText;

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 134
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_height:Landroid/widget/EditText;

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 135
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_height:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    .line 136
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_width:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p2

    invoke-interface {p2}, Landroid/text/Editable;->length()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setSelection(I)V

    .line 137
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->updateAspect()V

    return-void
.end method

.method updateAspect()V
    .registers 5

    .line 174
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    int-to-long v0, v0

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    int-to-long v2, v2

    invoke-static {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->asFraction(JJ)[I

    move-result-object v0

    const/4 v1, 0x0

    .line 175
    aget v1, v0, v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectX:I

    const/4 v1, 0x1

    .line 176
    aget v0, v0, v1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectY:I

    .line 177
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectX:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ":"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->aspectY:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 178
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->text_aspect_info:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method updateTextFieldsVal()V
    .registers 3

    .line 125
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_width:Landroid/widget/EditText;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 126
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_height:Landroid/widget/EditText;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 127
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_height:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    .line 128
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->edit_image_width:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v1

    invoke-interface {v1}, Landroid/text/Editable;->length()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/widget/EditText;->setSelection(I)V

    return-void
.end method
