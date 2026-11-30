.class Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;
.super Ljava/lang/Object;
.source "stylesBrowser.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;)V
    .registers 2

    .line 199
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 202
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->styleEvent:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->val$style:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;->removeStyle(Ljava/lang/String;)V

    .line 203
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customSpace:Landroidx/gridlayout/widget/GridLayout;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->val$aStyle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    invoke-virtual {p1, p2}, Landroidx/gridlayout/widget/GridLayout;->removeView(Landroid/view/View;)V

    .line 204
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customSpace:Landroidx/gridlayout/widget/GridLayout;

    invoke-virtual {p1}, Landroidx/gridlayout/widget/GridLayout;->getChildCount()I

    move-result p1

    if-nez p1, :cond_48

    .line 205
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customHolder:Landroid/view/View;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 206
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultHolder:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 207
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->warningText:Landroid/view/View;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    :cond_48
    return-void
.end method
