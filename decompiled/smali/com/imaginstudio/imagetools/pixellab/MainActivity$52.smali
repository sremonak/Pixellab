.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exportImage(IILandroid/graphics/Bitmap$CompressFormat;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;ZLjava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$canvas:Landroid/graphics/Canvas;

.field final synthetic val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

.field final synthetic val$finalTextLayer:Landroid/graphics/Bitmap;

.field final synthetic val$format:Landroid/graphics/Bitmap$CompressFormat;

.field final synthetic val$pr:Landroid/app/ProgressDialog;

.field final synthetic val$share:Z

.field final synthetic val$shareTo:Ljava/lang/String;

.field final synthetic val$wantedOutputHeight:I

.field final synthetic val$wantedOutputWidth:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/graphics/Canvas;Landroid/app/ProgressDialog;Landroid/graphics/Bitmap;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;Landroid/graphics/Bitmap$CompressFormat;ZLjava/lang/String;II)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2784
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$canvas:Landroid/graphics/Canvas;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$pr:Landroid/app/ProgressDialog;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$finalTextLayer:Landroid/graphics/Bitmap;

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$exporter:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iput-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$format:Landroid/graphics/Bitmap$CompressFormat;

    iput-boolean p7, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$share:Z

    iput-object p8, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$shareTo:Ljava/lang/String;

    iput p9, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$wantedOutputWidth:I

    iput p10, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$wantedOutputHeight:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic access$2100(Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;)V
    .registers 1

    .line 2784
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->doAfterDone()V

    return-void
.end method

.method static synthetic access$2400(Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;Ljava/io/File;)V
    .registers 2

    .line 2784
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->putInGalleryAndShare(Ljava/io/File;)V

    return-void
.end method

.method private doAfterDone()V
    .registers 4

    .line 2859
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$pr:Landroid/app/ProgressDialog;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dismissProgressDialog(Landroid/app/ProgressDialog;)V
    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/app/ProgressDialog;)V

    .line 2860
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/high16 v1, 0x3f800000    # 1.0f

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setRenderMode(ZF)V

    .line 2861
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2862
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground()V

    .line 2863
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->redrawAll()V

    return-void
.end method

