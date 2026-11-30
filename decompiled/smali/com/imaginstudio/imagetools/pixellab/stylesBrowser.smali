.class public Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;
.super Landroid/app/AlertDialog;
.source "stylesBrowser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;
    }
.end annotation


# instance fields
.field customHolder:Landroid/view/View;

.field customSpace:Landroidx/gridlayout/widget/GridLayout;

.field defaultHolder:Landroid/view/View;

.field defaultSpace:Landroidx/gridlayout/widget/GridLayout;

.field loadCustom:Landroid/widget/Button;

.field loadDefault:Landroid/widget/Button;

.field loadedCustom:Z

.field loadedDefault:Z

.field param:Landroid/widget/FrameLayout$LayoutParams;

.field styleEvent:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;

.field v:Landroid/view/View;

.field warningText:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;)V
    .registers 3

    .line 54
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 43
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadedCustom:Z

    .line 44
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadedDefault:Z

    .line 55
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->styleEvent:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$stylePickEvent;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V
    .registers 1

    .line 34
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadCustomStyles()V

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V
    .registers 1

    .line 34
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefaultStyles()V

    return-void
.end method

.method private getDirLists(Ljava/io/File;Z)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Z)",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 58
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    .line 59
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_20

    .line 61
    invoke-static {p1}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 62
    array-length v0, p1

    const/4 v1, 0x0

    :goto_10
    if-ge v1, v0, :cond_20

    aget-object v2, p1, v1

    .line 63
    invoke-virtual {v2}, Ljava/io/File;->isDirectory()Z

    move-result v3

    if-eqz v3, :cond_1d

    .line 64
    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1d
    add-int/lit8 v1, v1, 0x1

    goto :goto_10

    :cond_20
    return-object p2
.end method

