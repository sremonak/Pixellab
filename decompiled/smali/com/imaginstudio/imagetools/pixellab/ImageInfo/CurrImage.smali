.class public Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;
.super Ljava/lang/Object;
.source "CurrImage.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;
    }
.end annotation


# static fields
.field public static final TYPE_COLOR:I = 0x1

.field public static final TYPE_GRADIENT:I = 0x2

.field public static final TYPE_PHOTO:I = 0x4


# instance fields
.field private actualHeight:I

.field private actualWidth:I

.field private bitmapPortion:Landroid/graphics/RectF;

.field changeListener:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;

.field private circular:Z

.field private currColor:I

.field private currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field private flipH:Z

.field private flipV:Z

.field public forcedDims:Z

.field private height:I

.field private imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

.field private rotation:I

.field public shouldUnloadBitmap:Z

.field private type:I

.field private width:I


# direct methods
.method private constructor <init>()V
    .registers 5

    .line 268
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 52
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->type:I

    const/4 v1, 0x0

    .line 53
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    .line 54
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    .line 55
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    .line 56
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    .line 57
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    .line 59
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    .line 60
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    .line 61
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    .line 62
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v2, 0x40a00000    # 5.0f

    const/high16 v3, 0x42be0000    # 95.0f

    invoke-direct {v0, v2, v2, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    .line 63
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 64
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->shouldUnloadBitmap:Z

    return-void
.end method

.method public constructor <init>(III)V
    .registers 9

    .line 90
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 52
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->type:I

    const/4 v1, 0x0

    .line 53
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    .line 54
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    .line 55
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    .line 56
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    .line 57
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    .line 59
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    .line 60
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    .line 61
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    .line 62
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x40a00000    # 5.0f

    const/high16 v4, 0x42be0000    # 95.0f

    invoke-direct {v2, v3, v3, v4, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    .line 63
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct {v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 64
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->shouldUnloadBitmap:Z

    .line 91
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    .line 92
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    .line 93
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    .line 94
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    return-void
.end method

.method private requestUnloadBitmap()V
    .registers 2

    const/4 v0, 0x1

    .line 204
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->shouldUnloadBitmap:Z

    return-void
.end method

.method private setImageSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V
    .registers 3

    .line 288
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->compare(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 289
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    .line 290
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->requestUnloadBitmap()V

    :cond_d
    return-void
.end method


# virtual methods
.method public copy()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;
    .registers 4

    .line 250
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;-><init>()V

    .line 251
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->copy()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v1

    iput-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    .line 252
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    .line 253
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v1

    iput-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 254
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->type:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    .line 255
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    .line 256
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    invoke-virtual {v1, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 257
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    .line 258
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    .line 259
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    .line 260
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    .line 261
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    iput v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    .line 262
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    .line 263
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipH:Z

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipH:Z

    .line 264
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipV:Z

    iput-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipV:Z

    return-object v0
.end method

.method public getActualHeight()I
    .registers 2

    .line 237
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    return v0
.end method

.method public getActualWidth()I
    .registers 2

    .line 234
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    return v0
.end method

.method public getBitmapPortion()Landroid/graphics/RectF;
    .registers 2

    const/4 v0, 0x0

    .line 212
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getBitmapPortion(Z)Landroid/graphics/RectF;

    move-result-object v0

    return-object v0
.end method

.method public getBitmapPortion(Z)Landroid/graphics/RectF;
    .registers 3

    if-eqz p1, :cond_a

    .line 215
    new-instance p1, Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    invoke-direct {p1, v0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    return-object p1

    :cond_a
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    return-object p1
.end method

.method getCurrBitmapDimensions(Landroid/content/Context;)[I
    .registers 4

    .line 126
    :try_start_0
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v0

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->assets:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    if-ne v0, v1, :cond_15

    .line 127
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromAssets(Ljava/lang/String;Landroid/content/Context;)[I

    move-result-object p1

    return-object p1

    .line 130
    :cond_15
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object p1
    :try_end_1f
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_1f} :catch_20

    return-object p1

    .line 133
    :catch_20
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    filled-new-array {p1, v0}, [I

    move-result-object p1

    return-object p1
.end method

.method public getCurrColor()I
    .registers 2

    .line 109
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    return v0
.end method

.method public getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 2

    .line 113
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v0

    return-object v0
.end method

.method public getHeight()I
    .registers 2

    .line 97
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    return v0
.end method

.method public getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;
    .registers 2

    .line 231
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->copy()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v0

    return-object v0
.end method

.method public getRotation()I
    .registers 2

    .line 67
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    return v0
.end method

.method public getType()I
    .registers 2

    .line 106
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->type:I

    return v0
.end method

.method public getWidth()I
    .registers 2

    .line 102
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    return v0
.end method

.method public isCircular()Z
    .registers 2

    .line 75
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    return v0
.end method

.method public isFlipH()Z
    .registers 2

    .line 36
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipH:Z

    return v0
.end method

.method public isFlipV()Z
    .registers 2

    .line 32
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipV:Z

    return v0
.end method

.method public rotate90()V
    .registers 3

    .line 223
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    add-int/lit8 v0, v0, 0x5a

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    .line 224
    rem-int/lit16 v0, v0, 0x168

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    .line 225
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    .line 226
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    .line 227
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    return-void
.end method

.method public setAsBitmap(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/RectF;I)V
    .registers 6

    .line 197
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setLocalFilePath(Ljava/lang/String;)V

    .line 198
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->requestUnloadBitmap()V

    const/4 p2, 0x4

    .line 199
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    .line 200
    invoke-virtual {p0, p3, p4, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->updateBitmapPortion(Landroid/graphics/RectF;ILandroid/content/Context;)V

    return-void
.end method

.method public setAsBitmapAssets(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .line 186
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    const/4 v1, 0x0

    invoke-virtual {v0, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->setAssetsPath(Ljava/lang/String;Z)V

    .line 187
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->requestUnloadBitmap()V

    const/4 p2, 0x4

    .line 188
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    .line 189
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    .line 190
    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-nez p2, :cond_1f

    .line 191
    new-instance p2, Landroid/graphics/RectF;

    const/4 v0, 0x0

    const/high16 v2, 0x42c80000    # 100.0f

    invoke-direct {p2, v0, v0, v2, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {p0, p2, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->updateBitmapPortion(Landroid/graphics/RectF;ILandroid/content/Context;)V

    return-void

    .line 193
    :cond_1f
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->updatePortionFromAspect(Landroid/content/Context;)V

    return-void
.end method

.method public setAsColor(I)V
    .registers 3

    const/4 v0, 0x1

    .line 208
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    .line 209
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    return-void
.end method

.method public setAsGradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 3

    const/4 v0, 0x2

    .line 219
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    if-eqz p1, :cond_b

    .line 220
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-void
.end method

.method public setAspect(IIZZLandroid/content/Context;)V
    .registers 9

    .line 159
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    int-to-float v0, v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    int-to-float v1, v1

    div-float/2addr v0, v1

    int-to-float v1, p1

    int-to-float v2, p2

    div-float/2addr v1, v2

    cmpl-float v0, v0, v1

    if-eqz v0, :cond_10

    const/4 v0, 0x1

    goto :goto_11

    :cond_10
    const/4 v0, 0x0

    .line 160
    :goto_11
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    .line 161
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    .line 162
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-eqz v1, :cond_44

    if-eqz p4, :cond_44

    .line 163
    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    invoke-static {p4, v1}, Ljava/lang/Math;->max(II)I

    move-result p4

    mul-int v1, p4, p1

    int-to-float v1, v1

    .line 164
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v1

    double-to-int v1, v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    mul-int/2addr p4, p2

    int-to-float p4, p4

    .line 165
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    int-to-float p1, p1

    div-float/2addr p4, p1

    float-to-double p1, p4

    invoke-static {p1, p2}, Ljava/lang/Math;->ceil(D)D

    move-result-wide p1

    double-to-int p1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    :cond_44
    if-eqz p3, :cond_4b

    if-eqz v0, :cond_4b

    .line 168
    invoke-virtual {p0, p5}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->updatePortionFromAspect(Landroid/content/Context;)V

    :cond_4b
    return-void
.end method

.method public setChangeListener(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;)V
    .registers 2

    .line 44
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->changeListener:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;

    return-void
.end method

.method public setCircular(Z)V
    .registers 2

    .line 79
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    return-void
.end method

.method public setFillOptionsNoUpdate(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 4

    .line 243
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    .line 244
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    .line 245
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 246
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->requestUnloadBitmap()V

    return-void
.end method

.method public setFlipH(Z)V
    .registers 2

    .line 87
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipH:Z

    return-void
.end method

.method public setFlipV(Z)V
    .registers 2

    .line 83
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipV:Z

    return-void
.end method

.method public setForcedDims(IIZLandroid/content/Context;)V
    .registers 12

    .line 153
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    .line 154
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    const/4 v0, 0x1

    xor-int/lit8 v4, p3, 0x1

    const/4 v5, 0x0

    move-object v1, p0

    move v2, p1

    move v3, p2

    move-object v6, p4

    .line 155
    invoke-virtual/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setAspect(IIZZLandroid/content/Context;)V

    .line 156
    iput-boolean v0, v1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    return-void
.end method

.method public setOptions(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IIIIIZILandroid/graphics/RectF;ZZZ)V
    .registers 15

    .line 272
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    .line 273
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 274
    invoke-virtual {p0, p4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    .line 275
    iput p10, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    .line 276
    iput-object p11, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    .line 277
    iput-boolean p12, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    .line 278
    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    .line 279
    iput p6, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    .line 280
    iput p7, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    .line 281
    iput p8, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    .line 282
    iput-boolean p9, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    .line 283
    iput-boolean p13, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipH:Z

    .line 284
    iput-boolean p14, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->flipV:Z

    .line 285
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setImageSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V

    return-void
.end method

.method public setOptions(Ljava/lang/String;ILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IIII)V
    .registers 11
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    const/4 v0, 0x4

    const/4 v1, 0x3

    if-ne p4, v1, :cond_6

    move v2, v0

    goto :goto_7

    :cond_6
    move v2, p4

    .line 302
    :goto_7
    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    .line 303
    iput p6, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    .line 304
    iput p7, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    .line 305
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currColor:I

    .line 306
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 307
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setType(I)V

    .line 309
    new-instance p2, Landroid/graphics/RectF;

    const/4 p3, 0x0

    const/high16 p5, 0x42c80000    # 100.0f

    invoke-direct {p2, p3, p3, p5, p5}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    const/4 p2, 0x0

    .line 310
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->circular:Z

    const/4 p3, 0x1

    .line 311
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualWidth:I

    .line 312
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->actualHeight:I

    .line 313
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->forcedDims:Z

    if-eqz p1, :cond_46

    .line 315
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_46

    if-ne p4, v0, :cond_3b

    .line 317
    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setImageSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V

    return-void

    :cond_3b
    if-ne p4, v1, :cond_45

    .line 319
    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {p3, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;Z)V

    invoke-direct {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setImageSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V

    :cond_45
    return-void

    .line 322
    :cond_46
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setImageSrc(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V

    return-void
.end method

.method public setRotation(I)V
    .registers 2

    .line 71
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    return-void
.end method

.method public setType(I)V
    .registers 3

    .line 117
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->type:I

    .line 118
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->changeListener:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;

    if-eqz v0, :cond_9

    .line 119
    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage$OnChangeListener;->typeChanged(I)V

    :cond_9
    return-void
.end method

.method public updateBitmapPortion(Landroid/graphics/RectF;ILandroid/content/Context;)V
    .registers 13

    .line 172
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    if-eqz v0, :cond_41

    .line 173
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    .line 174
    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrBitmapDimensions(Landroid/content/Context;)[I

    move-result-object v0

    const/4 v1, 0x0

    .line 175
    aget v2, v0, v1

    const/4 v3, 0x1

    .line 176
    aget v0, v0, v3

    .line 177
    div-int/lit8 v4, p2, 0x5a

    rem-int/lit8 v4, v4, 0x2

    if-eqz v4, :cond_1b

    move v1, v3

    .line 178
    :cond_1b
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/high16 v4, 0x42c80000    # 100.0f

    div-float/2addr v3, v4

    int-to-float v2, v2

    mul-float/2addr v3, v2

    float-to-int v2, v3

    .line 179
    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    div-float/2addr p1, v4

    int-to-float v0, v0

    mul-float/2addr p1, v0

    float-to-int p1, p1

    if-eqz v1, :cond_31

    move v4, p1

    goto :goto_32

    :cond_31
    move v4, v2

    :goto_32
    if-eqz v1, :cond_36

    move v5, v2

    goto :goto_37

    :cond_36
    move v5, p1

    :goto_37
    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v3, p0

    move-object v8, p3

    .line 180
    invoke-virtual/range {v3 .. v8}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->setAspect(IIZZLandroid/content/Context;)V

    .line 181
    iput p2, v3, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->rotation:I

    return-void

    :cond_41
    move-object v3, p0

    return-void
.end method

.method updatePortionFromAspect(Landroid/content/Context;)V
    .registers 10

    .line 137
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->imgSource:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    if-eqz v0, :cond_af

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_af

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    if-eqz v0, :cond_af

    .line 138
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrBitmapDimensions(Landroid/content/Context;)[I

    move-result-object p1

    .line 140
    new-instance v0, Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 141
    iget v1, v0, Landroid/graphics/PointF;->x:F

    iget v2, v0, Landroid/graphics/PointF;->x:F

    const/high16 v3, 0x42c80000    # 100.0f

    sub-float v2, v3, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    div-float/2addr v1, v3

    const/4 v2, 0x0

    aget v4, p1, v2

    int-to-float v4, v4

    mul-float/2addr v1, v4

    const/high16 v4, 0x40000000    # 2.0f

    mul-float/2addr v1, v4

    .line 142
    iget v5, v0, Landroid/graphics/PointF;->y:F

    iget v6, v0, Landroid/graphics/PointF;->y:F

    sub-float v6, v3, v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(FF)F

    move-result v5

    div-float/2addr v5, v3

    const/4 v6, 0x1

    aget v7, p1, v6

    int-to-float v7, v7

    mul-float/2addr v5, v7

    mul-float/2addr v5, v4

    .line 143
    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    int-to-float v4, v4

    div-float/2addr v1, v4

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    int-to-float v4, v4

    div-float/2addr v5, v4

    invoke-static {v1, v5}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 144
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->width:I

    int-to-float v5, v5

    mul-float/2addr v5, v1

    mul-float/2addr v5, v3

    aget v2, p1, v2

    int-to-float v2, v2

    div-float/2addr v5, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->height:I

    int-to-float v2, v2

    mul-float/2addr v2, v1

    mul-float/2addr v2, v3

    aget p1, p1, v6

    int-to-float p1, p1

    div-float/2addr v2, p1

    const/4 p1, 0x0

    invoke-virtual {v4, p1, p1, v5, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 145
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v4

    sub-float/2addr v2, v4

    iget v0, v0, Landroid/graphics/PointF;->y:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    sub-float/2addr v0, v4

    invoke-virtual {v1, v2, v0}, Landroid/graphics/RectF;->offset(FF)V

    .line 146
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->left:F

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, v0, Landroid/graphics/RectF;->left:F

    .line 147
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->top:F

    invoke-static {p1, v1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, v0, Landroid/graphics/RectF;->top:F

    .line 148
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    iget v0, p1, Landroid/graphics/RectF;->right:F

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p1, Landroid/graphics/RectF;->right:F

    .line 149
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->bitmapPortion:Landroid/graphics/RectF;

    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    invoke-static {v3, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p1, Landroid/graphics/RectF;->bottom:F

    :cond_af
    return-void
.end method
