.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$2;
.super Ljava/lang/Object;
.source "projectsBrowser.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;->onFileSelected(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;

.field final synthetic val$file:Ljava/io/File;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;Ljava/io/File;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 216
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$2;->val$file:Ljava/io/File;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 219
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5$2;->val$file:Ljava/io/File;

    const/4 v0, 0x1

    # invokes: Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->openPLP(Ljava/io/File;Z)V
    invoke-static {p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->access$200(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Ljava/io/File;Z)V

    return-void
.end method
