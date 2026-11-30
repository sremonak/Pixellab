.class Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$1;
.super Ljava/lang/Object;
.source "colorPickerDialog.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ColorPickerSlider$colorSliderEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/colorPickerDialog$OnColorSelectedListener;)V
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

    .line 61
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onColorChanged(F)V
    .registers 3

    .line 64
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->colorPickerView:Lcom/imaginstudio/imagetools/pixellab/ColorPicker;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerDialog;)Lcom/imaginstudio/imagetools/pixellab/ColorPicker;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ColorPicker;->setSaturation(F)V

    return-void
.end method
