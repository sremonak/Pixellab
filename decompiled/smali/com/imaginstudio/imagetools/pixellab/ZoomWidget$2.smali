.class Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$2;
.super Ljava/lang/Object;
.source "ZoomWidget.java"

# interfaces
.implements Landroid/animation/Animator$AnimatorListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->resetZoom(Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V
    .registers 2

    .line 229
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onAnimationCancel(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public onAnimationEnd(Landroid/animation/Animator;)V
    .registers 2

    .line 237
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->invalidate()V

    return-void
.end method

.method public onAnimationRepeat(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method

.method public onAnimationStart(Landroid/animation/Animator;)V
    .registers 2

    return-void
.end method
