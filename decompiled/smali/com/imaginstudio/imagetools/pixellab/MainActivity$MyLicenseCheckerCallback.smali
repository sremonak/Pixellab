.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Lcom/google/android/vending/licensing/LicenseCheckerCallback;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyLicenseCheckerCallback"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method private constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    .line 4074
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;)V
    .registers 3

    .line 4074
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void
.end method


# virtual methods
.method public allow(I)V
    .registers 2

    return-void
.end method

.method public applicationError(I)V
    .registers 2

    return-void
.end method

.method public dontAllow(I)V
    .registers 3

    const/16 v0, 0x123

    if-eq p1, v0, :cond_18

    .line 4081
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mChecker:Lcom/google/android/vending/licensing/LicenseChecker;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$3200(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Lcom/google/android/vending/licensing/LicenseChecker;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mContext:Landroid/content/Context;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$3100(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/google/android/vending/licensing/LicenseChecker;->followLastLicensingUrl(Landroid/content/Context;)V

    .line 4083
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->finish()V

    :cond_18
    return-void
.end method
