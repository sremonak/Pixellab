.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;

.field final synthetic val$bundleSave:Landroid/os/Bundle;

.field final synthetic val$pr:Landroid/app/ProgressDialog;

.field final synthetic val$whereToSaveStyleData:Ljava/io/File;

.field final synthetic val$whereToSaveStyleDir:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;Landroid/os/Bundle;Ljava/io/File;Ljava/io/File;Landroid/app/ProgressDialog;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1707
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->val$bundleSave:Landroid/os/Bundle;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->val$whereToSaveStyleDir:Ljava/io/File;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->val$whereToSaveStyleData:Ljava/io/File;

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->val$pr:Landroid/app/ProgressDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBackground()V
    .registers 5

    .line 1712
    :try_start_0
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->val$bundleSave:Landroid/os/Bundle;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->val$whereToSaveStyleDir:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    invoke-virtual {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doOpOnBundleRes(Landroid/os/Bundle;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;)Landroid/os/Bundle;

    .line 1714
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->val$whereToSaveStyleDir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 1715
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    .line 1716
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/textstyles"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1715
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->putNoMediaHere(Ljava/io/File;)V

    .line 1717
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->val$bundleSave:Landroid/os/Bundle;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/BundleJSONConverter;->convertToJSON(Landroid/os/Bundle;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_59

    .line 1719
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1721
    new-instance v1, Ljava/io/FileWriter;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->val$whereToSaveStyleData:Ljava/io/File;

    invoke-direct {v1, v2}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 1722
    new-instance v2, Ljava/io/BufferedWriter;

    invoke-direct {v2, v1}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 1723
    invoke-virtual {v2, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 1724
    invoke-virtual {v2}, Ljava/io/BufferedWriter;->close()V
    :try_end_59
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_59} :catch_5b

    :cond_59
    const/4 v0, 0x1

    goto :goto_5c

    :catch_5b
    const/4 v0, 0x0

    .line 1731
    :goto_5c
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    if-nez v0, :cond_6b

    .line 1748
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;->val$whereToSaveStyleDir:Ljava/io/File;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    .line 1751
    :cond_6b
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$2;

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$33$1;Z)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    return-void
.end method
