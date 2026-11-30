.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder;
.super Landroid/widget/FrameLayout;
.source "floatingPanelsHolder.java"


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    .line 23
    invoke-direct {p0, p1, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    .line 25
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder$1;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder;)V

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 2

    .line 56
    invoke-super {p0, p1}, Landroid/widget/FrameLayout;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method
