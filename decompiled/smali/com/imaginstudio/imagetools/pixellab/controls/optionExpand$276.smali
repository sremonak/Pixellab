.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$276;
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

.field final synthetic val$originalValX:I

.field final synthetic val$originalValY:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 4947
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$276;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$276;->val$originalValX:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$276;->val$originalValY:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 4950
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$276;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$300(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$276;->val$originalValX:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$276;->val$originalValY:I

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotate3d(II)V

    return-void
.end method
