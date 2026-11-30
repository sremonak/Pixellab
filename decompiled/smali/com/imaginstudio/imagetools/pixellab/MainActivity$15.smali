.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/android/billingclient/api/ProductDetailsResponseListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->queryProductDetails(Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$successAction:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 853
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->val$successAction:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProductDetailsResponse(Lcom/android/billingclient/api/BillingResult;Lcom/android/billingclient/api/QueryProductDetailsResult;)V
    .registers 4

    .line 857
    invoke-virtual {p2}, Lcom/android/billingclient/api/QueryProductDetailsResult;->getProductDetailsList()Ljava/util/List;

    move-result-object p2

    .line 858
    invoke-virtual {p1}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p1

    if-nez p1, :cond_24

    .line 859
    invoke-interface {p2}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_24

    .line 860
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v0, 0x0

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lcom/android/billingclient/api/ProductDetails;

    # setter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->premiumProductDetails:Lcom/android/billingclient/api/ProductDetails;
    invoke-static {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1402(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/android/billingclient/api/ProductDetails;)Lcom/android/billingclient/api/ProductDetails;

    .line 861
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->val$successAction:Ljava/lang/Runnable;

    if-eqz p1, :cond_23

    .line 862
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_23
    return-void

    .line 865
    :cond_24
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 p2, 0x0

    # setter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->premiumProductDetails:Lcom/android/billingclient/api/ProductDetails;
    invoke-static {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$1402(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/android/billingclient/api/ProductDetails;)Lcom/android/billingclient/api/ProductDetails;

    return-void
.end method
