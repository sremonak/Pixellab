.class Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$2;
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

    .line 84
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 87
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->dismiss()V

    return-void
.end method
