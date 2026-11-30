.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;
.super Ljava/lang/Object;
.source "projectsBrowser.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;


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

    .line 122
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public projectClicked(Ljava/lang/String;)V
    .registers 3

    .line 125
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->projectEvent:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;->loadProject(Ljava/lang/String;)V

    .line 126
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->dismiss()V

    return-void
.end method

.method public projectDelete(Ljava/lang/String;Z)V
    .registers 4

    .line 153
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->projectEvent:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;->removeProject(Ljava/lang/String;)V

    if-eqz p2, :cond_e

    .line 154
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->dismiss()V

    :cond_e
    return-void
.end method

.method public projectShare(Ljava/io/File;)V
    .registers 8

    .line 132
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".plp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->returnAvailableFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 134
    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->zipFolder(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_b0

    .line 135
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f1101aa

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    invoke-static {p1, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 137
    :try_start_68
    new-instance p1, Landroid/content/Intent;

    const-string v1, "android.intent.action.SEND"

    invoke-direct {p1, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 138
    const-string v1, "application/zip"

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 139
    const-string v1, "android.intent.extra.STREAM"

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    .line 140
    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, ".fileprovider"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 139
    invoke-static {v3, v4, v0}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    .line 141
    invoke-virtual {p1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 142
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_68 .. :try_end_aa} :catch_ab

    return-void

    :catch_ab
    move-exception p1

    .line 144
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    return-void

    .line 147
    :cond_b0
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f1101ab

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method
