.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;
.super Landroid/view/View;
.source "ImageEraseView.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnNeedUpdatePreview;,
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;,
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;,
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;,
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;
    }
.end annotation


# static fields
.field public static final defaultStrokeWidth:F


# instance fields
.field private TOUCH_TOLERANCE:F

.field backgroundCheckersShader:Landroid/graphics/BitmapShader;

.field bounds:Landroid/graphics/Rect;

.field currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

.field currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

.field currSelectionRect:Landroid/graphics/RectF;

.field currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

.field currStrokeBlur:I

.field currStrokeWidth:F

.field currTouchMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

.field dX:F

.field dY:F

.field draggingSecondaryHandle:Z

.field private final enableStripes:Z

.field firstQuadTo:Z

.field gridSize:I

.field handlesDrag:I

.field image:Landroid/graphics/Bitmap;

.field imgArea:Landroid/graphics/RectF;

.field lastSelectionPoint:Landroid/graphics/PointF;

.field listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;

.field private mX:F

.field private mY:F

.field public masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

.field needUpdateArea:Z

.field oldX:F

.field oldY:F

.field pntBackgroundCheckers:Landroid/graphics/Paint;

.field pntBlack:Landroid/graphics/Paint;

.field pntEraserInd:Landroid/graphics/Paint;

.field pntGrid:Landroid/graphics/Paint;

.field pntImg:Landroid/graphics/Paint;

.field pntMask:Landroid/graphics/Paint;

.field pntSelection:Landroid/graphics/Paint;

.field pntSelection2:Landroid/graphics/Paint;

.field pntSelection3:Landroid/graphics/Paint;

.field pntSelectionHandle:Landroid/graphics/Paint;

.field pntSelectionHandleInv:Landroid/graphics/Paint;

.field previewListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnNeedUpdatePreview;

.field secondaryHandlePaint:Landroid/graphics/Paint;

.field private final secondaryHandleRad:F

.field selectionHandleRad:F

.field selectionHandleRad2:F

.field public sizeUnder:F

