.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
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

    .line 1387
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cropDone(Landroid/graphics/RectF;IZZZ[I)V
    .registers 7

    .line 1391
    iget-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p6, p6, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {p6, p4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setFlipH(Z)V

    .line 1392
    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p4, p4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {p4, p5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setFlipV(Z)V

    .line 1393
    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p4, p4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {p4, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setCircular(Z)V

    .line 1394
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p3, p3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p4

    invoke-virtual {p3, p1, p2, p4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->updateBitmapPortion(Landroid/graphics/RectF;ILandroid/content/Context;)V

    .line 1395
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    return-void
.end method
