.class public Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
.super Ljava/lang/Object;
.source "GradientMaker.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/GradientMaker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "GradientFill"
.end annotation


# static fields
.field public static final GRADIENT_TYPE_LIN_HOR:I = 0x0

.field public static final GRADIENT_TYPE_LIN_VER:I = 0x1

.field public static final GRADIENT_TYPE_RADIAL:I = 0x2

.field public static final GRADIENT_V2_TYPE_LIN:I = 0x3

.field public static final GRADIENT_V2_TYPE_RAD:I = 0x4


# instance fields
.field private endColor:I

.field private gradV2_colors:[I

.field private gradV2_direction:[I

.field private gradV2_positions:[F

.field private gradV2_type:I

.field private startColor:I

.field private type:I


# direct methods
.method public constructor <init>()V
    .registers 4

    .line 326
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 116
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/4 v0, 0x0

    const/16 v1, 0x64

    const/16 v2, 0x32

    .line 117
    filled-new-array {v2, v0, v2, v1}, [I

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const v0, -0x333334

    const v1, -0xbbbbbc

    .line 118
    filled-new-array {v0, v1}, [I

    move-result-object v2

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    const/4 v2, 0x2

    .line 119
    new-array v2, v2, [F

    fill-array-data v2, :array_2e

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    const/4 v2, 0x1

    .line 126
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    .line 127
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    .line 128
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    return-void

    nop

    :array_2e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(II)V
    .registers 6

    .line 322
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 116
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/4 v0, 0x0

    const/16 v1, 0x64

    const/16 v2, 0x32

    .line 117
    filled-new-array {v2, v0, v2, v1}, [I

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v0, 0x1

    .line 126
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    const v0, -0x333334

    .line 127
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    const v0, -0xbbbbbc

    .line 128
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    const/4 v0, 0x2

    .line 323
    new-array v0, v0, [F

    fill-array-data v0, :array_2e

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    .line 324
    filled-new-array {p1, p2}, [I

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    return-void

    nop

    :array_2e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(III)V
    .registers 7
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 316
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x3

    .line 116
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/4 v0, 0x0

    const/16 v1, 0x64

    const/16 v2, 0x32

    .line 117
    filled-new-array {v2, v0, v2, v1}, [I

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const v0, -0x333334

    const v1, -0xbbbbbc

    .line 118
    filled-new-array {v0, v1}, [I

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    const/4 v0, 0x2

    .line 119
    new-array v0, v0, [F

    fill-array-data v0, :array_30

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    .line 317
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    .line 318
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    .line 319
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    .line 320
    invoke-direct {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->convertToV2(III)V

    return-void

    nop

    :array_30
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public constructor <init>(I[I[I[F)V
    .registers 6

    .line 309
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 126
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    const v0, -0x333334

    .line 127
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    const v0, -0xbbbbbc

    .line 128
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    .line 310
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    .line 311
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    .line 312
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    .line 313
    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .registers 11

    .line 239
    const-string v0, "/"

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x3

    .line 116
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/16 v2, 0x64

    const/16 v3, 0x32

    const/4 v4, 0x0

    .line 117
    filled-new-array {v3, v4, v3, v2}, [I

    move-result-object v2

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const v2, -0x333334

    const v3, -0xbbbbbc

    .line 118
    filled-new-array {v2, v3}, [I

    move-result-object v5

    iput-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    const/4 v5, 0x2

    .line 119
    new-array v6, v5, [F

    fill-array-data v6, :array_9e

    iput-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    const/4 v6, 0x1

    .line 126
    iput v6, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    .line 127
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    .line 128
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    if-nez p1, :cond_31

    goto :goto_9d

    .line 241
    :cond_31
    const-string v2, ";"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    .line 242
    aget-object v7, v3, v4

    .line 244
    :try_start_39
    const-string v8, "v2"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_6d

    .line 245
    aget-object p1, v3, v6

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 246
    aget-object v2, v3, v5

    invoke-virtual {v2, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->stringToInt([Ljava/lang/String;)[I

    move-result-object v2

    .line 247
    aget-object v1, v3, v1

    invoke-virtual {v1, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->stringToInt([Ljava/lang/String;)[I

    move-result-object v1

    const/4 v4, 0x4

    .line 248
    aget-object v3, v3, v4

    invoke-virtual {v3, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->stringToFloat([Ljava/lang/String;)[F

    move-result-object v0

    .line 249
    invoke-virtual {p0, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->setV2Direction(I[I)V

    .line 250
    invoke-virtual {p0, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->setV2Colors([I[F)V

    return-void

    .line 253
    :cond_6d
    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    .line 254
    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    aget-object v0, v0, v6

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    .line 255
    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, v5

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I
    :try_end_9d
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_39 .. :try_end_9d} :catch_9d

    :catch_9d
    :goto_9d
    return-void

    :array_9e
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private appendArray([FLjava/lang/StringBuilder;)V
    .registers 5

    const/4 v0, 0x0

    .line 286
    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_16

    .line 287
    aget v1, p1, v0

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    .line 288
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_13

    .line 289
    const-string v1, "/"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_16
    return-void
.end method

.method private appendArray([ILjava/lang/StringBuilder;)V
    .registers 5

    const/4 v0, 0x0

    .line 278
    :goto_1
    array-length v1, p1

    if-ge v0, v1, :cond_16

    .line 279
    aget v1, p1, v0

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 280
    array-length v1, p1

    add-int/lit8 v1, v1, -0x1

    if-ge v0, v1, :cond_13

    .line 281
    const-string v1, "/"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_13
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_16
    return-void
.end method

.method private convertToV2(III)V
    .registers 8

    const/4 v0, 0x2

    .line 334
    new-array v1, v0, [F

    fill-array-data v1, :array_44

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    .line 335
    filled-new-array {p2, p3}, [I

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    const/4 p2, 0x3

    if-ne p1, v0, :cond_13

    const/4 p3, 0x4

    goto :goto_14

    :cond_13
    move p3, p2

    .line 336
    :goto_14
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/16 p3, 0x64

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x32

    if-eqz p1, :cond_39

    if-eq p1, v1, :cond_2e

    if-eq p1, v0, :cond_23

    return-void

    .line 339
    :cond_23
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    aput v3, p1, v2

    .line 340
    aput v3, p1, v1

    .line 341
    aput p3, p1, v0

    .line 342
    aput p3, p1, p2

    return-void

    .line 345
    :cond_2e
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    aput v3, p1, v2

    .line 346
    aput v2, p1, v1

    .line 347
    aput v3, p1, v0

    .line 348
    aput p3, p1, p2

    return-void

    .line 351
    :cond_39
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    aput v2, p1, v2

    .line 352
    aput v3, p1, v1

    .line 353
    aput p3, p1, v0

    .line 354
    aput v3, p1, p2

    return-void

    :array_44
    .array-data 4
        0x0
        0x3f800000    # 1.0f
    .end array-data
.end method


# virtual methods
.method public convertToStringV2()Ljava/lang/String;
    .registers 4

    .line 227
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    .line 228
    const-string v1, "v2;"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_type()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 230
    const-string v1, ";"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_direction()[I

    move-result-object v2

    invoke-direct {p0, v2, v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->appendArray([ILjava/lang/StringBuilder;)V

    .line 232
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 233
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_colors()[I

    move-result-object v2

    invoke-direct {p0, v2, v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->appendArray([ILjava/lang/StringBuilder;)V

    .line 234
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 235
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getGradV2_positions()[F

    move-result-object v1

    invoke-direct {p0, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->appendArray([FLjava/lang/StringBuilder;)V

    .line 236
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 6

    .line 331
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    invoke-direct {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(I[I[I[F)V

    return-object v0
.end method

.method public getColorAtTopLeft()I
    .registers 11

    .line 295
    sget-object v0, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    const/4 v1, 0x2

    invoke-static {v1, v1, v0}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 296
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v2}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 297
    new-instance v8, Landroid/graphics/Paint;

    invoke-direct {v8}, Landroid/graphics/Paint;-><init>()V

    .line 298
    new-instance v0, Landroid/graphics/Rect;

    const/4 v9, 0x0

    invoke-direct {v0, v9, v9, v1, v1}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(Landroid/graphics/Rect;)Landroid/graphics/Shader;

    move-result-object v0

    invoke-virtual {v8, v0}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v6, 0x40000000    # 2.0f

    const/high16 v7, 0x40000000    # 2.0f

    const/4 v4, 0x0

    const/4 v5, 0x0

    .line 299
    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 302
    :try_start_27
    invoke-virtual {v2, v9, v9}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v0
    :try_end_2b
    .catch Ljava/lang/Exception; {:try_start_27 .. :try_end_2b} :catch_2c

    goto :goto_32

    :catch_2c
    move-exception v0

    .line 304
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    const/high16 v0, -0x1000000

    .line 306
    :goto_32
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->recycle()V

    return v0
.end method

.method public getEndColor()I
    .registers 2

    .line 151
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    return v0
.end method

.method public getGradV2_colors()[I
    .registers 2

    .line 159
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    return-object v0
.end method

.method public getGradV2_direction()[I
    .registers 2

    .line 131
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    return-object v0
.end method

.method public getGradV2_positions()[F
    .registers 2

    .line 155
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    return-object v0
.end method

.method public getGradV2_type()I
    .registers 2

    .line 163
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    return v0
.end method

.method public getShader(FFFF)Landroid/graphics/Shader;
    .registers 14

    .line 190
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    const/4 v1, 0x4

    if-ne v0, v1, :cond_30

    sub-float p3, p1, p3

    float-to-double v0, p3

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    .line 191
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    sub-float p3, p2, p4

    float-to-double p3, p3

    invoke-static {p3, p4, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide p3

    add-double/2addr v0, p3

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p3

    double-to-float p3, p3

    const p4, 0x3dcccccd    # 0.1f

    invoke-static {p3, p4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 192
    new-instance v0, Landroid/graphics/RadialGradient;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    sget-object v6, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v1, p1

    move v2, p2

    invoke-direct/range {v0 .. v6}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    return-object v0

    :cond_30
    move v1, p1

    move v2, p2

    const/4 p1, 0x3

    if-ne v0, p1, :cond_45

    move v3, v2

    move v2, v1

    .line 195
    new-instance v1, Landroid/graphics/LinearGradient;

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v4, p3

    move v5, p4

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    return-object v1

    :cond_45
    const/4 p1, 0x0

    return-object p1
.end method

.method public getShader(Landroid/graphics/PointF;Landroid/graphics/PointF;)Landroid/graphics/Shader;
    .registers 5

    .line 200
    iget v0, p1, Landroid/graphics/PointF;->x:F

    .line 201
    iget p1, p1, Landroid/graphics/PointF;->y:F

    .line 202
    iget v1, p2, Landroid/graphics/PointF;->x:F

    .line 203
    iget p2, p2, Landroid/graphics/PointF;->y:F

    .line 204
    invoke-virtual {p0, v0, p1, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(FFFF)Landroid/graphics/Shader;

    move-result-object p1

    return-object p1
.end method

.method public getShader(Landroid/graphics/Rect;)Landroid/graphics/Shader;
    .registers 8

    .line 179
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v0, v2

    iget v2, p1, Landroid/graphics/Rect;->left:I

    int-to-float v2, v2

    add-float/2addr v0, v2

    .line 180
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v2, v3

    iget v3, p1, Landroid/graphics/Rect;->top:I

    int-to-float v3, v3

    add-float/2addr v2, v3

    .line 181
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v4, 0x2

    aget v3, v3, v4

    int-to-float v3, v3

    div-float/2addr v3, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v4

    int-to-float v4, v4

    mul-float/2addr v3, v4

    iget v4, p1, Landroid/graphics/Rect;->left:I

    int-to-float v4, v4

    add-float/2addr v3, v4

    .line 182
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v5, 0x3

    aget v4, v4, v5

    int-to-float v4, v4

    div-float/2addr v4, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr v4, v1

    iget p1, p1, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    add-float/2addr v4, p1

    .line 183
    invoke-virtual {p0, v0, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(FFFF)Landroid/graphics/Shader;

    move-result-object p1

    return-object p1
.end method

.method public getShader(Landroid/graphics/RectF;)Landroid/graphics/Shader;
    .registers 8

    .line 207
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v1, 0x0

    aget v0, v0, v1

    int-to-float v0, v0

    const/high16 v1, 0x42c80000    # 100.0f

    div-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v2

    mul-float/2addr v0, v2

    iget v2, p1, Landroid/graphics/RectF;->left:F

    add-float/2addr v0, v2

    .line 208
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v3, 0x1

    aget v2, v2, v3

    int-to-float v2, v2

    div-float/2addr v2, v1

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v3

    mul-float/2addr v2, v3

    iget v3, p1, Landroid/graphics/RectF;->top:F

    add-float/2addr v2, v3

    .line 209
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v4, 0x2

    aget v3, v3, v4

    int-to-float v3, v3

    div-float/2addr v3, v1

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v4

    mul-float/2addr v3, v4

    iget v4, p1, Landroid/graphics/RectF;->left:F

    add-float/2addr v3, v4

    .line 210
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    const/4 v5, 0x3

    aget v4, v4, v5

    int-to-float v4, v4

    div-float/2addr v4, v1

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v1

    mul-float/2addr v4, v1

    iget p1, p1, Landroid/graphics/RectF;->top:F

    add-float/2addr v4, p1

    .line 211
    invoke-virtual {p0, v0, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->getShader(FFFF)Landroid/graphics/Shader;

    move-result-object p1

    return-object p1
.end method

.method public getStartColor()I
    .registers 2

    .line 143
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    return v0
.end method

.method public getType()I
    .registers 2

    .line 135
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    return v0
.end method

.method public hasAlpha()Z
    .registers 7

    .line 360
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_5
    if-ge v3, v1, :cond_16

    aget v4, v0, v3

    .line 361
    invoke-static {v4}, Landroid/graphics/Color;->alpha(I)I

    move-result v4

    const/16 v5, 0xff

    if-eq v4, v5, :cond_13

    const/4 v0, 0x1

    return v0

    :cond_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_16
    return v2
.end method

.method public setEndColor(I)V
    .registers 2

    .line 167
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->endColor:I

    return-void
.end method

.method public setStartColor(I)V
    .registers 2

    .line 147
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->startColor:I

    return-void
.end method

.method public setType(I)V
    .registers 2

    .line 139
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->type:I

    return-void
.end method

.method public setV2Colors([I[F)V
    .registers 3

    .line 174
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_colors:[I

    .line 175
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_positions:[F

    return-void
.end method

.method public setV2Direction(I[I)V
    .registers 3

    .line 170
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_type:I

    .line 171
    invoke-virtual {p2}, [I->clone()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [I

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->gradV2_direction:[I

    return-void
.end method

.method stringToFloat([Ljava/lang/String;)[F
    .registers 5

    .line 271
    array-length v0, p1

    new-array v0, v0, [F

    const/4 v1, 0x0

    .line 272
    :goto_4
    array-length v2, p1

    if-ge v1, v2, :cond_12

    .line 273
    aget-object v2, p1, v1

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_12
    return-object v0
.end method

.method stringToInt([Ljava/lang/String;)[I
    .registers 5

    .line 264
    array-length v0, p1

    new-array v0, v0, [I

    const/4 v1, 0x0

    .line 265
    :goto_4
    array-length v2, p1

    if-ge v1, v2, :cond_12

    .line 266
    aget-object v2, p1, v1

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    aput v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_4

    :cond_12
    return-object v0
.end method
