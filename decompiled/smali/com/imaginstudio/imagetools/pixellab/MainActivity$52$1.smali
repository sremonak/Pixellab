.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$1;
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


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;)V
    .registers 2

    .line 2801
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 4

    .line 2804
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v2, 0x7f110197

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    .line 2805
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->doAfterDone()V
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->access$2100(Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;)V

    return-void
.end method
