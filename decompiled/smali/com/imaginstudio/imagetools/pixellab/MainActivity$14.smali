.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/android/billingclient/api/BillingClientStateListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startBillingConnection(Ljava/lang/Runnable;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$notifyIfFail:Z

.field final synthetic val$successAction:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;ZLjava/lang/Runnable;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 820
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;->val$notifyIfFail:Z

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;->val$successAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onBillingServiceDisconnected()V
    .registers 4

    .line 823
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;->val$notifyIfFail:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_14

    .line 824
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v2, "Error contacting Google Play"

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 825
    :cond_14
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->billingClientConnected:Z

    return-void
.end method

.method public onBillingSetupFinished(Lcom/android/billingclient/api/BillingResult;)V
    .registers 3

    .line 830
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    if-nez p1, :cond_18

    .line 832
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->billingClientConnected:Z

    .line 833
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v0, 0x0

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->queryProductDetails(Ljava/lang/Runnable;)V
    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1300(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V

    .line 834
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;->val$successAction:Ljava/lang/Runnable;

    if-eqz p1, :cond_18

    .line 835
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_18
    return-void
.end method
