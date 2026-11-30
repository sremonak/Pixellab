.class Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;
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

    .line 146
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 12

    .line 149
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->DIRECTORY_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    const v3, 0x7f11003e

    invoke-virtual {p1, v3}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-string p1, "ttf"

    const-string v3, "otf"

    filled-new-array {p1, v3}, [Ljava/lang/String;

    move-result-object v6

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2$1;

    invoke-direct {v9, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;)V

    const/4 v3, 0x0

    const/4 v5, 0x0

    const v7, 0x7f08019c

    const v8, 0x7f08019b

    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;IILcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;)V

    .line 168
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->show()V

    return-void
.end method
