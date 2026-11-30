.class public Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;
.super Ljava/lang/Object;
.source "displayInfo.java"


# instance fields
.field private gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

.field imageHolder:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

.field private layerHolderScroll:Landroid/widget/ScrollView;

.field previewPanel:Landroid/widget/FrameLayout;

.field private textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

.field zoom_widget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;


# direct methods
.method public constructor <init>(Landroid/widget/FrameLayout;Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V
    .registers 3

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->previewPanel:Landroid/widget/FrameLayout;

    .line 27
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->zoom_widget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    return-void
.end method


# virtual methods
.method public getContainerHeight()I
    .registers 3

    .line 37
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->previewPanel:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public getContainerWidth()I
    .registers 3

    .line 41
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->previewPanel:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public getLayerHolderScroll()Landroid/widget/ScrollView;
    .registers 2

    .line 51
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->layerHolderScroll:Landroid/widget/ScrollView;

    return-object v0
.end method

.method public getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;
    .registers 2

    .line 61
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    return-object v0
.end method

.method public getUsedBitmapBg()Landroid/graphics/Bitmap;
    .registers 2

    .line 66
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->imageHolder:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getCurrentBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public getUsedImageInfoBg()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;
    .registers 2

    .line 69
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->imageHolder:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getUsedImage()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    move-result-object v0

    return-object v0

    :cond_9
    const/4 v0, 0x0

    return-object v0
.end method

.method public getViewOrigin()Landroid/graphics/PointF;
    .registers 3

    .line 48
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->zoom_widget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getViewOrigin()Landroid/graphics/PointF;

    move-result-object v0

    return-object v0

    :cond_9
    new-instance v0, Landroid/graphics/PointF;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method public getZoomFactor()F
    .registers 3

    .line 45
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->zoom_widget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->getZoomFactor()F

    move-result v0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    return v0

    :cond_f
    return v1
.end method

.method public motionActionUp()V
    .registers 2

    .line 85
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    if-nez v0, :cond_5

    return-void

    .line 86
    :cond_5
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->actionUp()V

    return-void
.end method

.method public safetyCheck()Z
    .registers 2

    .line 34
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->previewPanel:Landroid/widget/FrameLayout;

    if-eqz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public setBgLayout(Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;)V
    .registers 2

    .line 31
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->imageHolder:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    return-void
.end method

.method public setGridPanel(Lcom/imaginstudio/imagetools/pixellab/GridPanel;)V
    .registers 2

    .line 63
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    return-void
.end method

.method public setLayerHolderScroll(Landroid/widget/ScrollView;)V
    .registers 2

    .line 54
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->layerHolderScroll:Landroid/widget/ScrollView;

    return-void
.end method

.method public setTextContain(Lcom/imaginstudio/imagetools/pixellab/textContainer;)V
    .registers 2

    .line 58
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    return-void
.end method

.method public snapEnabled()Z
    .registers 2

    .line 89
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    if-nez v0, :cond_6

    const/4 v0, 0x0

    return v0

    .line 90
    :cond_6
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->isSnapEnabled()Z

    move-result v0

    return v0
.end method

.method public snapPosX(FFZ)F
    .registers 6

    .line 79
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    if-eqz v0, :cond_9

    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v1, p3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snapPos(FFZZ)F

    move-result p1

    :cond_9
    return p1
.end method

.method public snapPosX(FZ)F
    .registers 4

    const/4 v0, 0x0

    .line 82
    invoke-virtual {p0, p1, v0, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosX(FFZ)F

    move-result p1

    return p1
.end method

.method public snapPosY(FFZ)F
    .registers 6

    .line 73
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    if-eqz v0, :cond_9

    const/4 v1, 0x0

    invoke-virtual {v0, p1, p2, v1, p3}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snapPos(FFZZ)F

    move-result p1

    :cond_9
    return p1
.end method

.method public snapPosY(FZ)F
    .registers 4

    const/4 v0, 0x0

    .line 76
    invoke-virtual {p0, p1, v0, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->snapPosY(FFZ)F

    move-result p1

    return p1
.end method
