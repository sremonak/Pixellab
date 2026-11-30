.class public Lcom/imaginstudio/imagetools/pixellab/quotes_browser;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "quotes_browser.java"


# static fields
.field private static final LANG_ENG:Ljava/lang/String; = "en"

.field private static final LANG_FR:Ljava/lang/String; = "fr"

.field public static final QUOTE_EXPORTED:Ljava/lang/String; = "quoteExported"


# instance fields
.field currJob:Ljava/lang/String;

.field lpa:Landroid/widget/LinearLayout$LayoutParams;

.field quotesHolder:Landroid/widget/LinearLayout;

.field quotesHolderScroll:Landroid/widget/ScrollView;

.field quotesLang:Landroid/widget/Spinner;

.field quotesSection:Landroid/widget/Spinner;

.field sectionSpinnerArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field selectedLangDir:Ljava/lang/String;

.field selectedLangId:I

.field spinnerArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 41
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    .line 49
    const-string v0, "en"

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangDir:Ljava/lang/String;

    const/4 v0, 0x0

    .line 50
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangId:I

    const/4 v0, 0x0

    .line 51
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->spinnerArray:Ljava/util/ArrayList;

    .line 52
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->sectionSpinnerArray:Ljava/util/ArrayList;

    .line 53
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    return-void
.end method

