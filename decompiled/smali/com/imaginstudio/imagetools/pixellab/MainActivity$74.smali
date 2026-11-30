.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$74;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V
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

    .line 3637
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$74;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 3640
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$74;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isNetworkAvailable()Z
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2900(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Z

    move-result v0

    if-eqz v0, :cond_17

    .line 3641
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$74;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getDeviceName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 3642
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->show()V

    return-void

    .line 3644
    :cond_17
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$74;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v1, 0x7f110106

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    return-void
.end method
