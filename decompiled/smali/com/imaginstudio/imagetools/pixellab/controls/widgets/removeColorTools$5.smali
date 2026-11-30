.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$5;
.super Ljava/lang/Object;
.source "removeColorTools.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;-><init>(Landroid/content/Context;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)V
    .registers 2

    .line 87
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 90
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object p1

    if-eqz p1, :cond_11

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object p1

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;->requestRemove()V

    :cond_11
    return-void
.end method