.method private LoadLangs()V
    .registers 7

    .line 257
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 259
    :try_start_4
    new-instance v1, Ljava/util/ArrayList;

    const-string v2, "quotes"

    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->spinnerArray:Ljava/util/ArrayList;
    :try_end_15
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_15} :catch_16

    goto :goto_1a

    :catch_16
    move-exception v0

    .line 261
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 263
    :goto_1a
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 264
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->spinnerArray:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_25
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_51

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 265
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getPackageName()Ljava/lang/String;

    move-result-object v3

    .line 266
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const-string v5, "string"

    invoke-virtual {v4, v2, v5, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v3

    if-eqz v3, :cond_4d

    .line 268
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_25

    .line 271
    :cond_4d
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_25

    .line 274
    :cond_51
    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090008

    invoke-direct {v1, p0, v2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    const v0, 0x1090009

    .line 275
    invoke-virtual {v1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 276
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesLang:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 277
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    .line 278
    const-string v1, "fr"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_76

    .line 279
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangDir:Ljava/lang/String;

    .line 281
    :cond_76
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->spinnerArray:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x0

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangId:I

    .line 282
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesLang:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setSelection(I)V

    .line 283
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadSections()V

    return-void
.end method

.method private LoadQuotes()V
    .registers 5

    .line 143
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "quotes/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->sectionSpinnerArray:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesSection:Landroid/widget/Spinner;

    invoke-virtual {v2}, Landroid/widget/Spinner;->getSelectedItemId()J

    move-result-wide v2

    long-to-int v2, v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 144
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_48

    .line 145
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    .line 146
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesHolder:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 148
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesHolderScroll:Landroid/widget/ScrollView;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$4;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V

    invoke-virtual {v1, v2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    .line 155
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;

    invoke-direct {v1, p0, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;Ljava/lang/String;)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    :cond_48
    return-void
.end method

.method private LoadSections()V
    .registers 6

    const-string v0, "quotes/"

    .line 237
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    .line 239
    :try_start_6
    new-instance v2, Ljava/util/ArrayList;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangDir:Ljava/lang/String;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->sectionSpinnerArray:Ljava/util/ArrayList;
    :try_end_23
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_23} :catch_24

    goto :goto_28

    :catch_24
    move-exception v0

    .line 241
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 244
    :goto_28
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 245
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->sectionSpinnerArray:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_33
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_53

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 246
    const-string v3, "."

    invoke-virtual {v2, v3}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v3

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v2, v3, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_33

    .line 248
    :cond_53
    new-instance v1, Landroid/widget/ArrayAdapter;

    const v2, 0x1090008

    invoke-direct {v1, p0, v2, v0}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    const v0, 0x1090009

    .line 249
    invoke-virtual {v1, v0}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 250
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesSection:Landroid/widget/Spinner;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 251
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadQuotes()V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V
    .registers 1

    .line 41
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadSections()V

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V
    .registers 1

    .line 41
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadQuotes()V

    return-void
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;Ljava/lang/String;)V
    .registers 2

    .line 41
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->sendQuoteToMain(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic lambda$onCreate$0(Landroid/view/View;Landroidx/core/view/WindowInsetsCompat;)Landroidx/core/view/WindowInsetsCompat;
    .registers 5

    .line 65
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->systemBars()I

    move-result v0

    .line 66
    invoke-static {}, Landroidx/core/view/WindowInsetsCompat$Type;->displayCutout()I

    move-result v1

    or-int/2addr v0, v1

    .line 64
    invoke-virtual {p1, v0}, Landroidx/core/view/WindowInsetsCompat;->getInsets(I)Landroidx/core/graphics/Insets;

    move-result-object p1

    .line 67
    iget v0, p1, Landroidx/core/graphics/Insets;->left:I

    iget v1, p1, Landroidx/core/graphics/Insets;->top:I

    iget v2, p1, Landroidx/core/graphics/Insets;->right:I

    iget p1, p1, Landroidx/core/graphics/Insets;->bottom:I

    invoke-virtual {p0, v0, v1, v2, p1}, Landroid/view/View;->setPadding(IIII)V

    .line 68
    sget-object p0, Landroidx/core/view/WindowInsetsCompat;->CONSUMED:Landroidx/core/view/WindowInsetsCompat;

    return-object p0
.end method

.method private sendQuoteToMain(Ljava/lang/String;)V
    .registers 4

    .line 132
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 133
    const-string v1, "quoteExported"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/16 p1, 0xc

    .line 134
    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->setResult(ILandroid/content/Intent;)V

    .line 135
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->finish()V

    return-void
.end method


# virtual methods
.method dpToPixels(I)I
    .registers 4

    .line 138
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 139
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    const/4 v0, 0x1

    .line 58
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->supportRequestWindowFeature(I)Z

    .line 59
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 61
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0d001f

    .line 62
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->setContentView(I)V

    const p1, 0x1020002

    .line 63
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$$ExternalSyntheticLambda0;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {p1, v0}, Landroidx/core/view/ViewCompat;->setOnApplyWindowInsetsListener(Landroid/view/View;Landroidx/core/view/OnApplyWindowInsetsListener;)V

    const p1, 0x7f0a0061

    .line 71
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    .line 72
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 74
    sget-boolean v0, Lcom/imaginstudio/imagetools/pixellab/appDefault;->isPremium:Z

    if-nez v0, :cond_54

    const v0, 0x7f0a0062

    .line 75
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/ads/AdView;

    .line 76
    new-instance v1, Lcom/google/android/gms/ads/AdRequest$Builder;

    invoke-direct {v1}, Lcom/google/android/gms/ads/AdRequest$Builder;-><init>()V

    invoke-virtual {v1}, Lcom/google/android/gms/ads/AdRequest$Builder;->build()Lcom/google/android/gms/ads/AdRequest;

    move-result-object v1

    .line 77
    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/AdView;->loadAd(Lcom/google/android/gms/ads/AdRequest;)V

    .line 78
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$1;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;Landroid/widget/LinearLayout;)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/ads/AdView;->setAdListener(Lcom/google/android/gms/ads/AdListener;)V

    .line 87
    :cond_54
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p1, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->lpa:Landroid/widget/LinearLayout$LayoutParams;

    const/16 v0, 0xa

    .line 88
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->dpToPixels(I)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 89
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->lpa:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->dpToPixels(I)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 90
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->lpa:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->dpToPixels(I)I

    move-result v1

    iput v1, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 91
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->lpa:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->dpToPixels(I)I

    move-result v0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const p1, 0x7f0a01f0

    .line 92
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesHolder:Landroid/widget/LinearLayout;

    const p1, 0x7f0a01f1

    .line 93
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ScrollView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesHolderScroll:Landroid/widget/ScrollView;

    const p1, 0x7f0a01ee

    .line 94
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesLang:Landroid/widget/Spinner;

    const p1, 0x7f0a01ef

    .line 95
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Spinner;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesSection:Landroid/widget/Spinner;

    .line 96
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadLangs()V

    .line 97
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesLang:Landroid/widget/Spinner;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$2;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 110
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->quotesSection:Landroid/widget/Spinner;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$3;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V

    invoke-virtual {p1, v0}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .registers 2

    .line 297
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method protected onResume()V
    .registers 1

    .line 127
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void
.end method