.field touchCenterDist:Landroid/graphics/PointF;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x7

    .line 161
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->defaultStrokeWidth:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/graphics/Bitmap;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;)V
    .registers 12

    .line 168
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const v0, -0x39e3c000    # -10000.0f

    .line 39
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    const/high16 v0, 0x3f800000    # 1.0f

    .line 41
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->TOUCH_TOLERANCE:F

    const/4 v0, 0x0

    .line 43
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->needUpdateArea:Z

    const/4 v1, 0x3

    .line 44
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->selectionHandleRad:F

    const/4 v1, 0x5

    .line 45
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v3

    mul-float/2addr v3, v2

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->selectionHandleRad2:F

    .line 47
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->enableStripes:Z

    const/16 v2, 0xa

    .line 49
    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v3

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandleRad:F

    .line 50
    new-instance v3, Landroid/graphics/Paint;

    const/4 v4, 0x1

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandlePaint:Landroid/graphics/Paint;

    .line 52
    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 155
    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currTouchMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    .line 156
    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->erase:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    .line 158
    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->free:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    .line 159
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    .line 160
    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v3}, Landroid/graphics/RectF;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    .line 162
    sget v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->defaultStrokeWidth:F

    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currStrokeWidth:F

    .line 163
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currStrokeBlur:I

    .line 165
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    .line 214
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntGrid:Landroid/graphics/Paint;

    .line 215
    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->gridSize:I

    .line 218
    new-instance v2, Landroid/graphics/PointF;

    invoke-direct {v2}, Landroid/graphics/PointF;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->lastSelectionPoint:Landroid/graphics/PointF;

    .line 349
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->firstQuadTo:Z

    const/4 v2, 0x0

    .line 407
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->dX:F

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->dY:F

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->oldX:F

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->oldY:F

    const/4 v3, -0x2

    .line 408
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->handlesDrag:I

    .line 410
    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v3}, Landroid/graphics/PointF;-><init>()V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->touchCenterDist:Landroid/graphics/PointF;

    .line 515
    new-instance v3, Landroid/graphics/Paint;

    invoke-direct {v3, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntBlack:Landroid/graphics/Paint;

    .line 169
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->image:Landroid/graphics/Bitmap;

    .line 170
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;

    .line 171
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntImg:Landroid/graphics/Paint;

    .line 172
    invoke-virtual {p2, v4}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 173
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntMask:Landroid/graphics/Paint;

    const/high16 v3, 0x40a00000    # 5.0f

    .line 174
    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 175
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntMask:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 176
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntEraserInd:Landroid/graphics/Paint;

    .line 177
    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 178
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection:Landroid/graphics/Paint;

    const/16 v3, 0xc8

    const/16 v5, 0xff

    .line 179
    invoke-static {v3, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v3

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 180
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection:Landroid/graphics/Paint;

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v3

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 181
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/DashPathEffect;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    const/4 v6, 0x2

    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v7

    new-array v6, v6, [F

    aput v1, v6, v0

    aput v7, v6, v4

    invoke-direct {v3, v6, v2}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {p2, v3}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 182
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 183
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection2:Landroid/graphics/Paint;

    .line 184
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection3:Landroid/graphics/Paint;

    .line 185
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection2:Landroid/graphics/Paint;

    const/16 v1, 0x1e

    const/16 v2, 0x63

    const/16 v3, 0x50

    const/16 v6, 0xe9

    invoke-static {v3, v6, v1, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 186
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection3:Landroid/graphics/Paint;

    invoke-static {v3, v0, v0, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 187
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection3:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 188
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection3:Landroid/graphics/Paint;

    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 189
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelectionHandle:Landroid/graphics/Paint;

    const/16 v1, 0xb4

    .line 190
    invoke-static {v1, v5, v5, v5}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 191
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelectionHandle:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 192
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelectionHandleInv:Landroid/graphics/Paint;

    .line 193
    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 194
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelectionHandleInv:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 195
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelectionHandleInv:Landroid/graphics/Paint;

    invoke-static {v3, v0, v0, v0}, Landroid/graphics/Color;->argb(IIII)I

    move-result v0

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 197
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$1;

    invoke-direct {v0, p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;)V

    invoke-virtual {p2, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->setOnPathChangeListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath$OnPathChange;)V

    .line 204
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f08010e

    invoke-static {p1, p2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object p1

    const/4 p2, 0x0

    if-eqz p1, :cond_18a

    .line 205
    new-instance p3, Landroid/graphics/BitmapShader;

    sget-object v0, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    sget-object v1, Landroid/graphics/Shader$TileMode;->REPEAT:Landroid/graphics/Shader$TileMode;

    invoke-direct {p3, p1, v0, v1}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    goto :goto_18b

    :cond_18a
    move-object p3, p2

    :goto_18b
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->backgroundCheckersShader:Landroid/graphics/BitmapShader;

    if-eqz p1, :cond_19b

    .line 207
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v4}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntBackgroundCheckers:Landroid/graphics/Paint;

    .line 208
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->backgroundCheckersShader:Landroid/graphics/BitmapShader;

    invoke-virtual {p1, p3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 211
    :cond_19b
    invoke-virtual {p0, v4, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->setLayerType(ILandroid/graphics/Paint;)V

    return-void
.end method

.method public static drawMasks(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;Landroid/graphics/RectF;Landroid/graphics/BitmapShader;)V
    .registers 10

    .line 307
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 308
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 309
    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->getMasks()Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_10
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_99

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;

    .line 310
    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 311
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;->isStrokeFill()Z

    move-result v2

    if-eqz v2, :cond_2a

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    goto :goto_2c

    :cond_2a
    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    :goto_2c
    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 312
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;->getStrokeWidth()F

    move-result v2

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    if-eqz p4, :cond_3c

    .line 314
    invoke-virtual {p1, p4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_46

    .line 316
    :cond_3c
    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->CLEAR:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    .line 318
    :goto_46
    iget v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;->blur:I

    if-nez v2, :cond_4c

    const/4 v2, 0x0

    goto :goto_56

    :cond_4c
    new-instance v2, Landroid/graphics/BlurMaskFilter;

    iget v3, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;->blur:I

    int-to-float v3, v3

    sget-object v4, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v2, v3, v4}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    :goto_56
    invoke-virtual {p1, v2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 319
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;->relativeArea:Landroid/graphics/RectF;

    invoke-static {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->equalsRectF(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v2

    if-nez v2, :cond_8c

    .line 320
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;->relativeArea:Landroid/graphics/RectF;

    invoke-virtual {v0, v2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 321
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    .line 322
    invoke-virtual {p0}, Landroid/graphics/Canvas;->save()I

    .line 323
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v2

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    div-float/2addr v2, v3

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v4

    div-float/2addr v3, v4

    invoke-virtual {p0, v2, v3}, Landroid/graphics/Canvas;->scale(FF)V

    .line 324
    iget v2, v0, Landroid/graphics/RectF;->left:F

    const/high16 v3, -0x40800000    # -1.0f

    mul-float/2addr v2, v3

    iget v4, v0, Landroid/graphics/RectF;->top:F

    mul-float/2addr v4, v3

    invoke-virtual {p0, v2, v4}, Landroid/graphics/Canvas;->translate(FF)V

    .line 326
    :cond_8c
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;->getPath()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    move-result-object v1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->getPath()Landroid/graphics/Path;

    move-result-object v1

    invoke-virtual {p0, v1, p1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    goto/16 :goto_10

    .line 328
    :cond_99
    invoke-virtual {p0}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method private getSecondaryHandleOffset()F
    .registers 4

    .line 303
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->sizeUnder:F

    const/4 v1, 0x0

    cmpl-float v2, v0, v1

    if-lez v2, :cond_10

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currStrokeWidth:F

    const/high16 v2, 0x3f000000    # 0.5f

    mul-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandleRad:F

    add-float/2addr v1, v2

    add-float/2addr v1, v0

    :cond_10
    return v1
.end method

.method private updateArea()V
    .registers 8

    .line 331
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->needUpdateArea:Z

    if-eqz v0, :cond_93

    .line 332
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    div-float/2addr v0, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->height()I

    move-result v1

    int-to-float v1, v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 333
    new-instance v1, Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    mul-float/2addr v2, v0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->image:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v0, v3

    const/4 v3, 0x0

    invoke-direct {v1, v3, v3, v2, v0}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    .line 334
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->exactCenterX()F

    move-result v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    sub-float/2addr v0, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->bounds:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->centerY()I

    move-result v2

    int-to-float v2, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {v1, v0, v2}, Landroid/graphics/RectF;->offset(FF)V

    .line 335
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;

    if-eqz v0, :cond_90

    new-instance v1, Landroid/graphics/Rect;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v5, v5

    invoke-direct {v1, v2, v3, v4, v5}, Landroid/graphics/Rect;-><init>(IIII)V

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;->imgAreaUpdated(Landroid/graphics/Rect;)V

    :cond_90
    const/4 v0, 0x0

    .line 336
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->needUpdateArea:Z

    :cond_93
    return-void
.end method

.method private updateSelectionPathFromRect()V
    .registers 3

    .line 125
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->circle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-ne v0, v1, :cond_13

    .line 126
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->reset()V

    .line 127
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->addOval(Landroid/graphics/RectF;)V

    return-void

    .line 128
    :cond_13
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->square:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-ne v0, v1, :cond_25

    .line 129
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->reset()V

    .line 130
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->addRect(Landroid/graphics/RectF;)V

    :cond_25
    return-void
.end method


# virtual methods
.method public delLastFreeSelection()V
    .registers 3

    .line 135
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->free:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-ne v0, v1, :cond_e

    .line 136
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->removeLast()V

    .line 137
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    :cond_e
    return-void
.end method

.method drawAlphaGrid(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    .registers 12

    if-nez p2, :cond_4

    goto/16 :goto_96

    .line 532
    :cond_4
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntGrid:Landroid/graphics/Paint;

    const/16 v1, 0x96

    const/16 v2, 0xff

    invoke-static {v1, v2, v2, v2}, Landroid/graphics/Color;->argb(IIII)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v0, 0x0

    move v1, v0

    .line 535
    :goto_13
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->gridSize:I

    mul-int/2addr v2, v1

    int-to-float v2, v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v3

    cmpg-float v2, v2, v3

    if-gez v2, :cond_96

    move v2, v0

    .line 536
    :goto_20
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->gridSize:I

    mul-int/2addr v3, v2

    int-to-float v3, v3

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v4

    cmpg-float v3, v3, v4

    if-gez v3, :cond_92

    .line 537
    rem-int/lit8 v3, v2, 0x2

    const/4 v4, 0x1

    if-nez v3, :cond_33

    move v3, v4

    goto :goto_34

    :cond_33
    move v3, v0

    :goto_34
    rem-int/lit8 v5, v1, 0x2

    if-nez v5, :cond_39

    goto :goto_3a

    :cond_39
    move v4, v0

    :goto_3a
    xor-int/2addr v3, v4

    if-eqz v3, :cond_8f

    .line 538
    new-instance v3, Landroid/graphics/RectF;

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->gridSize:I

    mul-int/2addr v4, v2

    int-to-float v4, v4

    iget v5, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v4, v5

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->gridSize:I

    mul-int/2addr v5, v1

    int-to-float v5, v5

    iget v6, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v5, v6

    add-int/lit8 v6, v2, 0x1

    iget v7, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->gridSize:I

    mul-int/2addr v6, v7

    int-to-float v6, v6

    iget v7, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v6, v7

    add-int/lit8 v7, v1, 0x1

    iget v8, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->gridSize:I

    mul-int/2addr v7, v8

    int-to-float v7, v7

    iget v8, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v7, v8

    invoke-direct {v3, v4, v5, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 539
    iget v4, p2, Landroid/graphics/RectF;->left:F

    iget v5, v3, Landroid/graphics/RectF;->left:F

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, v3, Landroid/graphics/RectF;->left:F

    .line 540
    iget v4, p2, Landroid/graphics/RectF;->top:F

    iget v5, v3, Landroid/graphics/RectF;->top:F

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, v3, Landroid/graphics/RectF;->top:F

    .line 541
    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    iget v5, v3, Landroid/graphics/RectF;->bottom:F

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, v3, Landroid/graphics/RectF;->bottom:F

    .line 542
    iget v4, p2, Landroid/graphics/RectF;->right:F

    iget v5, v3, Landroid/graphics/RectF;->right:F

    invoke-static {v4, v5}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iput v4, v3, Landroid/graphics/RectF;->right:F

    .line 544
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntGrid:Landroid/graphics/Paint;

    invoke-virtual {p1, v3, v4}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    :cond_8f
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    :cond_92
    add-int/lit8 v1, v1, 0x1

    goto/16 :goto_13

    :cond_96
    :goto_96
    return-void
.end method

.method drawStripes(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V
    .registers 13

    .line 517
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntBlack:Landroid/graphics/Paint;

    const/16 v1, 0x96

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 518
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 519
    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v2, 0x42340000    # 45.0f

    invoke-virtual {p1, v2, v0, v1}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 520
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v0

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v1

    mul-float/2addr v0, v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v1, v2

    add-float/2addr v0, v1

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v0

    double-to-int v0, v0

    int-to-float v0, v0

    const/16 v1, 0x28

    int-to-float v1, v1

    div-float v1, v0, v1

    .line 523
    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result v2

    sub-float v2, v0, v2

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v2, v3

    .line 524
    invoke-virtual {p2}, Landroid/graphics/RectF;->height()F

    move-result v4

    sub-float/2addr v0, v4

    mul-float/2addr v0, v3

    .line 525
    iget v3, p2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v2

    move v5, v3

    :goto_4d
    iget v3, p2, Landroid/graphics/RectF;->right:F

    add-float/2addr v3, v2

    cmpg-float v3, v5, v3

    if-gtz v3, :cond_65

    .line 526
    iget v3, p2, Landroid/graphics/RectF;->top:F

    sub-float v6, v3, v0

    iget v3, p2, Landroid/graphics/RectF;->bottom:F

    add-float v8, v3, v0

    iget-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntBlack:Landroid/graphics/Paint;

    move v7, v5

    move-object v4, p1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float/2addr v5, v1

    goto :goto_4d

    :cond_65
    move-object v4, p1

    .line 528
    invoke-virtual {v4}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public getCurrentEraserRadius()F
    .registers 2

    .line 93
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currStrokeWidth:F

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 16

    .line 227
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 230
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->image:Landroid/graphics/Bitmap;

    if-eqz v0, :cond_1e8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->bounds:Landroid/graphics/Rect;

    if-eqz v0, :cond_1e8

    .line 231
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->updateArea()V

    .line 233
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntBackgroundCheckers:Landroid/graphics/Paint;

    if-eqz v0, :cond_17

    .line 234
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 237
    :cond_17
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->image:Landroid/graphics/Bitmap;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntImg:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {p1, v0, v3, v1, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 239
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 240
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->clipRect(Landroid/graphics/RectF;)Z

    .line 242
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 243
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntMask:Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->backgroundCheckersShader:Landroid/graphics/BitmapShader;

    invoke-static {p1, v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->drawMasks(Landroid/graphics/Canvas;Landroid/graphics/Paint;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;Landroid/graphics/RectF;Landroid/graphics/BitmapShader;)V

    .line 244
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    const/high16 v1, -0x40800000    # -1.0f

    mul-float/2addr v0, v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    mul-float/2addr v2, v1

    invoke-virtual {p1, v0, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 246
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    .line 248
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->erase:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    if-ne v0, v1, :cond_f2

    .line 249
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->sizeUnder:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_bc

    .line 250
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandlePaint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 251
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandlePaint:Landroid/graphics/Paint;

    const/high16 v1, 0x75000000

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 252
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->getSecondaryHandleOffset()F

    move-result v0

    add-float v6, v4, v0

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandlePaint:Landroid/graphics/Paint;

    move v5, v3

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 253
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->getSecondaryHandleOffset()F

    move-result v1

    add-float/2addr v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandleRad:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandlePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 254
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandlePaint:Landroid/graphics/Paint;

    sget-object v0, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 255
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandlePaint:Landroid/graphics/Paint;

    const/4 v0, -0x1

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 256
    iget v9, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    iget v10, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->getSecondaryHandleOffset()F

    move-result p1

    add-float v12, v10, p1

    iget-object v13, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandlePaint:Landroid/graphics/Paint;

    move v11, v9

    move-object v8, v2

    invoke-virtual/range {v8 .. v13}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 257
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->getSecondaryHandleOffset()F

    move-result v1

    add-float/2addr v0, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandleRad:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandlePaint:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_bd

    :cond_bc
    move-object v2, p1

    .line 259
    :goto_bd
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntEraserInd:Landroid/graphics/Paint;

    const/high16 v0, -0x6a000000

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 260
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currStrokeWidth:F

    const/high16 v3, 0x3f000000    # 0.5f

    mul-float/2addr v1, v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntEraserInd:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 261
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntEraserInd:Landroid/graphics/Paint;

    const v0, -0x69000001

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setColor(I)V

    .line 262
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currStrokeWidth:F

    mul-float/2addr v1, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntEraserInd:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 263
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    const/high16 v1, 0x3f800000    # 1.0f

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntBlack:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    :cond_f2
    move-object v2, p1

    .line 264
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->select:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    if-ne p1, v0, :cond_1e8

    .line 265
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->getPath()Landroid/graphics/Path;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection2:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 274
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->free:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-eq p1, v0, :cond_126

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->square:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-ne p1, v0, :cond_111

    goto :goto_126

    .line 278
    :cond_111
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->circle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-ne p1, v0, :cond_13c

    .line 279
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection3:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 280
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_13c

    .line 275
    :cond_126
    :goto_126
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->getPath()Landroid/graphics/Path;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection3:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 276
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->getPath()Landroid/graphics/Path;

    move-result-object p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelection:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 283
    :cond_13c
    :goto_13c
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1e8

    .line 284
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->free:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-ne p1, v0, :cond_17a

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currTouchMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    if-ne p1, v0, :cond_17a

    .line 285
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->getLastPoint()Landroid/graphics/PointF;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->lastSelectionPoint:Landroid/graphics/PointF;

    .line 286
    iget p1, p1, Landroid/graphics/PointF;->x:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->lastSelectionPoint:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->selectionHandleRad:F

    const v3, 0x3fb33333    # 1.4f

    div-float/2addr v1, v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelectionHandleInv:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 287
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->lastSelectionPoint:Landroid/graphics/PointF;

    iget p1, p1, Landroid/graphics/PointF;->x:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->lastSelectionPoint:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->y:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->selectionHandleRad:F

    div-float/2addr v1, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelectionHandle:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    return-void

    .line 289
    :cond_17a
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->circle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-eq p1, v0, :cond_186

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->square:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-ne p1, v0, :cond_1e8

    .line 290
    :cond_186
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->selectionHandleRad2:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelectionHandleInv:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 291
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->selectionHandleRad2:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelectionHandleInv:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 292
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->selectionHandleRad2:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelectionHandleInv:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 293
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->selectionHandleRad2:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelectionHandle:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 294
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->selectionHandleRad2:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelectionHandle:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 295
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget p1, p1, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->selectionHandleRad2:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->pntSelectionHandle:Landroid/graphics/Paint;

    invoke-virtual {v2, p1, v0, v1, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_1e8
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 342
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 343
    new-instance p3, Landroid/graphics/Rect;

    const/4 p4, 0x0

    invoke-direct {p3, p4, p4, p1, p2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->bounds:Landroid/graphics/Rect;

    .line 344
    invoke-virtual {p3}, Landroid/graphics/Rect;->width()I

    move-result p1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p2}, Landroid/graphics/Rect;->height()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    int-to-float p1, p1

    const p2, 0x3d4ccccd    # 0.05f

    mul-float/2addr p1, p2

    float-to-int p1, p1

    .line 345
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->bounds:Landroid/graphics/Rect;

    invoke-virtual {p2, p1, p1}, Landroid/graphics/Rect;->inset(II)V

    const/4 p1, 0x1

    .line 346
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->needUpdateArea:Z

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 13

    .line 414
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    float-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->floor(D)D

    move-result-wide v0

    double-to-float v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-float v2, v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    .line 415
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    float-to-double v1, v1

    invoke-static {v1, v2}, Ljava/lang/Math;->floor(D)D

    move-result-wide v1

    double-to-float v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->bottom:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-float v3, v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    .line 417
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v2, :cond_220

    const/4 v6, -0x2

    if-eq v2, v4, :cond_1f7

    const/4 v7, 0x2

    if-eq v2, v7, :cond_54

    const/4 p1, 0x3

    if-eq v2, p1, :cond_1f7

    goto/16 :goto_2d3

    .line 449
    :cond_54
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->oldX:F

    sub-float/2addr v2, v3

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->dX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->oldY:F

    sub-float/2addr v2, v3

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->dY:F

    .line 450
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->oldX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->oldY:F

    .line 452
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->select:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    if-ne v2, v3, :cond_172

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->free:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-eq v2, v3, :cond_172

    .line 453
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    const/high16 v1, -0x40800000    # -1.0f

    invoke-virtual {v0, v1, v1}, Landroid/graphics/RectF;->inset(FF)V

    .line 454
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->handlesDrag:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_c9

    .line 455
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v2

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->dX:F

    invoke-static {v1, v2}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v2, v3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->dY:F

    invoke-static {v2, v3}, Ljava/lang/Math;->max(FF)F

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->offset(FF)V

    goto/16 :goto_15f

    :cond_c9
    if-nez v0, :cond_e7

    .line 457
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->left:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->dX:F

    add-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p1, Landroid/graphics/RectF;->left:F

    goto :goto_15f

    :cond_e7
    if-ne v0, v4, :cond_105

    .line 459
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->dY:F

    add-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p1, Landroid/graphics/RectF;->top:F

    goto :goto_15f

    :cond_105
    if-ne v0, v7, :cond_15f

    .line 461
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->right:F

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    sub-float/2addr v0, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v1, v2

    const/high16 v2, 0x40000000    # 2.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 462
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr v1, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    sub-float/2addr p1, v3

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 463
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    .line 464
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    div-float/2addr v0, v1

    div-float/2addr p1, v2

    .line 466
    invoke-static {v0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    .line 467
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v3, v0, Landroid/graphics/RectF;->left:F

    mul-float/2addr v1, p1

    add-float/2addr v3, v1

    iput v3, v0, Landroid/graphics/RectF;->right:F

    .line 468
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->top:F

    mul-float/2addr p1, v2

    add-float/2addr v1, p1

    iput v1, v0, Landroid/graphics/RectF;->bottom:F

    .line 470
    :cond_15f
    :goto_15f
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    const/high16 v0, 0x3f800000    # 1.0f

    invoke-virtual {p1, v0, v0}, Landroid/graphics/RectF;->inset(FF)V

    .line 472
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->handlesDrag:I

    if-eq p1, v6, :cond_1f1

    .line 473
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->updateSelectionPathFromRect()V

    .line 474
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    goto/16 :goto_1f1

    .line 478
    :cond_172
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->erase:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    if-ne v2, v3, :cond_1c9

    .line 479
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->sizeUnder:F

    cmpl-float v3, v2, v5

    if-lez v3, :cond_18a

    iget-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->draggingSecondaryHandle:Z

    if-nez v3, :cond_18a

    .line 480
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    .line 481
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    .line 482
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    goto :goto_1cc

    :cond_18a
    cmpl-float v3, v2, v5

    if-lez v3, :cond_1c1

    .line 484
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->touchCenterDist:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v0, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    invoke-static {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->clipValue(FFF)F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->touchCenterDist:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->y:F

    sub-float/2addr p1, v1

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->getSecondaryHandleOffset()F

    move-result v1

    sub-float/2addr p1, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    invoke-static {p1, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->clipValue(FFF)F

    move-result p1

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->touchFreeModeMove(FF)V

    goto :goto_1cc

    :cond_1c1
    cmpl-float p1, v2, v5

    if-nez p1, :cond_1cc

    .line 486
    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->touchFreeModeMove(FF)V

    goto :goto_1cc

    .line 490
    :cond_1c9
    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->touchFreeModeMove(FF)V

    .line 492
    :cond_1cc
    :goto_1cc
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->previewListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnNeedUpdatePreview;

    if-eqz v5, :cond_1f1

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->image:Landroid/graphics/Bitmap;

    iget-object v7, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    new-instance v8, Landroid/graphics/PointF;

    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    invoke-direct {v8, p1, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->erase:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    if-ne p1, v0, :cond_1e8

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->getCurrentEraserRadius()F

    move-result p1

    goto :goto_1ea

    :cond_1e8
    sget p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->defaultStrokeWidth:F

    :goto_1ea
    move v9, p1

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->erase:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    const/4 v10, 0x0

    invoke-interface/range {v5 .. v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnNeedUpdatePreview;->update(Landroid/graphics/Bitmap;Landroid/graphics/RectF;Landroid/graphics/PointF;FF)V

    .line 495
    :cond_1f1
    :goto_1f1
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currTouchMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    goto/16 :goto_2d3

    .line 499
    :cond_1f7
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->previewListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnNeedUpdatePreview;

    if-eqz p1, :cond_1fe

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnNeedUpdatePreview;->disable()V

    .line 500
    :cond_1fe
    iput v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->handlesDrag:I

    .line 501
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->erase:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    if-ne p1, v2, :cond_215

    .line 502
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->sizeUnder:F

    cmpl-float p1, p1, v5

    if-nez p1, :cond_215

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->getLast()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;

    move-result-object p1

    invoke-virtual {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;->pointIfNotMoved(FF)V

    .line 504
    :cond_215
    iput-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->draggingSecondaryHandle:Z

    .line 505
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currTouchMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    .line 506
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    goto/16 :goto_2d3

    .line 419
    :cond_220
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    sget-object v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->erase:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    if-ne v2, v6, :cond_294

    .line 420
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->sizeUnder:F

    cmpl-float v2, v2, v5

    if-lez v2, :cond_290

    .line 421
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    .line 422
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v8

    invoke-static {v2, v6, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(FFFF)F

    move-result v2

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currStrokeWidth:F

    const/high16 v7, 0x3f000000    # 0.5f

    mul-float/2addr v6, v7

    cmpl-float v2, v2, v6

    if-lez v2, :cond_264

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    .line 423
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->getSecondaryHandleOffset()F

    move-result v7

    add-float/2addr v6, v7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v7

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v8

    invoke-static {v2, v6, v7, v8}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(FFFF)F

    move-result v2

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->secondaryHandleRad:F

    const/high16 v7, 0x3fc00000    # 1.5f

    mul-float/2addr v6, v7

    cmpg-float v2, v2, v6

    if-gtz v2, :cond_264

    move v3, v4

    :cond_264
    iput-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->draggingSecondaryHandle:Z

    if-nez v3, :cond_270

    .line 424
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    .line 425
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    .line 426
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    goto :goto_2bf

    .line 428
    :cond_270
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->touchCenterDist:Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    sub-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->getSecondaryHandleOffset()F

    move-result v6

    add-float/2addr v3, v6

    sub-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 429
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->touchFreeModeStart(FF)V

    goto :goto_2bf

    .line 432
    :cond_290
    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->touchFreeModeStart(FF)V

    goto :goto_2bf

    .line 435
    :cond_294
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->select:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    if-ne v2, v3, :cond_2a4

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->free:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-ne v2, v3, :cond_2a4

    .line 436
    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->touchFreeModeStart(FF)V

    goto :goto_2bf

    .line 437
    :cond_2a4
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->select:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    if-ne v0, v1, :cond_2bf

    .line 438
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->touchedRectSide(Landroid/graphics/PointF;Landroid/graphics/RectF;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->handlesDrag:I

    .line 441
    :cond_2bf
    :goto_2bf
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->oldX:F

    .line 442
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->oldY:F

    .line 443
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->dX:F

    .line 444
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->dY:F

    .line 445
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currTouchMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    :goto_2d3
    return v4
.end method

.method rectFToRect(Landroid/graphics/RectF;)Landroid/graphics/Rect;
    .registers 3

    .line 220
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 221
    invoke-virtual {p1, v0}, Landroid/graphics/RectF;->roundOut(Landroid/graphics/Rect;)V

    return-object v0
.end method

.method public removeFreeSelection(Z)V
    .registers 6

    .line 384
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;

    if-nez p1, :cond_9

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    goto :goto_12

    :cond_9
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    const/4 v3, 0x3

    invoke-virtual {p1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->getInverted(Landroid/graphics/RectF;I)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    move-result-object p1

    :goto_12
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    invoke-direct {v1, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;Landroid/graphics/RectF;)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->add(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;)V

    .line 385
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->free:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-ne p1, v0, :cond_25

    .line 386
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->reset()V

    .line 388
    :cond_25
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    .line 389
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->getCount()I

    move-result v0

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;->masksCountChanged(I)V

    return-void
.end method

.method public setCurrStrokeBlur(I)V
    .registers 2

    .line 102
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currStrokeBlur:I

    return-void
.end method

.method public setCurrentEraserRadius(I)V
    .registers 2

    int-to-float p1, p1

    .line 97
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currStrokeWidth:F

    .line 98
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    return-void
.end method

.method public setMasks(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_5

    .line 71
    :cond_3
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    :goto_5
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    .line 72
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    return-void
.end method

.method public setMode(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;)V
    .registers 3

    .line 84
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    if-eq p1, v0, :cond_12

    .line 85
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->free:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    .line 86
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->reset()V

    .line 87
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    .line 88
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    :cond_12
    return-void
.end method

.method public setPreviewListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnNeedUpdatePreview;)V
    .registers 2

    .line 67
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->previewListener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnNeedUpdatePreview;

    return-void
.end method

.method public setSelectionType(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;)V
    .registers 5

    .line 106
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;

    if-eqz v0, :cond_7

    .line 107
    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;->selTypeChanged(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;)V

    .line 109
    :cond_7
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-eq v0, p1, :cond_5b

    .line 110
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    .line 112
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->square:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-eq p1, v0, :cond_17

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionShape:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;->circle:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$SelectionShape;

    if-ne p1, v0, :cond_50

    .line 113
    :cond_17
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    invoke-static {p1, v0}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const v0, 0x3f59999a    # 0.85f

    mul-float/2addr p1, v0

    .line 114
    new-instance v0, Landroid/graphics/RectF;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, p1, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    .line 115
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    sub-float/2addr p1, v1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {v0, p1, v1}, Landroid/graphics/RectF;->offset(FF)V

    .line 118
    :cond_50
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->reset()V

    .line 119
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->updateSelectionPathFromRect()V

    .line 120
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    :cond_5b
    return-void
.end method

.method public setSizeUnder(I)V
    .registers 2

    .line 55
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->sizeUnder:F

    .line 56
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    return-void
.end method

.method touchFreeModeMove(FF)V
    .registers 11

    .line 366
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    sub-float v0, p1, v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    .line 367
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    sub-float v1, p2, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    .line 368
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->TOUCH_TOLERANCE:F

    cmpl-float v0, v0, v2

    if-gez v0, :cond_1a

    cmpl-float v0, v1, v2

    if-ltz v0, :cond_4c

    .line 369
    :cond_1a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    .line 370
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->erase:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    if-ne v1, v2, :cond_31

    .line 371
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->getLast()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;

    move-result-object v0

    .line 372
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;->getPath()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    move-result-object v1

    .line 373
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;->moved()V

    move-object v2, v1

    goto :goto_32

    :cond_31
    move-object v2, v0

    .line 375
    :goto_32
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    add-float v0, p1, v3

    const/high16 v1, 0x40000000    # 2.0f

    div-float v5, v0, v1

    add-float v0, p2, v4

    div-float v6, v0, v1

    iget-boolean v7, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->firstQuadTo:Z

    invoke-virtual/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->quadTo(FFFFZ)V

    const/4 v0, 0x0

    .line 376
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->firstQuadTo:Z

    .line 377
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    .line 378
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    .line 380
    :cond_4c
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    return-void
.end method

.method touchFreeModeStart(FF)V
    .registers 9

    const/4 v0, 0x1

    .line 351
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->firstQuadTo:Z

    .line 352
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->erase:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    if-ne v0, v1, :cond_46

    .line 353
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currStrokeWidth:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currStrokeBlur:I

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->imgArea:Landroid/graphics/RectF;

    const/4 v5, 0x0

    invoke-direct {v1, v2, v5, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;-><init>(FZILandroid/graphics/RectF;)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->add(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;)V

    .line 354
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->getLast()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;->getPath()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->reset()V

    .line 355
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->getLast()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/EraserMask;->getPath()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->isEmpty()Z

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->lineTo(FFZ)V

    .line 356
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->getCount()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;->masksCountChanged(I)V

    goto :goto_58

    .line 358
    :cond_46
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currEraserMode:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;->select:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$EraserMode;

    if-ne v0, v1, :cond_58

    .line 359
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionPath:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->isEmpty()Z

    move-result v1

    invoke-virtual {v0, p1, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/CustomPath;->lineTo(FFZ)V

    .line 360
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    .line 362
    :cond_58
    :goto_58
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mX:F

    .line 363
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->mY:F

    return-void
.end method

.method touchedRectSide(Landroid/graphics/PointF;Landroid/graphics/RectF;)I
    .registers 10

    .line 393
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->selectionHandleRad2:F

    const/high16 v2, 0x40400000    # 3.0f

    mul-float v3, v1, v2

    cmpl-float v0, v0, v3

    const/high16 v3, 0x40000000    # 2.0f

    if-lez v0, :cond_13

    mul-float/2addr v1, v3

    :cond_13
    float-to-int v0, v1

    .line 394
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->currSelectionRect:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result v1

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->selectionHandleRad2:F

    mul-float/2addr v2, v4

    cmpl-float v1, v1, v2

    if-lez v1, :cond_22

    mul-float/2addr v4, v3

    :cond_22
    float-to-int v1, v4

    .line 395
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    .line 396
    iget v3, p2, Landroid/graphics/RectF;->left:F

    int-to-float v0, v0

    add-float/2addr v3, v0

    iget v4, p2, Landroid/graphics/RectF;->top:F

    int-to-float v1, v1

    add-float/2addr v4, v1

    iget v5, p2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v5, v0

    iget v6, p2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v6, v1

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 397
    iget v3, p1, Landroid/graphics/PointF;->x:F

    iget v4, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_45

    const/4 p1, -0x1

    return p1

    .line 398
    :cond_45
    iget v3, p2, Landroid/graphics/RectF;->left:F

    sub-float/2addr v3, v0

    iget v4, p2, Landroid/graphics/RectF;->top:F

    iget v5, p2, Landroid/graphics/RectF;->left:F

    add-float/2addr v5, v0

    iget v6, p2, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 399
    iget v3, p1, Landroid/graphics/PointF;->x:F

    iget v4, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_5e

    const/4 p1, 0x0

    return p1

    .line 400
    :cond_5e
    iget v3, p2, Landroid/graphics/RectF;->left:F

    iget v4, p2, Landroid/graphics/RectF;->top:F

    sub-float/2addr v4, v1

    iget v5, p2, Landroid/graphics/RectF;->right:F

    iget v6, p2, Landroid/graphics/RectF;->top:F

    add-float/2addr v6, v1

    invoke-virtual {v2, v3, v4, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 401
    iget v3, p1, Landroid/graphics/PointF;->x:F

    iget v4, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v3

    if-eqz v3, :cond_77

    const/4 p1, 0x1

    return p1

    .line 402
    :cond_77
    iget v3, p2, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, v0

    iget v4, p2, Landroid/graphics/RectF;->bottom:F

    sub-float/2addr v4, v1

    iget v5, p2, Landroid/graphics/RectF;->right:F

    add-float/2addr v5, v0

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    add-float/2addr p2, v1

    invoke-virtual {v2, v3, v4, v5, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 403
    iget p2, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, p2, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_92

    const/4 p1, 0x2

    return p1

    :cond_92
    const/4 p1, -0x2

    return p1
.end method

.method public undoAll()V
    .registers 3

    .line 141
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->remAll()V

    .line 142
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    .line 143
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->getCount()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;->masksCountChanged(I)V

    return-void
.end method

.method public undoOp()V
    .registers 3

    .line 146
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->remLast()V

    .line 147
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->invalidate()V

    .line 148
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;->masks:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BmpPathMasks;->getCount()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$OnMaskChange;->masksCountChanged(I)V

    return-void
.end method
