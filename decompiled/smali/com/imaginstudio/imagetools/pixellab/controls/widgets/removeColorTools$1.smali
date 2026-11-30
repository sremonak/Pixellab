.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$1;
.super Ljava/lang/Object;
.source "removeColorTools.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/colorButton$colorChangeNotify;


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

    .line 56
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public colorDisplayChanged(I)V
    .registers 3

    .line 59
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;->changedColor(I)V

    :cond_11
    return-void
.end method
