.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    .line 669
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 5

    .line 672
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    if-nez v0, :cond_47

    .line 674
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    .line 675
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v1

    .line 676
    invoke-virtual {v0}, Landroid/content/Intent;->getType()Ljava/lang/String;

    move-result-object v2

    .line 678
    const-string v3, "android.intent.action.SEND"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c

    const-string v3, "android.intent.action.EDIT"

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2c

    const-string v3, "android.intent.action.VIEW"

    .line 679
    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_41

    :cond_2c
    if-eqz v2, :cond_41

    const-string v3, "image/"

    .line 680
    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_41

    .line 681
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->applyBlankPreset()V
    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    .line 682
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->handleImageReceiveFromOtherApp(Landroid/content/Intent;Ljava/lang/String;)V
    invoke-static {v2, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$800(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/content/Intent;Ljava/lang/String;)V

    goto :goto_65

    .line 684
    :cond_41
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->applyDefaultPreset()V
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$900(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    goto :goto_65

    .line 688
    :cond_47
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setScreenContent(Landroid/os/Bundle;)V

    .line 689
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    .line 690
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    const-string v2, "historyUndo"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->fromBundle(Landroid/os/Bundle;)V

    .line 692
    :goto_65
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
