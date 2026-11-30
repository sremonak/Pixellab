.class public Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;
.super Ljava/lang/Object;
.source "Line2D.java"


# instance fields
.field private x1:F

.field private x2:F

.field private y1:F

.field private y2:F


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 13
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x1:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y1:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x2:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y2:F

    return-void
.end method

.method public constructor <init>(FFFF)V
    .registers 6

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 8
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x1:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y1:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x2:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y2:F

    .line 10
    invoke-virtual {p0, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->set(FFFF)V

    return-void
.end method


# virtual methods
.method public getX1()F
    .registers 2

    .line 23
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x1:F

    return v0
.end method

.method public getX2()F
    .registers 2

    .line 31
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x2:F

    return v0
.end method

.method public getY1()F
    .registers 2

    .line 27
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y1:F

    return v0
.end method

.method public getY2()F
    .registers 2

    .line 35
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y2:F

    return v0
.end method

.method public set(FFFF)V
    .registers 5

    .line 17
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x1:F

    .line 18
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y1:F

    .line 19
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->x2:F

    .line 20
    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/Line2D;->y2:F

    return-void
.end method
