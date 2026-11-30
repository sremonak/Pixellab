.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3$1;
.super Ljava/lang/Object;
.source "optionExpand.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;->doInUIThread()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$2:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;)V
    .registers 2

    .line 200
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 8

    .line 203
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getTextContainer()Lcom/imaginstudio/imagetools/pixellab/textContainer;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object p1

    if-eqz p1, :cond_5e

    .line 204
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getTextContainer()Lcom/imaginstudio/imagetools/pixellab/textContainer;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v0

    sget v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_STICKER:I

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;->val$shapePath:Ljava/lang/String;

    const/4 v3, 0x1

    invoke-direct {v2, p1, v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;Z)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->newShapeSize:I

    int-to-float p1, p1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;->val$thumbWidth:F

    mul-float/2addr p1, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;->val$thumbWidth:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;->val$thumbHeight:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr p1, v3

    float-to-int v4, p1

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->newShapeSize:I

    int-to-float p1, p1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;->val$thumbHeight:F

    mul-float/2addr p1, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;->val$thumbWidth:F

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3$1;->this$2:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;

    iget v5, v5, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;->val$thumbHeight:F

    invoke-static {v3, v5}, Ljava/lang/Math;->max(FF)F

    move-result v3

    div-float/2addr p1, v3

    float-to-int v5, p1

    const/4 v3, 0x1

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->editCurrShape(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZII)V

    :cond_5e
    return-void
.end method
