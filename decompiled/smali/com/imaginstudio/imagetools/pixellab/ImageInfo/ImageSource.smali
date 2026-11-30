.class public Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;
.super Ljava/lang/Object;
.source "ImageSource.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;
    }
.end annotation


# instance fields
.field assetFolder:Z

.field path:Ljava/lang/String;

.field sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    .line 36
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    return-void
.end method

.method public constructor <init>(Landroid/os/Bundle;)V
    .registers 3

    .line 67
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    .line 36
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    if-nez p1, :cond_e

    return-void

    .line 69
    :cond_e
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->fromBundle(Landroid/os/Bundle;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    .line 46
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    .line 36
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    .line 47
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .registers 4

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 35
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    .line 36
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    const/4 v0, 0x0

    .line 37
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    .line 50
    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setAssetsPath(Ljava/lang/String;Z)V

    return-void
.end method

.method private fromBundle(Landroid/os/Bundle;)V
    .registers 4

    .line 83
    const-string v0, "imgSrcAssetFolder"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    .line 85
    const-string v0, "imgSrcPath"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    .line 87
    const-string v0, "imgSrcSourceType"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_21

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object p1

    goto :goto_22

    :cond_21
    const/4 p1, 0x0

    :goto_22
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    return-void
.end method


# virtual methods
.method public checkValid()Z
    .registers 2

    .line 17
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    if-eqz v0, :cond_10

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    if-eqz v0, :cond_10

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_10

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method

.method public compare(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)Z
    .registers 4

    .line 90
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    if-eqz v0, :cond_24

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    if-ne v0, v1, :cond_24

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    iget-object v1, p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    .line 92
    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->compareStrings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_24

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    iget-boolean p1, p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    if-ne v0, p1, :cond_24

    const/4 p1, 0x1

    return p1

    :cond_24
    const/4 p1, 0x0

    return p1
.end method

.method public copy()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;
    .registers 5

    .line 25
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    .line 26
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    invoke-virtual {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->set(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;Ljava/lang/String;Z)V

    return-object v0
.end method

.method public getPath()Ljava/lang/String;
    .registers 2

    .line 31
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    return-object v0
.end method

.method public getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    return-object v0
.end method

.method public isAssetFolder()Z
    .registers 2

    .line 40
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    return v0
.end method

.method set(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;Ljava/lang/String;Z)V
    .registers 4

    .line 20
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    .line 21
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    .line 22
    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    return-void
.end method

.method public setAssetsPath(Ljava/lang/String;Z)V
    .registers 3

    .line 57
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    .line 58
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->assets:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    .line 59
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    return-void
.end method

.method public setLocalFilePath(Ljava/lang/String;)V
    .registers 3

    .line 63
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    .line 64
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    return-void
.end method

.method public toBundle()Landroid/os/Bundle;
    .registers 4

    .line 72
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 73
    const-string v1, "imgSrcAssetFolder"

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->assetFolder:Z

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 74
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->sourceType:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    if-eqz v1, :cond_19

    .line 75
    const-string v2, "imgSrcSourceType"

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->name()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 77
    :cond_19
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->path:Ljava/lang/String;

    if-eqz v1, :cond_26

    .line 78
    const-string v1, "imgSrcPath"

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_26
    return-object v0
.end method
