.class Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$5;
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

    .line 80
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 83
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->dismiss()V

    return-void
.end method
