.class public Lcom/imaginstudio/imagetools/pixellab/commonFuncs;
.super Ljava/lang/Object;
.source "commonFuncs.java"


# static fields
.field private static final AB:Ljava/lang/String; = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

.field public static final FORMAT_JPG:I = 0x2

.field public static final FORMAT_PNG:I = 0x1

.field private static final abLength:I

.field private static pntBorder:Landroid/graphics/Paint;

.field private static rnd:Ljava/security/SecureRandom;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    .line 339
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rnd:Ljava/security/SecureRandom;

    const/16 v0, 0x3e

    .line 340
    sput v0, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->abLength:I

    .line 919
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pntBorder:Landroid/graphics/Paint;

    .line 921
    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    .line 49
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static NearestPowerOf2LessThan32(F)I
    .registers 7

    float-to-double v0, p0

    .line 361
    invoke-static {v0, v1}, Ljava/lang/Math;->log(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v4

    div-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide/high16 v2, 0x4040000000000000L    # 32.0

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(DD)D

    move-result-wide v0

    double-to-int p0, v0

    return p0
.end method

.method public static absolutePortion(Landroid/graphics/RectF;II)Landroid/graphics/Rect;
    .registers 8

    .line 793
    new-instance v0, Landroid/graphics/Rect;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    int-to-float p1, p1

    mul-float/2addr v1, p1

    float-to-int v1, v1

    iget v3, p0, Landroid/graphics/RectF;->top:F

    div-float/2addr v3, v2

    int-to-float p2, p2

    mul-float/2addr v3, p2

    float-to-int v3, v3

    iget v4, p0, Landroid/graphics/RectF;->right:F

    div-float/2addr v4, v2

    mul-float/2addr v4, p1

    float-to-int p1, v4

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    div-float/2addr p0, v2

    mul-float/2addr p0, p2

    float-to-int p0, p0

    invoke-direct {v0, v1, v3, p1, p0}, Landroid/graphics/Rect;-><init>(IIII)V

    return-object v0
.end method

.method public static absolutePortionF(Landroid/graphics/RectF;II)Landroid/graphics/RectF;
    .registers 8

    .line 799
    new-instance v0, Landroid/graphics/RectF;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    int-to-float p1, p1

    mul-float/2addr v1, p1

    iget v3, p0, Landroid/graphics/RectF;->top:F

    div-float/2addr v3, v2

    int-to-float p2, p2

    mul-float/2addr v3, p2

    iget v4, p0, Landroid/graphics/RectF;->right:F

    div-float/2addr v4, v2

    mul-float/2addr v4, p1

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    div-float/2addr p0, v2

    mul-float/2addr p0, p2

    invoke-direct {v0, v1, v3, v4, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public static arrToRectF(Ljava/util/ArrayList;)Landroid/graphics/RectF;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/graphics/RectF;"
        }
    .end annotation

    if-eqz p0, :cond_3b

    .line 758
    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x4

    if-lt v0, v1, :cond_3b

    .line 759
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v1

    const/4 v2, 0x1

    invoke-virtual {p0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-static {v2}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v2

    const/4 v3, 0x2

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result v3

    const/4 v4, 0x3

    invoke-virtual {p0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    invoke-direct {v0, v1, v2, v3, p0}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0

    .line 761
    :cond_3b
    new-instance p0, Landroid/graphics/RectF;

    invoke-direct {p0}, Landroid/graphics/RectF;-><init>()V

    return-object p0
.end method

.method public static arrayContains([II)Z
    .registers 6

    .line 857
    array-length v0, p0

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_e

    aget v3, p0, v2

    if-ne v3, p1, :cond_b

    const/4 p0, 0x1

    return p0

    :cond_b
    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    :cond_e
    return v1
.end method

.method public static boolToString(Z)Ljava/lang/String;
    .registers 1

    if-eqz p0, :cond_5

    .line 772
    const-string p0, "1"

    return-object p0

    :cond_5
    const-string p0, ""

    return-object p0
.end method

.method public static ceilConvert(F)I
    .registers 3

    float-to-double v0, p0

    .line 116
    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int p0, v0

    return p0
.end method

.method public static changeAlpha(II)I
    .registers 4

    .line 133
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p1, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static varargs checkEquality([F)Z
    .registers 6

    .line 122
    array-length v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_5

    return v1

    .line 123
    :cond_5
    aget v0, p0, v1

    const/4 v2, 0x1

    move v3, v2

    .line 124
    :goto_9
    array-length v4, p0

    if-ge v3, v4, :cond_16

    .line 125
    aget v4, p0, v3

    cmpl-float v4, v4, v0

    if-eqz v4, :cond_13

    return v1

    :cond_13
    add-int/lit8 v3, v3, 0x1

    goto :goto_9

    :cond_16
    return v2
.end method

.method public static checkIfSidesClipped(Landroid/graphics/Bitmap;)Z
    .registers 5

    .line 506
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->checkImage(Landroid/graphics/Bitmap;)Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    move v0, v1

    .line 507
    :goto_9
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    if-ge v0, v2, :cond_2e

    .line 508
    invoke-virtual {p0, v1, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v2

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    const/4 v3, 0x1

    if-eqz v2, :cond_1b

    return v3

    .line 509
    :cond_1b
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    sub-int/2addr v2, v3

    invoke-virtual {p0, v2, v0}, Landroid/graphics/Bitmap;->getPixel(II)I

    move-result v2

    invoke-static {v2}, Landroid/graphics/Color;->alpha(I)I

    move-result v2

    if-eqz v2, :cond_2b

    return v3

    :cond_2b
    add-int/lit8 v0, v0, 0x1

    goto :goto_9

    :cond_2e
    return v1
.end method

.method public static checkImage(Landroid/graphics/Bitmap;)Z
    .registers 3

    if-eqz p0, :cond_16

    .line 614
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->isRecycled()Z

    move-result v0

    if-nez v0, :cond_16

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_16

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    if-le p0, v1, :cond_16

    return v1

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static clipValue(FFF)F
    .registers 3

    .line 925
    invoke-static {p2, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method public static clipValue(III)I
    .registers 3

    .line 928
    invoke-static {p2, p0}, Ljava/lang/Math;->min(II)I

    move-result p0

    invoke-static {p1, p0}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static compareStrings(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 2

    if-nez p0, :cond_8

    if-nez p1, :cond_6

    const/4 p0, 0x1

    return p0

    :cond_6
    const/4 p0, 0x0

    return p0

    .line 502
    :cond_8
    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static varargs computePathsBounds(Landroid/graphics/RectF;[Landroid/graphics/Path;)V
    .registers 7

    .line 751
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 752
    array-length v1, p1

    const/4 v2, 0x0

    move v3, v2

    :goto_8
    if-ge v3, v1, :cond_15

    aget-object v4, p1, v3

    .line 753
    invoke-virtual {v4, v0, v2}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 754
    invoke-static {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->unionRects(Landroid/graphics/RectF;Landroid/graphics/RectF;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_15
    return-void
.end method

.method public static copyBundle(Landroid/os/Bundle;)Landroid/os/Bundle;
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return-object p0

    .line 733
    :cond_4
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0, p0}, Landroid/os/Bundle;-><init>(Landroid/os/Bundle;)V

    return-object v0
.end method

.method public static copyDirectory(Ljava/io/File;Ljava/io/File;)V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 63
    invoke-virtual {p0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_f

    goto :goto_54

    .line 66
    :cond_f
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    const-string v1, "Cannot create dir "

    const/4 v2, 0x0

    if-eqz v0, :cond_55

    .line 67
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v0

    if-nez v0, :cond_3b

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_25

    goto :goto_3b

    .line 68
    :cond_25
    new-instance p0, Ljava/io/IOException;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 71
    :cond_3b
    :goto_3b
    invoke-virtual {p0}, Ljava/io/File;->list()[Ljava/lang/String;

    move-result-object v0

    .line 72
    array-length v1, v0

    :goto_40
    if-ge v2, v1, :cond_54

    aget-object v3, v0, v2

    .line 73
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    new-instance v5, Ljava/io/File;

    invoke-direct {v5, p1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->copyDirectory(Ljava/io/File;Ljava/io/File;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_40

    :cond_54
    :goto_54
    return-void

    .line 79
    :cond_55
    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_7e

    .line 80
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_7e

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v3

    if-eqz v3, :cond_68

    goto :goto_7e

    .line 81
    :cond_68
    new-instance p0, Ljava/io/IOException;

    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 84
    :cond_7e
    :goto_7e
    new-instance v0, Ljava/io/FileInputStream;

    invoke-direct {v0, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 85
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 p1, 0x400

    .line 88
    new-array p1, p1, [B

    .line 90
    :goto_8c
    invoke-virtual {v0, p1}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_96

    .line 91
    invoke-virtual {p0, p1, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_8c

    .line 93
    :cond_96
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V

    .line 94
    invoke-virtual {p0}, Ljava/io/OutputStream;->close()V

    return-void
.end method

.method public static cropRotBitmap(Landroid/graphics/Bitmap;Landroid/graphics/RectF;IZZ)Landroid/graphics/Bitmap;
    .registers 11

    .line 811
    iget v0, p1, Landroid/graphics/RectF;->left:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_22

    iget v0, p1, Landroid/graphics/RectF;->top:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_22

    iget v0, p1, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x42c80000    # 100.0f

    cmpl-float v0, v0, v2

    if-nez v0, :cond_22

    iget v0, p1, Landroid/graphics/RectF;->bottom:F

    cmpl-float v0, v0, v2

    if-nez v0, :cond_22

    if-nez p2, :cond_22

    if-nez p3, :cond_22

    if-nez p4, :cond_22

    return-object p0

    .line 814
    :cond_22
    div-int/lit8 v0, p2, 0x5a

    rem-int/lit8 v0, v0, 0x2

    const/4 v2, 0x1

    if-eqz v0, :cond_2b

    move v0, v2

    goto :goto_2c

    :cond_2b
    const/4 v0, 0x0

    .line 815
    :goto_2c
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    invoke-static {p1, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->absolutePortion(Landroid/graphics/RectF;II)Landroid/graphics/Rect;

    move-result-object p1

    if-nez v0, :cond_3f

    .line 816
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v3

    goto :goto_43

    :cond_3f
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v3

    :goto_43
    if-eqz v0, :cond_4a

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    goto :goto_4e

    :cond_4a
    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v0

    :goto_4e
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v4

    invoke-static {v3, v0, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 817
    new-instance v3, Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v4

    int-to-float v4, v4

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    int-to-float v5, v5

    invoke-direct {v3, v1, v1, v4, v5}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 818
    new-instance v1, Landroid/graphics/Canvas;

    invoke-direct {v1, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 819
    new-instance v4, Landroid/graphics/Paint;

    invoke-direct {v4, v2}, Landroid/graphics/Paint;-><init>(I)V

    .line 820
    invoke-virtual {v4, v2}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    const/high16 v2, -0x40800000    # -1.0f

    const/high16 v5, 0x3f800000    # 1.0f

    if-eqz p3, :cond_7a

    move p3, v2

    goto :goto_7b

    :cond_7a
    move p3, v5

    :goto_7b
    if-eqz p4, :cond_7e

    goto :goto_7f

    :cond_7e
    move v2, v5

    .line 822
    :goto_7f
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result p4

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    invoke-virtual {v1, p3, v2, p4, v5}, Landroid/graphics/Canvas;->scale(FFFF)V

    int-to-float p3, p2

    .line 823
    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result p4

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    invoke-virtual {v1, p3, p4, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 824
    invoke-static {v3, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateRect(Landroid/graphics/RectF;I)Landroid/graphics/RectF;

    move-result-object p2

    invoke-virtual {v1, p0, p1, p2, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-object v0
.end method

.method public static directionToString(Landroid/graphics/Path$Direction;)Ljava/lang/String;
    .registers 2

    .line 776
    sget-object v0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    if-ne p0, v0, :cond_7

    const-string p0, ""

    return-object p0

    :cond_7
    const-string p0, "1"

    return-object p0
.end method

.method public static dist(FFFF)F
    .registers 4

    sub-float/2addr p0, p2

    mul-float/2addr p0, p0

    sub-float/2addr p1, p3

    mul-float/2addr p1, p1

    add-float/2addr p0, p1

    float-to-double p0, p0

    .line 576
    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method public static dist(Landroid/graphics/PointF;FF)F
    .registers 5

    .line 584
    iget v0, p0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, p1

    iget v1, p0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, p1

    mul-float/2addr v0, v1

    iget p1, p0, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, p2

    iget p0, p0, Landroid/graphics/PointF;->y:F

    sub-float/2addr p0, p2

    mul-float/2addr p1, p0

    add-float/2addr v0, p1

    float-to-double p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method public static dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F
    .registers 5

    .line 580
    iget v0, p0, Landroid/graphics/PointF;->x:F

    iget v1, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    iget v1, p0, Landroid/graphics/PointF;->x:F

    iget v2, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    iget v1, p0, Landroid/graphics/PointF;->y:F

    iget v2, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr v1, v2

    iget p0, p0, Landroid/graphics/PointF;->y:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr p0, p1

    mul-float/2addr v1, p0

    add-float/2addr v0, v1

    float-to-double p0, v0

    invoke-static {p0, p1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method public static dpToPx(I)F
    .registers 2

    int-to-float p0, p0

    .line 246
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float/2addr p0, v0

    return p0
.end method

.method public static dpToPxInt(I)I
    .registers 1

    .line 263
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public static drawBorder(Landroid/graphics/RectF;IFLandroid/graphics/Canvas;)V
    .registers 5

    .line 915
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pntBorder:Landroid/graphics/Paint;

    invoke-virtual {v0, p2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 916
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pntBorder:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 917
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pntBorder:Landroid/graphics/Paint;

    invoke-virtual {p3, p0, p1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method public static drawGrid(FFFFIZLandroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .registers 21

    move/from16 v0, p4

    move-object/from16 v6, p7

    sub-float v1, p2, p0

    int-to-float v2, v0

    div-float v7, v1, v2

    sub-float v1, p3, p1

    div-float v8, v1, v2

    .line 906
    invoke-virtual {v6}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v9

    const/4 v10, 0x1

    move v11, v10

    :goto_13
    if-ge v11, v0, :cond_3f

    if-eqz p5, :cond_23

    .line 908
    div-int/lit8 v1, v0, 0x2

    if-ne v11, v1, :cond_1d

    const/4 v1, 0x2

    goto :goto_1e

    :cond_1d
    move v1, v10

    :goto_1e
    int-to-float v1, v1

    mul-float/2addr v1, v9

    invoke-virtual {v6, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    :cond_23
    int-to-float v12, v11

    mul-float v1, v12, v7

    add-float v2, p0, v1

    move v4, v2

    move v3, p1

    move/from16 v5, p3

    move-object/from16 v1, p6

    .line 909
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    mul-float/2addr v12, v8

    add-float v3, p1, v12

    move v5, v3

    move v2, p0

    move v4, p2

    move-object/from16 v6, p7

    .line 910
    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v11, v11, 0x1

    goto :goto_13

    .line 912
    :cond_3f
    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    return-void
.end method

.method public static drawGrid(Landroid/graphics/RectF;IZLandroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .registers 13

    .line 901
    iget v0, p0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Landroid/graphics/RectF;->top:F

    iget v2, p0, Landroid/graphics/RectF;->right:F

    iget v3, p0, Landroid/graphics/RectF;->bottom:F

    move v4, p1

    move v5, p2

    move-object v6, p3

    move-object v7, p4

    invoke-static/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->drawGrid(FFFFIZLandroid/graphics/Canvas;Landroid/graphics/Paint;)V

    return-void
.end method

.method public static drawRoundedRectCustom(Landroid/graphics/RectF;FZZLandroid/graphics/Paint;Landroid/graphics/Canvas;)V
    .registers 13

    if-nez p2, :cond_8

    if-nez p3, :cond_8

    .line 176
    invoke-virtual {p5, p0, p4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void

    .line 178
    :cond_8
    invoke-virtual {p5, p0, p1, p1, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    const/4 v0, 0x1

    .line 179
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    if-nez p2, :cond_25

    .line 181
    iget p2, p0, Landroid/graphics/RectF;->left:F

    sub-float v2, p2, v0

    iget v3, p0, Landroid/graphics/RectF;->top:F

    iget p2, p0, Landroid/graphics/RectF;->left:F

    add-float v4, p2, p1

    iget v5, p0, Landroid/graphics/RectF;->bottom:F

    move-object v6, p4

    move-object v1, p5

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move-object p5, v6

    goto :goto_27

    :cond_25
    move-object v1, p5

    move-object p5, p4

    :goto_27
    if-nez p3, :cond_38

    .line 184
    iget p2, p0, Landroid/graphics/RectF;->right:F

    sub-float p1, p2, p1

    iget p2, p0, Landroid/graphics/RectF;->top:F

    iget p3, p0, Landroid/graphics/RectF;->right:F

    add-float/2addr p3, v0

    iget p4, p0, Landroid/graphics/RectF;->bottom:F

    move-object p0, v1

    invoke-virtual/range {p0 .. p5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_38
    return-void
.end method

.method public static drawSquare(FFFLandroid/graphics/Paint;Landroid/graphics/Canvas;)V
    .registers 11

    sub-float v1, p0, p2

    sub-float v2, p1, p2

    add-float v3, p0, p2

    add-float v4, p1, p2

    move-object v5, p3

    move-object v0, p4

    .line 588
    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public static equalBundles(Landroid/os/Bundle;Landroid/os/Bundle;)Z
    .registers 4

    if-eqz p0, :cond_1e

    if-eqz p1, :cond_1e

    .line 53
    invoke-virtual {p0}, Landroid/os/Bundle;->size()I

    move-result v0

    invoke-virtual {p1}, Landroid/os/Bundle;->size()I

    move-result v1

    if-ne v0, v1, :cond_1e

    invoke-virtual {p0}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p1}, Landroid/os/Bundle;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_1e

    const/4 p0, 0x1

    return p0

    :cond_1e
    const/4 p0, 0x0

    return p0
.end method

.method public static equalsRectF(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z
    .registers 4

    .line 629
    iget v0, p0, Landroid/graphics/RectF;->left:F

    iget v1, p1, Landroid/graphics/RectF;->left:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_22

    iget v0, p0, Landroid/graphics/RectF;->top:F

    iget v1, p1, Landroid/graphics/RectF;->top:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_22

    iget v0, p0, Landroid/graphics/RectF;->right:F

    iget v1, p1, Landroid/graphics/RectF;->right:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_22

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    cmpl-float p0, p0, p1

    if-nez p0, :cond_22

    const/4 p0, 0x1

    return p0

    :cond_22
    const/4 p0, 0x0

    return p0
.end method

.method public static findExtremaCubicCurve(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)Ljava/util/ArrayList;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            "Landroid/graphics/PointF;",
            ")",
            "Ljava/util/ArrayList<",
            "Landroid/graphics/PointF;",
            ">;"
        }
    .end annotation

    .line 873
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 874
    iget v1, p0, Landroid/graphics/PointF;->x:F

    neg-float v1, v1

    iget v2, p1, Landroid/graphics/PointF;->x:F

    const/high16 v3, 0x40400000    # 3.0f

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p2, Landroid/graphics/PointF;->x:F

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget v2, p3, Landroid/graphics/PointF;->x:F

    add-float/2addr v1, v2

    mul-float/2addr v1, v3

    iget v2, p0, Landroid/graphics/PointF;->x:F

    iget v4, p1, Landroid/graphics/PointF;->x:F

    const/high16 v5, 0x40000000    # 2.0f

    mul-float/2addr v4, v5

    sub-float/2addr v2, v4

    iget v4, p2, Landroid/graphics/PointF;->x:F

    add-float/2addr v2, v4

    const/high16 v4, 0x40c00000    # 6.0f

    mul-float/2addr v2, v4

    iget v6, p1, Landroid/graphics/PointF;->x:F

    iget v7, p0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v6, v7

    mul-float/2addr v6, v3

    invoke-static {v1, v2, v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->solveQuadratic(FFF)[F

    move-result-object v1

    .line 875
    array-length v2, v1

    const/4 v6, 0x0

    move v7, v6

    :goto_31
    const/4 v8, 0x4

    const/high16 v9, 0x3f800000    # 1.0f

    const/4 v10, 0x0

    if-ge v7, v2, :cond_4b

    aget v11, v1, v7

    invoke-static {v11, v10, v9, v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->inRange(FFFZ)Z

    move-result v9

    if-eqz v9, :cond_48

    invoke-static {p0, p1, p2, p3, v11}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getPointOnCurve(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)[Landroid/graphics/PointF;

    move-result-object v9

    aget-object v8, v9, v8

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_48
    add-int/lit8 v7, v7, 0x1

    goto :goto_31

    .line 876
    :cond_4b
    iget v1, p0, Landroid/graphics/PointF;->y:F

    neg-float v1, v1

    iget v2, p1, Landroid/graphics/PointF;->y:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    iget v2, p2, Landroid/graphics/PointF;->y:F

    mul-float/2addr v2, v3

    sub-float/2addr v1, v2

    iget v2, p3, Landroid/graphics/PointF;->y:F

    add-float/2addr v1, v2

    mul-float/2addr v1, v3

    iget v2, p0, Landroid/graphics/PointF;->y:F

    iget v7, p1, Landroid/graphics/PointF;->y:F

    mul-float/2addr v7, v5

    sub-float/2addr v2, v7

    iget v5, p2, Landroid/graphics/PointF;->y:F

    add-float/2addr v2, v5

    mul-float/2addr v2, v4

    iget v4, p1, Landroid/graphics/PointF;->y:F

    iget v5, p0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v4, v5

    mul-float/2addr v4, v3

    invoke-static {v1, v2, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->solveQuadratic(FFF)[F

    move-result-object v1

    .line 877
    array-length v2, v1

    move v3, v6

    :goto_70
    if-ge v3, v2, :cond_86

    aget v4, v1, v3

    invoke-static {v4, v10, v9, v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->inRange(FFFZ)Z

    move-result v5

    if-eqz v5, :cond_83

    invoke-static {p0, p1, p2, p3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getPointOnCurve(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)[Landroid/graphics/PointF;

    move-result-object v4

    aget-object v4, v4, v8

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_83
    add-int/lit8 v3, v3, 0x1

    goto :goto_70

    :cond_86
    return-object v0
.end method

.method public static fitTextInRect(Ljava/lang/String;Landroid/graphics/Paint;Landroid/graphics/Rect;)Landroid/graphics/Rect;
    .registers 7

    .line 106
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 107
    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 108
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {p1, p0, v2, v1, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 109
    :goto_15
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Rect;->width()I

    move-result v3

    if-gt v1, v3, :cond_2b

    invoke-virtual {v0}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result v3

    if-le v1, v3, :cond_2a

    goto :goto_2b

    :cond_2a
    return-object v0

    .line 110
    :cond_2b
    :goto_2b
    invoke-virtual {p1}, Landroid/graphics/Paint;->getTextSize()F

    move-result v1

    const/high16 v3, 0x3f800000    # 1.0f

    sub-float/2addr v1, v3

    invoke-virtual {p1, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 111
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, p0, v2, v1, v0}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    goto :goto_15
.end method

.method public static flipPortion(Landroid/graphics/RectF;ZZ)V
    .registers 6

    const/high16 v0, 0x42c80000    # 100.0f

    if-eqz p1, :cond_9

    .line 805
    iget v1, p0, Landroid/graphics/RectF;->right:F

    sub-float v1, v0, v1

    goto :goto_b

    :cond_9
    iget v1, p0, Landroid/graphics/RectF;->left:F

    :goto_b
    if-eqz p2, :cond_12

    .line 806
    iget v2, p0, Landroid/graphics/RectF;->bottom:F

    sub-float v2, v0, v2

    goto :goto_14

    :cond_12
    iget v2, p0, Landroid/graphics/RectF;->top:F

    :goto_14
    if-eqz p1, :cond_1b

    .line 807
    iget p1, p0, Landroid/graphics/RectF;->left:F

    sub-float p1, v0, p1

    goto :goto_1d

    :cond_1b
    iget p1, p0, Landroid/graphics/RectF;->right:F

    :goto_1d
    if-eqz p2, :cond_23

    .line 808
    iget p2, p0, Landroid/graphics/RectF;->top:F

    sub-float/2addr v0, p2

    goto :goto_25

    :cond_23
    iget v0, p0, Landroid/graphics/RectF;->bottom:F

    .line 805
    :goto_25
    invoke-virtual {p0, v1, v2, p1, v0}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method public static floorConvert(F)I
    .registers 3

    float-to-double v0, p0

    .line 119
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p0, v0

    return p0
.end method

.method public static fromHex(Ljava/lang/String;)I
    .registers 1

    .line 349
    invoke-static {p0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p0

    return p0
.end method

.method public static generateName(Ljava/lang/String;)Ljava/lang/String;
    .registers 2

    .line 352
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p0, 0x4

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getRandomString(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getAngleThreePoints(FFFFFF)F
    .registers 8

    sub-float/2addr p1, p3

    float-to-double v0, p1

    sub-float/2addr p0, p2

    float-to-double p0, p0

    .line 948
    invoke-static {v0, v1, p0, p1}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p0

    sub-float/2addr p5, p3

    float-to-double v0, p5

    sub-float/2addr p4, p2

    float-to-double p2, p4

    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide p2

    sub-double/2addr p0, p2

    invoke-static {p0, p1}, Ljava/lang/Math;->toDegrees(D)D

    move-result-wide p0

    double-to-float p0, p0

    return p0
.end method

.method public static getBitmapFromPath(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 313
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    .line 314
    iput p1, v0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 315
    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    return-object p0
.end method

.method public static getCacheFile(Ljava/lang/String;Landroid/content/Context;)Ljava/io/File;
    .registers 6

    .line 376
    const-string v0, "Test"

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    .line 377
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, "/.cache"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 379
    :try_start_1f
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z
    :try_end_22
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_22} :catch_23

    goto :goto_39

    :catch_23
    move-exception p1

    .line 382
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mylog getCacheFile mkdirs exc "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 384
    :goto_39
    new-instance p1, Ljava/io/File;

    const-string v2, ".nomedia"

    invoke-direct {p1, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 386
    :try_start_40
    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    .line 387
    const-string p1, "mylog getCacheFile noMediaFile OK"

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_40 .. :try_end_48} :catch_49

    goto :goto_62

    :catch_49
    move-exception p1

    .line 389
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 390
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mylog getCacheFile noMediaFile exc "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 392
    :goto_62
    new-instance p1, Ljava/io/File;

    invoke-direct {p1, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 394
    :try_start_67
    invoke-virtual {p1}, Ljava/io/File;->createNewFile()Z

    .line 395
    const-string p0, "mylog getCacheFile returned OK"

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_67 .. :try_end_6f} :catch_70

    goto :goto_86

    :catch_70
    move-exception p0

    .line 397
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "mylog getCacheFile returned exc "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    :goto_86
    return-object p1
.end method

.method public static getContrastColor(I)I
    .registers 4

    .line 725
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    if-nez v0, :cond_b

    const/4 p0, 0x0

    invoke-static {p0, p0, p0}, Landroid/graphics/Color;->rgb(III)I

    move-result p0

    .line 726
    :cond_b
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    .line 727
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    .line 728
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float v0, v0

    const v2, 0x3e991687    # 0.299f

    mul-float/2addr v0, v2

    int-to-float v1, v1

    const v2, 0x3f1645a2    # 0.587f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    int-to-float p0, p0

    const v1, 0x3de978d5    # 0.114f

    mul-float/2addr p0, v1

    add-float/2addr v0, p0

    const/high16 p0, 0x433a0000    # 186.0f

    cmpl-float p0, v0, p0

    if-lez p0, :cond_32

    const p0, -0xbbbbbc

    return p0

    :cond_32
    const/4 p0, -0x1

    return p0
.end method

.method public static getDimensionsFromAssets(Ljava/lang/String;Landroid/content/Context;)[I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 289
    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    .line 290
    invoke-virtual {p1, p0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 291
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x1

    .line 292
    iput-boolean v0, p1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v0, 0x0

    .line 293
    invoke-static {p0, v0, p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 294
    iget p0, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 295
    iget p1, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 296
    filled-new-array {p0, p1}, [I

    move-result-object p0

    return-object p0
.end method

.method static getDimensionsFromFile(Ljava/lang/String;)[I
    .registers 4

    const/4 v0, 0x0

    .line 270
    :try_start_1
    new-instance v1, Ljava/io/FileInputStream;

    new-instance v2, Ljava/io/File;

    invoke-direct {v2, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v1, v2}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 271
    new-instance p0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v2, 0x1

    .line 272
    iput-boolean v2, p0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v2, 0x0

    .line 274
    invoke-static {v1, v2, p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 275
    iget v1, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I
    :try_end_19
    .catch Ljava/io/FileNotFoundException; {:try_start_1 .. :try_end_19} :catch_1e

    .line 276
    :try_start_19
    iget v0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I
    :try_end_1b
    .catch Ljava/io/FileNotFoundException; {:try_start_19 .. :try_end_1b} :catch_1c

    goto :goto_23

    :catch_1c
    move-exception p0

    goto :goto_20

    :catch_1e
    move-exception p0

    move v1, v0

    .line 279
    :goto_20
    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    .line 283
    :goto_23
    filled-new-array {v1, v0}, [I

    move-result-object p0

    return-object p0
.end method

.method public static getDimensionsFromPath(Ljava/lang/String;)[I
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 301
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 302
    iput-boolean v1, v0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    .line 303
    invoke-static {p0, v0}, Landroid/graphics/BitmapFactory;->decodeFile(Ljava/lang/String;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 304
    iget p0, v0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 305
    iget v0, v0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 306
    filled-new-array {p0, v0}, [I

    move-result-object p0

    return-object p0
.end method

.method public static getFileExtension(Ljava/io/File;)Ljava/lang/String;
    .registers 1

    .line 168
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 169
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getFileExtension(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 152
    const-string v0, ""

    :try_start_2
    const-string v1, "."

    invoke-virtual {p0, v1}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_1b

    add-int/lit8 v1, v1, 0x1

    .line 153
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1b

    .line 154
    invoke-virtual {p0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p0
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_1a} :catch_1b

    return-object p0

    :catch_1b
    :cond_1b
    return-object v0
.end method

.method public static getFileNameNoExtension(Ljava/io/File;)Ljava/lang/String;
    .registers 1

    .line 163
    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    .line 164
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileNameNoExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getFileNameNoExtension(Ljava/lang/String;)Ljava/lang/String;
    .registers 5

    .line 137
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 140
    :goto_6
    :try_start_6
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v2

    if-ge v1, v2, :cond_1e

    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    const/16 v3, 0x2e

    if-eq v2, v3, :cond_1e

    .line 141
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;
    :try_end_1b
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_1b} :catch_23

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 147
    :cond_1e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 145
    :catch_23
    const-string p0, ""

    return-object p0
.end method

.method public static getFileOnStorage(Ljava/lang/String;)Ljava/io/File;
    .registers 3

    .line 402
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    .line 403
    new-instance v1, Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 404
    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    .line 406
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 408
    :try_start_15
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_18} :catch_18

    :catch_18
    return-object v0
.end method

.method public static getInSampleAssetFromFile(Landroid/content/Context;Ljava/lang/String;II)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 421
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    .line 427
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 428
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x1

    .line 429
    iput-boolean v0, p1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v0, 0x0

    .line 430
    invoke-static {p0, v0, p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 431
    iget v0, p1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 432
    iget p1, p1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 436
    invoke-static {v0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result p1

    .line 437
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return p1
.end method

.method public static getInSampleFromFile(Ljava/lang/String;II)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 322
    new-instance v0, Ljava/io/FileInputStream;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 323
    new-instance p0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x1

    .line 324
    iput-boolean v1, p0, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    const/4 v1, 0x0

    .line 325
    invoke-static {v0, v1, p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    .line 326
    iget v1, p0, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    .line 327
    iget p0, p0, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    .line 331
    invoke-static {v1, p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result p0

    .line 332
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return p0
.end method

.method public static getInSampleFromPath(Ljava/lang/String;Landroid/content/Context;II)I
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 309
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object p0

    const/4 p1, 0x0

    .line 310
    aget p1, p0, p1

    const/4 v0, 0x1

    aget p0, p0, v0

    invoke-static {p1, p0, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result p0

    return p0
.end method

.method public static getInSampleSize(IIII)I
    .registers 4

    .line 372
    invoke-static {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->imgContainerScaleFactor(IIII)F

    move-result p0

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->NearestPowerOf2LessThan32(F)I

    move-result p0

    return p0
.end method

.method public static getPointOnCurve(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)[Landroid/graphics/PointF;
    .registers 7

    .line 863
    invoke-static {p0, p1, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p0

    .line 864
    invoke-static {p1, p2, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p1

    .line 865
    invoke-static {p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p2

    .line 866
    invoke-static {p0, p1, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p3

    .line 867
    invoke-static {p1, p2, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p1

    .line 868
    invoke-static {p3, p1, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;

    move-result-object p4

    const/4 v0, 0x5

    .line 869
    new-array v0, v0, [Landroid/graphics/PointF;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const/4 p0, 0x1

    aput-object p2, v0, p0

    const/4 p0, 0x2

    aput-object p3, v0, p0

    const/4 p0, 0x3

    aput-object p1, v0, p0

    const/4 p0, 0x4

    aput-object p4, v0, p0

    return-object v0
.end method

.method public static getRandomString(I)Ljava/lang/String;
    .registers 5

    .line 343
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_6
    if-ge v1, p0, :cond_1c

    .line 345
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rnd:Ljava/security/SecureRandom;

    sget v3, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->abLength:I

    invoke-virtual {v2, v3}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v2

    const-string v3, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 346
    :cond_1c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static getRectFromCircle(FFF)Landroid/graphics/RectF;
    .registers 6

    .line 603
    new-instance v0, Landroid/graphics/RectF;

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr p2, v1

    sub-float v1, p0, p2

    sub-float v2, p1, p2

    add-float/2addr p0, p2

    add-float/2addr p1, p2

    invoke-direct {v0, v1, v2, p0, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object v0
.end method

.method public static varargs getSelected(FFFLandroid/graphics/PointF;[Landroid/graphics/PointF;)Landroid/graphics/PointF;
    .registers 9

    .line 252
    array-length v0, p4

    const/4 v1, 0x0

    :goto_2
    if-ge v1, v0, :cond_12

    aget-object v2, p4, v1

    .line 253
    invoke-static {v2, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(Landroid/graphics/PointF;FF)F

    move-result v3

    cmpg-float v3, v3, p2

    if-gez v3, :cond_f

    return-object v2

    :cond_f
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_12
    return-object p3
.end method

.method public static growRectBounded(Landroid/graphics/Rect;Landroid/graphics/Rect;I)V
    .registers 5

    .line 355
    iget v0, p0, Landroid/graphics/Rect;->left:I

    sub-int/2addr v0, p2

    iget v1, p1, Landroid/graphics/Rect;->left:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Landroid/graphics/Rect;->left:I

    .line 356
    iget v0, p0, Landroid/graphics/Rect;->top:I

    sub-int/2addr v0, p2

    iget v1, p1, Landroid/graphics/Rect;->top:I

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Landroid/graphics/Rect;->top:I

    .line 357
    iget v0, p0, Landroid/graphics/Rect;->right:I

    add-int/2addr v0, p2

    iget v1, p1, Landroid/graphics/Rect;->right:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Landroid/graphics/Rect;->right:I

    .line 358
    iget v0, p0, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v0, p2

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    iput p1, p0, Landroid/graphics/Rect;->bottom:I

    return-void
.end method

.method public static imgContainerScaleFactor(IIII)F
    .registers 4

    int-to-float p0, p0

    int-to-float p2, p2

    div-float/2addr p0, p2

    int-to-float p1, p1

    int-to-float p2, p3

    div-float/2addr p1, p2

    .line 367
    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const/high16 p1, 0x3f800000    # 1.0f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method public static inRange(FFFZ)Z
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    cmpl-float p1, p0, p1

    if-eqz p3, :cond_e

    if-ltz p1, :cond_d

    cmpg-float p0, p0, p2

    if-gtz p0, :cond_d

    return v0

    :cond_d
    return v1

    :cond_e
    if-lez p1, :cond_15

    cmpg-float p0, p0, p2

    if-gez p0, :cond_15

    return v0

    :cond_15
    return v1
.end method

.method public static intersect(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)Z
    .registers 6

    .line 493
    invoke-static {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->orientation(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)I

    move-result v0

    .line 494
    invoke-static {p0, p1, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->orientation(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)I

    move-result v1

    .line 495
    invoke-static {p2, p3, p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->orientation(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)I

    move-result p0

    .line 496
    invoke-static {p2, p3, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->orientation(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)I

    move-result p1

    if-eq v0, v1, :cond_16

    if-eq p0, p1, :cond_16

    const/4 p0, 0x1

    return p0

    :cond_16
    const/4 p0, 0x0

    return p0
.end method

.method public static invertColor(I)I
    .registers 4

    .line 894
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    rsub-int v1, v1, 0xff

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    rsub-int v2, v2, 0xff

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    rsub-int p0, p0, 0xff

    invoke-static {v0, v1, v2, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static invertPath(Landroid/graphics/Path;FFFF)Landroid/graphics/Path;
    .registers 6

    .line 779
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {v0, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->invertPath(Ljava/util/ArrayList;FFFF)Landroid/graphics/Path;

    move-result-object p0

    return-object p0
.end method

.method public static invertPath(Ljava/util/ArrayList;FFFF)Landroid/graphics/Path;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroid/graphics/Path;",
            ">;FFFF)",
            "Landroid/graphics/Path;"
        }
    .end annotation

    .line 782
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 783
    sget-object v1, Landroid/graphics/Path$FillType;->EVEN_ODD:Landroid/graphics/Path$FillType;

    invoke-virtual {v0, v1}, Landroid/graphics/Path;->setFillType(Landroid/graphics/Path$FillType;)V

    .line 784
    invoke-virtual {p0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_e
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1e

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Path;

    .line 785
    invoke-virtual {v0, v1}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    goto :goto_e

    :cond_1e
    const/4 p0, 0x1

    int-to-float p0, p0

    sub-float v1, p1, p0

    sub-float v2, p2, p0

    add-float v3, p3, p0

    add-float v4, p4, p0

    .line 788
    sget-object v5, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Path;->addRect(FFFFLandroid/graphics/Path$Direction;)V

    return-object v0
.end method

.method public static isDarkColor(I)Z
    .registers 4

    .line 719
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    .line 720
    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    .line 721
    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    int-to-float v0, v0

    const v2, 0x3e991687    # 0.299f

    mul-float/2addr v0, v2

    int-to-float v1, v1

    const v2, 0x3f1645a2    # 0.587f

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    int-to-float p0, p0

    const v1, 0x3de978d5    # 0.114f

    mul-float/2addr p0, v1

    add-float/2addr v0, p0

    const/high16 p0, 0x433a0000    # 186.0f

    cmpg-float p0, v0, p0

    if-gez p0, :cond_25

    const/4 p0, 0x1

    return p0

    :cond_25
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidImage(Landroid/graphics/Bitmap;)Z
    .registers 2

    if-eqz p0, :cond_10

    .line 607
    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    if-lez v0, :cond_10

    invoke-virtual {p0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result p0

    if-lez p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidRect(Landroid/graphics/Rect;)Z
    .registers 3

    if-eqz p0, :cond_10

    .line 415
    iget v0, p0, Landroid/graphics/Rect;->left:I

    iget v1, p0, Landroid/graphics/Rect;->right:I

    if-ge v0, v1, :cond_10

    iget v0, p0, Landroid/graphics/Rect;->top:I

    iget p0, p0, Landroid/graphics/Rect;->bottom:I

    if-ge v0, p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public static isValidRect(Landroid/graphics/RectF;)Z
    .registers 3

    if-eqz p0, :cond_14

    .line 418
    iget v0, p0, Landroid/graphics/RectF;->left:F

    iget v1, p0, Landroid/graphics/RectF;->right:F

    cmpg-float v0, v0, v1

    if-gez v0, :cond_14

    iget v0, p0, Landroid/graphics/RectF;->top:F

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    cmpg-float p0, v0, p0

    if-gez p0, :cond_14

    const/4 p0, 0x1

    return p0

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public static loadBitmap(Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 233
    new-instance v0, Ljava/io/FileInputStream;

    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {v0, v1}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    .line 234
    new-instance p0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v1, 0x2

    if-lt p1, v1, :cond_14

    .line 236
    iput p1, p0, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    :cond_14
    const/4 p1, 0x0

    .line 238
    invoke-static {v0, p1, p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p0

    .line 239
    invoke-virtual {v0}, Ljava/io/FileInputStream;->close()V

    return-object p0
.end method

.method public static loadBitmapFromAsset(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 212
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    .line 217
    invoke-virtual {p0, p1}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    .line 218
    new-instance p1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {p1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v0, 0x2

    if-lt p2, v0, :cond_12

    .line 220
    iput p2, p1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    :cond_12
    const/4 p2, 0x0

    .line 221
    invoke-static {p0, p2, p1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p1

    .line 222
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V

    return-object p1
.end method

.method public static max3(III)I
    .registers 3

    if-le p0, p1, :cond_5

    if-le p0, p2, :cond_8

    return p0

    :cond_5
    if-le p1, p2, :cond_8

    return p1

    :cond_8
    return p2
.end method

.method public static maxArr([I)I
    .registers 4

    .line 849
    array-length v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_5

    return v1

    .line 850
    :cond_5
    aget v0, p0, v1

    const/4 v1, 0x1

    .line 851
    :goto_8
    array-length v2, p0

    if-ge v1, v2, :cond_13

    .line 852
    aget v2, p0, v1

    if-le v2, v0, :cond_10

    move v0, v2

    :cond_10
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_13
    return v0
.end method

.method public static varargs maxId([F)I
    .registers 6

    .line 838
    array-length v0, p0

    const/4 v1, 0x0

    if-nez v0, :cond_5

    return v1

    .line 839
    :cond_5
    aget v0, p0, v1

    move v2, v1

    .line 840
    :goto_8
    array-length v3, p0

    if-ge v1, v3, :cond_16

    .line 841
    aget v3, p0, v1

    cmpl-float v4, v3, v0

    if-lez v4, :cond_13

    move v2, v1

    move v0, v3

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_16
    return v2
.end method

.method public static min3Id(FFF)I
    .registers 4

    cmpg-float v0, p0, p1

    if-gez v0, :cond_a

    cmpg-float p0, p0, p2

    if-gez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    cmpg-float p0, p1, p2

    if-gez p0, :cond_10

    const/4 p0, 0x2

    return p0

    :cond_10
    const/4 p0, 0x3

    return p0
.end method

.method public static minOrMax(FFZ)F
    .registers 3

    if-eqz p2, :cond_7

    .line 952
    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    return p0

    :cond_7
    invoke-static {p0, p1}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method public static normalizeAngle(F)I
    .registers 3

    float-to-double v0, p0

    .line 942
    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-int p0, v0

    .line 943
    rem-int/lit16 p0, p0, 0x168

    add-int/lit16 p0, p0, 0x168

    rem-int/lit16 p0, p0, 0x168

    const/16 v0, 0xb4

    if-le p0, v0, :cond_12

    add-int/lit16 p0, p0, -0x168

    :cond_12
    return p0
.end method

.method public static orientation(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)I
    .registers 6

    .line 483
    iget v0, p1, Landroid/graphics/PointF;->y:F

    iget v1, p0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v0, v1

    iget v1, p2, Landroid/graphics/PointF;->x:F

    iget v2, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v2

    mul-float/2addr v0, v1

    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget p0, p0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, p0

    iget p0, p2, Landroid/graphics/PointF;->y:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr p0, p1

    mul-float/2addr v1, p0

    sub-float/2addr v0, v1

    float-to-double p0, v0

    const-wide/16 v0, 0x0

    cmpl-double p0, p0, v0

    if-nez p0, :cond_20

    const/4 p0, 0x0

    return p0

    :cond_20
    if-lez p0, :cond_24

    const/4 p0, 0x1

    return p0

    :cond_24
    const/4 p0, 0x2

    return p0
.end method

.method public static pointAlongSegment(FFFFF)Landroid/graphics/PointF;
    .registers 11

    const/4 v5, 0x0

    move v0, p0

    move v1, p1

    move v2, p2

    move v3, p3

    move v4, p4

    .line 517
    invoke-static/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(FFFFFF)Landroid/graphics/PointF;

    move-result-object p0

    return-object p0
.end method

.method public static pointAlongSegment(FFFFFF)Landroid/graphics/PointF;
    .registers 9

    .line 523
    invoke-static {p5}, Ljava/lang/Math;->abs(F)F

    move-result p5

    .line 524
    new-instance v0, Landroid/graphics/PointF;

    sub-float/2addr p2, p0

    sub-float/2addr p3, p1

    invoke-direct {v0, p2, p3}, Landroid/graphics/PointF;-><init>(FF)V

    .line 525
    new-instance p2, Landroid/graphics/PointF;

    iget p3, v0, Landroid/graphics/PointF;->x:F

    mul-float/2addr p3, p4

    add-float/2addr p0, p3

    iget p3, v0, Landroid/graphics/PointF;->y:F

    mul-float/2addr p3, p4

    add-float/2addr p1, p3

    invoke-direct {p2, p0, p1}, Landroid/graphics/PointF;-><init>(FF)V

    .line 527
    iget p0, v0, Landroid/graphics/PointF;->x:F

    const/4 p1, 0x0

    cmpl-float p0, p0, p1

    if-eqz p0, :cond_36

    .line 528
    iget p0, v0, Landroid/graphics/PointF;->y:F

    iget p1, v0, Landroid/graphics/PointF;->x:F

    div-float/2addr p0, p1

    float-to-double p3, p5

    const/high16 p1, 0x3f800000    # 1.0f

    mul-float p5, p0, p0

    add-float/2addr p5, p1

    float-to-double v1, p5

    .line 529
    invoke-static {v1, v2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v1

    div-double/2addr p3, v1

    double-to-float p1, p3

    mul-float/2addr p0, p1

    .line 530
    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p5

    .line 532
    :cond_36
    iget p0, v0, Landroid/graphics/PointF;->x:F

    invoke-static {p0}, Ljava/lang/Math;->signum(F)F

    move-result p0

    mul-float/2addr p0, p1

    iget p1, v0, Landroid/graphics/PointF;->y:F

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p1

    mul-float/2addr p1, p5

    invoke-virtual {p2, p0, p1}, Landroid/graphics/PointF;->offset(FF)V

    return-object p2
.end method

.method public static pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;
    .registers 4

    const/4 v0, 0x0

    .line 514
    invoke-static {p0, p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;FF)Landroid/graphics/PointF;

    move-result-object p0

    return-object p0
.end method

.method public static pointAlongSegment(Landroid/graphics/PointF;Landroid/graphics/PointF;FF)Landroid/graphics/PointF;
    .registers 10

    .line 520
    iget v0, p0, Landroid/graphics/PointF;->x:F

    iget v1, p0, Landroid/graphics/PointF;->y:F

    iget v2, p1, Landroid/graphics/PointF;->x:F

    iget v3, p1, Landroid/graphics/PointF;->y:F

    move v4, p2

    move v5, p3

    invoke-static/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pointAlongSegment(FFFFFF)Landroid/graphics/PointF;

    move-result-object p0

    return-object p0
.end method

.method public static putEmptyFileHere(Ljava/io/File;Ljava/lang/String;)V
    .registers 3

    if-eqz p0, :cond_1b

    .line 445
    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1b

    .line 446
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 449
    :try_start_13
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_16
    .catch Ljava/io/IOException; {:try_start_13 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception p0

    .line 451
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1b
    return-void
.end method

.method public static putNoMediaHere(Ljava/io/File;)V
    .registers 3

    if-eqz p0, :cond_1d

    .line 456
    invoke-virtual {p0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_1d

    invoke-virtual {p0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_1d

    .line 457
    new-instance v0, Ljava/io/File;

    const-string v1, ".nomedia"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 460
    :try_start_15
    invoke-virtual {v0}, Ljava/io/File;->createNewFile()Z
    :try_end_18
    .catch Ljava/io/IOException; {:try_start_15 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception p0

    .line 462
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    :cond_1d
    return-void
.end method

.method public static pxToDp(I)F
    .registers 2

    int-to-float p0, p0

    .line 249
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr p0, v0

    return p0
.end method

.method public static rectFToArr(Landroid/graphics/RectF;)Ljava/util/ArrayList;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/graphics/RectF;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    if-nez p0, :cond_8

    .line 765
    new-instance p0, Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-object p0

    .line 766
    :cond_8
    new-instance v0, Ljava/util/ArrayList;

    iget v1, p0, Landroid/graphics/RectF;->left:F

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    iget v2, p0, Landroid/graphics/RectF;->top:F

    invoke-static {v2}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Landroid/graphics/RectF;->right:F

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    iget p0, p0, Landroid/graphics/RectF;->bottom:F

    invoke-static {p0}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object p0

    filled-new-array {v1, v2, v3, p0}, [Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-direct {v0, p0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    return-object v0
.end method

.method public static returnAvailableFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;
    .registers 6

    .line 714
    const-string v0, ""

    const/4 v1, 0x0

    .line 715
    :goto_3
    new-instance v2, Ljava/io/File;

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->suffixifyFileName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, p0, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_19

    add-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    goto :goto_3

    .line 716
    :cond_19
    new-instance v1, Ljava/io/File;

    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->suffixifyFileName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p0, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v1
.end method

.method public static rotateAroundDegrees(Landroid/graphics/PointF;Landroid/graphics/PointF;F)Landroid/graphics/PointF;
    .registers 5

    float-to-double v0, p2

    .line 562
    invoke-static {v0, v1}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v0

    invoke-static {p0, p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->rotateAroundRadians(Landroid/graphics/PointF;Landroid/graphics/PointF;D)Landroid/graphics/PointF;

    move-result-object p0

    return-object p0
.end method

.method public static rotateAroundFloat(FFFFI[F)V
    .registers 21

    move/from16 v0, p4

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_b

    .line 549
    aput p0, p5, v2

    .line 550
    aput p1, p5, v1

    return-void

    :cond_b
    sub-float v3, p0, p2

    sub-float v4, p1, p3

    int-to-double v5, v0

    .line 554
    invoke-static {v5, v6}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v5

    .line 555
    invoke-static {v5, v6}, Ljava/lang/Math;->cos(D)D

    move-result-wide v7

    .line 556
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    float-to-double v9, v3

    mul-double v11, v9, v7

    float-to-double v3, v4

    mul-double v13, v3, v5

    sub-double/2addr v11, v13

    double-to-float v0, v11

    add-float v0, v0, p2

    .line 557
    aput v0, p5, v2

    mul-double/2addr v9, v5

    mul-double/2addr v3, v7

    add-double/2addr v9, v3

    double-to-float v0, v9

    add-float v0, v0, p3

    .line 558
    aput v0, p5, v1

    return-void
.end method

.method public static rotateAroundRadians(Landroid/graphics/PointF;Landroid/graphics/PointF;D)Landroid/graphics/PointF;
    .registers 11

    .line 566
    new-instance v0, Landroid/graphics/PointF;

    iget v1, p0, Landroid/graphics/PointF;->x:F

    iget p0, p0, Landroid/graphics/PointF;->y:F

    invoke-direct {v0, v1, p0}, Landroid/graphics/PointF;-><init>(FF)V

    .line 567
    iget p0, p1, Landroid/graphics/PointF;->x:F

    neg-float p0, p0

    iget v1, p1, Landroid/graphics/PointF;->y:F

    neg-float v1, v1

    invoke-virtual {v0, p0, v1}, Landroid/graphics/PointF;->offset(FF)V

    .line 568
    invoke-static {p2, p3}, Ljava/lang/Math;->cos(D)D

    move-result-wide v1

    .line 569
    invoke-static {p2, p3}, Ljava/lang/Math;->sin(D)D

    move-result-wide p2

    .line 570
    iget p0, v0, Landroid/graphics/PointF;->x:F

    float-to-double v3, p0

    mul-double/2addr v3, v1

    iget p0, v0, Landroid/graphics/PointF;->y:F

    float-to-double v5, p0

    mul-double/2addr v5, p2

    sub-double/2addr v3, v5

    double-to-float p0, v3

    iget v3, v0, Landroid/graphics/PointF;->x:F

    float-to-double v3, v3

    mul-double/2addr v3, p2

    iget p2, v0, Landroid/graphics/PointF;->y:F

    float-to-double p2, p2

    mul-double/2addr p2, v1

    add-double/2addr v3, p2

    double-to-float p2, v3

    invoke-virtual {v0, p0, p2}, Landroid/graphics/PointF;->set(FF)V

    .line 571
    iget p0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, p0, p1}, Landroid/graphics/PointF;->offset(FF)V

    return-object v0
.end method

.method public static rotateRect(Landroid/graphics/RectF;I)Landroid/graphics/RectF;
    .registers 5

    .line 830
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p0}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 831
    new-instance v1, Landroid/graphics/Matrix;

    invoke-direct {v1}, Landroid/graphics/Matrix;-><init>()V

    int-to-float p1, p1

    .line 832
    invoke-virtual {p0}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    invoke-virtual {p0}, Landroid/graphics/RectF;->centerY()F

    move-result p0

    invoke-virtual {v1, p1, v2, p0}, Landroid/graphics/Matrix;->setRotate(FFF)V

    .line 833
    invoke-virtual {v1, v0}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    return-object v0
.end method

.method public static sampleSegment(FFFF[F)V
    .registers 8

    .line 931
    array-length v0, p4

    int-to-float v0, v0

    cmpl-float v1, p0, p2

    if-gez v1, :cond_31

    .line 933
    array-length v1, p4

    const/4 v2, 0x2

    if-lt v1, v2, :cond_29

    sub-float v1, p0, p2

    .line 934
    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    sub-float/2addr v0, v2

    div-float/2addr v1, v0

    sub-float/2addr p3, p1

    sub-float/2addr p2, p0

    div-float/2addr p3, p2

    mul-float p2, p3, p0

    sub-float/2addr p1, p2

    const/4 p2, 0x0

    .line 937
    :goto_1b
    array-length v0, p4

    if-ge p2, v0, :cond_28

    int-to-float v0, p2

    mul-float/2addr v0, v1

    add-float/2addr v0, p0

    mul-float/2addr v0, p3

    add-float/2addr v0, p1

    .line 938
    aput v0, p4, p2

    add-int/lit8 p2, p2, 0x1

    goto :goto_1b

    :cond_28
    return-void

    .line 933
    :cond_29
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "dest length must be >= 2"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 932
    :cond_31
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "x0 must be < x1"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static saveDebugBitmap(Landroid/graphics/Bitmap;Ljava/lang/String;)V
    .registers 5

    .line 592
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    sget-object v2, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 595
    :try_start_21
    new-instance p1, Ljava/io/FileOutputStream;

    invoke-direct {p1, v0}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 596
    sget-object v0, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    const/16 v1, 0x64

    invoke-virtual {p0, v0, v1, p1}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z
    :try_end_2d
    .catch Ljava/io/FileNotFoundException; {:try_start_21 .. :try_end_2d} :catch_2e

    return-void

    :catch_2e
    move-exception p0

    .line 598
    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    return-void
.end method

.method public static saveFile(Landroid/graphics/Bitmap;Ljava/io/File;I)V
    .registers 5

    .line 194
    :try_start_0
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/4 p1, 0x1

    const/16 v1, 0x64

    if-ne p2, p1, :cond_10

    .line 196
    sget-object p1, Landroid/graphics/Bitmap$CompressFormat;->PNG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p0, p1, v1, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    goto :goto_18

    :cond_10
    const/4 p1, 0x2

    if-ne p2, p1, :cond_18

    .line 199
    sget-object p1, Landroid/graphics/Bitmap$CompressFormat;->JPEG:Landroid/graphics/Bitmap$CompressFormat;

    invoke-virtual {p0, p1, v1, v0}, Landroid/graphics/Bitmap;->compress(Landroid/graphics/Bitmap$CompressFormat;ILjava/io/OutputStream;)Z

    .line 201
    :cond_18
    :goto_18
    invoke-virtual {v0}, Ljava/io/FileOutputStream;->close()V
    :try_end_1b
    .catch Ljava/io/FileNotFoundException; {:try_start_0 .. :try_end_1b} :catch_21
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_1b} :catch_1c

    return-void

    :catch_1c
    move-exception p0

    .line 207
    invoke-virtual {p0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_25

    :catch_21
    move-exception p0

    .line 204
    invoke-virtual {p0}, Ljava/io/FileNotFoundException;->printStackTrace()V

    :goto_25
    return-void
.end method

.method public static shuffleJsonArray(Lorg/json/JSONArray;)Lorg/json/JSONArray;
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/json/JSONException;
        }
    .end annotation

    .line 468
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 469
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/util/Random;->setSeed(J)V

    .line 470
    invoke-virtual {p0}, Lorg/json/JSONArray;->length()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_12
    if-ltz v1, :cond_2b

    add-int/lit8 v2, v1, 0x1

    .line 472
    invoke-virtual {v0, v2}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    .line 474
    invoke-virtual {p0, v2}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v3

    .line 475
    invoke-virtual {p0, v1}, Lorg/json/JSONArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-virtual {p0, v2, v4}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    .line 476
    invoke-virtual {p0, v1, v3}, Lorg/json/JSONArray;->put(ILjava/lang/Object;)Lorg/json/JSONArray;

    add-int/lit8 v1, v1, -0x1

    goto :goto_12

    :cond_2b
    return-object p0
.end method

.method public static solveQuadratic(FFF)[F
    .registers 12

    mul-float v0, p1, p1

    const/high16 v1, 0x40800000    # 4.0f

    mul-float/2addr v1, p0

    mul-float/2addr v1, p2

    sub-float/2addr v0, v1

    const/4 v1, 0x0

    cmpl-float v2, p0, v1

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-nez v2, :cond_1c

    cmpl-float p0, p1, v1

    if-eqz p0, :cond_19

    .line 883
    new-array p0, v3, [F

    neg-float p2, p2

    div-float/2addr p2, p1

    aput p2, p0, v4

    return-object p0

    :cond_19
    new-array p0, v4, [F

    return-object p0

    :cond_1c
    cmpg-float p2, v0, v1

    if-gez p2, :cond_23

    .line 884
    new-array p0, v4, [F

    return-object p0

    :cond_23
    cmpl-float p2, v0, v1

    const/high16 v1, 0x40000000    # 2.0f

    if-nez p2, :cond_31

    neg-float p1, p1

    mul-float/2addr p0, v1

    div-float/2addr p1, p0

    .line 885
    new-array p0, v3, [F

    aput p1, p0, v4

    return-object p0

    :cond_31
    neg-float p1, p1

    float-to-double p1, p1

    float-to-double v5, v0

    .line 886
    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v7

    sub-double v7, p1, v7

    mul-float/2addr p0, v1

    float-to-double v0, p0

    div-double/2addr v7, v0

    double-to-float p0, v7

    invoke-static {v5, v6}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v5

    add-double/2addr p1, v5

    div-double/2addr p1, v0

    double-to-float p1, p1

    const/4 p2, 0x2

    new-array p2, p2, [F

    aput p0, p2, v4

    aput p1, p2, v3

    return-object p2
.end method

.method public static spToPx(I)F
    .registers 3

    int-to-float p0, p0

    .line 260
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x2

    invoke-static {v1, p0, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    return p0
.end method

.method public static strToInt(Ljava/lang/String;I)I
    .registers 2

    .line 57
    :try_start_0
    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return p0

    :catch_5
    return p1
.end method

.method public static stringToBool(Ljava/lang/String;)Z
    .registers 1

    .line 769
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0
.end method

.method public static stringToDirection(Ljava/lang/String;)Landroid/graphics/Path$Direction;
    .registers 1

    .line 774
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_9

    sget-object p0, Landroid/graphics/Path$Direction;->CW:Landroid/graphics/Path$Direction;

    return-object p0

    :cond_9
    sget-object p0, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    return-object p0
.end method

.method public static stripAlpha(I)I
    .registers 4

    .line 130
    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    const/16 v2, 0xff

    invoke-static {v2, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method public static suffixifyFileName(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    .line 710
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 711
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileNameNoExtension(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ""

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_29

    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "."

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_29
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static touchedRectSide(Landroid/graphics/PointF;Landroid/graphics/RectF;I)I
    .registers 6

    .line 622
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    .line 623
    new-instance v1, Landroid/graphics/RectF;

    invoke-direct {v1, p1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    mul-int/lit8 p1, p2, -0x2

    int-to-float p1, p1

    .line 624
    invoke-virtual {v0, p1, p1}, Landroid/graphics/RectF;->inset(FF)V

    const/4 p1, 0x2

    mul-int/2addr p2, p1

    int-to-float p2, p2

    .line 625
    invoke-virtual {v1, p2, p2}, Landroid/graphics/RectF;->inset(FF)V

    .line 626
    iget p2, p0, Landroid/graphics/PointF;->x:F

    iget v2, p0, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, p2, v2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p2

    if-eqz p2, :cond_22

    const/4 p0, -0x1

    return p0

    :cond_22
    iget p2, p0, Landroid/graphics/PointF;->x:F

    iget v2, v0, Landroid/graphics/RectF;->left:F

    cmpl-float p2, p2, v2

    if-ltz p2, :cond_34

    iget p2, p0, Landroid/graphics/PointF;->x:F

    iget v2, v1, Landroid/graphics/RectF;->left:F

    cmpg-float p2, p2, v2

    if-gtz p2, :cond_34

    const/4 p0, 0x0

    return p0

    :cond_34
    iget p2, p0, Landroid/graphics/PointF;->y:F

    iget v2, v0, Landroid/graphics/RectF;->top:F

    cmpl-float p2, p2, v2

    if-ltz p2, :cond_46

    iget p2, p0, Landroid/graphics/PointF;->y:F

    iget v2, v1, Landroid/graphics/RectF;->top:F

    cmpg-float p2, p2, v2

    if-gtz p2, :cond_46

    const/4 p0, 0x1

    return p0

    :cond_46
    iget p2, p0, Landroid/graphics/PointF;->x:F

    iget v2, v1, Landroid/graphics/RectF;->right:F

    cmpl-float p2, p2, v2

    if-ltz p2, :cond_57

    iget p2, p0, Landroid/graphics/PointF;->x:F

    iget v2, v0, Landroid/graphics/RectF;->right:F

    cmpg-float p2, p2, v2

    if-gtz p2, :cond_57

    return p1

    :cond_57
    iget p1, p0, Landroid/graphics/PointF;->y:F

    iget p2, v1, Landroid/graphics/RectF;->bottom:F

    cmpl-float p1, p1, p2

    if-ltz p1, :cond_69

    iget p0, p0, Landroid/graphics/PointF;->y:F

    iget p1, v0, Landroid/graphics/RectF;->bottom:F

    cmpg-float p0, p0, p1

    if-gtz p0, :cond_69

    const/4 p0, 0x3

    return p0

    :cond_69
    const/4 p0, -0x2

    return p0
.end method

.method public static translatePointAlongVector(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;F)V
    .registers 9

    .line 536
    new-instance v0, Landroid/graphics/PointF;

    iget v1, p2, Landroid/graphics/PointF;->x:F

    iget v2, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v2

    iget p2, p2, Landroid/graphics/PointF;->y:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr p2, p1

    invoke-direct {v0, v1, p2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 537
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 539
    iget p2, v0, Landroid/graphics/PointF;->x:F

    const/4 p3, 0x0

    cmpl-float p2, p2, p3

    if-eqz p2, :cond_31

    .line 540
    iget p2, v0, Landroid/graphics/PointF;->y:F

    iget p3, v0, Landroid/graphics/PointF;->x:F

    div-float/2addr p2, p3

    float-to-double v1, p1

    const/high16 p1, 0x3f800000    # 1.0f

    mul-float p3, p2, p2

    add-float/2addr p3, p1

    float-to-double v3, p3

    .line 541
    invoke-static {v3, v4}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v3

    div-double/2addr v1, v3

    double-to-float p3, v1

    mul-float/2addr p2, p3

    .line 542
    invoke-static {p2}, Ljava/lang/Math;->abs(F)F

    move-result p1

    .line 544
    :cond_31
    iget p2, v0, Landroid/graphics/PointF;->x:F

    invoke-static {p2}, Ljava/lang/Math;->signum(F)F

    move-result p2

    mul-float/2addr p2, p3

    iget p3, v0, Landroid/graphics/PointF;->y:F

    invoke-static {p3}, Ljava/lang/Math;->signum(F)F

    move-result p3

    mul-float/2addr p3, p1

    invoke-virtual {p0, p2, p3}, Landroid/graphics/PointF;->offset(FF)V

    return-void
.end method

.method public static unionRects(Landroid/graphics/RectF;Landroid/graphics/RectF;)V
    .registers 6

    if-eqz p0, :cond_4d

    if-eqz p1, :cond_4d

    .line 743
    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result v0

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_16

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_16

    goto :goto_4d

    .line 744
    :cond_16
    invoke-virtual {p0}, Landroid/graphics/RectF;->width()F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_2a

    invoke-virtual {p0}, Landroid/graphics/RectF;->height()F

    move-result v0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_2a

    .line 745
    invoke-virtual {p0, p1}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    return-void

    .line 748
    :cond_2a
    iget v0, p0, Landroid/graphics/RectF;->left:F

    iget v1, p1, Landroid/graphics/RectF;->left:F

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget v1, p0, Landroid/graphics/RectF;->top:F

    iget v2, p1, Landroid/graphics/RectF;->top:F

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    iget v2, p0, Landroid/graphics/RectF;->right:F

    iget v3, p1, Landroid/graphics/RectF;->right:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget v3, p0, Landroid/graphics/RectF;->bottom:F

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-virtual {p0, v0, v1, v2, p1}, Landroid/graphics/RectF;->set(FFFF)V

    :cond_4d
    :goto_4d
    return-void
.end method

.method public static unzipFile(Ljava/io/File;Ljava/io/File;)Z
    .registers 8

    const/4 v0, 0x0

    .line 690
    :try_start_1
    new-instance v1, Ljava/util/zip/ZipInputStream;

    new-instance v2, Ljava/io/BufferedInputStream;

    new-instance v3, Ljava/io/FileInputStream;

    invoke-direct {v3, p0}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/util/zip/ZipInputStream;-><init>(Ljava/io/InputStream;)V

    const/16 p0, 0x800

    .line 693
    new-array p0, p0, [B

    .line 694
    :cond_14
    :goto_14
    invoke-virtual {v1}, Ljava/util/zip/ZipInputStream;->getNextEntry()Ljava/util/zip/ZipEntry;

    move-result-object v2

    if-eqz v2, :cond_53

    .line 695
    new-instance v3, Ljava/io/File;

    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->getName()Ljava/lang/String;

    move-result-object v4

    invoke-direct {v3, p1, v4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 696
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_2b

    move-object v4, v3

    goto :goto_2f

    :cond_2b
    invoke-virtual {v3}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v4

    .line 697
    :goto_2f
    invoke-virtual {v4}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_3c

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    move-result v4

    if-nez v4, :cond_3c

    goto :goto_14

    .line 698
    :cond_3c
    invoke-virtual {v2}, Ljava/util/zip/ZipEntry;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_43

    goto :goto_14

    .line 699
    :cond_43
    new-instance v2, Ljava/io/FileOutputStream;

    invoke-direct {v2, v3}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 700
    :goto_48
    invoke-virtual {v1, p0}, Ljava/util/zip/ZipInputStream;->read([B)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_14

    .line 701
    invoke-virtual {v2, p0, v0, v3}, Ljava/io/FileOutputStream;->write([BII)V
    :try_end_52
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_52} :catch_55

    goto :goto_48

    :cond_53
    const/4 p0, 0x1

    return p0

    :catch_55
    return v0
.end method

.method public static zipFolder(Ljava/lang/String;Ljava/lang/String;)Z
    .registers 10

    const/4 v0, 0x0

    .line 635
    :try_start_1
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, p0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 637
    new-instance p0, Ljava/io/FileOutputStream;

    invoke-direct {p0, p1}, Ljava/io/FileOutputStream;-><init>(Ljava/lang/String;)V

    .line 638
    new-instance p1, Ljava/util/zip/ZipOutputStream;

    new-instance v2, Ljava/io/BufferedOutputStream;

    invoke-direct {v2, p0}, Ljava/io/BufferedOutputStream;-><init>(Ljava/io/OutputStream;)V

    invoke-direct {p1, v2}, Ljava/util/zip/ZipOutputStream;-><init>(Ljava/io/OutputStream;)V

    .line 639
    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p0

    .line 640
    array-length v1, p0

    move v2, v0

    :goto_1b
    if-ge v2, v1, :cond_5d

    aget-object v3, p0, v2

    .line 641
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_31

    .line 642
    invoke-virtual {v3}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-static {p1, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->zipSubFolder(Ljava/util/zip/ZipOutputStream;Ljava/io/File;I)V

    goto :goto_5a

    :cond_31
    const/16 v4, 0x800

    .line 645
    new-array v5, v4, [B

    .line 646
    new-instance v6, Ljava/io/FileInputStream;

    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v7

    invoke-direct {v6, v7}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 647
    new-instance v7, Ljava/io/BufferedInputStream;

    invoke-direct {v7, v6, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 648
    new-instance v6, Ljava/util/zip/ZipEntry;

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v6, v3}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 649
    invoke-virtual {p1, v6}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 651
    :goto_4f
    invoke-virtual {v7, v5, v0, v4}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v3

    const/4 v6, -0x1

    if-eq v3, v6, :cond_5a

    .line 652
    invoke-virtual {p1, v5, v0, v3}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_4f

    :cond_5a
    :goto_5a
    add-int/lit8 v2, v2, 0x1

    goto :goto_1b

    .line 656
    :cond_5d
    invoke-virtual {p1}, Ljava/util/zip/ZipOutputStream;->close()V
    :try_end_60
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_60} :catch_62

    const/4 p0, 0x1

    return p0

    :catch_62
    move-exception p0

    .line 658
    invoke-virtual {p0}, Ljava/lang/Exception;->printStackTrace()V

    return v0
.end method

.method private static zipSubFolder(Ljava/util/zip/ZipOutputStream;Ljava/io/File;I)V
    .registers 11
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    .line 666
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    .line 668
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_7
    if-ge v2, v0, :cond_44

    aget-object v3, p1, v2

    .line 669
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_15

    .line 670
    invoke-static {p0, v3, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->zipSubFolder(Ljava/util/zip/ZipOutputStream;Ljava/io/File;I)V

    goto :goto_41

    :cond_15
    const/16 v4, 0x800

    .line 672
    new-array v5, v4, [B

    .line 673
    invoke-virtual {v3}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    .line 674
    invoke-virtual {v3, p2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v6

    .line 675
    new-instance v7, Ljava/io/FileInputStream;

    invoke-direct {v7, v3}, Ljava/io/FileInputStream;-><init>(Ljava/lang/String;)V

    .line 676
    new-instance v3, Ljava/io/BufferedInputStream;

    invoke-direct {v3, v7, v4}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    .line 677
    new-instance v7, Ljava/util/zip/ZipEntry;

    invoke-direct {v7, v6}, Ljava/util/zip/ZipEntry;-><init>(Ljava/lang/String;)V

    .line 678
    invoke-virtual {p0, v7}, Ljava/util/zip/ZipOutputStream;->putNextEntry(Ljava/util/zip/ZipEntry;)V

    .line 680
    :goto_33
    invoke-virtual {v3, v5, v1, v4}, Ljava/io/BufferedInputStream;->read([BII)I

    move-result v6

    const/4 v7, -0x1

    if-eq v6, v7, :cond_3e

    .line 681
    invoke-virtual {p0, v5, v1, v6}, Ljava/util/zip/ZipOutputStream;->write([BII)V

    goto :goto_33

    .line 683
    :cond_3e
    invoke-virtual {v3}, Ljava/io/BufferedInputStream;->close()V

    :goto_41
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_44
    return-void
.end method
