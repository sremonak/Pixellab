.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;
.super Ljava/lang/Object;
.source "projectsBrowser.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V
    .registers 2

    .line 102
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 7

    .line 105
    new-instance p1, Landroidx/appcompat/app/AlertDialog$Builder;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 106
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f1100e6

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f1100e5

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f110141

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f110140

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    filled-new-array {v0, v1, v2, v3}, [Ljava/lang/String;

    move-result-object v0

    .line 108
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->currentSort:I

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setSingleChoiceItems([Ljava/lang/CharSequence;ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 109
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;)V

    const v1, 0x104000a

    invoke-virtual {p1, v1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    const/high16 v0, 0x1040000

    .line 117
    invoke-virtual {p1, v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 118
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method
