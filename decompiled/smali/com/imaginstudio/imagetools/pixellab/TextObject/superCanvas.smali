.class public Lcom/imaginstudio/imagetools/pixellab/TextObject/superCanvas;
.super Landroid/graphics/Canvas;
.source "superCanvas.java"


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 17
    invoke-direct {p0}, Landroid/graphics/Canvas;-><init>()V

    return-void
.end method

.method public constructor <init>(Landroid/graphics/Bitmap;)V
    .registers 2

    .line 14
    invoke-direct {p0, p1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    return-void
.end method


# virtual methods
.method public clipRect(FFFF)Z
    .registers 5

    const/4 p1, 0x0

    return p1
.end method

.method public clipRect(FFFFLandroid/graphics/Region$Op;)Z
    .registers 6

    const/4 p1, 0x0

    return p1
.end method

.method public clipRect(IIII)Z
    .registers 5

    const/4 p1, 0x0

    return p1
.end method

.method public clipRect(Landroid/graphics/Rect;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public clipRect(Landroid/graphics/Rect;Landroid/graphics/Region$Op;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method

.method public clipRect(Landroid/graphics/RectF;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public clipRect(Landroid/graphics/RectF;Landroid/graphics/Region$Op;)Z
    .registers 3

    const/4 p1, 0x0

    return p1
.end method