.method private loadCustomStyles()V
    .registers 14

    .line 158
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefault:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setSelected(Z)V

    .line 159
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadCustom:Landroid/widget/Button;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setSelected(Z)V

    .line 160
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->warningText:Landroid/view/View;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 161
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultHolder:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 162
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customHolder:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    .line 163
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadedCustom:Z

    if-nez v0, :cond_ec

    .line 164
    new-instance v0, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v5}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, "/pixelLab/textstyles"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v4}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 165
    new-instance v4, Ljava/io/File;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, "/textstyles"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 167
    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getDirLists(Ljava/io/File;Z)Ljava/util/List;

    move-result-object v0

    .line 168
    invoke-direct {p0, v4, v1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getDirLists(Ljava/io/File;Z)Ljava/util/List;

    move-result-object v4

    .line 171
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v2

    :goto_6a
    if-ltz v5, :cond_78

    .line 172
    invoke-interface {v0, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/io/File;

    invoke-interface {v4, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, -0x1

    goto :goto_6a

    .line 176
    :cond_78
    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v0

    sub-int/2addr v0, v2

    :goto_7d
    if-ltz v0, :cond_ec

    .line 177
    invoke-interface {v4, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/io/File;

    .line 178
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v6

    if-eqz v6, :cond_e9

    new-instance v6, Ljava/io/File;

    const-string v7, "deleted"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-nez v6, :cond_e9

    new-instance v6, Ljava/io/File;

    const-string v7, "data.plab"

    invoke-direct {v6, v5, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->exists()Z

    move-result v6

    if-eqz v6, :cond_e9

    .line 179
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getContext()Landroid/content/Context;

    move-result-object v8

    const/16 v6, 0x64

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v9

    const/16 v6, 0x28

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v10

    const/4 v6, 0x6

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v11

    const/4 v12, 0x0

    invoke-direct/range {v7 .. v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;-><init>(Landroid/content/Context;IIIZ)V

    .line 180
    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->ForStyle()V

    .line 181
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customSpace:Landroidx/gridlayout/widget/GridLayout;

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->param:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v6, v7, v8}, Landroidx/gridlayout/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 182
    new-instance v6, Ljava/io/File;

    const-string v8, "thumb"

    invoke-direct {v6, v5, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v6}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v6

    .line 183
    invoke-static {v6}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 184
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$5;

    invoke-direct {v8, p0, v5}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;Ljava/io/File;)V

    invoke-virtual {v7, v6, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->setContent(Landroid/graphics/Bitmap;Landroid/view/View$OnClickListener;)V

    .line 191
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;

    invoke-direct {v6, p0, v5, v7}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;Ljava/io/File;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)V

    invoke-virtual {v7, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->setDeleteAction(Ljava/lang/Runnable;)V

    :cond_e9
    add-int/lit8 v0, v0, -0x1

    goto :goto_7d

    .line 217
    :cond_ec
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadedCustom:Z

    .line 218
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customSpace:Landroidx/gridlayout/widget/GridLayout;

    invoke-virtual {v0}, Landroidx/gridlayout/widget/GridLayout;->getChildCount()I

    move-result v0

    if-ge v0, v2, :cond_105

    .line 219
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customHolder:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 220
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultHolder:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 221
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->warningText:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_105
    return-void
.end method

.method private loadDefaultStyles()V
    .registers 16

    .line 114
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefault:Landroid/widget/Button;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setSelected(Z)V

    .line 115
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadCustom:Landroid/widget/Button;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/widget/Button;->setSelected(Z)V

    .line 116
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->warningText:Landroid/view/View;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 117
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customHolder:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 118
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultHolder:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    .line 119
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadedDefault:Z

    if-nez v0, :cond_95

    .line 120
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    .line 121
    new-array v5, v2, [Ljava/lang/String;

    .line 123
    :try_start_2d
    const-string v0, "textstyles"

    invoke-virtual {v4, v0}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v5
    :try_end_33
    .catch Ljava/io/IOException; {:try_start_2d .. :try_end_33} :catch_34

    goto :goto_38

    :catch_34
    move-exception v0

    .line 125
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 127
    :goto_38
    array-length v0, v5

    if-lez v0, :cond_95

    .line 128
    invoke-static {v5}, Ljava/util/Arrays;->sort([Ljava/lang/Object;)V

    .line 129
    array-length v6, v5

    move v7, v2

    :goto_40
    if-ge v7, v6, :cond_95

    aget-object v8, v5, v7

    .line 130
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getContext()Landroid/content/Context;

    move-result-object v10

    const/16 v0, 0x64

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v11

    const/16 v0, 0x28

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v12

    const/4 v0, 0x6

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v13

    const/4 v14, 0x0

    invoke-direct/range {v9 .. v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;-><init>(Landroid/content/Context;IIIZ)V

    .line 131
    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->ForStyle()V

    .line 132
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultSpace:Landroidx/gridlayout/widget/GridLayout;

    iget-object v10, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->param:Landroid/widget/FrameLayout$LayoutParams;

    invoke-virtual {v0, v9, v10}, Landroidx/gridlayout/widget/GridLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 133
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v10, "textstyles/"

    invoke-direct {v0, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "/thumb"

    invoke-virtual {v0, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 136
    :try_start_7c
    invoke-virtual {v4, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    invoke-static {v0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_84
    .catch Ljava/io/IOException; {:try_start_7c .. :try_end_84} :catch_85

    goto :goto_8a

    :catch_85
    move-exception v0

    .line 138
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v0, 0x0

    .line 140
    :goto_8a
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$4;

    invoke-direct {v10, p0, v8}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;Ljava/lang/String;)V

    invoke-virtual {v9, v0, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;->setContent(Landroid/graphics/Bitmap;Landroid/view/View$OnClickListener;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_40

    .line 150
    :cond_95
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadedDefault:Z

    .line 151
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultSpace:Landroidx/gridlayout/widget/GridLayout;

    invoke-virtual {v0}, Landroidx/gridlayout/widget/GridLayout;->getChildCount()I

    move-result v0

    if-ge v0, v1, :cond_ae

    .line 152
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customHolder:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 153
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultHolder:Landroid/view/View;

    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 154
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->warningText:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_ae
    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .registers 4

    .line 73
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    .line 74
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setLayout(II)V

    .line 75
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 76
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 79
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0d008c

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    .line 80
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->setContentView(Landroid/view/View;)V

    .line 81
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const v0, 0x7f0a0185

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/gridlayout/widget/GridLayout;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultSpace:Landroidx/gridlayout/widget/GridLayout;

    .line 82
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const v0, 0x7f0a0184

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/gridlayout/widget/GridLayout;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customSpace:Landroidx/gridlayout/widget/GridLayout;

    .line 83
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const v0, 0x7f0a0120

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->defaultHolder:Landroid/view/View;

    .line 84
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const v0, 0x7f0a011a

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->customHolder:Landroid/view/View;

    .line 85
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const v0, 0x7f0a0282

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->warningText:Landroid/view/View;

    .line 86
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const v0, 0x7f0a024f

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 92
    new-instance p1, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p1, v0, v0}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->param:Landroid/widget/FrameLayout$LayoutParams;

    const/4 v0, 0x5

    .line 94
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->bottomMargin:I

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->rightMargin:I

    iput v0, p1, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    .line 96
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const v0, 0x7f0a024d

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadCustom:Landroid/widget/Button;

    .line 97
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->v:Landroid/view/View;

    const v0, 0x7f0a024e

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefault:Landroid/widget/Button;

    .line 98
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadCustom:Landroid/widget/Button;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$2;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 104
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefault:Landroid/widget/Button;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$3;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefaultStyles()V

    return-void
.end method
