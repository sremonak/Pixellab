.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;

.field final synthetic val$finalDone:Z


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1751
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$2;->val$finalDone:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 3

    .line 1754
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_40

    .line 1755
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$2;->val$finalDone:Z

    if-nez v0, :cond_1d

    .line 1756
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v1, 0x7f11010b

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(I)V

    goto :goto_29

    .line 1758
    :cond_1d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v1, 0x7f110135

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(I)V

    .line 1760
    :goto_29
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->val$pr:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_40

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->val$pr:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_40

    .line 1762
    :try_start_39
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$2;->this$2:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->val$pr:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_40
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_40} :catch_40

    :catch_40
    :cond_40
    return-void
.end method
