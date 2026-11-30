.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$60;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createSaveMenu()V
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

    .line 3536
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$60;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 3539
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$60;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentProjectDir:Ljava/lang/String;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2800(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_2f

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$60;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentProjectDir:Ljava/lang/String;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2800(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2f

    .line 3540
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$60;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentProjectDir:Ljava/lang/String;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2800(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$60;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentProjectDir:Ljava/lang/String;
    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2800(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrentAsPresetOverwrite(Ljava/lang/String;)V
    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    :cond_2f
    return-void
.end method
