.class Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;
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

    .line 110
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .registers 2

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .registers 5

    .line 118
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget-boolean p1, p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->justifiedEdit:Z

    const/4 p2, 0x0

    if-nez p1, :cond_f

    .line 119
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->acceptHex:Landroid/widget/ImageButton;

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setVisibility(I)V

    return-void

    .line 121
    :cond_f
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iput-boolean p2, p1, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->justifiedEdit:Z

    return-void
.end method
