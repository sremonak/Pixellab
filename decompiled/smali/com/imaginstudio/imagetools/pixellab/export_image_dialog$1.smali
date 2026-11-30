.class Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$1;
.super Lcom/google/android/gms/ads/AdListener;
.source "export_image_dialog.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;-><init>(Landroid/content/Context;IIZIIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V
    .registers 2

    .line 53
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    invoke-direct {p0}, Lcom/google/android/gms/ads/AdListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdLoaded()V
    .registers 3

    .line 56
    invoke-super {p0}, Lcom/google/android/gms/ads/AdListener;->onAdLoaded()V

    .line 57
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0a006f

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
