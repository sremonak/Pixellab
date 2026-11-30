.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->pickGalleryImage(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$requestCode:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1925
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;->val$requestCode:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 1928
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;->val$requestCode:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doPickGalleryImage(I)V

    return-void
.end method
