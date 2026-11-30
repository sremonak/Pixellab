.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$17$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;)V
    .registers 2

    .line 1009
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBackground()V
    .registers 2

    .line 1014
    :try_start_0
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSave()V
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    .line 1015
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->autoSaveDone()V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception v0

    .line 1018
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method
