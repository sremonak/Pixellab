.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/android/billingclient/api/PurchasesUpdatedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->initBilling()V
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

    .line 782
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPurchasesUpdated(Lcom/android/billingclient/api/BillingResult;Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/android/billingclient/api/BillingResult;",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;)V"
        }
    .end annotation

    .line 786
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result v0

    if-nez v0, :cond_e

    if-eqz p2, :cond_e

    .line 787
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->handlePurchases(Ljava/util/List;)Z

    return-void

    .line 788
    :cond_e
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p2

    const/4 v0, 0x7

    if-ne p2, v0, :cond_1e

    .line 789
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p2, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->queryPurchasesRunnable:Ljava/lang/Runnable;

    const/4 v0, 0x0

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startBillingConnection(Ljava/lang/Runnable;Z)V
    invoke-static {p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1200(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;Z)V

    return-void

    .line 790
    :cond_1e
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    return-void
.end method
