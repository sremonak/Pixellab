.class Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$6;
.super Ljava/lang/Object;
.source "colorPickerAdvanced.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;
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

    .line 190
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const/4 v0, -0x2

    if-eq p2, v0, :cond_17

    const/4 p1, -0x1

    if-eq p2, p1, :cond_7

    return-void

    .line 194
    :cond_7
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->getCurrentColor()I
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)I

    move-result p1

    .line 195
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->onColorSelectedListener:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->access$200(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$ColorPickedListener;->colorPicked(I)V

    return-void

    .line 198
    :cond_17
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
