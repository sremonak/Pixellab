.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;
.super Ljava/lang/Object;
.source "ShapeComponent.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "HandleBall"
.end annotation


# instance fields
.field point:Landroid/graphics/PointF;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;I)V
    .registers 3

    .line 2131
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;->this$0:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 2129
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1}, Landroid/graphics/PointF;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;->point:Landroid/graphics/PointF;

    return-void
.end method


# virtual methods
.method public getX()F
    .registers 2

    .line 2136
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;->point:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    return v0
.end method

.method public getY()F
    .registers 2

    .line 2140
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;->point:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    return v0
.end method

.method public setX(F)V
    .registers 3

    .line 2144
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;->point:Landroid/graphics/PointF;

    iput p1, v0, Landroid/graphics/PointF;->x:F

    return-void
.end method

.method public setY(F)V
    .registers 3

    .line 2148
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$HandleBall;->point:Landroid/graphics/PointF;

    iput p1, v0, Landroid/graphics/PointF;->y:F

    return-void
.end method
