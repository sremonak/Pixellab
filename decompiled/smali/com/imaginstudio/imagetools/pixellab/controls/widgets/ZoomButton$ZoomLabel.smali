.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;
.super Landroid/view/View;
.source "ZoomButton.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ZoomLabel"
.end annotation


# instance fields
.field bounds:Landroid/graphics/RectF;

.field isClicked:Z

.field listener:Landroid/view/View$OnClickListener;

.field pntBg:Landroid/graphics/Paint;

.field pntText:Landroid/graphics/Paint;

.field roundness:F

.field textArea:Landroid/graphics/RectF;

.field textBounds:Landroid/graphics/Rect;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

.field zoomText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;Landroid/content/Context;Landroid/view/View$OnClickListener;)V
    .registers 5

    .line 131
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    .line 132
    invoke-direct {p0, p2}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x5

    .line 123
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->roundness:F

    .line 126
    const-string p1, "100%"

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->zoomText:Ljava/lang/String;

    .line 128
    new-instance p1, Landroid/graphics/Rect;

    invoke-direct {p1}, Landroid/graphics/Rect;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textBounds:Landroid/graphics/Rect;

    const/4 p1, 0x0

    .line 129
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->isClicked:Z

    .line 133
    new-instance p1, Landroid/graphics/Paint;

    const/4 p2, 0x1

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntBg:Landroid/graphics/Paint;

    .line 134
    const-string v0, "#152e59"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 135
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, p2}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntText:Landroid/graphics/Paint;

    const/16 p2, 0xc

    .line 136
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->spToPx(I)F

    move-result p2

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 137
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntText:Landroid/graphics/Paint;

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setColor(I)V

    .line 138
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->listener:Landroid/view/View$OnClickListener;

    return-void
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 143
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 144
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->bounds:Landroid/graphics/RectF;

    if-nez v0, :cond_8

    return-void

    .line 147
    :cond_8
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntBg:Landroid/graphics/Paint;

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->isClicked:Z

    if-eqz v1, :cond_11

    const/16 v1, 0xaa

    goto :goto_13

    :cond_11
    const/16 v1, 0xff

    :goto_13
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 148
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->bounds:Landroid/graphics/RectF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->roundness:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v1, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 149
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntText:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->zoomText:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textBounds:Landroid/graphics/Rect;

    const/4 v4, 0x0

    invoke-virtual {v0, v1, v4, v2, v3}, Landroid/graphics/Paint;->getTextBounds(Ljava/lang/String;IILandroid/graphics/Rect;)V

    .line 150
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->zoomText:Ljava/lang/String;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textBounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textBounds:Landroid/graphics/Rect;

    invoke-virtual {v3}, Landroid/graphics/Rect;->centerY()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->pntText:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1, v2, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    return-void
.end method

.method protected onMeasure(II)V
    .registers 3

    .line 159
    invoke-super {p0, p1, p2}, Landroid/view/View;->onMeasure(II)V

    .line 160
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->width:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->getMeasuredHeight()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 6

    .line 165
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 166
    new-instance p3, Landroid/graphics/RectF;

    const/16 p4, 0x14

    invoke-static {p4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p4

    int-to-float p1, p1

    int-to-float p2, p2

    const/4 v0, 0x0

    invoke-direct {p3, p4, v0, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->bounds:Landroid/graphics/RectF;

    .line 167
    new-instance p1, Landroid/graphics/RectF;

    const/16 p3, 0x26

    invoke-static {p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p3

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->bounds:Landroid/graphics/RectF;

    iget p4, p4, Landroid/graphics/RectF;->right:F

    invoke-direct {p1, p3, v0, p4, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->textArea:Landroid/graphics/RectF;

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 4

    .line 172
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x1

    if-eqz p1, :cond_19

    if-eq p1, v0, :cond_d

    const/4 v1, 0x3

    if-eq p1, v1, :cond_d

    goto :goto_1e

    :cond_d
    const/4 p1, 0x0

    .line 179
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->isClicked:Z

    .line 180
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->invalidate()V

    .line 181
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->listener:Landroid/view/View$OnClickListener;

    invoke-interface {p1, p0}, Landroid/view/View$OnClickListener;->onClick(Landroid/view/View;)V

    goto :goto_1e

    .line 174
    :cond_19
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->isClicked:Z

    .line 175
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->invalidate()V

    :goto_1e
    return v0
.end method

.method public setZoom(F)V
    .registers 4

    .line 153
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/high16 v1, 0x42c80000    # 100.0f

    mul-float/2addr p1, v1

    float-to-int p1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->zoomText:Ljava/lang/String;

    .line 154
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$ZoomLabel;->invalidate()V

    return-void
.end method
