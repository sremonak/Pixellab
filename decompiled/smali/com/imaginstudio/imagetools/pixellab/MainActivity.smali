.class public Lcom/imaginstudio/imagetools/pixellab/MainActivity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "MainActivity.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;
.implements Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;
.implements Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;
.implements Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;,
        Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;
    }
.end annotation


# static fields
.field private static final BASE64_PUBLIC_KEY:Ljava/lang/String; = "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAhhFt48jv897bNBrpZNrTWyO28s4XGWL+DRoKlpd7CfUu4r228P6d5RR8tyoU0PJqil2PjJS+5Sic/NOqFrfY2kby9D4gsKPxotNSQLVt1HVUQuMY1dfpbU3vUVwMsVHKmAJ+0tSDg0KBkEihD+kFoAC1iWhF0HMSWZXvJJhNuSCzuy6BzwnJNvTJPOqebSWqfTjGHCujxEncj2xazL5vYmlUllYzWKEDffuXeJtu9gT51QpM4QQuI1eW0KN5pmh0cXzlomb691Myue08XUCvmZ6qsbyMSK6HJoVpVUxXKFwpcCIXSYSEfkwioGTrMlysXavTu/3Xft2+hfcwkT5qYQIDAQAB"

.field public static final BROWSE_QUOTES:I = 0xc

.field private static final EXITED_BY_USER:Ljava/lang/String; = "exitedByUser"

.field public static final GET_IMAGE_BG_GALLERY:I = 0xd

.field public static final GET_IMAGE_SHAPE_TEXTURE_GALLERY:I = 0x2d

.field public static final GET_IMAGE_TEXT_TEXTURE_GALLERY:I = 0x13

.field public static final GET_IMPORT_SHAPE_GALLERY:I = 0x14

.field public static final GET_IMPORT_SHAPE_GALLERY_EDIT:I = 0x15

.field public static final PERSISTED_STATE:Ljava/lang/String; = "persistedState"

.field static final REQUEST_IMAGE_CAPTURE:I = 0x10

.field private static final SALT:[B

.field private static final USER_IN_EU:Ljava/lang/String; = "1X1EQoF"

.field private static final USER_PREMIUM:Ljava/lang/String; = "Ax3Rf3"

.field public static helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

.field private static smContext:Landroid/content/Context;


# instance fields
.field addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

.field public arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

.field private autoSaveHandler:Landroid/os/Handler;

.field private autoSaveInterval:J

.field autoSaveRunnable:Ljava/lang/Runnable;

.field public bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

.field public bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

.field billingClientConnected:Z

.field public colorPickerTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

.field private consentInformation:Lcom/google/android/ump/ConsentInformation;

.field content:Landroid/widget/LinearLayout;

.field private currentAction:I

.field private currentProjectDir:Ljava/lang/String;

.field displayHeight:I

.field displayWidth:I

.field public drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

.field exitFScreen:Landroid/view/View;

.field private exitedByUser:Z

.field private fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

.field public gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

.field hiddenNonModal:Z

.field public history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

.field instanceState:Landroid/os/Bundle;

.field isFullscreen:Z

.field private final isMobileAdsInitializeCalled:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private layerHandleListener:Landroid/view/View$OnTouchListener;

.field layersHandle:Landroid/widget/ImageButton;

.field layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

.field layersLayout:Landroid/widget/LinearLayout;

.field private layersLayoutWidth:F

.field loadedContent:Z

.field private mBillingClient:Lcom/android/billingclient/api/BillingClient;

.field private mChecker:Lcom/google/android/vending/licensing/LicenseChecker;

.field private mContext:Landroid/content/Context;

.field mCurrentPhotoFile:Ljava/io/File;

.field private mFragments:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/ref/WeakReference<",
            "Landroidx/fragment/app/Fragment;",
            ">;>;"
        }
    .end annotation
.end field

.field mInterstitialAd:Lcom/google/android/gms/ads/interstitial/InterstitialAd;

.field private mLicenseCheckerCallback:Lcom/google/android/vending/licensing/LicenseCheckerCallback;

.field mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

.field private minimizedLayersForAction:Z

.field openedQuotes:Z

.field public perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

.field private premiumProductDetails:Lcom/android/billingclient/api/ProductDetails;

.field previewContainer:Landroid/view/View;

.field previewPanel:Landroid/widget/RelativeLayout;

.field queryPurchasesRunnable:Ljava/lang/Runnable;

.field quickMultipleMenu:Landroid/widget/PopupWindow;

.field quickShapeMenu:Landroid/widget/PopupWindow;

.field quickTextMenu:Landroid/widget/PopupWindow;

.field public quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

.field rsc:Landroid/content/res/Resources;

.field saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

.field public shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

.field public stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

.field public textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

.field textStylesMenu:Landroid/widget/PopupWindow;

.field tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

.field toolsPanel:Landroid/view/View;

.field topBar:Landroid/view/View;

.field public usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

.field public vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

.field workingArea:Landroid/widget/FrameLayout;

.field public zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

.field public zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;


