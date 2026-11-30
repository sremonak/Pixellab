.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$18;
.super Lcom/google/android/gms/ads/interstitial/InterstitialAdLoadCallback;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->requestNewInterstitial()V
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

    .line 1037
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$18;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Lcom/google/android/gms/ads/interstitial/InterstitialAdLoadCallback;-><init>()V

    return-void
.end method


# virtual methods
.method public onAdFailedToLoad(Lcom/google/android/gms/ads/LoadAdError;)V
    .registers 3

    .line 1050
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$18;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/4 v0, 0x0

    iput-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mInterstitialAd:Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    return-void
.end method

.method public onAdLoaded(Lcom/google/android/gms/ads/interstitial/InterstitialAd;)V
    .registers 3

    .line 1042
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$18;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p1, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mInterstitialAd:Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    return-void
.end method

.method public bridge synthetic onAdLoaded(Ljava/lang/Object;)V
    .registers 2

    .line 1037
    check-cast p1, Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$18;->onAdLoaded(Lcom/google/android/gms/ads/interstitial/InterstitialAd;)V

    return-void
.end method
