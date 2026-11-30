.class Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;
.super Ljava/lang/Object;
.source "colorPickerAdvanced.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)V
    .registers 2

    .line 90
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 3

    .line 103
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->bValue:Landroid/widget/EditText;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->commitEditTextValue(Landroid/widget/EditText;)I

    move-result p1

    .line 104
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    if-eq v0, p1, :cond_17

    .line 105
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->currBlueVal:I

    .line 106
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->updateHexField()V

    :cond_17
    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method
