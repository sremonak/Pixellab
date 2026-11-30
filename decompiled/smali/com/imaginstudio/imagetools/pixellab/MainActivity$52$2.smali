.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$2;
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

    .line 2813
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 5

    .line 2816
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$pr:Landroid/app/ProgressDialog;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f110081

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setProgressMessage(Landroid/app/ProgressDialog;Ljava/lang/String;)V
    invoke-static {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2200(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/app/ProgressDialog;Ljava/lang/String;)V

    return-void
.end method
