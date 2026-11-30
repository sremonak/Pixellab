.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;
.super Ljava/lang/Object;
.source "optionExpand.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->addControlsForMessage(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

.field final synthetic val$oldPerspectiveEnabled:Z

.field final synthetic val$oldPoint1:Landroid/graphics/PointF;

.field final synthetic val$oldPoint2:Landroid/graphics/PointF;

.field final synthetic val$oldPoint3:Landroid/graphics/PointF;

.field final synthetic val$oldPoint4:Landroid/graphics/PointF;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZLandroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4606
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;->val$oldPerspectiveEnabled:Z

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;->val$oldPoint1:Landroid/graphics/PointF;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;->val$oldPoint2:Landroid/graphics/PointF;

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;->val$oldPoint3:Landroid/graphics/PointF;

    iput-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;->val$oldPoint4:Landroid/graphics/PointF;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 4609
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$300(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;->val$oldPerspectiveEnabled:Z

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setPerspectiveEnabled(Z)V

    .line 4610
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$300(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;->val$oldPoint1:Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;->val$oldPoint2:Landroid/graphics/PointF;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;->val$oldPoint3:Landroid/graphics/PointF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;->val$oldPoint4:Landroid/graphics/PointF;

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setPerspectivePoints(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    return-void
.end method
