.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

.field final synthetic val$finalSavingDone:Z

.field final synthetic val$whereToSave:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;ZLjava/io/File;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2833
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->val$finalSavingDone:Z

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->val$whereToSave:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 4

    .line 2836
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->doAfterDone()V
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->access$2100(Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;)V

    .line 2837
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->val$finalSavingDone:Z

    if-eqz v0, :cond_57

    .line 2838
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dismissExportDialog(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V
    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2300(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V

    .line 2839
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v2, 0x7f11012d

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    .line 2841
    :try_start_26
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->val$whereToSave:Ljava/io/File;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->putInGalleryAndShare(Ljava/io/File;)V
    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->access$2400(Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;Ljava/io/File;)V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_2d} :catch_2e
    .catch Ljava/lang/Error; {:try_start_26 .. :try_end_2d} :catch_4f

    goto :goto_4f

    :catch_2e
    move-exception v0

    .line 2844
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const-string v2, "An error has occurred while sharing the image!"

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    .line 2845
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mylog errors saving image: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "test"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2849
    :catch_4f
    :goto_4f
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showInterstitial()V

    return-void

    .line 2851
    :cond_57
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v2, 0x7f110109

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    return-void
.end method
