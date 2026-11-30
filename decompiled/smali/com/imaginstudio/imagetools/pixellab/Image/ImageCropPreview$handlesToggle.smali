.class Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;
.super Ljava/lang/Object;
.source "ImageCropPreview.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "handlesToggle"
.end annotation


# instance fields
.field active_00:Z

.field active_01:Z

.field active_0H:Z

.field active_10:Z

.field active_11:Z

.field active_1H:Z

.field active_H0:Z

.field active_H1:Z

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;)V
    .registers 2

    .line 495
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->this$0:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x1

    .line 496
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_00:Z

    .line 497
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_10:Z

    .line 498
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_11:Z

    .line 499
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_01:Z

    .line 501
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H0:Z

    .line 502
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_1H:Z

    .line 503
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H1:Z

    .line 504
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_0H:Z

    return-void
.end method


# virtual methods
.method toggleAll(Z)V
    .registers 2

    .line 513
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_01:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_11:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_10:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_00:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_0H:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H1:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_1H:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H0:Z

    return-void
.end method

.method toggleFree(Z)V
    .registers 2

    .line 510
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_0H:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H1:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_1H:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_H0:Z

    return-void
.end method

.method toggleMaintain(Z)V
    .registers 2

    .line 507
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_01:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_11:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_10:Z

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$handlesToggle;->active_00:Z

    return-void
.end method
