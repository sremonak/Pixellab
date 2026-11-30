.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$1;
.super Ljava/lang/Object;
.source "preset_ui.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->setDeleteAction(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

.field final synthetic val$action:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 71
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$1;->val$action:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 74
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui$1;->val$action:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return-void
.end method
