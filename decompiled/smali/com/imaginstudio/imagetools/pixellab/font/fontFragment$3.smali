.class Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;
.super Ljava/lang/Object;
.source "fontFragment.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V
    .registers 2

    .line 173
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 176
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->searchBar:Landroid/widget/EditText;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->access$000(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)Landroid/widget/EditText;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-interface {p1}, Landroid/text/Editable;->clear()V

    .line 177
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->searchBar:Landroid/widget/EditText;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->access$000(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)Landroid/widget/EditText;

    move-result-object v0

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->hideKeyboardFrom(Landroid/content/Context;Landroid/view/View;)V

    return-void
.end method