.method private getWhereToSave()Ljava/io/File;
    .registers 5

    .line 2909
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    new-instance v1, Ljava/text/SimpleDateFormat;

    const-string v2, "yyyyMMdd_HHmmss"

    invoke-direct {v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v2, Ljava/util/Date;

    invoke-direct {v2}, Ljava/util/Date;-><init>()V

    invoke-virtual {v1, v2}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 2910
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$format:Landroid/graphics/Bitmap$CompressFormat;

    sget-object v2, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    if-ne v1, v2, :cond_21

    const-string v1, ".png"

    goto :goto_23

    :cond_21
    const-string v1, ".jpg"

    :goto_23
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2913
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v3, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "Documents/pixelLab"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2915
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 2916
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v2
.end method

.method private putInGalleryAndShare(Ljava/io/File;)V
    .registers 8

    .line 2867
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$format:Landroid/graphics/Bitmap$CompressFormat;

    sget-object v1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    if-ne v0, v1, :cond_9

    const-string v0, "png"

    goto :goto_b

    :cond_9
    const-string v0, "jpg"

    :goto_b
    const-string v1, "image/"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2868
    const-string v1, "mylog putInGalleryAndShare point 1"

    const-string v2, "test"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2869
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-static {v1, v3, v4, v5}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    .line 2871
    const-string v1, "mylog putInGalleryAndShare point 2"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2872
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const-string v3, "com.imaginstudio.imagetools.pixellab.fileprovider"

    invoke-static {v1, v3, p1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    .line 2874
    const-string v1, "mylog putInGalleryAndShare point 3"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2875
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "mylog putInGalleryAndShare uri: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2876
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$share:Z

    const/4 v2, 0x1

    const-string v3, "android.intent.extra.STREAM"

    const-string v4, "android.intent.action.SEND"

    if-eqz v1, :cond_7e

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$shareTo:Ljava/lang/String;

    if-nez v5, :cond_7e

    .line 2877
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const/high16 v4, 0x80000

    .line 2878
    invoke-virtual {v1, v4}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2879
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2880
    invoke-virtual {v1, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 2886
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2887
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v0, 0x7f11012e

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startActivity(Landroid/content/Intent;)V

    return-void

    :cond_7e
    if-eqz v1, :cond_ac

    .line 2889
    new-instance v1, Landroid/content/Intent;

    invoke-direct {v1, v4}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 2890
    invoke-virtual {v1, v0}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 2891
    const-string v0, "android.intent.extra.TEXT"

    const-string v4, "made using PixelLab"

    invoke-virtual {v1, v0, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2892
    invoke-virtual {v1, v3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 2893
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$shareTo:Ljava/lang/String;

    invoke-virtual {v1, p1}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    .line 2894
    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 2901
    :try_start_9a
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startActivity(Landroid/content/Intent;)V
    :try_end_9f
    .catch Landroid/content/ActivityNotFoundException; {:try_start_9a .. :try_end_9f} :catch_a0

    return-void

    .line 2903
    :catch_a0
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v0, 0x7f110100

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    :cond_ac
    return-void
.end method

.method private saveBitmapToStorage(Landroid/graphics/Bitmap;Ljava/io/File;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 2921
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mylog saveBitmapToStorage whereToSave: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "test"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/16 v0, 0x64

    .line 2923
    :try_start_15
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 2924
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$wantedOutputWidth:I

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$wantedOutputHeight:I

    const/4 v5, 0x1

    invoke-static {p1, v3, v4, v5}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$format:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {v3, v4, v0, v2}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_28
    .catchall {:try_start_15 .. :try_end_28} :catchall_29

    return-void

    :catchall_29
    move-exception v2

    .line 2927
    new-instance v3, Ljava/io/FileOutputStream;

    invoke-direct {v3, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 2928
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$format:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p1, p2, v0, v3}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 2929
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "mylog errors saveBitmapToStorage: "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method public doOnBackground()V
    .registers 6

    .line 2788
    const-string v0, "Test"

    :try_start_2
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$canvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->draw(Landroid/graphics/Canvas;)V

    .line 2789
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1e

    .line 2790
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$canvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->draw(Landroid/graphics/Canvas;)V

    .line 2792
    :cond_1e
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->getVisibility()I

    move-result v1

    if-nez v1, :cond_31

    .line 2793
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$canvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->draw(Landroid/graphics/Canvas;)V

    .line 2795
    :cond_31
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$canvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->draw(Landroid/graphics/Canvas;)V

    .line 2796
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->getVisibility()I

    move-result v1

    if-nez v1, :cond_4d

    .line 2797
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$canvas:Landroid/graphics/Canvas;

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->draw(Landroid/graphics/Canvas;)V
    :try_end_4d
    .catchall {:try_start_2 .. :try_end_4d} :catchall_91

    .line 2813
    :cond_4d
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$2;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    .line 2821
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->getWhereToSave()Ljava/io/File;

    move-result-object v1

    .line 2823
    :try_start_59
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->val$finalTextLayer:Landroid/graphics/Bitmap;

    invoke-direct {p0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;->saveBitmapToStorage(Landroid/graphics/Bitmap;Ljava/io/File;)V
    :try_end_5e
    .catchall {:try_start_59 .. :try_end_5e} :catchall_60

    const/4 v2, 0x1

    goto :goto_77

    :catchall_60
    move-exception v2

    .line 2826
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mylog saving exception: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    .line 2830
    :goto_77
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mylog savingDone: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2833
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;

    invoke-direct {v0, p0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;ZLjava/io/File;)V

    invoke-static {v0}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    return-void

    .line 2801
    :catchall_91
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;)V

    invoke-static {v0}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    return-void
.end method
