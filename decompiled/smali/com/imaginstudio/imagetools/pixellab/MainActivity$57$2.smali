.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->doOnBackground()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

.field final synthetic val$finalDone:Z


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;Z)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3225
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->val$finalDone:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doInUIThread()V
    .registers 5

    .line 3229
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_77

    .line 3230
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->val$finalDone:Z

    const/4 v1, 0x0

    if-nez v0, :cond_2a

    .line 3231
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f11010b

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 3232
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_44

    .line 3234
    :cond_2a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f110135

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 3235
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 3237
    :goto_44
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->presetsChanged()V

    .line 3238
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    .line 3244
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->val$pr:Landroid/app/ProgressDialog;

    if-eqz v0, :cond_70

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->val$pr:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_70

    .line 3246
    :try_start_69
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->val$pr:Landroid/app/ProgressDialog;

    invoke-virtual {v0}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_69 .. :try_end_70} :catch_70

    .line 3251
    :catch_70
    :cond_70
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57$2;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showInterstitial()V

    :cond_77
    return-void
.end method
