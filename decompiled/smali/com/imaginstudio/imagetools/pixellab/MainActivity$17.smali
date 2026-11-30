.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    .line 1001
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    const/4 v0, 0x1

    .line 1008
    :try_start_1
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->hasHistory()Z

    move-result v1

    if-eqz v1, :cond_1e

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->shouldAutoSave()Z

    move-result v1

    if-eqz v1, :cond_1e

    .line 1009
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1d} :catch_36
    .catchall {:try_start_1 .. :try_end_1d} :catchall_34

    const/4 v0, 0x2

    .line 1027
    :cond_1e
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveHandler:Landroid/os/Handler;
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveRunnable:Ljava/lang/Runnable;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveInterval:J
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1600(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)J

    move-result-wide v3

    int-to-long v5, v0

    mul-long/2addr v3, v5

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :catchall_34
    move-exception v1

    goto :goto_50

    :catch_36
    move-exception v1

    .line 1025
    :try_start_37
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V
    :try_end_3a
    .catchall {:try_start_37 .. :try_end_3a} :catchall_34

    .line 1027
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveHandler:Landroid/os/Handler;
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Landroid/os/Handler;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveRunnable:Ljava/lang/Runnable;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveInterval:J
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1600(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)J

    move-result-wide v3

    int-to-long v5, v0

    mul-long/2addr v3, v5

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :goto_50
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveHandler:Landroid/os/Handler;
    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Landroid/os/Handler;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveRunnable:Ljava/lang/Runnable;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveInterval:J
    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1600(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)J

    move-result-wide v4

    int-to-long v6, v0

    mul-long/2addr v4, v6

    invoke-virtual {v2, v3, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1028
    throw v1
.end method
