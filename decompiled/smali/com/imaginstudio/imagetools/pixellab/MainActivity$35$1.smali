.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$35$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;

.field final synthetic val$currText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1952
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35$1;->val$currText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 1955
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35$1;->val$currText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35$1;->val$currText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v3, v3

    div-float/2addr v3, v2

    sub-float/2addr v1, v3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    .line 1957
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35$1;->val$currText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v1, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35$1;->val$currText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v3, v3

    div-float/2addr v3, v2

    sub-float/2addr v1, v3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    return-void
.end method