# direct methods
.method public static synthetic $r8$lambda$gFNhCeaoNiFOc3MJGqg929a9bOs(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->launchPremiumBillingFlow()V

    return-void
.end method

.method static constructor <clinit>()V
    .registers 1

    .line 241
    const-string v0, "vzK=L1M+{A[!AxH-Lt]0A_,BaJ}>tW>@oHOB`.^3EAG6_gr+ao?y;nQuIssh?-E"

    invoke-virtual {v0}, Ljava/lang/String;->getBytes()[B

    move-result-object v0

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->SALT:[B

    return-void
.end method

.method public constructor <init>()V
    .registers 5

    .line 283
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 179
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;-><init>(Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    const/4 v0, 0x0

    .line 181
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toolsPanel:Landroid/view/View;

    .line 182
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    .line 183
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    .line 206
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v1, 0x0

    .line 214
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->displayWidth:I

    .line 215
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->displayHeight:I

    .line 232
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->billingClientConnected:Z

    .line 235
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mFragments:Ljava/util/List;

    .line 237
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    .line 238
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadedContent:Z

    .line 247
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layerHandleListener:Landroid/view/View$OnTouchListener;

    const/high16 v2, 0x41200000    # 10.0f

    .line 276
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayoutWidth:F

    const/4 v2, 0x1

    .line 278
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitedByUser:Z

    .line 280
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentProjectDir:Ljava/lang/String;

    const/16 v2, 0x3e8

    .line 281
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentAction:I

    const-wide/16 v2, 0x61a8

    .line 397
    iput-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveInterval:J

    .line 403
    new-instance v2, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v2, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isMobileAdsInitializeCalled:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 757
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda9;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda9;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->queryPurchasesRunnable:Ljava/lang/Runnable;

    .line 1001
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$17;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveRunnable:Ljava/lang/Runnable;

    .line 1860
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openedQuotes:Z

    .line 3479
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    .line 3480
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    .line 3481
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    .line 3482
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    .line 3483
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    .line 3484
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    .line 3485
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    .line 3700
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isFullscreen:Z

    .line 3728
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->hiddenNonModal:Z

    return-void
.end method

.method private aboutDialog()V
    .registers 9

    .line 2685
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d001c

    const/4 v2, 0x0

    .line 2687
    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    .line 2688
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 2689
    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const v3, 0x104000a

    .line 2690
    invoke-virtual {v1, v3, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v2, 0x7f0a0002

    .line 2691
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    const/4 v2, 0x5

    .line 2693
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v3

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v4

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v2

    const/4 v5, 0x0

    invoke-virtual {v0, v3, v4, v2, v5}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 2695
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 2700
    :try_start_39
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v3

    const-string v4, "misc/credit"

    invoke-virtual {v3, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    .line 2701
    new-instance v4, Ljava/io/BufferedReader;

    new-instance v6, Ljava/io/InputStreamReader;

    const-string v7, "UTF-8"

    invoke-direct {v6, v3, v7}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/lang/String;)V

    invoke-direct {v4, v6}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 2703
    :goto_4f
    invoke-virtual {v4}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_59

    .line 2704
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4f

    .line 2706
    :cond_59
    invoke-virtual {v4}, Ljava/io/BufferedReader;->close()V
    :try_end_5c
    .catch Ljava/io/IOException; {:try_start_39 .. :try_end_5c} :catch_5d

    goto :goto_61

    :catch_5d
    move-exception v3

    .line 2708
    invoke-virtual {v3}, Ljava/io/IOException;->printStackTrace()V

    .line 2710
    :goto_61
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 2711
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_75

    .line 2712
    invoke-static {v2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 2713
    invoke-virtual {v0, v5}, Landroid/widget/TextView;->setVisibility(I)V

    .line 2715
    :cond_75
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)F
    .registers 1

    .line 172
    iget p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayoutWidth:F

    return p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Z
    .registers 1

    .line 172
    iget-boolean p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->minimizedLayersForAction:Z

    return p0
.end method

.method static synthetic access$1000(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    .line 172
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneLoadingContent()V

    return-void
.end method

.method static synthetic access$1200(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;Z)V
    .registers 3

    .line 172
    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startBillingConnection(Ljava/lang/Runnable;Z)V

    return-void
.end method

.method static synthetic access$1300(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V
    .registers 2

    .line 172
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->queryProductDetails(Ljava/lang/Runnable;)V

    return-void
.end method

.method static synthetic access$1402(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/android/billingclient/api/ProductDetails;)Lcom/android/billingclient/api/ProductDetails;
    .registers 2

    .line 172
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->premiumProductDetails:Lcom/android/billingclient/api/ProductDetails;

    return-object p1
.end method

.method static synthetic access$1500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    .line 172
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSave()V

    return-void
.end method

.method static synthetic access$1600(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)J
    .registers 3

    .line 172
    iget-wide v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveInterval:J

    return-wide v0
.end method

.method static synthetic access$1700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Landroid/os/Handler;
    .registers 1

    .line 172
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveHandler:Landroid/os/Handler;

    return-object p0
.end method

.method static synthetic access$1800(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    .line 172
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->removeObject()V

    return-void
.end method

.method static synthetic access$1900(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    .line 172
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->promptSaveProject()V

    return-void
.end method

.method static synthetic access$2000(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    .line 172
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->takeCameraImage()V

    return-void
.end method

.method static synthetic access$201(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    .line 172
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method static synthetic access$2200(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/app/ProgressDialog;Ljava/lang/String;)V
    .registers 3

    .line 172
    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setProgressMessage(Landroid/app/ProgressDialog;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2300(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V
    .registers 2

    .line 172
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dismissExportDialog(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V

    return-void
.end method

.method static synthetic access$2500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/app/ProgressDialog;)V
    .registers 2

    .line 172
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dismissProgressDialog(Landroid/app/ProgressDialog;)V

    return-void
.end method

.method static synthetic access$2600(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    .line 172
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->clearHistory()V

    return-void
.end method

.method static synthetic access$2700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V
    .registers 2

    .line 172
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrentAsPresetOverwrite(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2800(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Ljava/lang/String;
    .registers 1

    .line 172
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentProjectDir:Ljava/lang/String;

    return-object p0
.end method

.method static synthetic access$2900(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Z
    .registers 1

    .line 172
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isNetworkAvailable()Z

    move-result p0

    return p0
.end method

.method static synthetic access$3000(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    .line 172
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->aboutDialog()V

    return-void
.end method

.method static synthetic access$301(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    .line 172
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method static synthetic access$3100(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Landroid/content/Context;
    .registers 1

    .line 172
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mContext:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$3200(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Lcom/google/android/vending/licensing/LicenseChecker;
    .registers 1

    .line 172
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mChecker:Lcom/google/android/vending/licensing/LicenseChecker;

    return-object p0
.end method

.method static synthetic access$3300(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Z)V
    .registers 2

    .line 172
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setPremiumState(Z)V

    return-void
.end method

.method static synthetic access$400(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    .line 172
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleFullscreen()V

    return-void
.end method

.method static synthetic access$500(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    .line 172
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteCurrObject()V

    return-void
.end method

.method static synthetic access$600(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;
    .registers 1

    .line 172
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    return-object p0
.end method

.method static synthetic access$700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    .line 172
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->applyBlankPreset()V

    return-void
.end method

.method static synthetic access$800(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/content/Intent;Ljava/lang/String;)V
    .registers 3

    .line 172
    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->handleImageReceiveFromOtherApp(Landroid/content/Intent;Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$900(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 1

    .line 172
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->applyDefaultPreset()V

    return-void
.end method

.method private applyBlankPreset()V
    .registers 2

    .line 1093
    const-string v0, "presets/z.blank"

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromAsset(Ljava/lang/String;)V

    return-void
.end method

.method private applyDefaultPreset()V
    .registers 6

    .line 1097
    const-string v0, "presets/1.default"

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromAsset(Ljava/lang/String;)V

    .line 1099
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitedByUser:Z

    if-nez v0, :cond_55

    .line 1100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/autosave"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1101
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getAvailableAutosaves()[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_55

    .line 1102
    array-length v2, v1

    if-lez v2, :cond_55

    .line 1103
    new-instance v2, Landroid/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v3, 0x7f1100ac

    .line 1104
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v3, 0x7f110196

    .line 1105
    invoke-virtual {v2, v3}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    const v3, 0x1040009

    const/4 v4, 0x0

    .line 1106
    invoke-virtual {v2, v3, v4}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1107
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$20;

    invoke-direct {v3, p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$20;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;[Ljava/lang/String;)V

    const v0, 0x1040013

    invoke-virtual {v2, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1117
    invoke-virtual {v2}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_55
    return-void
.end method

.method private arrayToStr([Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    .line 937
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 938
    :goto_6
    array-length v2, p1

    if-ge v1, v2, :cond_2a

    .line 939
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    aget-object v3, p1, v1

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    array-length v3, p1

    add-int/lit8 v3, v3, -0x1

    if-ge v1, v3, :cond_1b

    const-string v3, "-"

    goto :goto_1d

    :cond_1b
    const-string v3, ""

    :goto_1d
    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 941
    :cond_2a
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private askPositionGrid()V
    .registers 10

    .line 2327
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const v1, 0x7f080232

    .line 2328
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setBackgroundResource(I)V

    const/4 v1, 0x1

    .line 2329
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const v1, 0x800003

    .line 2330
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 2331
    new-instance v1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x2

    invoke-direct {v1, v2, v2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v2, 0x5

    .line 2333
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    const/16 v2, 0x10

    .line 2334
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v2

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v2, v1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2335
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->getCurrentMarkerPosition()F

    move-result v2

    const/high16 v3, 0x42c80000    # 100.0f

    mul-float/2addr v2, v3

    float-to-int v7, v2

    .line 2336
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const v2, 0x7f1100ce

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x1

    const/4 v8, 0x2

    invoke-direct/range {v3 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 2338
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    const/16 v5, 0x64

    const/4 v6, 0x0

    invoke-direct {v2, v4, v6, v5, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    const/16 v4, 0xa

    .line 2339
    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v4

    invoke-virtual {v3, v6, v4, v6, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setPadding(IIII)V

    .line 2340
    invoke-virtual {v0, v3, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2341
    invoke-virtual {v0, v2, v1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2342
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;

    invoke-direct {v1, p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$46;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2358
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$47;

    invoke-direct {v1, p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$47;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    const v2, 0x104000a

    .line 2359
    invoke-virtual {v0, v2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 2364
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2365
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private askResetGrid()V
    .registers 5

    .line 2311
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d0049

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    .line 2314
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v1, v0}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    move-result-object v1

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$45;

    invoke-direct {v3, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$45;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/widget/LinearLayout;)V

    const v0, 0x104000a

    .line 2315
    invoke-virtual {v1, v0, v3}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    .line 2322
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2323
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private autoSave()V
    .registers 11

    .line 945
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Long;->toString(J)Ljava/lang/String;

    move-result-object v0

    .line 946
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "/autosave"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 947
    new-instance v2, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "/autosave/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 949
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;

    invoke-direct {v4, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$16;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v1, v4}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    if-eqz v4, :cond_5a

    .line 956
    array-length v7, v4

    add-int/lit8 v7, v7, -0xa

    goto :goto_5b

    :cond_5a
    move v7, v6

    :goto_5b
    if-lez v7, :cond_6f

    .line 958
    invoke-static {v4}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    :goto_60
    if-ge v6, v7, :cond_6f

    .line 960
    new-instance v8, Ljava/io/File;

    aget-object v9, v4, v6

    invoke-direct {v8, v1, v9}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 961
    invoke-static {v8}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_60

    .line 965
    :cond_6f
    new-instance v1, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 966
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/data.plab"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 971
    :try_start_93
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 972
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putStateInBundle(Landroid/os/Bundle;)V

    .line 973
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putUiStateInBundle(Landroid/os/Bundle;)V

    .line 977
    invoke-virtual {v2}, Ljava/io/File;->mkdirs()Z

    .line 978
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v4, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->putNoMediaHere(Ljava/io/File;)V

    .line 980
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/BundleJSONConverter;->convertToJSON(Landroid/os/Bundle;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_da

    .line 983
    invoke-virtual {v0}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    .line 985
    new-instance v3, Ljava/io/FileWriter;

    invoke-direct {v3, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 986
    new-instance v1, Ljava/io/BufferedWriter;

    invoke-direct {v1, v3}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 987
    invoke-virtual {v1, v0}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 988
    invoke-virtual {v1}, Ljava/io/BufferedWriter;->close()V
    :try_end_da
    .catch Ljava/lang/Exception; {:try_start_93 .. :try_end_da} :catch_e0

    .line 997
    :cond_da
    const-string v0, "valid"

    invoke-static {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->putEmptyFileHere(Ljava/io/File;Ljava/lang/String;)V

    return-void

    .line 995
    :catch_e0
    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    return-void
.end method

.method private capitalize(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-eqz p1, :cond_2e

    .line 3445
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_2e

    :cond_9
    const/4 v0, 0x0

    .line 3448
    invoke-virtual {p1, v0}, Ljava/lang/String;->charAt(I)C

    move-result v0

    .line 3449
    invoke-static {v0}, Ljava/lang/Character;->isUpperCase(C)Z

    move-result v1

    if-eqz v1, :cond_15

    return-object p1

    .line 3452
    :cond_15
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {v0}, Ljava/lang/Character;->toUpperCase(C)C

    move-result v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3446
    :cond_2e
    :goto_2e
    const-string p1, ""

    return-object p1
.end method

.method private clearHistory()V
    .registers 3

    .line 3046
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->clearHistory()I

    move-result v0

    const/16 v1, 0x14

    if-le v0, v1, :cond_d

    .line 3047
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showInterstitial()V

    :cond_d
    return-void
.end method

.method private createImageFile()Ljava/io/File;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1319
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "yyyyMMdd_HHmmss"

    invoke-direct {v0, v1}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;)V

    new-instance v1, Ljava/util/Date;

    invoke-direct {v1}, Ljava/util/Date;-><init>()V

    invoke-virtual {v0, v1}, Ljava/text/SimpleDateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object v0

    .line 1320
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "CAMERA_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".jpg"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1321
    sget-object v1, Landroid/os/Environment;->DIRECTORY_PICTURES:Ljava/lang/String;

    invoke-static {v1}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    .line 1323
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v1, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 1325
    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mCurrentPhotoFile:Ljava/io/File;

    return-object v2
.end method

.method private deleteCurrObject()V
    .registers 4

    .line 1144
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f11015d

    .line 1145
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f1100b1

    .line 1146
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 1147
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x1040013

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$22;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$22;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1154
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x1040009

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1155
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method public static deleteDir(Ljava/io/File;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_28

    .line 2440
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-eqz v1, :cond_28

    .line 2441
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v1

    move v2, v0

    .line 2442
    :goto_14
    array-length v3, v1

    if-ge v2, v3, :cond_28

    .line 2443
    new-instance v3, Ljava/io/File;

    aget-object v4, v1, v2

    invoke-direct {v3, p0, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    move-result v3

    if-nez v3, :cond_25

    return v0

    :cond_25
    add-int/lit8 v2, v2, 0x1

    goto :goto_14

    :cond_28
    if-eqz p0, :cond_2f

    .line 2451
    invoke-virtual {p0}, Ljava/io/File;->delete()Z

    move-result p0

    return p0

    :cond_2f
    return v0
.end method

.method private dismissExportDialog(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V
    .registers 3

    if-eqz p1, :cond_b

    .line 2936
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_b

    .line 2938
    :try_start_8
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->dismiss()V
    :try_end_b
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_b} :catch_b

    :catch_b
    :cond_b
    return-void
.end method

.method private dismissProgressDialog(Landroid/app/ProgressDialog;)V
    .registers 2

    if-eqz p1, :cond_5

    .line 2958
    :try_start_2
    invoke-virtual {p1}, Landroid/app/ProgressDialog;->dismiss()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5} :catch_5

    :catch_5
    :cond_5
    return-void
.end method

.method private doneLoadingContent()V
    .registers 4

    const/4 v0, 0x0

    .line 904
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    const/4 v0, 0x1

    .line 905
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadedContent:Z

    .line 906
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    const-string v1, "exitedByUser"

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method private doneSomething()Z
    .registers 2

    .line 3182
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->hasHistory()Z

    move-result v0

    return v0
.end method

.method private expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 1872
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 1873
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    const v2, 0x7f01001b

    const v3, 0x7f01001c

    const v4, 0x7f010018

    const v5, 0x7f010019

    .line 1874
    invoke-virtual {v1, v4, v5, v2, v3}, Landroidx/fragment/app/FragmentTransaction;->setCustomAnimations(IIII)Landroidx/fragment/app/FragmentTransaction;

    .line 1875
    const-string v2, "option_expand"

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    if-eqz v3, :cond_24

    .line 1878
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneEditing()V

    .line 1881
    :cond_24
    const-string v3, "fragment_tools"

    invoke-virtual {v0, v3}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    if-eqz v0, :cond_31

    .line 1884
    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentTransaction;->hide(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 1886
    :cond_31
    invoke-static {p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->newInstance(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    move-result-object p1

    .line 1887
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mFragments:Ljava/util/List;

    new-instance p3, Ljava/lang/ref/WeakReference;

    invoke-direct {p3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-interface {p2, p3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const p2, 0x7f0a0292

    .line 1889
    invoke-virtual {v1, p2, p1, v2}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    const/4 p1, 0x0

    .line 1890
    invoke-virtual {v1, p1}, Landroidx/fragment/app/FragmentTransaction;->addToBackStack(Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 1893
    :try_start_49
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I
    :try_end_4c
    .catch Ljava/lang/Exception; {:try_start_49 .. :try_end_4c} :catch_4d

    goto :goto_51

    :catch_4d
    move-exception p1

    .line 1895
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 1897
    :goto_51
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->minimizeLayers()V

    return-void
.end method

.method private getDate(J)Ljava/lang/String;
    .registers 4

    .line 2386
    new-instance v0, Ljava/util/Date;

    invoke-direct {v0, p1, p2}, Ljava/util/Date;-><init>(J)V

    const/4 p1, 0x2

    .line 2388
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object p2

    invoke-static {p1, p1, p2}, Ljava/text/DateFormat;->getDateTimeInstance(IILjava/util/Locale;)Ljava/text/DateFormat;

    move-result-object p1

    .line 2389
    invoke-virtual {p1, v0}, Ljava/text/DateFormat;->format(Ljava/util/Date;)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getState(Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 9

    const-string v0, "getState: converted "

    .line 1206
    const-string v1, "PixelLabState"

    if-eqz p1, :cond_62

    const-string v2, "persistedState"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_f

    goto :goto_62

    :cond_f
    const/4 p1, 0x0

    .line 1212
    :try_start_10
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v3

    .line 1213
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openFileInput(Ljava/lang/String;)Ljava/io/FileInputStream;

    move-result-object v4

    .line 1214
    invoke-virtual {v4}, Ljava/io/FileInputStream;->available()I

    move-result v5

    new-array v6, v5, [B

    .line 1215
    invoke-virtual {v4, v6}, Ljava/io/FileInputStream;->read([B)I

    .line 1216
    invoke-virtual {v4}, Ljava/io/FileInputStream;->close()V

    const/4 v4, 0x0

    .line 1217
    invoke-virtual {v3, v6, v4, v5}, Landroid/os/Parcel;->unmarshall([BII)V

    .line 1218
    invoke-virtual {v3, v4}, Landroid/os/Parcel;->setDataPosition(I)V

    .line 1219
    invoke-virtual {v3}, Landroid/os/Parcel;->readBundle()Landroid/os/Bundle;

    move-result-object p1

    .line 1220
    invoke-virtual {v3}, Landroid/os/Parcel;->recycle()V

    .line 1221
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " to bundle"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_10 .. :try_end_46} :catch_47

    return-object p1

    :catch_47
    move-exception v0

    .line 1223
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1224
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "getState: file "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " not found, returning null bundle"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1

    .line 1207
    :cond_62
    :goto_62
    const-string v0, "getState: no previous state"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-object p1
.end method

.method private handleImageReceiveFromOtherApp(Landroid/content/Intent;Ljava/lang/String;)V
    .registers 13

    .line 1058
    const-string v0, "android.intent.action.EDIT"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_24

    const-string v0, "android.intent.action.VIEW"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_11

    goto :goto_24

    .line 1060
    :cond_11
    const-string v0, "android.intent.action.SEND"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_22

    .line 1061
    const-string p2, "android.intent.extra.STREAM"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/net/Uri;

    goto :goto_28

    :cond_22
    const/4 p1, 0x0

    goto :goto_28

    .line 1059
    :cond_24
    :goto_24
    invoke-virtual {p1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 1064
    :goto_28
    :try_start_28
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p1

    .line 1065
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    .line 1066
    invoke-virtual {v2, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    .line 1067
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;
    :try_end_36
    .catchall {:try_start_28 .. :try_end_36} :catchall_62

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v1, p0

    :try_start_3e
    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V

    .line 1069
    iget-object p2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean p2, p2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-eqz p2, :cond_56

    .line 1070
    iget-object p2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result p2

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v2

    invoke-virtual {v0, p2, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setAspectAndLock(II)V

    .line 1072
    :cond_56
    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$19;

    invoke-direct {p2, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$19;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V

    .line 1085
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->show()V
    :try_end_61
    .catchall {:try_start_3e .. :try_end_61} :catchall_63

    return-void

    :catchall_62
    move-object v1, p0

    .line 1088
    :catchall_63
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const p2, 0x7f110101

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private initBilling()V
    .registers 3

    .line 782
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$13;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    .line 798
    invoke-static {p0}, Lcom/android/billingclient/api/BillingClient;->newBuilder(Landroid/content/Context;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v1

    .line 799
    invoke-virtual {v1, v0}, Lcom/android/billingclient/api/BillingClient$Builder;->setListener(Lcom/android/billingclient/api/PurchasesUpdatedListener;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v0

    .line 801
    invoke-static {}, Lcom/android/billingclient/api/PendingPurchasesParams;->newBuilder()Lcom/android/billingclient/api/PendingPurchasesParams$Builder;

    move-result-object v1

    .line 802
    invoke-virtual {v1}, Lcom/android/billingclient/api/PendingPurchasesParams$Builder;->enableOneTimeProducts()Lcom/android/billingclient/api/PendingPurchasesParams$Builder;

    move-result-object v1

    .line 803
    invoke-virtual {v1}, Lcom/android/billingclient/api/PendingPurchasesParams$Builder;->build()Lcom/android/billingclient/api/PendingPurchasesParams;

    move-result-object v1

    .line 800
    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient$Builder;->enablePendingPurchases(Lcom/android/billingclient/api/PendingPurchasesParams;)Lcom/android/billingclient/api/BillingClient$Builder;

    move-result-object v0

    .line 805
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient$Builder;->build()Lcom/android/billingclient/api/BillingClient;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    .line 807
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->queryPurchasesRunnable:Ljava/lang/Runnable;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startBillingConnection(Ljava/lang/Runnable;Z)V

    return-void
.end method

.method private initializeMobileAdsSdk()V
    .registers 3

    .line 718
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isMobileAdsInitializeCalled:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_a

    return-void

    .line 723
    :cond_a
    invoke-static {p0}, Lcom/google/android/gms/ads/MobileAds;->initialize(Landroid/content/Context;)V

    .line 724
    const-string v0, "Test"

    const-string v1, "mylog MobileAds.initialize"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private isNetworkAvailable()Z
    .registers 2

    .line 2723
    const-string v0, "connectivity"

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 2724
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_16

    .line 2725
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_16

    const/4 v0, 0x1

    return v0

    :cond_16
    const/4 v0, 0x0

    return v0
.end method

.method static synthetic lambda$handlePurchases$4(Lcom/android/billingclient/api/BillingResult;)V
    .registers 3

    .line 749
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "acknowledgePurchase result="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/android/billingclient/api/BillingResult;->getResponseCode()I

    move-result p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v0, "PixelLabBilling"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method static synthetic lambda$onCreate$0(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .registers 5

    .line 452
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v0

    .line 453
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    .line 451
    invoke-virtual {p1, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object p1

    .line 454
    iget v0, p1, Landroidx/core/graphics/Insets;->left:I

    iget v1, p1, Landroidx/core/graphics/Insets;->top:I

    iget v2, p1, Landroidx/core/graphics/Insets;->right:I

    iget p1, p1, Landroidx/core/graphics/Insets;->bottom:I

    invoke-virtual {p0, v0, v1, v2, p1}, Landroid/view/View;->setPadding(IIII)V

    .line 455
    sget-object p0, Landroidx/core/view/WindowInsetsCompat;->CONSUMED:Landroidx/core/view/WindowInsetsCompat;

    return-object p0
.end method

.method static synthetic lambda$onCreate$3(Lcom/google/android/ump/FormError;)V
    .registers 4

    .line 488
    invoke-virtual {p0}, Lcom/google/android/ump/FormError;->getErrorCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 489
    invoke-virtual {p0}, Lcom/google/android/ump/FormError;->getMessage()Ljava/lang/String;

    move-result-object p0

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p0, v1, v0

    .line 487
    const-string p0, "%s: %s"

    invoke-static {p0, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "Test"

    invoke-static {v0, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private launchPremiumBillingFlow()V
    .registers 3

    .line 872
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->billingClientConnected:Z

    if-eqz v0, :cond_2c

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->premiumProductDetails:Lcom/android/billingclient/api/ProductDetails;

    if-nez v0, :cond_9

    goto :goto_2c

    .line 876
    :cond_9
    invoke-static {}, Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams;->newBuilder()Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->premiumProductDetails:Lcom/android/billingclient/api/ProductDetails;

    .line 877
    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;->setProductDetails(Lcom/android/billingclient/api/ProductDetails;)Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;

    move-result-object v0

    .line 878
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams$Builder;->build()Lcom/android/billingclient/api/BillingFlowParams$ProductDetailsParams;

    move-result-object v0

    .line 880
    invoke-static {}, Lcom/android/billingclient/api/BillingFlowParams;->newBuilder()Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v1

    .line 881
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->setProductDetailsParamsList(Ljava/util/List;)Lcom/android/billingclient/api/BillingFlowParams$Builder;

    move-result-object v0

    .line 882
    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingFlowParams$Builder;->build()Lcom/android/billingclient/api/BillingFlowParams;

    move-result-object v0

    .line 884
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-virtual {v1, p0, v0}, Lcom/android/billingclient/api/BillingClient;->launchBillingFlow(Landroid/app/Activity;Lcom/android/billingclient/api/BillingFlowParams;)Lcom/android/billingclient/api/BillingResult;

    :cond_2c
    :goto_2c
    return-void
.end method

.method private print(Ljava/lang/String;)V
    .registers 4

    .line 811
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private promptSaveProject()V
    .registers 8

    .line 1646
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1648
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d0074

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a01b0

    .line 1651
    invoke-virtual {v1, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/AutoCompleteTextView;

    .line 1655
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "/presets/"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1656
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity$31;

    invoke-direct {v5, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$31;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v4, v5}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_51

    .line 1662
    array-length v5, v4

    if-lez v5, :cond_51

    .line 1663
    new-instance v5, Landroid/widget/ArrayAdapter;

    const v6, 0x1090003

    invoke-direct {v5, p0, v6, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 1664
    invoke-virtual {v2, v5}, Landroid/widget/AutoCompleteTextView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 1667
    :cond_51
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroid/app/AlertDialog$Builder;

    const v1, 0x104000a

    .line 1668
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;

    invoke-direct {v4, p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$32;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/widget/AutoCompleteTextView;)V

    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    .line 1679
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1681
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method private putUiStateInBundle(Landroid/os/Bundle;)V
    .registers 7

    .line 1269
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const-string v1, "bgType"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1270
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result v0

    const-string v1, "bgWidth"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1271
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v0

    const-string v1, "bgHeight"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1272
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrColor()I

    move-result v0

    const-string v1, "bgColor"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1273
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getActualWidth()I

    move-result v0

    const-string v1, "bgActualWidth"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1274
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getActualHeight()I

    move-result v0

    const-string v1, "bgActualHeight"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1275
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    const-string v1, "bgPhotoForcedDim"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1276
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion()Landroid/graphics/RectF;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    .line 1277
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getRotation()I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isCircular()Z

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipH()Z

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipV()Z

    move-result v4

    .line 1276
    invoke-static {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->makeBundle(Landroid/graphics/RectF;IZZZ)Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "bgPhotoCrop"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1278
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->toBundle()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "bgPhotoSrc"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 1279
    const-string v0, "bgPhotoV2"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1280
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->convertToStringV2()Ljava/lang/String;

    move-result-object v0

    const-string v2, "bgGradientV2"

    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1282
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getRotation()I

    move-result v0

    const-string v2, "bgRotation"

    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1284
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->getVisibility()I

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_ac

    move v0, v1

    goto :goto_ad

    :cond_ac
    move v0, v2

    :goto_ad
    const-string v3, "effectVignetteEnabled"

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1285
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->getVignetteColor()I

    move-result v0

    const-string v3, "effectVignetteColor"

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1286
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->getVignetteColorAlpha()I

    move-result v0

    const-string v3, "effectVignetteAlpha"

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1288
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getVisibility()I

    move-result v0

    if-nez v0, :cond_d2

    move v0, v1

    goto :goto_d3

    :cond_d2
    move v0, v2

    :goto_d3
    const-string v3, "effectNoiseEnabled"

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1289
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getNumberToRepeat()I

    move-result v0

    const-string v3, "effectNoiseVal2"

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1290
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getEffectAlpha()I

    move-result v0

    const-string v3, "effectNoiseAlpha"

    invoke-virtual {p1, v3, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1292
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->getVisibility()I

    move-result v0

    if-nez v0, :cond_f7

    goto :goto_f8

    :cond_f7
    move v1, v2

    :goto_f8
    const-string v0, "effectStripesEnabled"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1293
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->getEffectAlpha()I

    move-result v0

    const-string v1, "effectStripesAlpha"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1294
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->getNumberToRepeat()I

    move-result v0

    const-string v1, "effectStripesVal2"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1296
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getBrightness()I

    move-result v0

    const-string v1, "effectBrightnessVal"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1297
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getContrast()I

    move-result v0

    const-string v1, "effectContrastVal"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1298
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getHue()I

    move-result v0

    const-string v1, "effectHueVal"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1299
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getSaturation()I

    move-result v0

    const-string v1, "effectSaturationVal"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1302
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 1303
    const-string v1, "fragment_tools"

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    if-eqz v0, :cond_151

    .line 1304
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getTab()I

    move-result v2

    :cond_151
    const-string v0, "currTab"

    invoke-virtual {p1, v0, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-void
.end method

.method private queryProductDetails(Ljava/lang/Runnable;)V
    .registers 5

    .line 843
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 844
    invoke-static {}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product;->newBuilder()Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v1

    const v2, 0x7f110190

    .line 845
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->setProductId(Ljava/lang/String;)Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v1

    const-string v2, "inapp"

    .line 846
    invoke-virtual {v1, v2}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->setProductType(Ljava/lang/String;)Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;

    move-result-object v1

    .line 847
    invoke-virtual {v1}, Lcom/android/billingclient/api/QueryProductDetailsParams$Product$Builder;->build()Lcom/android/billingclient/api/QueryProductDetailsParams$Product;

    move-result-object v1

    .line 844
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 849
    invoke-static {}, Lcom/android/billingclient/api/QueryProductDetailsParams;->newBuilder()Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;

    move-result-object v1

    .line 850
    invoke-virtual {v1, v0}, Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;->setProductList(Ljava/util/List;)Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;

    move-result-object v0

    .line 851
    invoke-virtual {v0}, Lcom/android/billingclient/api/QueryProductDetailsParams$Builder;->build()Lcom/android/billingclient/api/QueryProductDetailsParams;

    move-result-object v0

    .line 853
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;

    invoke-direct {v2, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$15;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v1, v0, v2}, Lcom/android/billingclient/api/BillingClient;->queryProductDetailsAsync(Lcom/android/billingclient/api/QueryProductDetailsParams;Lcom/android/billingclient/api/ProductDetailsResponseListener;)V

    return-void
.end method

.method private recycleFragments()V
    .registers 4

    .line 1159
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    .line 1161
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mFragments:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e
    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/ref/WeakReference;

    .line 1162
    invoke-virtual {v2}, Ljava/lang/ref/WeakReference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/Fragment;

    if-eqz v2, :cond_e

    .line 1164
    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentTransaction;->remove(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    goto :goto_e

    .line 1168
    :cond_26
    :try_start_26
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I
    :try_end_29
    .catch Ljava/lang/Exception; {:try_start_26 .. :try_end_29} :catch_29

    .line 1172
    :catch_29
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mFragments:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method private removeObject()V
    .registers 2

    .line 2719
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeCurrentObject()V

    return-void
.end method

.method private requestNewInterstitial()V
    .registers 4

    .line 1033
    new-instance v0, Lcom/google/android/gms/ads/AdRequest$Builder;

    invoke-direct {v0}, Lcom/google/android/gms/ads/AdRequest$Builder;-><init>()V

    .line 1034
    invoke-virtual {v0}, Lcom/google/android/gms/ads/AdRequest$Builder;->build()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v0

    const v1, 0x7f1101b5

    .line 1036
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$18;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$18;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-static {p0, v1, v0, v2}, Lcom/google/android/gms/ads/interstitial/InterstitialAd;->load(Landroid/content/Context;Ljava/lang/String;Lcom/google/android/gms/ads/AdRequest;Lcom/google/android/gms/ads/interstitial/InterstitialAdLoadCallback;)V

    return-void
.end method

.method private saveCurrentAsPresetOverwrite(Ljava/lang/String;)V
    .registers 8

    .line 3186
    new-instance v4, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/presets/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v4, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3187
    new-instance v0, Ljava/io/File;

    const-string v1, "data.plab"

    invoke-direct {v0, v4, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 3188
    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    .line 3189
    new-instance v2, Landroid/os/Bundle;

    invoke-direct {v2}, Landroid/os/Bundle;-><init>()V

    .line 3190
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putStateInBundle(Landroid/os/Bundle;)V

    .line 3191
    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putUiStateInBundle(Landroid/os/Bundle;)V

    .line 3192
    new-instance v5, Landroid/app/ProgressDialog;

    invoke-direct {v5, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const v0, 0x7f110185

    .line 3193
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 3194
    invoke-virtual {v5}, Landroid/app/ProgressDialog;->show()V

    .line 3195
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$57;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/os/Bundle;Ljava/lang/String;Ljava/io/File;Landroid/app/ProgressDialog;)V

    invoke-static {v0}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    return-void
.end method

.method private saveState(Landroid/os/Bundle;Landroid/os/Bundle;)V
    .registers 7

    .line 1230
    const-string v0, "PixelLabState"

    if-ne p1, p2, :cond_a

    .line 1231
    const-string p1, "saveState: saving state as is"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    .line 1235
    :cond_a
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteAppFiles()V

    const/4 v1, 0x6

    .line 1237
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getRandomString(I)Ljava/lang/String;

    move-result-object v1

    .line 1239
    invoke-static {}, Landroid/os/Parcel;->obtain()Landroid/os/Parcel;

    move-result-object v2

    .line 1240
    invoke-virtual {v2, p1}, Landroid/os/Parcel;->writeBundle(Landroid/os/Bundle;)V

    const/4 p1, 0x0

    .line 1243
    :try_start_1a
    invoke-virtual {p0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openFileOutput(Ljava/lang/String;I)Ljava/io/FileOutputStream;

    move-result-object p1

    .line 1244
    invoke-virtual {v2}, Landroid/os/Parcel;->marshall()[B

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/io/FileOutputStream;->write([B)V

    .line 1245
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->flush()V

    .line 1246
    invoke-virtual {p1}, Ljava/io/FileOutputStream;->close()V
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_2b} :catch_2c

    goto :goto_30

    :catch_2c
    move-exception p1

    .line 1248
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 1251
    :goto_30
    invoke-virtual {v2}, Landroid/os/Parcel;->recycle()V

    .line 1253
    const-string p1, "persistedState"

    invoke-virtual {p2, p1, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 1254
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "saveState: saved state as "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private setPremiumState(Z)V
    .registers 4

    .line 733
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->makePremium(Z)V

    .line 734
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    const-string v1, "Ax3Rf3"

    invoke-virtual {v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putBoolean(Ljava/lang/String;Z)V

    return-void
.end method

.method private setProgressMessage(Landroid/app/ProgressDialog;Ljava/lang/String;)V
    .registers 3

    if-eqz p1, :cond_5

    .line 2948
    :try_start_2
    invoke-virtual {p1, p2}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_5} :catch_5

    :catch_5
    :cond_5
    return-void
.end method

.method private showCropForCurrentShape()V
    .registers 13

    .line 2124
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_46

    .line 2126
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    .line 2127
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 2128
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v4

    const/4 v3, 0x1

    .line 2129
    invoke-virtual {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBitmapPortion(Z)Landroid/graphics/RectF;

    move-result-object v5

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBitmapInRotation()I

    move-result v6

    .line 2130
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isBitmapCircularCrop()Z

    move-result v7

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isFlipHor()Z

    move-result v9

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isFlipVer()Z

    move-result v10

    const/4 v11, 0x0

    const/4 v8, 0x1

    move-object v3, p0

    invoke-direct/range {v2 .. v11}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V

    .line 2133
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$41;

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$41;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;I)V

    invoke-virtual {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V

    .line 2144
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->show()V

    return-void

    :cond_46
    move-object v3, p0

    return-void
.end method

.method private startAutoSave()V
    .registers 5

    .line 928
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stopAutoSave()V

    .line 929
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveRunnable:Ljava/lang/Runnable;

    iget-wide v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveInterval:J

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private startBillingConnection(Ljava/lang/Runnable;Z)V
    .registers 5

    .line 815
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->billingClientConnected:Z

    if-eqz v0, :cond_12

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    invoke-virtual {v0}, Lcom/android/billingclient/api/BillingClient;->isReady()Z

    move-result v0

    if-eqz v0, :cond_12

    if-eqz p1, :cond_11

    .line 817
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :cond_11
    return-void

    .line 820
    :cond_12
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;

    invoke-direct {v1, p0, p2, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$14;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;ZLjava/lang/Runnable;)V

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/BillingClient;->startConnection(Lcom/android/billingclient/api/BillingClientStateListener;)V

    return-void
.end method

.method private stopAutoSave()V
    .registers 3

    .line 933
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveHandler:Landroid/os/Handler;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method

.method private takeCameraImage()V
    .registers 4

    .line 1614
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.media.action.IMAGE_CAPTURE"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 1616
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object v1

    if-eqz v1, :cond_3e

    .line 1620
    :try_start_11
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createImageFile()Ljava/io/File;

    move-result-object v1
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_11 .. :try_end_15} :catch_16

    goto :goto_17

    :catch_16
    const/4 v1, 0x0

    :goto_17
    if-eqz v1, :cond_33

    .line 1626
    const-string v2, "com.imaginstudio.imagetools.pixellab.fileprovider"

    invoke-static {p0, v2, v1}, Landroidx/core/content/FileProvider;->getUriForFile(Landroid/content/Context;Ljava/lang/String;Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    const/high16 v2, 0x80000

    .line 1628
    invoke-virtual {v0, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    .line 1629
    const-string v2, "output"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 v1, 0x1

    .line 1630
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    const/16 v1, 0x10

    .line 1636
    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    goto :goto_3d

    :cond_33
    const v0, 0x7f1100fe

    .line 1638
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    :goto_3d
    return-void

    :cond_3e
    const v0, 0x7f1100fd

    .line 1641
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    return-void
.end method

.method private toggleFullscreen()V
    .registers 9

    .line 3703
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isFullscreen:Z

    const/high16 v1, 0x3f800000    # 1.0f

    const/16 v2, 0x8

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    if-eqz v0, :cond_4b

    .line 3705
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 3706
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 3707
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->resetZoom(Z)V

    .line 3708
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 3709
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->y(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 3710
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toolsPanel:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 3711
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toolsPanel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    goto :goto_c0

    .line 3714
    :cond_4b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getHeight()I

    move-result v6

    mul-int/lit8 v6, v6, -0x1

    int-to-float v6, v6

    invoke-virtual {v0, v6}, Landroid/view/ViewPropertyAnimator;->y(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v6, 0x96

    invoke-virtual {v0, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 3715
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    invoke-virtual {v0, v4}, Landroid/view/View;->setAlpha(F)V

    .line 3716
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 3717
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toolsPanel:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v4}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 3718
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 3719
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toolsPanel:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 3720
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->content:Landroid/widget/LinearLayout;

    invoke-virtual {v2}, Landroid/widget/LinearLayout;->getWidth()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v3}, Landroid/widget/FrameLayout;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->content:Landroid/widget/LinearLayout;

    .line 3721
    invoke-virtual {v3}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v3

    int-to-float v3, v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v4}, Landroid/widget/FrameLayout;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    .line 3720
    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setZoomLevel(F)V

    .line 3723
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v5}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    .line 3725
    :goto_c0
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isFullscreen:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isFullscreen:Z

    return-void
.end method

.method private toggleQuickActions(Z)V
    .registers 13

    const v0, 0x7f0a01ec

    .line 910
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const v1, 0x7f0a01eb

    .line 911
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const v2, 0x7f0a01ea

    .line 912
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0a01e9

    .line 913
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const-wide/16 v4, 0x96

    const-wide/16 v6, 0xfa

    const/high16 v8, 0x3f000000    # 0.5f

    const/4 v9, 0x0

    const/high16 v10, 0x3f800000    # 1.0f

    if-eqz p1, :cond_5d

    if-eqz v0, :cond_5d

    if-eqz v1, :cond_5d

    if-eqz v2, :cond_5d

    if-eqz v3, :cond_5d

    .line 915
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v8}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 916
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v10}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 p1, 0x1

    .line 917
    invoke-virtual {v2, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 918
    invoke-virtual {v3, p1}, Landroid/view/View;->setEnabled(Z)V

    return-void

    :cond_5d
    if-eqz v0, :cond_92

    if-eqz v1, :cond_92

    if-eqz v2, :cond_92

    if-eqz v3, :cond_92

    .line 920
    invoke-virtual {v1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v9}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v8}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v6, v7}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 921
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v10}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v10}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 p1, 0x0

    .line 922
    invoke-virtual {v2, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 923
    invoke-virtual {v3, p1}, Landroid/view/View;->setEnabled(Z)V

    :cond_92
    return-void
.end method

.method public static trimCache()V
    .registers 13

    .line 2245
    :try_start_0
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    .line 2246
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->smContext:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/presets"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2247
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->smContext:Landroid/content/Context;

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/textstyles"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 2248
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->smContext:Landroid/content/Context;

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, "/.cache"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2249
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2250
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2251
    new-instance v5, Ljava/io/File;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->smContext:Landroid/content/Context;

    invoke-virtual {v7}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v7, "/autosave"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v5, v6}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2253
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/MainActivity$43;

    invoke-direct {v6, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$43;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v3

    const/4 v6, 0x0

    if-eqz v3, :cond_a8

    .line 2260
    array-length v7, v3

    move v8, v6

    :goto_85
    if-ge v8, v7, :cond_a8

    aget-object v9, v3, v8

    .line 2261
    new-instance v10, Ljava/io/File;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v12, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-direct {v10, v9}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2262
    invoke-static {v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    add-int/lit8 v8, v8, 0x1

    goto :goto_85

    .line 2265
    :cond_a8
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$44;

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$44;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v0}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_d7

    .line 2272
    array-length v3, v0

    :goto_b4
    if-ge v6, v3, :cond_d7

    aget-object v4, v0, v6

    .line 2273
    new-instance v7, Ljava/io/File;

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v9, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v7, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2274
    invoke-static {v7}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_b4

    .line 2277
    :cond_d7
    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z

    .line 2278
    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteDir(Ljava/io/File;)Z
    :try_end_dd
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_dd} :catch_de

    return-void

    :catch_de
    move-exception v0

    .line 2280
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    return-void
.end method


# virtual methods
.method public actionButtonClicked(Landroid/view/View;)V
    .registers 4

    .line 3963
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    sparse-switch v0, :sswitch_data_50

    return-void

    .line 3971
    :sswitch_8
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->undo(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void

    .line 3980
    :sswitch_c
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showExportDialog()V

    return-void

    .line 3989
    :sswitch_10
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneSomething()Z

    move-result v1

    if-eqz v1, :cond_1f

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentProjectDir:Ljava/lang/String;

    if-nez v1, :cond_1d

    goto :goto_1f

    :cond_1d
    const/4 v1, 0x0

    goto :goto_20

    :cond_1f
    :goto_1f
    const/4 v1, 0x1

    :goto_20
    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->hideFirstItem(Z)V

    .line 3990
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->showAsDropDown(Landroid/view/View;)V

    return-void

    .line 3975
    :sswitch_29
    new-instance p1, Landroid/content/Intent;

    const-class v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-direct {p1, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0xc

    .line 3976
    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 3977
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteOpened()V

    return-void

    .line 3983
    :sswitch_39
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->showAsDropDown(Landroid/view/View;)V

    return-void

    .line 3968
    :sswitch_3f
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleLayers()V

    return-void

    .line 3965
    :sswitch_43
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->toggle()V

    return-void

    .line 3986
    :sswitch_49
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->showAsDropDown(Landroid/view/View;)V

    return-void

    nop

    :sswitch_data_50
    .sparse-switch
        0x7f0a0030 -> :sswitch_49
        0x7f0a003e -> :sswitch_43
        0x7f0a0040 -> :sswitch_3f
        0x7f0a0041 -> :sswitch_39
        0x7f0a0056 -> :sswitch_29
        0x7f0a0058 -> :sswitch_10
        0x7f0a005b -> :sswitch_c
        0x7f0a005d -> :sswitch_8
    .end sparse-switch
.end method

.method activityResultLogic(IILandroid/content/Intent;)V
    .registers 23

    move-object/from16 v1, p0

    move/from16 v0, p1

    const/16 v2, 0xc

    const/4 v3, 0x1

    move/from16 v4, p2

    if-eq v4, v2, :cond_e

    move-object/from16 v5, p3

    goto :goto_59

    .line 1938
    :cond_e
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;

    move-object/from16 v5, p3

    invoke-direct {v2, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$35;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/content/Intent;)V

    .line 1964
    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v6, v6, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v7, -0x1

    if-eq v6, v7, :cond_53

    .line 1965
    new-instance v6, Landroid/app/AlertDialog$Builder;

    invoke-direct {v6, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v7, 0x7f11003f

    .line 1966
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v7, 0x7f110193

    .line 1967
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 1968
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;

    invoke-direct {v7, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$36;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V

    const v8, 0x1040013

    invoke-virtual {v6, v8, v7}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    const v7, 0x7f1100e3

    .line 1974
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;

    invoke-direct {v8, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$37;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {v6, v7, v8}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1982
    invoke-virtual {v6}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    goto :goto_59

    .line 1984
    :cond_53
    invoke-virtual {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    .line 1985
    invoke-interface {v2}, Ljava/lang/Runnable;->run()V

    :goto_59
    const/16 v2, 0xd

    if-eq v0, v2, :cond_190

    const/16 v2, 0x10

    if-eq v0, v2, :cond_155

    const/16 v2, 0x2d

    const/4 v10, 0x0

    if-eq v0, v2, :cond_11f

    const/high16 v2, 0x3f400000    # 0.75f

    packed-switch v0, :pswitch_data_1f6

    .line 2117
    invoke-super/range {p0 .. p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    return-void

    .line 2043
    :pswitch_6f
    invoke-virtual {v5}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 2044
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    .line 2045
    invoke-virtual {v5}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v6, v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    .line 2047
    :try_start_87
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object v0

    .line 2048
    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v4

    sget-object v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    .line 2049
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v5

    .line 2048
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    float-to-int v2, v4

    int-to-float v2, v2

    .line 2050
    aget v4, v0, v10

    int-to-float v4, v4

    div-float v4, v2, v4

    aget v5, v0, v3

    int-to-float v5, v5

    div-float/2addr v2, v5

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 2051
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v4

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrShapeState(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    .line 2052
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    sget v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_GALLERY:I

    aget v7, v0, v10

    int-to-float v7, v7

    mul-float/2addr v7, v2

    float-to-int v8, v7

    aget v0, v0, v3

    int-to-float v0, v0

    mul-float/2addr v0, v2

    float-to-int v9, v0

    const/4 v7, 0x1

    invoke-virtual/range {v4 .. v9}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->editCurrShape(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZII)V

    .line 2054
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showCropForCurrentShape()V
    :try_end_ca
    .catch Ljava/lang/Exception; {:try_start_87 .. :try_end_ca} :catch_11e

    return-void

    .line 2026
    :pswitch_cb
    invoke-virtual {v5}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v0

    .line 2027
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v13}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    .line 2028
    invoke-virtual {v13, v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    .line 2030
    :try_start_db
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object v0

    .line 2031
    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v4

    sget-object v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    .line 2032
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v5

    .line 2031
    invoke-static {v4, v5}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v4, v2

    float-to-int v2, v4

    int-to-float v2, v2

    .line 2033
    aget v4, v0, v10

    int-to-float v4, v4

    div-float v4, v2, v4

    aget v5, v0, v3

    int-to-float v5, v5

    div-float/2addr v2, v5

    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 2034
    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    sget v12, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_GALLERY:I

    aget v4, v0, v10

    int-to-float v4, v4

    mul-float/2addr v4, v2

    float-to-int v4, v4

    int-to-float v4, v4

    aget v0, v0, v3

    int-to-float v0, v0

    mul-float/2addr v0, v2

    float-to-int v0, v0

    int-to-float v0, v0

    const/4 v14, 0x1

    const/4 v15, 0x0

    const/16 v16, 0x0

    move/from16 v18, v0

    move/from16 v17, v4

    invoke-virtual/range {v11 .. v18}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addNewShape(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZFFFF)Ljava/lang/String;

    .line 2036
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showCropForCurrentShape()V
    :try_end_11e
    .catch Ljava/lang/Exception; {:try_start_db .. :try_end_11e} :catch_11e

    :catch_11e
    return-void

    :cond_11f
    :pswitch_11f
    const/16 v2, 0x13

    if-ne v0, v2, :cond_125

    move v11, v3

    goto :goto_126

    :cond_125
    move v11, v10

    .line 1995
    :goto_126
    invoke-virtual {v5}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v12

    .line 1996
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v2, v12}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;)V

    new-instance v3, Landroid/graphics/RectF;

    const/4 v4, 0x0

    const/high16 v5, 0x42c80000    # 100.0f

    invoke-direct {v3, v4, v4, v5, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V

    .line 1999
    invoke-virtual {v0, v10}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCircularSupported(Z)V

    .line 2000
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$38;

    invoke-direct {v2, v1, v11, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$38;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;ZLjava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V

    .line 2021
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->show()V

    return-void

    .line 2090
    :cond_155
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mCurrentPhotoFile:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v10

    .line 2091
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    .line 2092
    invoke-virtual {v2, v10}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    .line 2093
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V

    .line 2095
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean v2, v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-eqz v2, :cond_184

    .line 2096
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result v2

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setAspectAndLock(II)V

    .line 2098
    :cond_184
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$40;

    invoke-direct {v2, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$40;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V

    .line 2112
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->show()V

    return-void

    .line 2061
    :cond_190
    invoke-virtual {v5}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v10

    .line 2062
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mylog data.getData() "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Test"

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2063
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "mylog selectedBGImagePath "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2064
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    .line 2065
    invoke-virtual {v2, v10}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    .line 2066
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    const/4 v8, 0x0

    const/4 v9, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V

    .line 2068
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean v2, v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-eqz v2, :cond_1e9

    .line 2069
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result v2

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v3

    invoke-virtual {v0, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setAspectAndLock(II)V

    .line 2071
    :cond_1e9
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$39;

    invoke-direct {v2, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$39;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V

    .line 2085
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->show()V

    return-void

    nop

    :pswitch_data_1f6
    .packed-switch 0x13
        :pswitch_11f
        :pswitch_cb
        :pswitch_6f
    .end packed-switch
.end method

.method addClickListenersTo(Landroid/view/ViewGroup;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V
    .registers 6

    const/4 v0, 0x0

    .line 3753
    :goto_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_1c

    .line 3754
    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 3755
    instance-of v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    if-eqz v2, :cond_19

    .line 3756
    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    .line 3757
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;

    invoke-direct {v2, p0, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->setActionEvent(Landroid/view/View$OnClickListener;)V

    :cond_19
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_1c
    return-void
.end method

.method public applyStyle(Ljava/lang/String;Z)V
    .registers 5

    .line 3127
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    if-eqz v0, :cond_43

    .line 3129
    const-string v1, "/data.plab"

    if-eqz p2, :cond_20

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->assetJsonToBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    goto :goto_39

    .line 3130
    :cond_20
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fileJsonToBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->fixAbsolute:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    invoke-virtual {p0, p2, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doOpOnBundleRes(Landroid/os/Bundle;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;)Landroid/os/Bundle;

    move-result-object p1

    :goto_39
    if-eqz p1, :cond_43

    .line 3133
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrTextState(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V

    const/4 p2, 0x0

    const/4 v1, 0x1

    .line 3134
    invoke-virtual {v0, p1, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyBundle(Landroid/os/Bundle;ZZ)V

    :cond_43
    return-void
.end method

.method assetJsonToBundle(Ljava/lang/String;)Landroid/os/Bundle;
    .registers 7

    .line 3058
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const/4 v1, 0x0

    .line 3060
    :try_start_5
    invoke-virtual {v0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p1

    .line 3061
    new-instance v0, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 3062
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const/16 v2, 0x400

    .line 3063
    new-array v2, v2, [C

    .line 3065
    :goto_1c
    invoke-virtual {v0, v2}, Ljava/io/BufferedReader;->read([C)I

    move-result v3

    if-lez v3, :cond_27

    const/4 v4, 0x0

    .line 3066
    invoke-virtual {p1, v2, v4, v3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_26} :catch_36

    goto :goto_1c

    .line 3069
    :cond_27
    :try_start_27
    new-instance v0, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_30
    .catch Lorg/json/JSONException; {:try_start_27 .. :try_end_30} :catch_31
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_30} :catch_36

    goto :goto_3b

    :catch_31
    move-exception p1

    .line 3071
    :try_start_32
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_35} :catch_36

    goto :goto_3a

    :catch_36
    move-exception p1

    .line 3075
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_3a
    move-object v0, v1

    .line 3080
    :goto_3b
    :try_start_3b
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/BundleJSONConverter;->convertToBundle(Lorg/json/JSONObject;)Landroid/os/Bundle;

    move-result-object v1
    :try_end_3f
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_3f} :catch_3f

    :catch_3f
    return-object v1
.end method

.method checkPermissionsAndDo(Ljava/lang/Runnable;)V
    .registers 4

    .line 364
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-ge v0, v1, :cond_33

    .line 365
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$4;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V

    .line 380
    :try_start_b
    new-instance p1, Lcom/gun0912/tedpermission/normal/TedPermission;

    invoke-direct {p1}, Lcom/gun0912/tedpermission/normal/TedPermission;-><init>()V

    invoke-static {}, Lcom/gun0912/tedpermission/normal/TedPermission;->create()Lcom/gun0912/tedpermission/normal/TedPermission$Builder;

    move-result-object p1

    .line 381
    invoke-virtual {p1, v0}, Lcom/gun0912/tedpermission/normal/TedPermission$Builder;->setPermissionListener(Lcom/gun0912/tedpermission/PermissionListener;)Lcom/gun0912/tedpermission/PermissionBuilder;

    move-result-object p1

    check-cast p1, Lcom/gun0912/tedpermission/normal/TedPermission$Builder;

    const v0, 0x7f1100e9

    .line 382
    invoke-virtual {p1, v0}, Lcom/gun0912/tedpermission/normal/TedPermission$Builder;->setDeniedMessage(I)Lcom/gun0912/tedpermission/PermissionBuilder;

    move-result-object p1

    check-cast p1, Lcom/gun0912/tedpermission/normal/TedPermission$Builder;

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    .line 383
    invoke-virtual {p1, v0}, Lcom/gun0912/tedpermission/normal/TedPermission$Builder;->setPermissions([Ljava/lang/String;)Lcom/gun0912/tedpermission/PermissionBuilder;

    move-result-object p1

    check-cast p1, Lcom/gun0912/tedpermission/normal/TedPermission$Builder;

    .line 384
    invoke-virtual {p1}, Lcom/gun0912/tedpermission/normal/TedPermission$Builder;->check()V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_b .. :try_end_32} :catch_38
    .catch Ljava/lang/Error; {:try_start_b .. :try_end_32} :catch_38

    goto :goto_38

    :cond_33
    if-eqz p1, :cond_38

    .line 392
    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    :catch_38
    :cond_38
    :goto_38
    return-void
.end method

.method public cleanMemory()V
    .registers 2

    .line 2471
    invoke-static {}, Ljava/lang/Runtime;->getRuntime()Ljava/lang/Runtime;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Runtime;->gc()V

    .line 2472
    invoke-static {}, Ljava/lang/System;->gc()V

    return-void
.end method

.method public clickedQuickEditLayers(Landroid/view/View;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Landroid/graphics/Rect;)V
    .registers 9

    .line 3808
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p2, v0, :cond_17

    .line 3809
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_17

    .line 3810
    invoke-virtual {p0, v0, p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getMenuOffsetForLocation(Landroid/widget/PopupWindow;Landroid/graphics/Rect;)[I

    move-result-object v0

    .line 3811
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    aget v4, v0, v2

    aget v0, v0, v1

    invoke-virtual {v3, p1, v2, v4, v0}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    .line 3814
    :cond_17
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p2, v0, :cond_2c

    .line 3815
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    if-eqz p2, :cond_2c

    .line 3816
    invoke-virtual {p0, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getMenuOffsetForLocation(Landroid/widget/PopupWindow;Landroid/graphics/Rect;)[I

    move-result-object p2

    .line 3817
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    aget v0, p2, v2

    aget p2, p2, v1

    invoke-virtual {p3, p1, v2, v0, p2}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    :cond_2c
    return-void
.end method

.method public copyDirectory(Ljava/io/File;Ljava/io/File;)Ljava/io/File;
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 3363
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const-string v1, "Cannot create dir "

    const/4 v2, 0x0

    if-eqz v0, :cond_48

    .line 3364
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_2c

    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_2c

    .line 3365
    :cond_16
    new-instance p1, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 3368
    :cond_2c
    :goto_2c
    invoke-virtual {p1}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    .line 3369
    :goto_30
    array-length v1, v0

    if-ge v2, v1, :cond_47

    .line 3370
    new-instance v1, Ljava/io/File;

    aget-object v3, v0, v2

    invoke-direct {v1, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v3, Ljava/io/File;

    aget-object v4, v0, v2

    invoke-direct {v3, p2, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {p0, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->copyDirectory(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    add-int/lit8 v2, v2, 0x1

    goto :goto_30

    :cond_47
    return-object p2

    .line 3376
    :cond_48
    invoke-virtual {p2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_71

    .line 3377
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_71

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_5b

    goto :goto_71

    .line 3378
    :cond_5b
    new-instance p1, Ljava/io/IOException;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 3381
    :cond_71
    :goto_71
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 3382
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, p2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v1, 0x400

    .line 3385
    new-array v1, v1, [B

    .line 3387
    :goto_7f
    invoke-virtual {v0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v3

    if-lez v3, :cond_89

    .line 3388
    invoke-virtual {p1, v1, v2, v3}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_7f

    .line 3390
    :cond_89
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 3391
    invoke-virtual {p1}, Ljava/io/OutputStream;->close()V

    return-object p2
.end method

.method public countChange(I)V
    .registers 2

    if-lez p1, :cond_4

    const/4 p1, 0x1

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    .line 4008
    :goto_5
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateUndoButtonEnabled(Ljava/lang/Boolean;)V

    return-void
.end method

.method createAddNewMenu()V
    .registers 4

    .line 3561
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    .line 3562
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$63;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$63;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f110022

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3568
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$64;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$64;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f110023

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3577
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$65;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$65;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f110021

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3583
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$66;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$66;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f1101be

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3589
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$67;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$67;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f110020

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3595
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$68;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$68;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f11001f

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3601
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addNewMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->done()V

    return-void
.end method

.method createMainMenu()V
    .registers 5

    .line 3605
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    .line 3606
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$69;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$69;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f110037

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3612
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$70;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$70;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f110122

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3618
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$71;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$71;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f110036

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3624
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$72;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$72;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f11002c

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3630
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$73;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$73;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f11012f

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3637
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$74;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$74;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f11002d

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3648
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$75;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$75;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f11003c

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3658
    const-string v0, "test"

    const-string v1, "mylog mainMenu.addItem"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 3659
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda7;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda7;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v2, 0x1

    const v3, 0x7f11002f

    invoke-virtual {v0, v3, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;Z)V

    .line 3661
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$76;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f110158

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3667
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$77;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f11015b

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3673
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f11001d

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3679
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f11002b

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3697
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->done()V

    return-void
.end method

.method createSaveMenu()V
    .registers 4

    .line 3535
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    .line 3536
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$60;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$60;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f1101a7

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3544
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$61;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$61;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f110034

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3550
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$62;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$62;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const v2, 0x7f1101a8

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;)V

    .line 3556
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->done()V

    .line 3557
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->hideFirstItem(Z)V

    return-void
.end method

.method public deleteAppFiles()V
    .registers 5

    .line 2433
    const-string v0, "PixelLabState"

    const-string v1, "deleteAppFiles"

    invoke-static {v0, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2434
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fileList()[Ljava/lang/String;

    move-result-object v0

    array-length v1, v0

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_17

    aget-object v3, v0, v2

    .line 2435
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteFile(Ljava/lang/String;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_17
    return-void
.end method

.method public doActionFor(I)V
    .registers 3

    .line 1330
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->unspecified:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    return-void
.end method

.method public doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V
    .registers 4

    const/4 v0, 0x0

    .line 1334
    invoke-virtual {p0, p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    return-void
.end method

.method public doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v1, p0

    move/from16 v10, p1

    move-object/from16 v11, p2

    move-object/from16 v12, p3

    .line 1338
    iput v10, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentAction:I

    .line 1340
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->bg:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v11, v0, :cond_11

    .line 1341
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrBgState()V

    :cond_11
    const/16 v0, 0x4d

    const/4 v13, 0x0

    if-ne v10, v0, :cond_1a

    .line 1345
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openAutoSaveDialog()V

    goto :goto_2e

    :cond_1a
    const/16 v0, 0x4b

    if-ne v10, v0, :cond_22

    .line 1347
    invoke-virtual {v1, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showProjectBrowser(Z)V

    goto :goto_2e

    :cond_22
    const/16 v0, 0x4c

    if-ne v10, v0, :cond_2e

    .line 1349
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$23;

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$23;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->checkPermissionsAndDo(Ljava/lang/Runnable;)V

    .line 1356
    :cond_2e
    :goto_2e
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->multiple:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v14, 0x1

    if-ne v11, v0, :cond_54

    const/16 v0, 0x47

    if-ne v10, v0, :cond_3d

    .line 1358
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0, v12, v13}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->hideLockObjects(Ljava/util/ArrayList;Z)V

    goto :goto_4a

    :cond_3d
    const/16 v0, 0x48

    if-ne v10, v0, :cond_47

    .line 1360
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0, v12, v14}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->hideLockObjects(Ljava/util/ArrayList;Z)V

    goto :goto_4a

    .line 1362
    :cond_47
    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    :goto_4a
    const v0, 0x7f0a019a

    .line 1364
    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->performClick()Z

    :cond_54
    const/16 v0, -0x54

    const/16 v6, 0xd

    if-ne v10, v14, :cond_6a

    .line 1367
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v8}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getContrastColor()I

    move-result v8

    invoke-virtual {v7, v8}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addNewText(I)Ljava/lang/String;

    :goto_65
    move v15, v6

    :goto_66
    const/16 v0, 0x15

    goto/16 :goto_1d1

    :cond_6a
    const/16 v7, 0x28

    if-eq v10, v7, :cond_1cb

    const/16 v7, 0x29

    if-eq v10, v7, :cond_1cb

    const/16 v7, 0x2a

    if-eq v10, v7, :cond_1cb

    const/16 v7, 0x35

    if-eq v10, v7, :cond_1cb

    const/16 v7, 0x36

    if-eq v10, v7, :cond_1cb

    const/16 v7, 0x37

    if-eq v10, v7, :cond_1cb

    const/16 v7, 0x38

    if-ne v10, v7, :cond_88

    goto/16 :goto_1cb

    :cond_88
    const/16 v7, 0x27

    if-ne v10, v7, :cond_95

    .line 1378
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotate90()V

    .line 1379
    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    goto :goto_65

    :cond_95
    const/16 v7, 0x42

    if-ne v10, v7, :cond_e6

    move v7, v0

    .line 1381
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v8}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v8

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    .line 1382
    invoke-virtual {v9, v14}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion(Z)Landroid/graphics/RectF;

    move-result-object v9

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getRotation()I

    move-result v2

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isCircular()Z

    move-result v3

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    .line 1383
    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipH()Z

    move-result v4

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->isFlipV()Z

    move-result v5

    move/from16 v16, v7

    move v7, v4

    move v4, v2

    move-object v2, v8

    move v8, v5

    move v5, v3

    move-object v3, v9

    const/4 v9, 0x0

    move/from16 v17, v6

    const/4 v6, 0x1

    move/from16 v15, v17

    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V

    .line 1384
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean v2, v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-eqz v2, :cond_da

    .line 1385
    invoke-virtual {v0, v14}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockAspect(Z)V

    .line 1387
    :cond_da
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;

    invoke-direct {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$24;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V

    .line 1398
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->show()V

    goto :goto_66

    :cond_e6
    move v15, v6

    const/16 v0, 0x21

    if-eq v10, v0, :cond_1c5

    const/16 v0, 0x2b

    if-ne v10, v0, :cond_f1

    goto/16 :goto_1c5

    :cond_f1
    const/16 v0, 0x3a

    if-ne v10, v0, :cond_ff

    .line 1403
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0, v13}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setAsColor(I)V

    .line 1404
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground()V

    goto/16 :goto_66

    :cond_ff
    const/16 v0, 0x1f

    if-ne v10, v0, :cond_108

    .line 1406
    invoke-virtual {v1, v15}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->pickGalleryImage(I)V

    goto/16 :goto_66

    :cond_108
    const/16 v0, 0x41

    if-ne v10, v0, :cond_15d

    .line 1408
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getActualWidth()I

    move-result v0

    .line 1409
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getActualHeight()I

    move-result v2

    .line 1410
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean v3, v3, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-nez v3, :cond_141

    .line 1411
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result v0

    .line 1412
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v2

    .line 1413
    sget v3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_DEFAULT:I

    mul-int/2addr v3, v0

    int-to-float v3, v3

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    float-to-int v3, v3

    .line 1414
    sget v4, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_DEFAULT:I

    mul-int/2addr v4, v2

    int-to-float v4, v4

    invoke-static {v0, v2}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v4, v0

    float-to-int v2, v4

    goto :goto_142

    :cond_141
    move v3, v0

    :goto_142
    move v4, v2

    .line 1417
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getUsedBitmapBg()Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_14f

    move v2, v14

    goto :goto_150

    :cond_14f
    move v2, v13

    :goto_150
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity$25;

    invoke-direct {v5, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$25;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/imageSizeDialog$imageSizeListener;)V

    .line 1425
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/imageSizeDialog;->show()V

    goto/16 :goto_66

    :cond_15d
    const/16 v0, 0x20

    if-ne v10, v0, :cond_16b

    .line 1427
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->checkPermissionsAndDo(Ljava/lang/Runnable;)V

    goto/16 :goto_66

    :cond_16b
    const/4 v0, 0x2

    if-ne v10, v0, :cond_17f

    .line 1435
    new-instance v0, Landroid/content/Intent;

    const-class v2, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v2, 0xc

    .line 1436
    invoke-virtual {v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    .line 1437
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteOpened()V

    goto/16 :goto_66

    :cond_17f
    const/16 v0, 0x15

    if-ne v10, v0, :cond_1a7

    .line 1439
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    .line 1440
    const-string v2, "misc/empty"

    invoke-virtual {v4, v2, v14}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setAssetsPath(Ljava/lang/String;Z)V

    .line 1441
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    sget v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_STICKER:I

    const/16 v5, 0x3c

    .line 1442
    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v6

    int-to-float v8, v6

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->dpToPixels(I)I

    move-result v5

    int-to-float v9, v5

    const/4 v5, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    .line 1441
    invoke-virtual/range {v2 .. v9}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addNewShape(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZFFFF)Ljava/lang/String;

    .line 1443
    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto :goto_1d1

    :cond_1a7
    const/16 v2, 0x1d

    if-ne v10, v2, :cond_1b1

    const/16 v2, 0x14

    .line 1447
    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->pickGalleryImage(I)V

    goto :goto_1d1

    :cond_1b1
    const/16 v2, -0x1e

    if-eq v10, v2, :cond_1c1

    const/16 v2, -0x52

    if-eq v10, v2, :cond_1c1

    const/16 v7, -0x54

    if-eq v10, v7, :cond_1c1

    const/16 v2, -0x3c

    if-ne v10, v2, :cond_1d1

    .line 1452
    :cond_1c1
    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto :goto_1d1

    :cond_1c5
    :goto_1c5
    const/16 v0, 0x15

    .line 1401
    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto :goto_1d1

    :cond_1cb
    :goto_1cb
    move v15, v6

    const/16 v0, 0x15

    .line 1376
    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    .line 1456
    :cond_1d1
    :goto_1d1
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/16 v3, 0x25

    const/16 v4, 0x24

    const/4 v5, -0x1

    if-eq v2, v5, :cond_330

    const/16 v2, 0x26

    if-eq v10, v2, :cond_32d

    const/16 v2, 0x19

    if-eq v10, v2, :cond_32d

    const/16 v2, 0x2e

    if-eq v10, v2, :cond_32d

    const/16 v2, 0x3f

    if-eq v10, v2, :cond_32d

    const/16 v2, 0x3d

    if-eq v10, v2, :cond_32d

    const/16 v2, 0x1b

    if-eq v10, v2, :cond_32d

    const/16 v2, 0x3e

    if-eq v10, v2, :cond_32d

    const/16 v2, 0x23

    if-eq v10, v2, :cond_32d

    const/16 v2, 0x34

    if-eq v10, v2, :cond_32d

    const/16 v2, 0x55

    if-eq v10, v2, :cond_32d

    if-eq v10, v4, :cond_32d

    const/16 v2, 0x39

    if-eq v10, v2, :cond_32d

    const/16 v2, 0x5b

    if-eq v10, v2, :cond_32d

    const/16 v2, 0x3b

    if-eq v10, v2, :cond_32d

    if-eq v10, v3, :cond_32d

    const/16 v2, -0x53

    if-eq v10, v2, :cond_32d

    const/16 v2, 0x16

    if-ne v10, v2, :cond_238

    .line 1457
    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v6, v6, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v7, v7, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    .line 1474
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 1475
    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v6

    sget v7, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_STICKER:I

    if-ne v6, v7, :cond_238

    goto/16 :goto_32d

    :cond_238
    const/16 v6, 0x33

    if-ne v10, v6, :cond_241

    .line 1479
    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto/16 :goto_330

    :cond_241
    if-ne v10, v2, :cond_262

    .line 1480
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v6, v6, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    .line 1481
    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v2, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 1482
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v2

    sget v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_GALLERY:I

    if-ne v2, v6, :cond_262

    .line 1483
    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->pickGalleryImage(I)V

    goto/16 :goto_330

    :cond_262
    const/16 v0, -0x58

    if-ne v10, v0, :cond_292

    .line 1485
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    .line 1486
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v0

    sget v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_BEZIER:I

    if-ne v0, v2, :cond_292

    .line 1487
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->prepareEdit(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    const/16 v2, -0x52

    .line 1488
    invoke-direct {v1, v2, v11, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto/16 :goto_330

    :cond_292
    const/16 v0, -0x5a

    if-ne v10, v0, :cond_2b6

    .line 1489
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    .line 1490
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v0

    sget v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_ARROW:I

    if-ne v0, v2, :cond_2b6

    .line 1491
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->prepareEdit(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    const/16 v7, -0x54

    .line 1492
    invoke-direct {v1, v7, v11, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto/16 :goto_330

    :cond_2b6
    const/16 v0, -0x59

    if-ne v10, v0, :cond_2d9

    .line 1493
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    .line 1494
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v0

    sget v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_SHAPE:I

    if-ne v0, v2, :cond_2d9

    .line 1495
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->prepareEdit(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    const/16 v2, -0x3c

    .line 1496
    invoke-direct {v1, v2, v11, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    goto :goto_330

    :cond_2d9
    const/16 v0, 0x43

    if-ne v10, v0, :cond_2e1

    .line 1498
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showCropForCurrentShape()V

    goto :goto_330

    :cond_2e1
    const/16 v0, 0x17

    if-ne v10, v0, :cond_2e9

    .line 1500
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->removeObject()V

    goto :goto_330

    :cond_2e9
    const/16 v0, 0x18

    if-ne v10, v0, :cond_2f3

    .line 1502
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->copyCurrentShape()V

    goto :goto_330

    :cond_2f3
    const/16 v0, 0x1c

    if-ne v10, v0, :cond_2fd

    .line 1504
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->moveCurrShapeToFront()V

    goto :goto_330

    :cond_2fd
    const/16 v0, 0x2d

    if-ne v10, v0, :cond_307

    .line 1506
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->moveCurrShapeToBack()V

    goto :goto_330

    :cond_307
    const/16 v0, 0x51

    if-ne v10, v0, :cond_330

    .line 1508
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/EraseBitmapDialog;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    .line 1509
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBmpPathMasks()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    move-result-object v2

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v6

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getCurrBitmap()Landroid/graphics/Bitmap;

    move-result-object v6

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/MainActivity$27;

    invoke-direct {v7, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$27;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-direct {v0, v1, v2, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/EraseBitmapDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;Landroid/graphics/Bitmap;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/EraseBitmapDialog$EraseBitmapInterface;)V

    .line 1519
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/EraseBitmapDialog;->show()V

    goto :goto_330

    .line 1476
    :cond_32d
    :goto_32d
    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    .line 1523
    :cond_330
    :goto_330
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    if-eq v0, v5, :cond_467

    const/4 v0, 0x3

    if-ne v10, v0, :cond_35e

    .line 1526
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->returnText()Ljava/lang/String;

    move-result-object v0

    .line 1527
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$28;

    invoke-direct {v3, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$28;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-direct {v2, v1, v0, v3}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;-><init>(Landroid/content/Context;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/textEditorDialog$onTextChangedListener;)V

    .line 1536
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/textEditorDialog;->show()V

    goto/16 :goto_467

    :cond_35e
    if-nez v10, :cond_365

    .line 1538
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->removeObject()V

    goto/16 :goto_467

    :cond_365
    const/16 v0, 0x8

    if-ne v10, v0, :cond_3b4

    .line 1540
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;-><init>()V

    .line 1541
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->returnText()Ljava/lang/String;

    move-result-object v2

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    .line 1542
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getFonts()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->copy()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v3

    .line 1541
    invoke-virtual {v0, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->setInitParams(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    .line 1543
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$29;

    invoke-direct {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$29;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->setInterface(Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment$fontDialogInterface;)V

    .line 1553
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v2

    const-string v3, "item_font_dialog"

    invoke-virtual {v0, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/font/fontDialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    goto/16 :goto_467

    :cond_3b4
    const/16 v0, 0xe

    if-ne v10, v0, :cond_3bf

    .line 1556
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->copyCurrentText()V

    goto/16 :goto_467

    :cond_3bf
    const/16 v0, 0x1a

    if-ne v10, v0, :cond_3ca

    .line 1558
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->moveCurrTextToFront()V

    goto/16 :goto_467

    :cond_3ca
    const/16 v0, 0x2c

    if-ne v10, v0, :cond_3d5

    .line 1560
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->moveCurrTextToBack()V

    goto/16 :goto_467

    :cond_3d5
    const/4 v0, 0x5

    if-eq v10, v0, :cond_464

    const/4 v0, 0x6

    if-eq v10, v0, :cond_464

    const/4 v0, 0x4

    if-eq v10, v0, :cond_464

    const/16 v0, 0x31

    if-eq v10, v0, :cond_464

    const/16 v0, 0x32

    if-eq v10, v0, :cond_464

    const/4 v0, 0x7

    if-eq v10, v0, :cond_464

    const/16 v0, 0x9

    if-eq v10, v0, :cond_464

    const/16 v0, 0xa

    if-eq v10, v0, :cond_464

    const/16 v2, 0x14

    if-eq v10, v2, :cond_464

    const/16 v0, 0xb

    if-eq v10, v0, :cond_464

    const/16 v2, 0xc

    if-eq v10, v2, :cond_464

    if-eq v10, v15, :cond_464

    const/16 v0, 0x2f

    if-eq v10, v0, :cond_464

    const/16 v0, 0x5c

    if-eq v10, v0, :cond_464

    const/16 v0, 0x30

    if-eq v10, v0, :cond_464

    const/16 v0, 0x40

    if-eq v10, v0, :cond_464

    const/16 v0, 0xf

    if-eq v10, v0, :cond_464

    const/16 v0, -0x10

    if-eq v10, v0, :cond_464

    const/16 v0, 0x11

    if-eq v10, v0, :cond_464

    const/16 v0, 0x12

    if-eq v10, v0, :cond_464

    const/16 v0, 0x13

    if-eq v10, v0, :cond_464

    const/16 v0, 0x56

    if-eq v10, v0, :cond_464

    if-eq v10, v4, :cond_464

    if-ne v10, v3, :cond_42c

    goto :goto_464

    :cond_42c
    const/16 v0, 0x4e

    if-ne v10, v0, :cond_44a

    .line 1587
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    if-eqz v0, :cond_467

    .line 1588
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getTextStylesButtonRegion()Landroid/graphics/Rect;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getMenuOffsetForLocation(Landroid/widget/PopupWindow;Landroid/graphics/Rect;)[I

    move-result-object v0

    .line 1589
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    aget v4, v0, v13

    aget v0, v0, v14

    invoke-virtual {v2, v3, v13, v4, v0}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    goto :goto_467

    :cond_44a
    const/16 v0, 0x50

    if-ne v10, v0, :cond_452

    .line 1592
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrentTextAsStyle()V

    goto :goto_467

    :cond_452
    const/16 v0, 0x4f

    if-ne v10, v0, :cond_467

    .line 1594
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;

    invoke-direct {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$30;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;)V

    .line 1605
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->show()V

    goto :goto_467

    .line 1585
    :cond_464
    :goto_464
    invoke-direct/range {p0 .. p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->expandOptionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    :cond_467
    :goto_467
    if-gez v10, :cond_46c

    .line 1609
    invoke-virtual {v1, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleNonModalControls(Z)V

    :cond_46c
    return-void
.end method

.method doOpOnBundleRes(Landroid/os/Bundle;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;)Landroid/os/Bundle;
    .registers 11

    if-nez p1, :cond_4

    const/4 p1, 0x0

    return-object p1

    .line 3329
    :cond_4
    const-string v0, "/autosave/"

    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_e

    goto/16 :goto_f5

    .line 3331
    :cond_e
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_f5

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 3332
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    instance-of v2, v2, Landroid/os/Bundle;

    if-eqz v2, :cond_32

    .line 3333
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-virtual {p0, v1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doOpOnBundleRes(Landroid/os/Bundle;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;)Landroid/os/Bundle;

    goto :goto_16

    .line 3334
    :cond_32
    const-string v2, "imgSrcPath"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const-string v4, "textsIntervalsFont"

    if-nez v3, :cond_42

    .line 3335
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    .line 3336
    :cond_42
    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_16

    .line 3337
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_16

    .line 3338
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "res"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 3339
    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_8c

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    if-ne p3, v2, :cond_82

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    .line 3340
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->name()Ljava/lang/String;

    move-result-object v2

    const-string v6, "imgSrcSourceType"

    invoke-virtual {p1, v6}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v2, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a8

    :cond_82
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->fixAbsolute:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    if-ne p3, v2, :cond_8c

    .line 3341
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_a8

    .line 3342
    :cond_8c
    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->fixAbsolute:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    if-ne p3, v2, :cond_9c

    .line 3343
    invoke-virtual {v3, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_a8

    :cond_9c
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    if-ne p3, v2, :cond_16

    const-string v2, "fonts"

    .line 3344
    invoke-virtual {v3, v2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_16

    .line 3345
    :cond_a8
    new-instance v2, Ljava/io/File;

    invoke-direct {v2, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3347
    :try_start_ad
    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    if-ne p3, v3, :cond_d4

    .line 3349
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, ""

    .line 3348
    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->generateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->copyDirectory(Ljava/io/File;Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    .line 3349
    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    goto :goto_ea

    .line 3350
    :cond_d4
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 3347
    :goto_ea
    invoke-virtual {p1, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_ed
    .catch Ljava/lang/Exception; {:try_start_ad .. :try_end_ed} :catch_ef

    goto/16 :goto_16

    :catch_ef
    move-exception v1

    .line 3352
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    goto/16 :goto_16

    :cond_f5
    :goto_f5
    return-object p1
.end method

.method doPickGalleryImage(I)V
    .registers 5

    .line 1907
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1908
    const-string v1, "image/*"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1909
    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    .line 1910
    const-string v1, "Test"

    const-string v2, "mylog doPickGalleryImage"

    invoke-static {v1, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 1911
    const-string v1, "Select Picture"

    invoke-static {v0, v1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method public doneEditing()V
    .registers 4

    .line 1792
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getSelectedComponent()Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 1793
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getSelectedComponent()Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->clearListeners()V

    .line 1795
    :cond_11
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setVisibility(I)V

    .line 1796
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->clearMe()V

    .line 1797
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->setVisibility(I)V

    .line 1798
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->clearMe()V

    .line 1799
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setVisibility(I)V

    .line 1800
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->clearMe()V

    .line 1801
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setVisibility(I)V

    .line 1802
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->clearMe()V

    .line 1803
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;->disable()V

    .line 1804
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->colorPickerTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->disable()V

    .line 1808
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 1809
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    .line 1812
    :try_start_4d
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->popBackStackImmediate()Z
    :try_end_50
    .catch Ljava/lang/Exception; {:try_start_4d .. :try_end_50} :catch_51

    goto :goto_55

    :catch_51
    move-exception v2

    .line 1814
    invoke-virtual {v2}, Ljava/lang/Exception;->printStackTrace()V

    .line 1816
    :goto_55
    const-string v2, "fragment_tools"

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    if-eqz v2, :cond_62

    .line 1818
    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentTransaction;->show(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 1820
    :cond_62
    const-string v2, "option_expand"

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    if-eqz v0, :cond_6f

    .line 1822
    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentTransaction;->remove(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 1825
    :cond_6f
    :try_start_6f
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I
    :try_end_72
    .catch Ljava/lang/Exception; {:try_start_6f .. :try_end_72} :catch_73

    goto :goto_77

    :catch_73
    move-exception v0

    .line 1827
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1829
    :goto_77
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->recycleFragments()V

    .line 1831
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->minimizedLayersForAction:Z

    if-eqz v0, :cond_81

    .line 1832
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->maximizeLayers()V

    .line 1835
    :cond_81
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->hiddenNonModal:Z

    if-eqz v0, :cond_89

    const/4 v0, 0x1

    .line 1836
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleNonModalControls(Z)V

    :cond_89
    return-void
.end method

.method donePressed()V
    .registers 1

    return-void
.end method

.method dpToPixels(I)I
    .registers 4

    .line 2571
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 2573
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method enableLayers(Z)V
    .registers 4

    const v0, 0x7f0a0040

    .line 2660
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setSelected(Z)V

    const v0, 0x7f0a0196

    .line 2661
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0a0197

    .line 2662
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0a0199

    .line 2663
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0a019a

    .line 2664
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    const v1, 0x7f0801d8

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setImageResource(I)V

    if-eqz p1, :cond_5a

    .line 2666
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const/high16 v0, -0x40800000    # -1.0f

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayoutWidth:F

    mul-float/2addr v1, v0

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->setX(F)V

    .line 2667
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 2668
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2669
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->enable()V

    .line 2670
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->maximizeLayers()V

    return-void

    .line 2672
    :cond_5a
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->hideLayers()V

    return-void
.end method

.method public exportImage(IILandroid/graphics/Bitmap$CompressFormat;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;ZLjava/lang/String;)V
    .registers 18

    .line 2732
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v0

    .line 2733
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v2

    .line 2735
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    int-to-float v4, p1

    int-to-float v0, v0

    div-float/2addr v4, v0

    int-to-float v5, p2

    int-to-float v2, v2

    div-float/2addr v5, v2

    .line 2738
    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v5, 0x3f800000    # 1.0f

    .line 2737
    invoke-static {v5, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 2740
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    const/4 v7, 0x4

    invoke-virtual {v6, v7}, Landroid/widget/FrameLayout;->setVisibility(I)V

    const/4 v6, 0x1

    .line 2741
    invoke-virtual {p0, v6, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setRenderMode(ZF)V

    mul-float/2addr v0, v4

    float-to-int v0, v0

    mul-float/2addr v2, v4

    float-to-int v2, v2

    const/4 v6, 0x0

    .line 2745
    :try_start_2d
    invoke-static {v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_31
    .catchall {:try_start_2d .. :try_end_31} :catchall_32

    goto :goto_33

    :catchall_32
    move-object v0, v6

    :goto_33
    const/4 v2, 0x0

    if-nez v0, :cond_61

    .line 2751
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v3, 0x7f110108

    .line 2752
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v3, 0x104000a

    .line 2753
    invoke-virtual {v0, v3, v6}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 2754
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    .line 2755
    invoke-virtual {p0, v2, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setRenderMode(ZF)V

    .line 2756
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v2}, Landroid/widget/FrameLayout;->setVisibility(I)V

    .line 2757
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground()V

    .line 2758
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->redrawAll()V

    return-void

    .line 2762
    :cond_61
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 2763
    invoke-virtual {v3, v4, v4}, Landroid/graphics/Canvas;->scale(FF)V

    move-object v4, v3

    .line 2766
    new-instance v3, Landroid/app/ProgressDialog;

    invoke-direct {v3, p0}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    const v5, 0x7f11012c

    .line 2767
    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 2768
    invoke-virtual {v3, v2}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 2769
    invoke-virtual {v3}, Landroid/app/ProgressDialog;->show()V

    move-object v2, v4

    move-object v4, v0

    .line 2784
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;

    move-object v1, p0

    move v9, p1

    move v10, p2

    move-object v6, p3

    move-object v5, p4

    move/from16 v7, p5

    move-object/from16 v8, p6

    invoke-direct/range {v0 .. v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$52;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/graphics/Canvas;Landroid/app/ProgressDialog;Landroid/graphics/Bitmap;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;Landroid/graphics/Bitmap$CompressFormat;ZLjava/lang/String;II)V

    invoke-static {v0}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    return-void
.end method

.method fileJsonToBundle(Ljava/io/FileInputStream;)Landroid/os/Bundle;
    .registers 7

    const/4 v0, 0x0

    .line 3100
    :try_start_1
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    invoke-direct {v2, p1}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 3101
    new-instance p1, Ljava/lang/StringBuffer;

    invoke-direct {p1}, Ljava/lang/StringBuffer;-><init>()V

    const/16 v2, 0x400

    .line 3102
    new-array v2, v2, [C

    .line 3104
    :goto_14
    invoke-virtual {v1, v2}, Ljava/io/BufferedReader;->read([C)I

    move-result v3

    if-lez v3, :cond_1f

    const/4 v4, 0x0

    .line 3105
    invoke-virtual {p1, v2, v4, v3}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;
    :try_end_1e
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1e} :catch_2e

    goto :goto_14

    .line 3108
    :cond_1f
    :try_start_1f
    new-instance v1, Lorg/json/JSONObject;

    invoke-virtual {p1}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_28
    .catch Lorg/json/JSONException; {:try_start_1f .. :try_end_28} :catch_29
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_28} :catch_2e

    goto :goto_33

    :catch_29
    move-exception p1

    .line 3110
    :try_start_2a
    invoke-virtual {p1}, Lorg/json/JSONException;->printStackTrace()V
    :try_end_2d
    .catch Ljava/lang/Exception; {:try_start_2a .. :try_end_2d} :catch_2e

    goto :goto_32

    :catch_2e
    move-exception p1

    .line 3114
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_32
    move-object v1, v0

    .line 3119
    :goto_33
    :try_start_33
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/BundleJSONConverter;->convertToBundle(Lorg/json/JSONObject;)Landroid/os/Bundle;

    move-result-object v0
    :try_end_37
    .catch Ljava/lang/Exception; {:try_start_33 .. :try_end_37} :catch_37

    :catch_37
    return-object v0
.end method

.method fileJsonToBundle(Ljava/lang/String;)Landroid/os/Bundle;
    .registers 3

    .line 3089
    :try_start_0
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p1}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fileJsonToBundle(Ljava/io/FileInputStream;)Landroid/os/Bundle;

    move-result-object p1
    :try_end_9
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_9} :catch_a

    return-object p1

    :catch_a
    const/4 p1, 0x0

    return-object p1
.end method

.method fontApplied()V
    .registers 1

    return-void
.end method

.method getAvailableAutosaves()[Ljava/lang/String;
    .registers 4

    .line 1123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/autosave"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1126
    :try_start_19
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1127
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$21;

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$21;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v0
    :try_end_27
    .catch Ljava/lang/Exception; {:try_start_19 .. :try_end_27} :catch_28

    goto :goto_29

    :catch_28
    const/4 v0, 0x0

    :goto_29
    if-eqz v0, :cond_35

    .line 1137
    array-length v1, v0

    if-lez v1, :cond_35

    .line 1138
    invoke-static {}, Ljava/util/Collections;->reverseOrder()Ljava/util/Comparator;

    move-result-object v1

    invoke-static {v0, v1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    :cond_35
    return-object v0
.end method

.method public getDeviceName()Ljava/lang/String;
    .registers 4

    .line 3437
    sget-object v0, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    .line 3438
    sget-object v1, Landroid/os/Build;->MODEL:Ljava/lang/String;

    .line 3439
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " | "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " |  , Android "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Landroid/os/Build$VERSION;->CODENAME:Ljava/lang/String;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ", Screen : "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3440
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "x"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 3441
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->heightPixels:I

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method getHeightFromMenu(Landroid/widget/PopupWindow;)I
    .registers 5

    .line 3784
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    .line 3785
    invoke-static {v1, v1}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v1

    .line 3784
    invoke-virtual {v0, v2, v1}, Landroid/view/View;->measure(II)V

    .line 3786
    invoke-virtual {p1}, Landroid/widget/PopupWindow;->getContentView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    return p1
.end method

.method getMenuOffsetForLocation(Landroid/widget/PopupWindow;Landroid/graphics/Rect;)[I
    .registers 7

    if-nez p2, :cond_7

    .line 3791
    new-instance p2, Landroid/graphics/Rect;

    invoke-direct {p2}, Landroid/graphics/Rect;-><init>()V

    :cond_7
    const/4 v0, 0x2

    .line 3793
    new-array v0, v0, [I

    iget v1, p2, Landroid/graphics/Rect;->left:I

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    aput v2, v0, v1

    .line 3794
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getHeightFromMenu(Landroid/widget/PopupWindow;)I

    move-result p1

    .line 3795
    new-instance v2, Landroid/util/DisplayMetrics;

    invoke-direct {v2}, Landroid/util/DisplayMetrics;-><init>()V

    .line 3796
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 3797
    iget v3, p2, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v3, p1

    iget v2, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    if-gt v3, v2, :cond_32

    .line 3798
    iget p1, p2, Landroid/graphics/Rect;->bottom:I

    aput p1, v0, v1

    return-object v0

    .line 3800
    :cond_32
    iget p2, p2, Landroid/graphics/Rect;->top:I

    sub-int/2addr p2, p1

    aput p2, v0, v1

    return-object v0
.end method

.method getTextStylesButtonRegion()Landroid/graphics/Rect;
    .registers 3

    .line 1782
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 1783
    const-string v1, "fragment_tools"

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    if-eqz v0, :cond_13

    .line 1785
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getTextStylesButtonRegion()Landroid/graphics/Rect;

    move-result-object v0

    return-object v0

    :cond_13
    const/4 v0, 0x0

    return-object v0
.end method

.method public gridOptionsClick(Landroid/view/View;)V
    .registers 3

    .line 2285
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_36

    :pswitch_7
    return-void

    .line 2290
    :pswitch_8
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->snapEnabled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->setSnap(Z)V

    return-void

    .line 2287
    :pswitch_12
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    iget-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->selectionEnabled:Z

    xor-int/lit8 v0, v0, 0x1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->toggleSelection(Z)V

    return-void

    .line 2305
    :pswitch_1c
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->askResetGrid()V

    return-void

    .line 2299
    :pswitch_20
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->remMarker()V

    return-void

    .line 2302
    :pswitch_26
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->askPositionGrid()V

    return-void

    .line 2296
    :pswitch_2a
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->addVertical()V

    return-void

    .line 2293
    :pswitch_30
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->addHorizontal()V

    return-void

    :pswitch_data_36
    .packed-switch 0x7f0a015f
        :pswitch_30
        :pswitch_2a
        :pswitch_7
        :pswitch_26
        :pswitch_20
        :pswitch_1c
        :pswitch_7
        :pswitch_12
        :pswitch_8
    .end packed-switch
.end method

.method public gridSelectionToggled(Z)V
    .registers 4

    const v0, 0x7f0a0165

    .line 2370
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_b

    const/4 v1, 0x0

    goto :goto_d

    :cond_b
    const/16 v1, 0x8

    :goto_d
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const v0, 0x7f0a0166

    .line 2371
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setSelected(Z)V

    return-void
.end method

.method public gridSnapToggled(Z)V
    .registers 3

    const v0, 0x7f0a0167

    .line 2376
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setSelected(Z)V

    return-void
.end method

.method public gridToggled(Z)V
    .registers 3

    const v0, 0x7f0a003e

    .line 2381
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/view/View;->setSelected(Z)V

    const v0, 0x7f0a0161

    .line 2382
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_15

    const/4 p1, 0x0

    goto :goto_17

    :cond_15
    const/16 p1, 0x8

    :goto_17
    invoke-virtual {v0, p1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

.method handlePurchases(Ljava/util/List;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/android/billingclient/api/Purchase;",
            ">;)Z"
        }
    .end annotation

    .line 739
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :cond_5
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_4e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/android/billingclient/api/Purchase;

    .line 740
    invoke-virtual {v1}, Lcom/android/billingclient/api/Purchase;->getPurchaseState()I

    move-result v2

    const/4 v3, 0x1

    if-ne v2, v3, :cond_5

    .line 741
    invoke-virtual {v1}, Lcom/android/billingclient/api/Purchase;->getProducts()Ljava/util/List;

    move-result-object v2

    const v4, 0x7f110190

    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_5

    .line 743
    invoke-direct {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setPremiumState(Z)V

    .line 744
    invoke-virtual {v1}, Lcom/android/billingclient/api/Purchase;->isAcknowledged()Z

    move-result v0

    if-nez v0, :cond_4c

    .line 745
    invoke-static {}, Lcom/android/billingclient/api/AcknowledgePurchaseParams;->newBuilder()Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;

    move-result-object v0

    .line 746
    invoke-virtual {v1}, Lcom/android/billingclient/api/Purchase;->getPurchaseToken()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;->setPurchaseToken(Ljava/lang/String;)Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;

    move-result-object v0

    .line 747
    invoke-virtual {v0}, Lcom/android/billingclient/api/AcknowledgePurchaseParams$Builder;->build()Lcom/android/billingclient/api/AcknowledgePurchaseParams;

    move-result-object v0

    .line 748
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda6;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda6;-><init>()V

    invoke-virtual {v1, v0, v2}, Lcom/android/billingclient/api/BillingClient;->acknowledgePurchase(Lcom/android/billingclient/api/AcknowledgePurchaseParams;Lcom/android/billingclient/api/AcknowledgePurchaseResponseListener;)V

    :cond_4c
    move v0, v3

    goto :goto_5

    :cond_4e
    return v0
.end method

.method public hasBitmapBg()Z
    .registers 3

    .line 4012
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_b

    const/4 v0, 0x1

    return v0

    :cond_b
    const/4 v0, 0x0

    return v0
.end method

.method hideLayers()V
    .registers 4

    .line 2634
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, -0x40800000    # -1.0f

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayoutWidth:F

    mul-float/2addr v2, v1

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->x(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$51;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$51;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    .line 2635
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    .line 2656
    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method

.method public isOptionExpandOpen()Z
    .registers 3

    .line 297
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 298
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I

    move-result v1

    if-eqz v1, :cond_14

    const-string v1, "option_expand"

    .line 299
    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    if-eqz v0, :cond_14

    const/4 v0, 0x1

    return v0

    :cond_14
    const/4 v0, 0x0

    return v0
.end method

.method synthetic lambda$new$5$com-imaginstudio-imagetools-pixellab-MainActivity()V
    .registers 4

    .line 763
    invoke-static {}, Lcom/android/billingclient/api/QueryPurchasesParams;->newBuilder()Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v0

    const-string v1, "inapp"

    .line 764
    invoke-virtual {v0, v1}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->setProductType(Ljava/lang/String;)Lcom/android/billingclient/api/QueryPurchasesParams$Builder;

    move-result-object v0

    .line 765
    invoke-virtual {v0}, Lcom/android/billingclient/api/QueryPurchasesParams$Builder;->build()Lcom/android/billingclient/api/QueryPurchasesParams;

    move-result-object v0

    .line 767
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mBillingClient:Lcom/android/billingclient/api/BillingClient;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$12;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$12;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v1, v0, v2}, Lcom/android/billingclient/api/BillingClient;->queryPurchasesAsync(Lcom/android/billingclient/api/QueryPurchasesParams;Lcom/android/billingclient/api/PurchasesResponseListener;)V

    return-void
.end method

.method synthetic lambda$onCreate$1$com-imaginstudio-imagetools-pixellab-MainActivity(Lcom/google/android/ump/FormError;)V
    .registers 5

    .line 0
    if-eqz p1, :cond_22

    .line 475
    invoke-virtual {p1}, Lcom/google/android/ump/FormError;->getErrorCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    .line 476
    invoke-virtual {p1}, Lcom/google/android/ump/FormError;->getMessage()Ljava/lang/String;

    move-result-object p1

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const/4 v0, 0x1

    aput-object p1, v1, v0

    .line 474
    const-string p1, "%s: %s"

    invoke-static {p1, v1}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "Test"

    invoke-static {v0, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 480
    :cond_22
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->consentInformation:Lcom/google/android/ump/ConsentInformation;

    invoke-interface {p1}, Lcom/google/android/ump/ConsentInformation;->canRequestAds()Z

    move-result p1

    if-eqz p1, :cond_2d

    .line 481
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->initializeMobileAdsSdk()V

    :cond_2d
    return-void
.end method

.method synthetic lambda$onCreate$2$com-imaginstudio-imagetools-pixellab-MainActivity()V
    .registers 2

    .line 469
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda8;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda8;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-static {p0, v0}, Lcom/google/android/ump/UserMessagingPlatform;->loadAndShowConsentFormIfRequired(Landroid/app/Activity;Lcom/google/android/ump/ConsentForm$OnConsentFormDismissedListener;)V

    return-void
.end method

.method synthetic lambda$unlockPremium$6$com-imaginstudio-imagetools-pixellab-MainActivity()V
    .registers 2

    .line 893
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda5;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda5;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->queryProductDetails(Ljava/lang/Runnable;)V

    return-void
.end method

.method public layersSelectClick(Landroid/view/View;)V
    .registers 7

    .line 3823
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v0

    const/4 v1, 0x0

    const v2, 0x7f0a019a

    if-ne v0, v2, :cond_66

    .line 3824
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->toggleSelectionMode()V

    .line 3825
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->isSelectionMode()Z

    move-result p1

    const v0, 0x7f0a0199

    const v3, 0x7f0a0197

    const v4, 0x7f0a0196

    if-eqz p1, :cond_42

    .line 3826
    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3827
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3828
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3829
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    const v0, 0x7f0801d5

    .line 3830
    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    return-void

    .line 3832
    :cond_42
    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3833
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3834
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    .line 3835
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    const v0, 0x7f0801d8

    .line 3836
    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setImageResource(I)V

    return-void

    .line 3839
    :cond_66
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getSelectedReferences()Ljava/util/ArrayList;

    move-result-object v0

    .line 3840
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_e0

    .line 3841
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result v2

    const/4 v3, 0x1

    packed-switch v2, :pswitch_data_f0

    :pswitch_7a
    return-void

    .line 3855
    :pswitch_7b
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-le p1, v3, :cond_af

    .line 3856
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1100ac

    .line 3857
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f11013c

    .line 3858
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 3859
    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3860
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/util/ArrayList;)V

    const v0, 0x1040013

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3869
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    :cond_af
    const p1, 0x7f11013d

    .line 3871
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    return-void

    .line 3848
    :pswitch_ba
    filled-new-array {v1, v1}, [I

    move-result-object v0

    .line 3849
    invoke-virtual {p1, v0}, Landroid/view/View;->getLocationInWindow([I)V

    .line 3850
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    aget v4, v0, v1

    aget v0, v0, v3

    .line 3851
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getHeightFromMenu(Landroid/widget/PopupWindow;)I

    move-result v3

    sub-int/2addr v0, v3

    .line 3850
    invoke-virtual {v2, p1, v1, v4, v0}, Landroid/widget/PopupWindow;->showAtLocation(Landroid/view/View;III)V

    return-void

    .line 3843
    :pswitch_d0
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->startGrouping()V

    .line 3844
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeObjectsByReferences(Ljava/util/ArrayList;)V

    .line 3845
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->endGrouping()V

    return-void

    .line 3877
    :cond_e0
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    const v0, 0x7f11014a

    invoke-static {p1, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void

    nop

    :pswitch_data_f0
    .packed-switch 0x7f0a0196
        :pswitch_d0
        :pswitch_ba
        :pswitch_7a
        :pswitch_7b
    .end packed-switch
.end method

.method public loadPresetFromAsset(Ljava/lang/String;)V
    .registers 5

    .line 2976
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$53;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$53;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    .line 3026
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneSomething()Z

    move-result p1

    if-eqz p1, :cond_4a

    .line 3027
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f11015d

    .line 3028
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f1100b0

    .line 3029
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3030
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x1040013

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$54;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p1, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3037
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x1040009

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3038
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 3040
    :cond_4a
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method public loadPresetFromFile(Ljava/lang/String;Z)V
    .registers 5

    .line 3140
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$55;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$55;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    .line 3162
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneSomething()Z

    move-result p1

    if-eqz p1, :cond_4c

    if-eqz p2, :cond_4c

    .line 3163
    new-instance p1, Landroid/app/AlertDialog$Builder;

    invoke-direct {p1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const p2, 0x7f11015d

    .line 3164
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const p2, 0x7f1100b0

    .line 3165
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    .line 3166
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const v1, 0x1040013

    invoke-virtual {p2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$56;

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$56;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/Runnable;)V

    invoke-virtual {p1, p2, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3174
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const v0, 0x1040009

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3175
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 3177
    :cond_4c
    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    return-void
.end method

.method loadQuickMenus()V
    .registers 7

    .line 3488
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V

    .line 3489
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createAddNewMenu()V

    .line 3490
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createSaveMenu()V

    .line 3492
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v1, 0x7f0d007b

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 3493
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addClickListenersTo(Landroid/view/ViewGroup;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    .line 3495
    new-instance v1, Landroid/widget/PopupWindow;

    invoke-direct {v1, p0}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    .line 3496
    invoke-virtual {v1, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 3497
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    const/4 v1, -0x2

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 3498
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 3499
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    .line 3500
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f08020a

    invoke-static {v3, v4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3501
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 3503
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v5, 0x7f0d007a

    invoke-virtual {v0, v5, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 3504
    sget-object v5, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {p0, v0, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addClickListenersTo(Landroid/view/ViewGroup;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    .line 3505
    new-instance v5, Landroid/widget/PopupWindow;

    invoke-direct {v5, p0}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    .line 3506
    invoke-virtual {v5, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 3507
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 3508
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 3509
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    .line 3510
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3511
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 3513
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v5, 0x7f0d0079

    invoke-virtual {v0, v5, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 3514
    sget-object v5, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->multiple:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {p0, v0, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addClickListenersTo(Landroid/view/ViewGroup;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    .line 3515
    new-instance v5, Landroid/widget/PopupWindow;

    invoke-direct {v5, p0}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    .line 3516
    invoke-virtual {v5, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 3517
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 3518
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 3519
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    .line 3520
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-static {v5, v4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3521
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    .line 3523
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v5, 0x7f0d008b

    invoke-virtual {v0, v5, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 3524
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {p0, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addClickListenersTo(Landroid/view/ViewGroup;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    .line 3525
    new-instance v2, Landroid/widget/PopupWindow;

    invoke-direct {v2, p0}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    .line 3526
    invoke-virtual {v2, v0}, Landroid/widget/PopupWindow;->setContentView(Landroid/view/View;)V

    .line 3527
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setWidth(I)V

    .line 3528
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setHeight(I)V

    .line 3529
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    .line 3530
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v4}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/PopupWindow;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3531
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual {v0, v3}, Landroid/widget/PopupWindow;->setFocusable(Z)V

    return-void
.end method

.method makePremium(Z)V
    .registers 3

    .line 728
    sput-boolean p1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->isPremium:Z

    .line 729
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mainMenu:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;

    xor-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->toggleProItems(Z)V

    return-void
.end method

.method maximizeLayers()V
    .registers 4

    const/4 v0, 0x0

    .line 2627
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->minimizedLayersForAction:Z

    .line 2628
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_2a

    .line 2629
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->x(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    :cond_2a
    return-void
.end method

.method minimizeLayers()V
    .registers 4

    .line 2619
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-nez v0, :cond_36

    .line 2620
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayoutWidth:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHandle:Landroid/widget/ImageButton;

    invoke-virtual {v2}, Landroid/widget/ImageButton;->getWidth()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    const/high16 v2, -0x40800000    # -1.0f

    mul-float/2addr v1, v2

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->x(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xc8

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f000000    # 0.5f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/4 v1, 0x0

    .line 2621
    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    const/4 v0, 0x1

    .line 2622
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->minimizedLayersForAction:Z

    :cond_36
    return-void
.end method

.method public msg(I)V
    .registers 4

    .line 2608
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public msg(Ljava/lang/String;)V
    .registers 4

    .line 2604
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public objectTouch()V
    .registers 1

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .registers 7

    .line 2183
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mylog onActivityResult resultCode "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Test"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2184
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "mylog onActivityResult requestCode "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 2185
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    if-eqz p2, :cond_3d

    if-nez p3, :cond_33

    .line 2187
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mCurrentPhotoFile:Ljava/io/File;

    if-eqz v0, :cond_3d

    const/16 v0, 0x10

    if-ne p1, v0, :cond_3d

    .line 2188
    :cond_33
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$42;

    invoke-direct {v1, p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$42;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;IILandroid/content/Intent;)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->post(Ljava/lang/Runnable;)Z

    :cond_3d
    return-void
.end method

.method public onBackPressed()V
    .registers 6

    .line 316
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->getBackStackEntryCount()I

    move-result v0

    const v1, 0x1040013

    const/4 v2, 0x0

    const v3, 0x1040009

    if-eqz v0, :cond_4d

    .line 317
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentAction:I

    if-gez v0, :cond_49

    .line 318
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v4, 0x7f11015d

    .line 319
    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    const v4, 0x7f1100af

    .line 320
    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    .line 321
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity$2;

    invoke-direct {v4, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v0, v1, v4}, Landroid/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 328
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 329
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 331
    :cond_49
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void

    .line 334
    :cond_4d
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v4, 0x7f11010d

    .line 335
    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v4, 0x7f1100ac

    .line 336
    invoke-virtual {v0, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 337
    invoke-virtual {v0, v3, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$3;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    .line 338
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    .line 345
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 11

    const/4 v0, 0x1

    .line 408
    :try_start_1
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->supportRequestWindowFeature(I)Z

    .line 409
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/16 v2, 0x400

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V
    :try_end_d
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_d} :catch_d

    .line 415
    :catch_d
    iput-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mContext:Landroid/content/Context;

    .line 417
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getState(Landroid/os/Bundle;)Landroid/os/Bundle;

    move-result-object p1

    .line 419
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mylog context.getFilesDir(): "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Test"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 421
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->deleteAppFiles()V

    .line 423
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    if-eqz p1, :cond_40

    .line 426
    const-string v1, "currPath"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mCurrentPhotoFile:Ljava/io/File;

    .line 431
    :cond_40
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    .line 433
    const-string v2, "exitedByUser"

    invoke-virtual {v1, v2, v0}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitedByUser:Z

    if-eqz p1, :cond_61

    .line 435
    const-string v1, "invalidBundle"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5e

    goto :goto_61

    .line 445
    :cond_5e
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    goto :goto_6d

    .line 436
    :cond_61
    :goto_61
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitedByUser:Z

    if-eqz v1, :cond_6d

    .line 437
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$5;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    .line 448
    :cond_6d
    :goto_6d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->rsc:Landroid/content/res/Resources;

    const v1, 0x7f0d001e

    .line 449
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setContentView(I)V

    const v1, 0x7f0a0102

    .line 450
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda1;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v2, v3}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    .line 460
    new-instance v2, Lcom/google/android/ump/ConsentRequestParameters$Builder;

    invoke-direct {v2}, Lcom/google/android/ump/ConsentRequestParameters$Builder;-><init>()V

    const/4 v3, 0x0

    .line 461
    invoke-virtual {v2, v3}, Lcom/google/android/ump/ConsentRequestParameters$Builder;->setTagForUnderAgeOfConsent(Z)Lcom/google/android/ump/ConsentRequestParameters$Builder;

    move-result-object v2

    .line 462
    invoke-virtual {v2}, Lcom/google/android/ump/ConsentRequestParameters$Builder;->build()Lcom/google/android/ump/ConsentRequestParameters;

    move-result-object v2

    .line 464
    invoke-static {p0}, Lcom/google/android/ump/UserMessagingPlatform;->getConsentInformation(Landroid/content/Context;)Lcom/google/android/ump/ConsentInformation;

    move-result-object v4

    iput-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->consentInformation:Lcom/google/android/ump/ConsentInformation;

    .line 465
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda2;

    invoke-direct {v5, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda2;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda3;

    invoke-direct {v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda3;-><init>()V

    invoke-interface {v4, p0, v2, v5, v6}, Lcom/google/android/ump/ConsentInformation;->requestConsentInfoUpdate(Landroid/app/Activity;Lcom/google/android/ump/ConsentRequestParameters;Lcom/google/android/ump/ConsentInformation$OnConsentInfoUpdateSuccessListener;Lcom/google/android/ump/ConsentInformation$OnConsentInfoUpdateFailureListener;)V

    .line 495
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->consentInformation:Lcom/google/android/ump/ConsentInformation;

    invoke-interface {v2}, Lcom/google/android/ump/ConsentInformation;->canRequestAds()Z

    move-result v2

    if-eqz v2, :cond_b4

    .line 496
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->initializeMobileAdsSdk()V

    .line 504
    :cond_b4
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->requestNewInterstitial()V

    const v2, 0x7f0a0292

    .line 513
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toolsPanel:Landroid/view/View;

    const v4, 0x7f0a01a7

    .line 515
    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    const v4, 0x7f0a013d

    .line 516
    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    iput-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->exitFScreen:Landroid/view/View;

    .line 517
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity$6;

    invoke-direct {v5, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v4, v5}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v4, 0x7f0a01e9

    .line 524
    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ImageButton;

    const v5, 0x7f0a01ea

    .line 525
    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ImageButton;

    .line 526
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const v7, 0x7f06001b

    invoke-static {v6, v7}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 527
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v6, v7}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 528
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/MainActivity$7;

    invoke-direct {v6, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$7;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v4, v6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 534
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadQuickMenus()V

    .line 535
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity$8;

    invoke-direct {v4, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$8;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v5, v4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 549
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->content:Landroid/widget/LinearLayout;

    const v1, 0x7f0a02fd

    .line 550
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/FrameLayout;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    const v1, 0x7f0a01e0

    .line 551
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/RelativeLayout;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->previewPanel:Landroid/widget/RelativeLayout;

    const v1, 0x7f0a01df

    .line 552
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->previewContainer:Landroid/view/View;

    const v1, 0x7f0a00db

    .line 553
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    .line 554
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const/4 v4, -0x1

    invoke-direct {v1, v0, v0, v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;-><init>(III)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    .line 556
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v5, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->setUsedImage(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;)V

    .line 558
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/textContainer;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const v1, 0x7f0a0301

    .line 560
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    if-eqz v1, :cond_174

    .line 562
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setChild(Landroid/view/View;)V

    .line 564
    :cond_174
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateUndoButtonEnabled(Ljava/lang/Boolean;)V

    const v1, 0x7f0a0300

    .line 565
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    .line 566
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-virtual {v5, v1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setNotifyOnChange(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;)V

    .line 567
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity$9;

    invoke-direct {v5, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$9;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->setZoomListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;)V

    .line 578
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-direct {v1, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;-><init>(Landroid/widget/FrameLayout;Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V

    sput-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    const v5, 0x7f0a0194

    .line 580
    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/ScrollView;

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->setLayerHolderScroll(Landroid/widget/ScrollView;)V

    .line 582
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->setTextContain(Lcom/imaginstudio/imagetools/pixellab/textContainer;)V

    .line 584
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->setBgLayout(Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;)V

    const v1, 0x7f0a0193

    .line 586
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    .line 587
    invoke-virtual {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->setButtonsListener(Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder$OnButtonsListener;)V

    .line 588
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setLayersListener(Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;)V

    const v1, 0x7f0a0195

    .line 589
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    const v1, 0x7f0a0198

    .line 590
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageButton;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHandle:Landroid/widget/ImageButton;

    if-eqz v1, :cond_1ec

    .line 592
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layerHandleListener:Landroid/view/View$OnTouchListener;

    invoke-virtual {v1, v5}, Landroid/widget/ImageButton;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 594
    :cond_1ec
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v5, 0x7f0700a1

    invoke-virtual {v1, v5}, Landroid/content/res/Resources;->getDimension(I)F

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayoutWidth:F

    .line 595
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    .line 596
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-virtual {v5, v1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->addListener(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$OnZoomListener;)V

    .line 597
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    .line 598
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    .line 599
    invoke-virtual {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->setControlsListener(Lcom/imaginstudio/imagetools/pixellab/GridPanel$OnGridUpdated;)V

    .line 600
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    const/16 v5, 0x8

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/GridPanel;->setVisibility(I)V

    .line 601
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v1, v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->setGridPanel(Lcom/imaginstudio/imagetools/pixellab/GridPanel;)V

    .line 602
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    const/high16 v7, -0x1000000

    const/16 v8, 0xa

    invoke-direct {v1, v6, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;-><init>(Landroid/content/Context;II)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    .line 603
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v1, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    .line 604
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v1, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->colorPickerTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

    .line 605
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v1, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    .line 606
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setVisibility(I)V

    .line 607
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->setVisibility(I)V

    .line 609
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setVisibility(I)V

    .line 610
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setVisibility(I)V

    .line 611
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;->disable()V

    .line 612
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->colorPickerTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->disable()V

    .line 614
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    new-instance v7, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v7, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v6, v7}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 617
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {v1, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 618
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    invoke-virtual {v1, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 619
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v1, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 620
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {v1, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 621
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    invoke-virtual {v1, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 622
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->colorPickerTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

    invoke-virtual {v1, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 623
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v1, v6}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    .line 624
    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->setVisibility(I)V

    const v1, 0x7f0a01b6

    .line 625
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    const v1, 0x7f0a024c

    .line 626
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    .line 627
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->autoSaveHandler:Landroid/os/Handler;

    .line 628
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    new-instance v6, Landroid/widget/FrameLayout$LayoutParams;

    invoke-direct {v6, v4, v4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    invoke-virtual {v1, v5, v6}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 630
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->gridPanel:Lcom/imaginstudio/imagetools/pixellab/GridPanel;

    invoke-virtual {v1, v4}, Landroid/widget/FrameLayout;->addView(Landroid/view/View;)V

    .line 635
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    .line 636
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v4

    .line 637
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-direct {v5}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;-><init>()V

    iput-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    .line 638
    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5, v0}, Landroid/os/Bundle;-><init>(I)V

    if-eqz p1, :cond_311

    .line 640
    const-string v6, "currTab"

    invoke-virtual {p1, v6}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v5, v6, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 642
    :cond_311
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-virtual {p1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->setArguments(Landroid/os/Bundle;)V

    .line 644
    const-string p1, "fragment_tools"

    invoke-virtual {v1, p1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    .line 645
    const-string v6, "option_expand"

    invoke-virtual {v1, v6}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    if-eqz v5, :cond_32b

    .line 647
    invoke-virtual {v4, v5}, Landroidx/fragment/app/FragmentTransaction;->remove(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    :cond_32b
    if-eqz v1, :cond_330

    .line 650
    invoke-virtual {v4, v1}, Landroidx/fragment/app/FragmentTransaction;->remove(Landroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 653
    :cond_330
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-virtual {v4, v2, v1, p1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;Ljava/lang/String;)Landroidx/fragment/app/FragmentTransaction;

    .line 656
    :try_start_335
    invoke-virtual {v4}, Landroidx/fragment/app/FragmentTransaction;->commitAllowingStateLoss()I
    :try_end_338
    .catch Ljava/lang/Exception; {:try_start_335 .. :try_end_338} :catch_339

    goto :goto_33d

    :catch_339
    move-exception p1

    .line 658
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    .line 661
    :goto_33d
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$10;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$10;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setChangeListener(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;)V

    .line 667
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setSelectionListener(Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;)V

    .line 669
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->content:Landroid/widget/LinearLayout;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$11;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {p1, v1}, Landroid/widget/LinearLayout;->post(Ljava/lang/Runnable;)Z

    .line 700
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda4;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda4;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->checkPermissionsAndDo(Ljava/lang/Runnable;)V

    .line 701
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    const-string v1, "Ax3Rf3"

    invoke-virtual {p1, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_36b

    .line 702
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->makePremium(Z)V

    .line 703
    :cond_36b
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->initBilling()V

    .line 705
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    const-string v0, "android_id"

    invoke-static {p1, v0}, Landroid/provider/Settings$Secure;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 706
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$MyLicenseCheckerCallback;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/MainActivity$1;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mLicenseCheckerCallback:Lcom/google/android/vending/licensing/LicenseCheckerCallback;

    .line 707
    new-instance v0, Lcom/google/android/vending/licensing/LicenseChecker;

    new-instance v1, Lcom/google/android/vending/licensing/ServerManagedPolicy;

    new-instance v2, Lcom/google/android/vending/licensing/AESObfuscator;

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->SALT:[B

    .line 709
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getPackageName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4, p1}, Lcom/google/android/vending/licensing/AESObfuscator;-><init>([BLjava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, p0, v2}, Lcom/google/android/vending/licensing/ServerManagedPolicy;-><init>(Landroid/content/Context;Lcom/google/android/vending/licensing/Obfuscator;)V

    const-string p1, "MIIBIjANBgkqhkiG9w0BAQEFAAOCAQ8AMIIBCgKCAQEAhhFt48jv897bNBrpZNrTWyO28s4XGWL+DRoKlpd7CfUu4r228P6d5RR8tyoU0PJqil2PjJS+5Sic/NOqFrfY2kby9D4gsKPxotNSQLVt1HVUQuMY1dfpbU3vUVwMsVHKmAJ+0tSDg0KBkEihD+kFoAC1iWhF0HMSWZXvJJhNuSCzuy6BzwnJNvTJPOqebSWqfTjGHCujxEncj2xazL5vYmlUllYzWKEDffuXeJtu9gT51QpM4QQuI1eW0KN5pmh0cXzlomb691Myue08XUCvmZ6qsbyMSK6HJoVpVUxXKFwpcCIXSYSEfkwioGTrMlysXavTu/3Xft2+hfcwkT5qYQIDAQAB"

    invoke-direct {v0, p0, v1, p1}, Lcom/google/android/vending/licensing/LicenseChecker;-><init>(Landroid/content/Context;Lcom/google/android/vending/licensing/Policy;Ljava/lang/String;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mChecker:Lcom/google/android/vending/licensing/LicenseChecker;

    .line 711
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mLicenseCheckerCallback:Lcom/google/android/vending/licensing/LicenseCheckerCallback;

    invoke-virtual {v0, p1}, Lcom/google/android/vending/licensing/LicenseChecker;->checkAccess(Lcom/google/android/vending/licensing/LicenseCheckerCallback;)V

    .line 713
    iput-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mContext:Landroid/content/Context;

    .line 714
    sput-object p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->smContext:Landroid/content/Context;

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 4

    .line 2614
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0e0004

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const/4 p1, 0x1

    return p1
.end method

.method protected onDestroy()V
    .registers 2

    .line 289
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 290
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mChecker:Lcom/google/android/vending/licensing/LicenseChecker;

    invoke-virtual {v0}, Lcom/google/android/vending/licensing/LicenseChecker;->onDestroy()V

    .line 291
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stopAutoSave()V

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 4

    const/16 v0, 0x52

    if-eq p1, v0, :cond_9

    .line 360
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :cond_9
    const p1, 0x7f0a0041

    .line 353
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    if-eqz p1, :cond_19

    .line 354
    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->hiddenNonModal:Z

    if-nez p2, :cond_19

    .line 355
    invoke-virtual {p1}, Landroid/view/View;->performClick()Z

    :cond_19
    const/4 p1, 0x1

    return p1
.end method

.method public onObjectZChanged(Ljava/lang/String;I)V
    .registers 3

    return-void
.end method

.method protected onPause()V
    .registers 1

    .line 1259
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 1260
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stopAutoSave()V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .registers 2

    .line 1265
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .registers 3

    .line 898
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 899
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startAutoSave()V

    .line 900
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->queryPurchasesRunnable:Ljava/lang/Runnable;

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startBillingConnection(Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 5

    .line 1181
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x18

    if-lt v0, v1, :cond_c

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    goto :goto_d

    :cond_c
    move-object v0, p1

    .line 1183
    :goto_d
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->instanceState:Landroid/os/Bundle;

    if-eqz v1, :cond_15

    .line 1184
    invoke-virtual {v0, v1}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    goto :goto_38

    .line 1186
    :cond_15
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadedContent:Z

    if-eqz v1, :cond_32

    .line 1187
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putStateInBundle(Landroid/os/Bundle;)V

    .line 1188
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putUiStateInBundle(Landroid/os/Bundle;)V

    .line 1189
    const-string v1, "currPath"

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mCurrentPhotoFile:Ljava/io/File;

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 1190
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->saveToBundle()Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "historyUndo"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_38

    .line 1193
    :cond_32
    const-string v1, "invalidBundle"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 1197
    :goto_38
    invoke-direct {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveState(Landroid/os/Bundle;Landroid/os/Bundle;)V

    .line 1199
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onShapeCreate(Ljava/lang/String;)V
    .registers 4

    .line 4041
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addObjectCreation(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    return-void
.end method

.method public onShapeDelete(Landroid/os/Bundle;ILjava/lang/String;)V
    .registers 6

    .line 4046
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addObjectDeletion(Landroid/os/Bundle;ILjava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    return-void
.end method

.method public onShapeGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 5

    .line 4071
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-virtual {v0, p1, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    return-void
.end method

.method public onShapeSelectionChanged(ZI)V
    .registers 4

    .line 4024
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->informShapeSelectionChanged(ZI)V

    .line 4025
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneEditing()V

    .line 4026
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleQuickActions(Z)V

    return-void
.end method

.method public onStart()V
    .registers 1

    .line 3458
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    .line 3459
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startAutoSave()V

    return-void
.end method

.method public onStop()V
    .registers 1

    .line 3464
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    .line 3465
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stopAutoSave()V

    return-void
.end method

.method public onTextCreate(Ljava/lang/String;)V
    .registers 4

    .line 4051
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addObjectCreation(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    return-void
.end method

.method public onTextDelete(Landroid/os/Bundle;ILjava/lang/String;)V
    .registers 6

    .line 4061
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {v0, p1, p2, p3, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addObjectDeletion(Landroid/os/Bundle;ILjava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V

    return-void
.end method

.method public onTextDoubleTap()V
    .registers 2

    const/4 v0, 0x3

    .line 4066
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    return-void
.end method

.method public onTextGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 5

    .line 4056
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-virtual {v0, p1, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    return-void
.end method

.method public onTextSelectionChanged(Z)V
    .registers 3

    .line 4017
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->fragmentTools:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->informTextSelectionChanged(Z)V

    .line 4018
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneEditing()V

    .line 4019
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleQuickActions(Z)V

    return-void
.end method

.method openAutoSaveDialog()V
    .registers 9

    .line 2393
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/autosave"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 2394
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2395
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$48;

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$48;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    invoke-virtual {v1, v2}, Ljava/io/File;->list(Ljava/io/FilenameFilter;)[Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_68

    .line 2401
    array-length v2, v1

    if-nez v2, :cond_2d

    goto :goto_68

    .line 2405
    :cond_2d
    invoke-static {}, Ljava/util/Collections;->reverseOrder()Ljava/util/Comparator;

    move-result-object v2

    invoke-static {v1, v2}, Ljava/util/Arrays;->sort([Ljava/lang/Object;Ljava/util/Comparator;)V

    .line 2407
    array-length v2, v1

    new-array v2, v2, [Ljava/lang/String;

    const/4 v3, 0x0

    .line 2408
    :goto_38
    array-length v4, v1

    if-ge v3, v4, :cond_4d

    .line 2409
    aget-object v4, v1, v3

    invoke-static {v4}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v4

    const-wide/16 v6, 0x3e8

    mul-long/2addr v4, v6

    invoke-direct {p0, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getDate(J)Ljava/lang/String;

    move-result-object v4

    aput-object v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_38

    .line 2411
    :cond_4d
    new-instance v3, Landroid/app/AlertDialog$Builder;

    invoke-direct {v3, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v4, 0x7f110080

    .line 2412
    invoke-virtual {v3, v4}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    .line 2413
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    invoke-direct {v4, p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;[Ljava/lang/String;)V

    invoke-virtual {v3, v2, v4}, Landroid/app/AlertDialog$Builder;->setItems([Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 2428
    invoke-virtual {v3}, Landroid/app/AlertDialog$Builder;->create()Landroid/app/AlertDialog;

    move-result-object v0

    .line 2429
    invoke-virtual {v0}, Landroid/app/AlertDialog;->show()V

    return-void

    :cond_68
    :goto_68
    const v0, 0x7f110148

    .line 2402
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->msg(Ljava/lang/String;)V

    return-void
.end method

.method public optionExpandCancelAction()V
    .registers 3

    .line 303
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 304
    const-string v1, "option_expand"

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    if-eqz v0, :cond_11

    .line 306
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->doCancelAction()V

    :cond_11
    return-void
.end method

.method pickGalleryImage(I)V
    .registers 3

    .line 1925
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$34;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;I)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->checkPermissionsAndDo(Ljava/lang/Runnable;)V

    return-void
.end method

.method public pickNewTexture(Z)V
    .registers 2

    if-eqz p1, :cond_5

    const/16 p1, 0x2d

    goto :goto_7

    :cond_5
    const/16 p1, 0x13

    .line 3052
    :goto_7
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->pickGalleryImage(I)V

    return-void
.end method

.method public presetsChanged()V
    .registers 3

    .line 2967
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    .line 2968
    const-string v1, "fragment_tools"

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    if-eqz v0, :cond_11

    .line 2970
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->informPresetsChanged()V

    :cond_11
    return-void
.end method

.method public putStateInBundle(Landroid/os/Bundle;)V
    .registers 4

    .line 1308
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->bundleObjects(Landroid/os/Bundle;)V

    .line 1314
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getSelectedReference()Ljava/lang/String;

    move-result-object v0

    const-string v1, "objectsSelectedReference"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method quoteOpened()V
    .registers 2

    .line 1863
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openedQuotes:Z

    if-eqz v0, :cond_7

    .line 1864
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->showInterstitial()V

    .line 1866
    :cond_7
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openedQuotes:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->openedQuotes:Z

    return-void
.end method

.method public recreatePreview(Landroid/os/Bundle;)V
    .registers 5

    .line 2577
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const-string v1, "objectsBundle"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    const-string v2, "objectsIds"

    .line 2578
    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    .line 2577
    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->recreateObjects(Landroid/os/Bundle;Ljava/util/ArrayList;)V

    .line 2579
    const-string v0, "objectsSelectedReference"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    if-eqz v0, :cond_33

    .line 2581
    const-string p1, "0"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_28

    .line 2582
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectByReference(Ljava/lang/String;)V

    goto :goto_58

    .line 2584
    :cond_28
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    .line 2585
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    goto :goto_58

    .line 2589
    :cond_33
    const-string v0, "shapesSelectedId"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    .line 2590
    const-string v2, "textsSelectedId"

    invoke-virtual {p1, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    if-nez v0, :cond_4e

    if-nez p1, :cond_4e

    .line 2593
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    .line 2594
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    goto :goto_58

    .line 2596
    :cond_4e
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    .line 2597
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    .line 2600
    :goto_58
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    if-ne p1, v1, :cond_67

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-eq p1, v1, :cond_65

    goto :goto_67

    :cond_65
    const/4 p1, 0x0

    goto :goto_68

    :cond_67
    :goto_67
    const/4 p1, 0x1

    :goto_68
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleQuickActions(Z)V

    return-void
.end method

.method public recreatePreviewBg(Landroid/os/Bundle;)V
    .registers 21

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_140

    .line 2485
    const-string v2, "bgType"

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v8

    .line 2486
    const-string v2, "bgWidth"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v9

    .line 2487
    const-string v2, "bgHeight"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v10

    .line 2488
    const-string v2, "bgColor"

    const/4 v4, -0x1

    invoke-virtual {v1, v2, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v6

    .line 2489
    const-string v2, "bgGradientV2"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_47

    .line 2492
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const-string v4, "bgGradientType"

    .line 2493
    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v3

    const-string v4, "bgGradientStart"

    const v5, -0x333334

    .line 2495
    invoke-virtual {v1, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    const-string v5, "bgGradientEnd"

    const v7, -0xbbbbbc

    .line 2496
    invoke-virtual {v1, v5, v7}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    invoke-direct {v2, v3, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(III)V

    move-object v7, v2

    goto :goto_4d

    .line 2498
    :cond_47
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v3, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(Ljava/lang/String;)V

    move-object v7, v3

    .line 2500
    :goto_4d
    const-string v2, "bgRotation"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v14

    .line 2502
    const-string v2, "bgPhotoV2"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_69

    .line 2504
    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    const-string v2, "bgPhotoPath"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    move v11, v14

    invoke-virtual/range {v4 .. v11}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setOptions(Ljava/lang/String;ILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IIII)V

    goto :goto_a6

    .line 2507
    :cond_69
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const-string v2, "bgPhotoSrc"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v2

    invoke-direct {v5, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Landroid/os/Bundle;)V

    .line 2508
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;

    const-string v4, "bgPhotoCrop"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v4

    invoke-direct {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;-><init>(Landroid/os/Bundle;)V

    .line 2509
    const-string v4, "bgPhotoForcedDim"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v13

    .line 2510
    const-string v4, "bgActualWidth"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v11

    .line 2511
    const-string v4, "bgActualHeight"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v12

    .line 2512
    iget-object v4, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    .line 2513
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->getPortion()Landroid/graphics/RectF;

    move-result-object v15

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->isCircular()Z

    move-result v16

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->isFlipH()Z

    move-result v17

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/Image/CropInfo;->isFlipV()Z

    move-result v18

    .line 2512
    invoke-virtual/range {v4 .. v18}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setOptions(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IIIIIZILandroid/graphics/RectF;ZZZ)V

    .line 2516
    :goto_a6
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    const-string v4, "effectVignetteColor"

    const/high16 v5, -0x1000000

    .line 2517
    invoke-virtual {v1, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->setVignetteColor(I)V

    .line 2518
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    const-string v4, "effectVignetteAlpha"

    const/16 v5, 0xaa

    invoke-virtual {v1, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->setVignetteAlpha(I)V

    .line 2520
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    const-string v4, "effectNoiseVal2"

    const/4 v5, 0x7

    invoke-virtual {v1, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->setNumberToRepeat(I)V

    .line 2521
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    const-string v4, "effectNoiseAlpha"

    const/16 v5, 0x32

    invoke-virtual {v1, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->setEffectAlpha(I)V

    .line 2523
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    const-string v4, "effectStripesAlpha"

    const/16 v5, 0x5a

    invoke-virtual {v1, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->setEffectAlpha(I)V

    .line 2524
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    const-string v4, "effectStripesVal2"

    const/16 v5, 0xa

    invoke-virtual {v1, v4, v5}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->setNumberToRepeat(I)V

    .line 2526
    const-string v2, "effectVignetteEnabled"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    .line 2527
    const-string v4, "effectNoiseEnabled"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v4

    .line 2528
    const-string v5, "effectStripesEnabled"

    invoke-virtual {v1, v5, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v5

    .line 2529
    iget-object v6, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    const/16 v7, 0x8

    if-eqz v2, :cond_10d

    move v2, v3

    goto :goto_10e

    :cond_10d
    move v2, v7

    :goto_10e
    invoke-virtual {v6, v2}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->setVisibility(I)V

    .line 2530
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    if-eqz v4, :cond_117

    move v4, v3

    goto :goto_118

    :cond_117
    move v4, v7

    :goto_118
    invoke-virtual {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->setVisibility(I)V

    .line 2531
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    if-eqz v5, :cond_120

    move v7, v3

    :cond_120
    invoke-virtual {v2, v7}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->setVisibility(I)V

    .line 2533
    const-string v2, "effectBrightnessVal"

    invoke-virtual {v1, v2, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 2534
    const-string v4, "effectContrastVal"

    invoke-virtual {v1, v4, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 2535
    const-string v5, "effectHueVal"

    invoke-virtual {v1, v5, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 2536
    const-string v6, "effectSaturationVal"

    invoke-virtual {v1, v6, v3}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 2537
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v3, v2, v4, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->setEffectsNoUpdate(IIII)V

    :cond_140
    return-void
.end method

.method public removePreset(Ljava/lang/String;)V
    .registers 3

    .line 3432
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3433
    const-string p1, "deleted"

    invoke-static {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->putEmptyFileHere(Ljava/io/File;Ljava/lang/String;)V

    return-void
.end method

.method public saveAPreview()Landroid/graphics/Bitmap;
    .registers 6

    .line 3397
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->safetyCheck()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_10

    .line 3398
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0

    .line 3400
    :cond_10
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v0

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    .line 3401
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v2

    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    .line 3400
    invoke-static {v0, v2, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 3402
    new-instance v2, Landroid/graphics/Canvas;

    invoke-direct {v2}, Landroid/graphics/Canvas;-><init>()V

    .line 3403
    invoke-virtual {v2, v0}, Landroid/graphics/Canvas;->setBitmap(Landroid/graphics/Bitmap;)V

    .line 3404
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v3, v2}, Landroid/widget/FrameLayout;->draw(Landroid/graphics/Canvas;)V

    .line 3406
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v3, 0x43800000    # 256.0f

    div-float v2, v3, v2

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    .line 3407
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    .line 3408
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v2, v4

    float-to-int v2, v2

    .line 3407
    invoke-static {v0, v3, v2, v1}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object v0

    return-object v0
.end method

.method public saveCurrBgState()V
    .registers 5

    .line 2161
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 2162
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->putUiStateInBundle(Landroid/os/Bundle;)V

    .line 2163
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->bg_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const-string v3, ""

    invoke-virtual {v1, v0, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    return-void
.end method

.method public saveCurrShapeState(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V
    .registers 5

    if-eqz p1, :cond_f

    .line 2150
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    :cond_f
    return-void
.end method

.method saveCurrTextState(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V
    .registers 5

    if-eqz p1, :cond_f

    .line 2156
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    :cond_f
    return-void
.end method

.method public saveCurrentAsPreset(Ljava/lang/String;)V
    .registers 5

    .line 3261
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/presets/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3262
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 3263
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v1, 0x7f1100ac

    .line 3264
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const v1, 0x7f11018e

    .line 3265
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 3266
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3267
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$58;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$58;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    const p1, 0x104000a

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 3273
    invoke-virtual {v0}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void

    .line 3275
    :cond_4d
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrentAsPresetOverwrite(Ljava/lang/String;)V

    return-void
.end method

.method saveCurrentTextAsStyle()V
    .registers 5

    .line 1685
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    if-eqz v0, :cond_2d

    .line 1687
    new-instance v1, Landroid/app/AlertDialog$Builder;

    invoke-direct {v1, p0}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const v2, 0x7f1100ac

    .line 1688
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    const v2, 0x7f1101a9

    .line 1689
    invoke-virtual {v1, v2}, Landroid/app/AlertDialog$Builder;->setMessage(I)Landroid/app/AlertDialog$Builder;

    const/high16 v2, 0x1040000

    const/4 v3, 0x0

    .line 1690
    invoke-virtual {v1, v2, v3}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1691
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$33;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;)V

    const v0, 0x1040013

    invoke-virtual {v1, v0, v2}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    .line 1776
    invoke-virtual {v1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    :cond_2d
    return-void
.end method

.method public saveJson(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 3281
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/presets/"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3282
    new-instance v1, Ljava/io/File;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 3283
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "/data.plab"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3284
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    .line 3285
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v5}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "/res"

    invoke-virtual {v4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {v3, p2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 3288
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 3289
    new-instance p2, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v3, "/presets"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {p2, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->putNoMediaHere(Ljava/io/File;)V

    .line 3291
    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    invoke-virtual {p0, p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doOpOnBundleRes(Landroid/os/Bundle;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;)Landroid/os/Bundle;

    move-result-object p1

    .line 3293
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/BundleJSONConverter;->convertToJSON(Landroid/os/Bundle;)Lorg/json/JSONObject;

    move-result-object p1

    if-eqz p1, :cond_b6

    .line 3296
    invoke-virtual {p1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3299
    :try_start_a1
    new-instance p2, Ljava/io/FileWriter;

    invoke-direct {p2, v1}, Ljava/io/FileWriter;-><init>(Ljava/io/File;)V

    .line 3300
    new-instance v0, Ljava/io/BufferedWriter;

    invoke-direct {v0, p2}, Ljava/io/BufferedWriter;-><init>(Ljava/io/Writer;)V

    .line 3301
    invoke-virtual {v0, p1}, Ljava/io/BufferedWriter;->write(Ljava/lang/String;)V

    .line 3302
    invoke-virtual {v0}, Ljava/io/BufferedWriter;->close()V
    :try_end_b1
    .catch Ljava/io/IOException; {:try_start_a1 .. :try_end_b1} :catch_b2

    return-void

    :catch_b2
    move-exception p1

    .line 3304
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_b6
    return-void
.end method

.method public saveStatesForReferences(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 2167
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->startGrouping()V

    .line 2168
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_43

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 2169
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getObjectByRef(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    .line 2170
    instance-of v1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    if-eqz v1, :cond_2f

    .line 2171
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v2

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    goto :goto_9

    .line 2173
    :cond_2f
    instance-of v1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v1, :cond_9

    .line 2174
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v2

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {v1, v2, v3, v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V

    goto :goto_9

    .line 2178
    :cond_43
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->endGrouping()V

    return-void
.end method

.method saveUriToFile(Landroid/net/Uri;)Ljava/lang/String;
    .registers 11

    .line 2199
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 2200
    const-string v1, "imported"

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->generateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getCacheFile(Ljava/lang/String;Landroid/content/Context;)Ljava/io/File;

    move-result-object v1

    .line 2201
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mylog destinationFile "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "Test"

    invoke-static {v3, v2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x0

    .line 2206
    :try_start_22
    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1
    :try_end_2a
    .catch Ljava/lang/Exception; {:try_start_22 .. :try_end_2a} :catch_87
    .catchall {:try_start_22 .. :try_end_2a} :catchall_83

    if-eqz p1, :cond_3a

    .line 2208
    :try_start_2c
    new-instance v0, Ljava/io/BufferedInputStream;

    invoke-direct {v0, p1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_31
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_31} :catch_36
    .catchall {:try_start_2c .. :try_end_31} :catchall_32

    goto :goto_3b

    :catchall_32
    move-exception v0

    move-object v4, v2

    goto/16 :goto_bf

    :catch_36
    move-exception v0

    move-object v1, v2

    goto/16 :goto_8a

    :cond_3a
    move-object v0, v2

    .line 2211
    :goto_3b
    :try_start_3b
    new-instance v4, Ljava/io/BufferedOutputStream;

    new-instance v5, Ljava/io/FileOutputStream;

    const/4 v6, 0x0

    invoke-direct {v5, v1, v6}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V

    invoke-direct {v4, v5}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V
    :try_end_46
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_46} :catch_7d
    .catchall {:try_start_3b .. :try_end_46} :catchall_78

    const/16 v5, 0x400

    .line 2212
    :try_start_48
    new-array v5, v5, [B

    if-eqz v0, :cond_5a

    .line 2214
    invoke-virtual {v0, v5}, Ljava/io/BufferedInputStream;->read([B)I

    .line 2216
    :cond_4f
    invoke-virtual {v4, v5}, Ljava/io/BufferedOutputStream;->write([B)V

    .line 2217
    invoke-virtual {v0, v5}, Ljava/io/BufferedInputStream;->read([B)I

    move-result v6
    :try_end_56
    .catch Ljava/lang/Exception; {:try_start_48 .. :try_end_56} :catch_73
    .catchall {:try_start_48 .. :try_end_56} :catchall_71

    const/4 v7, -0x1

    if-ne v6, v7, :cond_4f

    goto :goto_5b

    :cond_5a
    move-object v1, v2

    :goto_5b
    if-eqz v0, :cond_63

    .line 2229
    :try_start_5d
    invoke-virtual {v0}, Ljava/io/BufferedInputStream;->close()V

    goto :goto_63

    :catch_61
    move-exception p1

    goto :goto_6c

    .line 2231
    :cond_63
    :goto_63
    invoke-virtual {v4}, Ljava/io/BufferedOutputStream;->close()V

    if-eqz p1, :cond_b6

    .line 2233
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_6b
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_6b} :catch_61

    goto :goto_b6

    .line 2236
    :goto_6c
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    :cond_6f
    :goto_6f
    move-object v1, v2

    goto :goto_b6

    :catchall_71
    move-exception v1

    goto :goto_7a

    :catch_73
    move-exception v1

    move-object v8, v1

    move-object v1, v0

    move-object v0, v8

    goto :goto_8b

    :catchall_78
    move-exception v1

    move-object v4, v2

    :goto_7a
    move-object v2, v0

    move-object v0, v1

    goto :goto_bf

    :catch_7d
    move-exception v1

    move-object v4, v1

    move-object v1, v0

    move-object v0, v4

    move-object v4, v2

    goto :goto_8b

    :catchall_83
    move-exception v0

    move-object p1, v2

    move-object v4, p1

    goto :goto_bf

    :catch_87
    move-exception v0

    move-object p1, v2

    move-object v1, p1

    :goto_8a
    move-object v4, v1

    .line 2224
    :goto_8b
    :try_start_8b
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 2225
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "mylog saveUriToFile exception "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_a6
    .catchall {:try_start_8b .. :try_end_a6} :catchall_bd

    if-eqz v1, :cond_ab

    .line 2229
    :try_start_a8
    invoke-virtual {v1}, Ljava/io/BufferedInputStream;->close()V

    :cond_ab
    if-eqz v4, :cond_b0

    .line 2231
    invoke-virtual {v4}, Ljava/io/BufferedOutputStream;->close()V

    :cond_b0
    if-eqz p1, :cond_6f

    .line 2233
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_b5
    .catch Ljava/io/IOException; {:try_start_a8 .. :try_end_b5} :catch_61

    goto :goto_6f

    :cond_b6
    :goto_b6
    if-eqz v1, :cond_bc

    .line 2239
    invoke-virtual {v1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v2

    :cond_bc
    return-object v2

    :catchall_bd
    move-exception v0

    move-object v2, v1

    :goto_bf
    if-eqz v2, :cond_c7

    .line 2229
    :try_start_c1
    invoke-virtual {v2}, Ljava/io/BufferedInputStream;->close()V

    goto :goto_c7

    :catch_c5
    move-exception p1

    goto :goto_d2

    :cond_c7
    :goto_c7
    if-eqz v4, :cond_cc

    .line 2231
    invoke-virtual {v4}, Ljava/io/BufferedOutputStream;->close()V

    :cond_cc
    if-eqz p1, :cond_d5

    .line 2233
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V
    :try_end_d1
    .catch Ljava/io/IOException; {:try_start_c1 .. :try_end_d1} :catch_c5

    goto :goto_d5

    .line 2236
    :goto_d2
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 2238
    :cond_d5
    :goto_d5
    throw v0
.end method

.method public setBgFillOptions(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 5

    .line 3469
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setFillOptionsNoUpdate(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 3470
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground()V

    return-void
.end method

.method public setRenderMode(ZF)V
    .registers 4

    .line 2464
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->setRenderMode(ZF)V

    .line 2465
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setRenderMode(ZF)V

    .line 2466
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->cleanMemory()V

    return-void
.end method

.method public setScreenContent(Landroid/os/Bundle;)V
    .registers 5

    if-nez p1, :cond_4

    const/4 v0, 0x0

    goto :goto_a

    .line 2542
    :cond_4
    const-string v0, "projectDir"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_a
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->currentProjectDir:Ljava/lang/String;

    .line 2544
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->recreatePreviewBg(Landroid/os/Bundle;)V

    .line 2546
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->previewPanel:Landroid/widget/RelativeLayout;

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_1b

    invoke-virtual {v0}, Landroid/widget/RelativeLayout;->getHeight()I

    move-result v0

    int-to-float v0, v0

    goto :goto_1c

    :cond_1b
    move v0, v1

    .line 2547
    :goto_1c
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->previewPanel:Landroid/widget/RelativeLayout;

    if-eqz v2, :cond_25

    invoke-virtual {v2}, Landroid/widget/RelativeLayout;->getWidth()I

    move-result v1

    int-to-float v1, v1

    .line 2548
    :cond_25
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v0, v2

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 2550
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v1, v0

    .line 2551
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v0, v2

    .line 2553
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    float-to-int v1, v1

    iput v1, v2, Landroid/view/ViewGroup$LayoutParams;->height:I

    .line 2554
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v2}, Landroid/widget/FrameLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    float-to-int v0, v0

    iput v0, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 2555
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->displayHeight:I

    .line 2556
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->displayWidth:I

    .line 2558
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->requestLayout()V

    .line 2560
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->workingArea:Landroid/widget/FrameLayout;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$50;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Landroid/os/Bundle;)V

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setUsedImage(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;)V
    .registers 3

    const/4 v0, 0x1

    .line 3474
    iput-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->shouldUnloadBitmap:Z

    .line 3475
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    .line 3476
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->setUsedImage(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;)V

    return-void
.end method

.method showExportDialog()V
    .registers 9

    .line 3883
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getWidth()I

    move-result v2

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getHeight()I

    move-result v3

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    iget-boolean v4, v1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    .line 3884
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getActualWidth()I

    move-result v5

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getActualHeight()I

    move-result v6

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    .line 3885
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->hasTransparency()Z

    move-result v7

    move-object v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;-><init>(Landroid/content/Context;IIZIIZ)V

    .line 3887
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$82;

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$82;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->setOnGalleryButtonClicked(Landroid/view/View$OnClickListener;)V

    .line 3895
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$83;

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$83;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->setOnShareButtonClicked(Landroid/view/View$OnClickListener;)V

    .line 3903
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$84;

    invoke-direct {v2, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$84;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->setOnSocialMediaShare(Landroid/view/View$OnClickListener;)V

    .line 3959
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->show()V

    return-void
.end method

.method showInterstitial()V
    .registers 2

    .line 1841
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mInterstitialAd:Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    if-eqz v0, :cond_d

    sget-boolean v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->isPremium:Z

    if-nez v0, :cond_d

    .line 1842
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->mInterstitialAd:Lcom/google/android/gms/ads/interstitial/InterstitialAd;

    invoke-virtual {v0, p0}, Lcom/google/android/gms/ads/interstitial/InterstitialAd;->show(Landroid/app/Activity;)V

    :cond_d
    return-void
.end method

.method showProjectBrowser(Z)V
    .registers 5

    .line 3412
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;

    invoke-direct {v2, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$59;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Z)V

    invoke-direct {v0, p0, p1, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;-><init>(Landroid/content/Context;ZLandroidx/fragment/app/FragmentManager;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;)V

    .line 3428
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->show()V

    return-void
.end method

.method public startActivityForResult(Landroid/content/Intent;I)V
    .registers 4

    .line 1902
    const-string v0, "requestCode"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1903
    invoke-super {p0, p1, p2}, Landroidx/appcompat/app/AppCompatActivity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method toggleLayers()V
    .registers 2

    .line 2677
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_d

    const/4 v0, 0x1

    .line 2678
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->enableLayers(Z)V

    return-void

    :cond_d
    const/4 v0, 0x0

    .line 2680
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->enableLayers(Z)V

    return-void
.end method

.method toggleNonModalControls(Z)V
    .registers 3

    .line 3731
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->topBar:Landroid/view/View;

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleNonModalControls_r(ZLandroid/view/View;)V

    xor-int/lit8 p1, p1, 0x1

    .line 3732
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->hiddenNonModal:Z

    return-void
.end method

.method toggleNonModalControls_r(ZLandroid/view/View;)V
    .registers 7

    if-nez p2, :cond_3

    goto :goto_44

    .line 3738
    :cond_3
    instance-of v0, p2, Landroid/view/ViewGroup;

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_35

    .line 3739
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v0

    const v3, 0x7f0a0296

    if-ne v0, v3, :cond_1a

    if-eqz p1, :cond_16

    move v1, v2

    .line 3740
    :cond_16
    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    .line 3741
    :cond_1a
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v0

    const v1, 0x7f0a0300

    if-eq v0, v1, :cond_44

    .line 3742
    check-cast p2, Landroid/view/ViewGroup;

    .line 3743
    :goto_25
    invoke-virtual {p2}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    if-ge v2, v0, :cond_44

    .line 3744
    invoke-virtual {p2, v2}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->toggleNonModalControls_r(ZLandroid/view/View;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_25

    .line 3747
    :cond_35
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result v0

    const v3, 0x7f0a003e

    if-eq v0, v3, :cond_44

    if-eqz p1, :cond_41

    move v1, v2

    .line 3748
    :cond_41
    invoke-virtual {p2, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_44
    :goto_44
    return-void
.end method

.method public undoAddLastHistory()V
    .registers 2

    .line 311
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->undoAddLastStep()V

    return-void
.end method

.method public unlockPremium()V
    .registers 3

    .line 888
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->billingClientConnected:Z

    if-eqz v0, :cond_c

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->premiumProductDetails:Lcom/android/billingclient/api/ProductDetails;

    if-eqz v0, :cond_c

    .line 889
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->launchPremiumBillingFlow()V

    return-void

    .line 893
    :cond_c
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$$ExternalSyntheticLambda0;-><init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->startBillingConnection(Ljava/lang/Runnable;Z)V

    return-void
.end method

.method public updateBackground()V
    .registers 3

    .line 2458
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->invalidate()V

    .line 2459
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->previewContainer:Landroid/view/View;

    .line 2460
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->contrastColorIsDark()Z

    move-result v1

    if-eqz v1, :cond_12

    const-string v1, "#212121"

    goto :goto_14

    :cond_12
    const-string v1, "#fafafa"

    :goto_14
    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    .line 2459
    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundColor(I)V

    return-void
.end method

.method public updateBackground(Z)V
    .registers 3

    if-eqz p1, :cond_b

    .line 2477
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    const/4 v0, 0x1

    iput-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/textContainer;->willResize:Z

    const/4 p1, 0x0

    .line 2478
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->setScreenContent(Landroid/os/Bundle;)V

    .line 2480
    :cond_b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground()V

    return-void
.end method

.method updateUndoButtonEnabled(Ljava/lang/Boolean;)V
    .registers 6

    const v0, 0x7f0a005d

    .line 3996
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    .line 3997
    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    const/4 v1, 0x0

    const-wide/16 v2, 0x64

    if-eqz p1, :cond_2a

    const/4 p1, 0x1

    .line 3998
    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 3999
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void

    :cond_2a
    const/4 p1, 0x0

    .line 4001
    invoke-virtual {v0, p1}, Landroid/view/View;->setEnabled(Z)V

    .line 4002
    invoke-virtual {v0}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f000000    # 0.5f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return-void
.end method
