.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;
.super Ljava/lang/Object;
.source "ImageCropperDialog.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockAspect(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

.field final synthetic val$toggle:Z


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 77
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;->val$toggle:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 80
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    move-result-object v0

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;->val$toggle:Z

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->toggleLockAspect(Z)V

    return-void
.end method
