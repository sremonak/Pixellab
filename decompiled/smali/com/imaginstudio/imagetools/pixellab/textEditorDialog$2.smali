.class Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;
.super Ljava/lang/Object;
.source "textEditorDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)V
    .registers 2

    .line 45
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 48
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_27

    .line 49
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->onTextChangedL:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;)Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;->onTextDone(Ljava/lang/String;)V

    .line 51
    :cond_27
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->dismiss()V

    return-void
.end method
