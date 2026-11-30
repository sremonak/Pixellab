.class Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;
.super Ljava/lang/Object;
.source "imageSizeDialog.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;)V
    .registers 2

    .line 191
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    const/4 v0, -0x2

    if-eq p2, v0, :cond_25

    const/4 p1, -0x1

    if-eq p2, p1, :cond_7

    goto :goto_24

    .line 195
    :cond_7
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->listener:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;

    if-eqz p1, :cond_24

    .line 196
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->listener:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    iget p2, p2, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currWidth:I

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->currHeight:I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->keepCropSwitch:Landroidx/appcompat/widget/SwitchCompat;

    invoke-virtual {v1}, Landroidx/appcompat/widget/SwitchCompat;->isChecked()Z

    move-result v1

    invoke-interface {p1, p2, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;->onSizePicked(IIZ)V

    :cond_24
    :goto_24
    return-void

    .line 200
    :cond_25
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
