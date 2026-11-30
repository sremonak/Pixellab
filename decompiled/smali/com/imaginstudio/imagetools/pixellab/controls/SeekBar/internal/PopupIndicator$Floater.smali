.class Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;
.super Landroid/widget/FrameLayout;
.source "PopupIndicator.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "Floater"
.end annotation


# instance fields
.field private mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

.field private mOffset:I

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;Landroid/content/Context;Landroid/util/AttributeSet;ILjava/lang/String;)V
    .registers 6

    .line 215
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    .line 216
    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    .line 217
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    invoke-direct {p1, p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILjava/lang/String;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    .line 218
    new-instance p2, Landroid/widget/FrameLayout$LayoutParams;

    const/4 p3, -0x2

    const/16 p4, 0x33

    invoke-direct {p2, p3, p3, p4}, Landroid/widget/FrameLayout$LayoutParams;-><init>(III)V

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;
    .registers 1

    .line 211
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    return-object p0
.end method


# virtual methods
.method public onClosingComplete()V
    .registers 2

    .line 250
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 251
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;->onClosingComplete()V

    .line 253
    :cond_11
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->dismissComplete()V

    return-void
.end method

.method protected onLayout(ZIIII)V
    .registers 6

    .line 231
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->getMeasuredWidth()I

    move-result p1

    div-int/lit8 p1, p1, 0x2

    .line 232
    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mOffset:I

    sub-int/2addr p2, p1

    .line 233
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->getMeasuredWidth()I

    move-result p3

    add-int/2addr p3, p2

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->getMeasuredHeight()I

    move-result p4

    const/4 p5, 0x0

    invoke-virtual {p1, p2, p5, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->layout(IIII)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 3

    .line 223
    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->measureChildren(II)V

    .line 224
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 225
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->getMeasuredHeight()I

    move-result p2

    .line 226
    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->setMeasuredDimension(II)V

    return-void
.end method

.method public onOpeningComplete()V
    .registers 2

    .line 258
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

    move-result-object v0

    if-eqz v0, :cond_11

    .line 259
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->mListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;->onOpeningComplete()V

    :cond_11
    return-void
.end method

.method public setColors(II)V
    .registers 4

    .line 264
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->setColors(II)V

    return-void
.end method

.method public setFloatOffset(I)V
    .registers 4

    .line 237
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mOffset:I

    .line 238
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->getMeasuredWidth()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    sub-int/2addr p1, v0

    .line 240
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->mMarker:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->getLeft()I

    move-result v1

    sub-int/2addr p1, v1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/Marker;->offsetLeftAndRight(I)V

    .line 243
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/SeekBarCompat;->isHardwareAccelerated(Landroid/view/View;)Z

    move-result p1

    if-nez p1, :cond_1e

    .line 244
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator$Floater;->invalidate()V

    :cond_1e
    return-void
.end method
