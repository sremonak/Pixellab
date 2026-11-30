.class public abstract Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;
.super Landroid/view/View;
.source "AbstractComponent.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;,
        Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;
    }
.end annotation


# static fields
.field static final snapNear:[I


# instance fields
.field protected resizeListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;

.field protected rotationListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    const/16 v0, -0xb4

    const/16 v1, -0x5a

    const/4 v2, 0x0

    const/16 v3, 0x5a

    const/16 v4, 0xb4

    .line 7
    filled-new-array {v2, v3, v4, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->snapNear:[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    .line 14
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    return-void
.end method


# virtual methods
.method public abstract OnCustomTouchEvent(Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;)Z
.end method

.method public clearListeners()V
    .registers 2

    const/4 v0, 0x0

    .line 31
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->resizeListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;

    .line 32
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->rotationListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;

    return-void
.end method

.method public setResizeListener(Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;)V
    .registers 2

    .line 28
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->resizeListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;

    return-void
.end method

.method public setRotationListener(Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;)V
    .registers 2

    .line 26
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->rotationListener:Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;

    return-void
.end method

.method protected snapAngle(I)I
    .registers 8

    .line 9
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->snapNear:[I

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_15

    aget v3, v0, v2

    sub-int v4, p1, v3

    invoke-static {v4}, Ljava/lang/Math;->abs(I)I

    move-result v4

    const/4 v5, 0x3

    if-gt v4, v5, :cond_12

    return v3

    :cond_12
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_15
    return p1
.end method
