.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;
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

.field final synthetic val$oldShadowColor:I

.field final synthetic val$oldShadowDx:I

.field final synthetic val$oldShadowDy:I

.field final synthetic val$oldShadowEnabled:Z

.field final synthetic val$oldShadowRadius:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZIIII)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3025
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;->val$oldShadowEnabled:Z

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;->val$oldShadowRadius:I

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;->val$oldShadowDx:I

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;->val$oldShadowDy:I

    iput p6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;->val$oldShadowColor:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 3028
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v1

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;->val$oldShadowEnabled:Z

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;->val$oldShadowRadius:I

    int-to-float v3, v0

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;->val$oldShadowDx:I

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;->val$oldShadowDy:I

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;->val$oldShadowColor:I

    invoke-virtual/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setShadow(ZFIII)V

    return-void
.end method
