.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$36;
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

.field final synthetic val$oldAlpha:I

.field final synthetic val$oldEnabled:I

.field final synthetic val$oldRepeat:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;III)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 905
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$36;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$36;->val$oldAlpha:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$36;->val$oldRepeat:I

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$36;->val$oldEnabled:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 908
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$36;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-result-object v0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$36;->val$oldAlpha:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->setEffectAlpha(I)V

    .line 909
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$36;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-result-object v0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$36;->val$oldRepeat:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->setNumberToRepeat(I)V

    .line 910
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$36;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-result-object v0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$36;->val$oldEnabled:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->setVisibility(I)V

    return-void
.end method
