.class Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;
.super Ljava/lang/Object;
.source "colorPickerAdvanced.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

    .line 130
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    const-string p1, "#"

    .line 133
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->hexValue:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    .line 136
    :try_start_e
    invoke-virtual {v0, p1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_20

    .line 137
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 139
    :cond_20
    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p1
    :try_end_24
    .catch Ljava/lang/IllegalArgumentException; {:try_start_e .. :try_end_24} :catch_25

    goto :goto_3c

    .line 141
    :catch_25
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->getCurrentColor()I
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->access$000(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;)I

    move-result p1

    .line 142
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f110136

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 144
    :goto_3c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->setRGBFields(I)V

    .line 145
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->acceptHex:Landroid/widget/ImageButton;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 146
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->updateHexField(I)V
    invoke-static {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;->access$100(Lcom/imaginstudio/imagetools/pixellab/colorPickerAdvanced;I)V

    return-void
.end method
