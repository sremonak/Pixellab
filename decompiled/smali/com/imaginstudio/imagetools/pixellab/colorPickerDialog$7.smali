.class Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$7;
.super Ljava/lang/Object;
.source "colorPickerDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)V
    .registers 2

    .line 147
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const/4 v0, -0x2

    if-eq p2, v0, :cond_1b

    const/4 p1, -0x1

    if-eq p2, p1, :cond_7

    return-void

    .line 151
    :cond_7
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->colorPickerView:Lcom/imaginstudio/imagetools/pixellab/ColorPicker;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object p1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->getColor()I

    move-result p1

    .line 152
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$7;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->onColorSelectedListener:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$200(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;->onColorSelected(I)V

    return-void

    .line 155
    :cond_1b
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
