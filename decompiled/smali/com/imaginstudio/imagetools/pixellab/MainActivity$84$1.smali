.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$84$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$84;->onClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$84;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$84;)V
    .registers 2

    .line 3943
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$84$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$84;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 3946
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$84$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$84;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$84;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->gallerySaveButton:Landroid/widget/Button;

    invoke-virtual {p1}, Landroid/widget/Button;->performClick()Z

    return-void
.end method
