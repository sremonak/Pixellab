.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showProjectBrowser(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$pickPLP:Z


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3413
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;->val$pickPLP:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadProject(Ljava/lang/String;)V
    .registers 4

    .line 3416
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromFile(Ljava/lang/String;Z)V

    .line 3417
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;->val$pickPLP:Z

    if-eqz p1, :cond_f

    .line 3418
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->presetsChanged()V

    :cond_f
    return-void
.end method

.method public removeProject(Ljava/lang/String;)V
    .registers 3

    .line 3424
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->removePreset(Ljava/lang/String;)V

    .line 3425
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->presetsChanged()V

    return-void
.end method
