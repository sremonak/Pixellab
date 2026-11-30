.class Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;
.super Ljava/lang/Object;
.source "fontDialogFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;)V
    .registers 2

    .line 75
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 78
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->fo:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;

    if-eqz p1, :cond_13

    .line 79
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->fo:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->getResultingFonts()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->access$000(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;->onOkButton(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    .line 81
    :cond_13
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->dismiss()V

    return-void
.end method
