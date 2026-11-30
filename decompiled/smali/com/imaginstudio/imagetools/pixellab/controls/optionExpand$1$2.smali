.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$2;
.super Ljava/lang/Object;
.source "optionExpand.java"

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;

.field final synthetic val$aSticker:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 181
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$2;->val$aSticker:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 3

    .line 184
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelled:Z

    if-nez v0, :cond_31

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_31

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$stickerType:I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->currentStickersJob:I

    if-ne v0, v1, :cond_31

    .line 185
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$presetsHolder:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$2;->val$aSticker:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;->removeView(Landroid/view/View;)V

    :cond_31
    return-void
.end method
