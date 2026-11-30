.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;)V
    .registers 2

    .line 3204
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 5

    .line 3208
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->invalidate()V

    .line 3209
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    .line 3210
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/presets/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->val$chosenName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3213
    :try_start_32
    new-instance v1, Ljava/io/FileOutputStream;

    new-instance v2, Ljava/io/File;

    const-string v3, "thumb"

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 3214
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveAPreview()Landroid/graphics/Bitmap;

    move-result-object v0

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v3, 0x64

    invoke-virtual {v0, v2, v3, v1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_4d
    .catch Ljava/io/FileNotFoundException; {:try_start_32 .. :try_end_4d} :catch_4e

    return-void

    :catch_4e
    move-exception v0

    .line 3216
    invoke-virtual {v0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    return-void
.end method
