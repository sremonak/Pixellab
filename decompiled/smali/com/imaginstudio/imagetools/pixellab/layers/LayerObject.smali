.class public Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;
.super Landroid/view/View;
.source "LayerObject.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnTextNotifyLayers;
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnShapeNotifyLayers;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;,
        Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;
    }
.end annotation


# static fields
.field static final autoScrollVelocity:F


# instance fields
.field bmpBorderPaint:Landroid/graphics/Paint;

.field bmpPaint:Landroid/graphics/Paint;

.field bounds:Landroid/graphics/RectF;

.field buttonsActiveColorFilter:Landroid/graphics/ColorFilter;

.field buttonsArea:Landroid/graphics/RectF;

.field buttonsColorFilter:Landroid/graphics/ColorFilter;

.field checkMarkBounds:Landroid/graphics/RectF;

.field checkMarkPath:Landroid/graphics/Path;

.field checked:Z

.field checkers:Landroid/graphics/drawable/Drawable;

.field contentArea:Landroid/graphics/RectF;

.field dY:F

.field deleteButton:Landroid/graphics/RectF;

.field deleteDrawable:Landroid/graphics/drawable/Drawable;

.field dragArea:Landroid/graphics/RectF;

.field private dragCirclesRadii:F

.field drawableBounds:Landroid/graphics/RectF;

.field editButton:Landroid/graphics/RectF;

.field editDrawable:Landroid/graphics/drawable/Drawable;

.field hideButton:Landroid/graphics/RectF;

.field hideDrawable:Landroid/graphics/drawable/Drawable;

.field layerActionListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;

.field lockButton:Landroid/graphics/RectF;

.field lockDrawable:Landroid/graphics/drawable/Drawable;

.field padding:I

.field paddingBg:I

.field pntBg:Landroid/graphics/Paint;

.field pntButtonsBg:Landroid/graphics/Paint;

.field pntDrag:Landroid/graphics/Paint;

.field pntSelectBg:Landroid/graphics/Paint;

.field pntSelectBorder:Landroid/graphics/Paint;

.field pntSelectCheck:Landroid/graphics/Paint;

.field pntSeparator:Landroid/graphics/Paint;

.field previousY:F

.field public reference:Ljava/lang/String;

.field referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

.field referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

.field scrollAnimation:Landroid/animation/AnimatorSet;

.field selectButton:Landroid/graphics/RectF;

.field selectButtonCenter:Landroid/graphics/PointF;

.field selectButtonRadius:F

.field selectionMode:Z

.field textView:Landroid/widget/TextView;

.field textViewNeedsRedraw:Z

.field touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x96

    .line 56
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    int-to-float v0, v0

    sput v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->autoScrollVelocity:F

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Z)V
    .registers 10

    .line 134
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 40
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpPaint:Landroid/graphics/Paint;

    .line 41
    new-instance p1, Landroid/graphics/Paint;

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpBorderPaint:Landroid/graphics/Paint;

    const/4 p1, 0x0

    .line 42
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 43
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 44
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->reference:Ljava/lang/String;

    .line 45
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 p1, 0x3

    .line 47
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->padding:I

    const/4 v1, 0x4

    .line 48
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->paddingBg:I

    const/high16 v1, 0x3f800000    # 1.0f

    .line 51
    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragCirclesRadii:F

    .line 55
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    .line 59
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntBg:Landroid/graphics/Paint;

    .line 60
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntButtonsBg:Landroid/graphics/Paint;

    .line 61
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntDrag:Landroid/graphics/Paint;

    .line 62
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSeparator:Landroid/graphics/Paint;

    .line 63
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBg:Landroid/graphics/Paint;

    .line 64
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBorder:Landroid/graphics/Paint;

    .line 65
    new-instance v1, Landroid/graphics/Paint;

    invoke-direct {v1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectCheck:Landroid/graphics/Paint;

    .line 73
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const-string v2, "#68768a"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsColorFilter:Landroid/graphics/ColorFilter;

    .line 74
    new-instance v1, Landroid/graphics/PorterDuffColorFilter;

    const-string v2, "#e37b7b"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2, v3}, Landroid/graphics/PorterDuffColorFilter;-><init>(ILandroid/graphics/PorterDuff$Mode;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsActiveColorFilter:Landroid/graphics/ColorFilter;

    const/4 v1, 0x0

    .line 75
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectionMode:Z

    .line 76
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checked:Z

    .line 77
    new-instance v1, Landroid/graphics/Path;

    invoke-direct {v1}, Landroid/graphics/Path;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkPath:Landroid/graphics/Path;

    .line 78
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textViewNeedsRedraw:Z

    .line 413
    new-instance v1, Landroid/graphics/RectF;

    const/16 v2, 0x1e

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v3

    int-to-float v3, v3

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v2

    int-to-float v2, v2

    const/4 v4, 0x0

    invoke-direct {v1, v4, v4, v3, v2}, Landroid/graphics/RectF;-><init>(FFFF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    .line 135
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->reference:Ljava/lang/String;

    .line 136
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    .line 137
    iput-boolean p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectionMode:Z

    .line 138
    sget-object p4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object p4

    if-eqz p4, :cond_cb

    .line 140
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p3, v1, :cond_be

    .line 141
    invoke-virtual {p4, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getShapeByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 142
    invoke-virtual {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setLayersListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnShapeNotifyLayers;)V

    goto :goto_cb

    .line 143
    :cond_be
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p3, v1, :cond_cb

    .line 144
    invoke-virtual {p4, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getTextByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 145
    invoke-virtual {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setLayersListener(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnTextNotifyLayers;)V

    .line 148
    :cond_cb
    :goto_cb
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 149
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpPaint:Landroid/graphics/Paint;

    invoke-virtual {p2, v0}, Landroid/graphics/Paint;->setDither(Z)V

    .line 150
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpPaint:Landroid/graphics/Paint;

    const/16 p3, 0xe6

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 151
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpBorderPaint:Landroid/graphics/Paint;

    const-string p3, "#aa000000"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 152
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpBorderPaint:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 153
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpBorderPaint:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 154
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f08010f

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkers:Landroid/graphics/drawable/Drawable;

    .line 155
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f0801cf

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editDrawable:Landroid/graphics/drawable/Drawable;

    .line 156
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f0801ce

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteDrawable:Landroid/graphics/drawable/Drawable;

    .line 157
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f0801d2

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideDrawable:Landroid/graphics/drawable/Drawable;

    .line 158
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getContext()Landroid/content/Context;

    move-result-object p2

    const p3, 0x7f0801d3

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockDrawable:Landroid/graphics/drawable/Drawable;

    .line 159
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editDrawable:Landroid/graphics/drawable/Drawable;

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsColorFilter:Landroid/graphics/ColorFilter;

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 160
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteDrawable:Landroid/graphics/drawable/Drawable;

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsColorFilter:Landroid/graphics/ColorFilter;

    invoke-virtual {p2, p3}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 161
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntBg:Landroid/graphics/Paint;

    const-string p3, "#f4f4f4"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 162
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntButtonsBg:Landroid/graphics/Paint;

    const-string p3, "#cfcfcf"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 163
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntDrag:Landroid/graphics/Paint;

    const-string p3, "#918d91"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 164
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSeparator:Landroid/graphics/Paint;

    const-string p3, "#d1d1d1"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 165
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSeparator:Landroid/graphics/Paint;

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 166
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBorder:Landroid/graphics/Paint;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 167
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBorder:Landroid/graphics/Paint;

    const-string p3, "#6d6d6d"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 168
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBorder:Landroid/graphics/Paint;

    sget-object p3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 169
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBg:Landroid/graphics/Paint;

    const-string p3, "#dddddd"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 170
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectCheck:Landroid/graphics/Paint;

    const-string p3, "#2d939c"

    invoke-static {p3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p3

    invoke-virtual {p2, p3}, Landroid/graphics/Paint;->setColor(I)V

    .line 171
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectCheck:Landroid/graphics/Paint;

    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p1

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 172
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectCheck:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private clickAll()V
    .registers 3

    .line 539
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_c

    .line 540
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->selectMe()V

    return-void

    .line 541
    :cond_c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_17

    .line 542
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->selectMe()V

    :cond_17
    return-void
.end method

.method private clickDelete()V
    .registers 5

    .line 531
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getTextContain()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v0

    if-eqz v0, :cond_10

    .line 533
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->reference:Ljava/lang/String;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeObjectByReference(Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/lang/String;Z)V

    .line 535
    :cond_10
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->layerActionListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;

    invoke-interface {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;->deleteMyView(Landroid/view/View;)V

    return-void
.end method

.method private clickEdit()V
    .registers 5

    .line 503
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickAll()V

    .line 504
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->layerActionListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;

    if-eqz v0, :cond_28

    const/4 v0, 0x0

    .line 505
    filled-new-array {v0, v0}, [I

    move-result-object v1

    .line 506
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getLocationInWindow([I)V

    .line 507
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    .line 508
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    invoke-virtual {v3, v2}, Landroid/graphics/RectF;->round(Landroid/graphics/Rect;)V

    .line 509
    aget v0, v1, v0

    const/4 v3, 0x1

    aget v1, v1, v3

    invoke-virtual {v2, v0, v1}, Landroid/graphics/Rect;->offset(II)V

    .line 510
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->layerActionListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-interface {v0, p0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;->clickedEditButton(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Landroid/graphics/Rect;)V

    :cond_28
    return-void
.end method

.method private clickHide()V
    .registers 3

    .line 515
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_12

    .line 516
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isHidden()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setHidden(Z)V

    goto :goto_23

    .line 517
    :cond_12
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_23

    .line 518
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isHidden()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setHidden(Z)V

    .line 520
    :cond_23
    :goto_23
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->invalidate()V

    return-void
.end method

.method private clickLock()V
    .registers 3

    .line 523
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_12

    .line 524
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isLocked()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setLocked(Z)V

    goto :goto_23

    .line 525
    :cond_12
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_23

    .line 526
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isLocked()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setLocked(Z)V

    .line 528
    :cond_23
    :goto_23
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->invalidate()V

    return-void
.end method

.method private clickSelect()V
    .registers 2

    .line 546
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checked:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checked:Z

    .line 547
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->invalidate()V

    return-void
.end method

.method private drawDragArea(Landroid/graphics/Canvas;)V
    .registers 8

    .line 301
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragCirclesRadii:F

    add-float/2addr v0, v1

    const/4 v1, 0x0

    .line 303
    :goto_8
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    cmpg-float v2, v0, v2

    if-gez v2, :cond_4b

    .line 304
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    const/high16 v4, 0x3e800000    # 0.25f

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    const/high16 v3, 0x3fc00000    # 1.5f

    if-eqz v1, :cond_2a

    .line 306
    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragCirclesRadii:F

    div-float/2addr v4, v3

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntDrag:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v4, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 308
    :cond_2a
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->width()F

    move-result v4

    const/high16 v5, 0x3f400000    # 0.75f

    mul-float/2addr v4, v5

    add-float/2addr v2, v4

    if-eqz v1, :cond_42

    .line 310
    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragCirclesRadii:F

    div-float/2addr v4, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntDrag:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v0, v4, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_42
    const/high16 v2, 0x40000000    # 2.0f

    .line 312
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragCirclesRadii:F

    mul-float/2addr v3, v2

    add-float/2addr v0, v3

    xor-int/lit8 v1, v1, 0x1

    goto :goto_8

    :cond_4b
    return-void
.end method

.method private drawSeparator(Landroid/graphics/Canvas;)V
    .registers 18

    move-object/from16 v0, p0

    .line 317
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/4 v8, 0x0

    mul-float/2addr v2, v8

    add-float v4, v1, v2

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    const/high16 v9, 0x3f800000    # 1.0f

    mul-float/2addr v2, v9

    add-float v6, v1, v2

    iget-object v7, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSeparator:Landroid/graphics/Paint;

    move-object/from16 v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 318
    iget-boolean v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectionMode:Z

    if-nez v1, :cond_78

    .line 319
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v11

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v2, v8

    add-float v12, v1, v2

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v2, v9

    add-float v14, v1, v2

    iget-object v15, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSeparator:Landroid/graphics/Paint;

    move-object/from16 v10, p1

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 320
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget v11, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v12

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget v13, v1, Landroid/graphics/RectF;->right:F

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result v14

    iget-object v15, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSeparator:Landroid/graphics/Paint;

    invoke-virtual/range {v10 .. v15}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    :cond_78
    return-void
.end method

.method public static pxToDp(F)I
    .registers 2

    .line 131
    invoke-static {}, Landroid/content/res/Resources;->getSystem()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr p0, v0

    float-to-int p0, p0

    return p0
.end method

.method private requestNoIntercept()V
    .registers 3

    .line 592
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getLayerHolderScroll()Landroid/widget/ScrollView;

    move-result-object v0

    if-eqz v0, :cond_12

    .line 593
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getLayerHolderScroll()Landroid/widget/ScrollView;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/ScrollView;->requestDisallowInterceptTouchEvent(Z)V

    :cond_12
    return-void
.end method


# virtual methods
.method cancelAnimation()V
    .registers 2

    .line 551
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->scrollAnimation:Landroid/animation/AnimatorSet;

    if-eqz v0, :cond_7

    .line 552
    invoke-virtual {v0}, Landroid/animation/AnimatorSet;->cancel()V

    :cond_7
    return-void
.end method

.method drawDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V
    .registers 3

    if-eqz p1, :cond_5

    .line 208
    invoke-virtual {p1, p2}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_5
    return-void
.end method

.method drawShapeBmp(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V
    .registers 11

    .line 292
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    invoke-virtual {p2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    const/4 v4, 0x0

    const/4 v5, 0x1

    move-object v0, p0

    move-object v3, p3

    invoke-virtual/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->fitRect(IILandroid/graphics/RectF;ZZ)Landroid/graphics/RectF;

    move-result-object p3

    .line 293
    invoke-virtual {p2}, Landroid/graphics/Bitmap;->hasAlpha()Z

    move-result v1

    if-eqz v1, :cond_40

    .line 294
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkers:Landroid/graphics/drawable/Drawable;

    iget v2, p3, Landroid/graphics/RectF;->left:F

    float-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v2

    double-to-int v2, v2

    iget v3, p3, Landroid/graphics/RectF;->top:F

    float-to-double v3, v3

    invoke-static {v3, v4}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v3

    double-to-int v3, v3

    iget v4, p3, Landroid/graphics/RectF;->right:F

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->floor(D)D

    move-result-wide v4

    double-to-int v4, v4

    iget v5, p3, Landroid/graphics/RectF;->bottom:F

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->floor(D)D

    move-result-wide v5

    double-to-int v5, v5

    invoke-virtual {v1, v2, v3, v4, v5}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 295
    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkers:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    :cond_40
    const/4 v1, 0x0

    .line 297
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, v1, p3, v2}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 298
    iget-object p2, v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bmpBorderPaint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p2}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    return-void
.end method

.method durationFromDistance(I)J
    .registers 6

    const/4 v0, 0x2

    if-ge p1, v0, :cond_6

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_6
    int-to-float p1, p1

    .line 180
    sget v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->autoScrollVelocity:F

    div-float/2addr p1, v0

    float-to-long v0, p1

    const-wide/16 v2, 0x3e8

    mul-long/2addr v0, v2

    const-wide/16 v2, 0xc8

    invoke-static {v2, v3, v0, v1}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0
.end method

.method fitRect(IILandroid/graphics/RectF;ZZ)Landroid/graphics/RectF;
    .registers 8

    .line 286
    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result v0

    int-to-float p1, p1

    div-float/2addr v0, p1

    invoke-virtual {p3}, Landroid/graphics/RectF;->height()F

    move-result v1

    int-to-float p2, p2

    div-float/2addr v1, p2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    .line 287
    new-instance v1, Landroid/graphics/RectF;

    mul-float/2addr p1, v0

    mul-float/2addr p2, v0

    const/4 v0, 0x0

    invoke-direct {v1, v0, v0, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    if-eqz p4, :cond_23

    .line 288
    invoke-virtual {p3}, Landroid/graphics/RectF;->centerX()F

    move-result p1

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    goto :goto_27

    :cond_23
    iget p1, p3, Landroid/graphics/RectF;->left:F

    iget p2, v1, Landroid/graphics/RectF;->left:F

    :goto_27
    sub-float/2addr p1, p2

    if-eqz p5, :cond_33

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    goto :goto_37

    :cond_33
    iget p2, p3, Landroid/graphics/RectF;->top:F

    iget p3, v1, Landroid/graphics/RectF;->top:F

    :goto_37
    sub-float/2addr p2, p3

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->offset(FF)V

    return-object v1
.end method

.method public imageChanged(Z)V
    .registers 2

    if-nez p1, :cond_5

    .line 108
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->postInvalidate()V

    :cond_5
    return-void
.end method

.method initTextView()V
    .registers 5

    .line 86
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textViewNeedsRedraw:Z

    if-nez v0, :cond_a

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    if-nez v0, :cond_9

    goto :goto_a

    :cond_9
    return-void

    .line 87
    :cond_a
    :goto_a
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    .line 88
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    if-eqz v1, :cond_1e

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->returnText()Ljava/lang/String;

    move-result-object v1

    goto :goto_20

    :cond_1e
    const-string v1, "empty"

    :goto_20
    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 89
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    if-eqz v0, :cond_31

    .line 90
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 92
    :cond_31
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 93
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    sget-object v2, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 94
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v1, v2}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 95
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v1

    float-to-int v1, v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    float-to-int v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/widget/TextView;->layout(IIII)V

    .line 96
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    invoke-virtual {v0, v3, v3}, Landroid/widget/TextView;->measure(II)V

    .line 97
    iput-boolean v3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textViewNeedsRedraw:Z

    return-void
.end method

.method initializeRect()V
    .registers 2

    .line 325
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    if-nez v0, :cond_b

    .line 326
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    .line 328
    :cond_b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    if-nez v0, :cond_16

    .line 329
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    .line 331
    :cond_16
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    if-nez v0, :cond_21

    .line 332
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    .line 334
    :cond_21
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    if-nez v0, :cond_2c

    .line 335
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    .line 337
    :cond_2c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    if-nez v0, :cond_37

    .line 338
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    .line 340
    :cond_37
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    if-nez v0, :cond_42

    .line 341
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    .line 343
    :cond_42
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    if-nez v0, :cond_4d

    .line 344
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    .line 346
    :cond_4d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    if-nez v0, :cond_58

    .line 347
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    .line 349
    :cond_58
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    if-nez v0, :cond_63

    .line 350
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    .line 352
    :cond_63
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    if-nez v0, :cond_6e

    .line 353
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    :cond_6e
    return-void
.end method

.method public isChecked()Z
    .registers 2

    .line 118
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checked:Z

    return v0
.end method

.method isObjectHidden()Z
    .registers 3

    .line 199
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_d

    .line 200
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isHidden()Z

    move-result v0

    return v0

    .line 201
    :cond_d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_1a

    .line 202
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isHidden()Z

    move-result v0

    return v0

    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

.method isObjectLocked()Z
    .registers 3

    .line 191
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_d

    .line 192
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isLocked()Z

    move-result v0

    return v0

    .line 193
    :cond_d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_1a

    .line 194
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isLocked()Z

    move-result v0

    return v0

    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

.method isObjectSelected()Z
    .registers 3

    .line 183
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_d

    .line 184
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedText:Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected()Z

    move-result v0

    return v0

    .line 185
    :cond_d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_1a

    .line 186
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected()Z

    move-result v0

    return v0

    :cond_1a
    const/4 v0, 0x0

    return v0
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 7

    .line 213
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 214
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    if-nez v0, :cond_9

    goto/16 :goto_115

    .line 218
    :cond_9
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->isObjectSelected()Z

    move-result v0

    if-eqz v0, :cond_18

    .line 219
    const-string v0, "#2196f3"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->drawColor(I)V

    .line 222
    :cond_18
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 224
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawDragArea(Landroid/graphics/Canvas;)V

    .line 226
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectionMode:Z

    if-nez v0, :cond_9b

    .line 227
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$layers$LayerObject$TouchMode:[I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_55

    const/4 v1, 0x2

    if-eq v0, v1, :cond_4d

    const/4 v1, 0x3

    if-eq v0, v1, :cond_45

    const/4 v1, 0x4

    if-eq v0, v1, :cond_3d

    goto :goto_5c

    .line 238
    :cond_3d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntButtonsBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_5c

    .line 235
    :cond_45
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntButtonsBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_5c

    .line 232
    :cond_4d
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntButtonsBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    goto :goto_5c

    .line 229
    :cond_55
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntButtonsBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawRect(Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 242
    :goto_5c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V

    .line 244
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V

    .line 245
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->isObjectHidden()Z

    move-result v0

    if-eqz v0, :cond_74

    .line 246
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideDrawable:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsActiveColorFilter:Landroid/graphics/ColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_7b

    .line 248
    :cond_74
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideDrawable:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsColorFilter:Landroid/graphics/ColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 250
    :goto_7b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->isObjectLocked()Z

    move-result v0

    if-eqz v0, :cond_89

    .line 251
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockDrawable:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsActiveColorFilter:Landroid/graphics/ColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    goto :goto_90

    .line 253
    :cond_89
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockDrawable:Landroid/graphics/drawable/Drawable;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsColorFilter:Landroid/graphics/ColorFilter;

    invoke-virtual {v0, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(Landroid/graphics/ColorFilter;)V

    .line 255
    :goto_90
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V

    .line 256
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockDrawable:Landroid/graphics/drawable/Drawable;

    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawDrawable(Landroid/graphics/drawable/Drawable;Landroid/graphics/Canvas;)V

    goto :goto_cc

    .line 258
    :cond_9b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const v1, 0x3e4ccccd    # 0.2f

    mul-float/2addr v0, v1

    .line 259
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_select:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne v1, v2, :cond_ba

    .line 260
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButtonCenter:Landroid/graphics/PointF;

    iget v1, v1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButtonCenter:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButtonRadius:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBg:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2, v3, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 262
    :cond_ba
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectBorder:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v0, v0, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 263
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checked:Z

    if-eqz v0, :cond_cc

    .line 264
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkPath:Landroid/graphics/Path;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->pntSelectCheck:Landroid/graphics/Paint;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 268
    :cond_cc
    :goto_cc
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawSeparator(Landroid/graphics/Canvas;)V

    .line 270
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_e9

    .line 271
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getCurrBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    if-eqz v0, :cond_115

    .line 272
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->referencedShape:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getCurrBitmap()Landroid/graphics/Bitmap;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawShapeBmp(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;)V

    return-void

    .line 274
    :cond_e9
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v0, v1, :cond_115

    .line 275
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->initTextView()V

    .line 277
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getMeasuredHeight()I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v0, v1

    .line 278
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 279
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    sub-float/2addr v2, v0

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->translate(FF)V

    .line 280
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textView:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->draw(Landroid/graphics/Canvas;)V

    .line 281
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    :cond_115
    :goto_115
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 8

    .line 358
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 359
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->initializeRect()V

    .line 360
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    int-to-float p1, p1

    int-to-float p2, p2

    const/4 p4, 0x0

    invoke-virtual {p3, p4, p4, p1, p2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 362
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->bottom:F

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->paddingBg:I

    int-to-float p3, p3

    sub-float/2addr p2, p3

    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    .line 363
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 364
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p3

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result p4

    sub-float/2addr p3, p4

    add-float/2addr p2, p3

    iput p2, p1, Landroid/graphics/RectF;->left:F

    .line 365
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 366
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iput p2, p1, Landroid/graphics/RectF;->right:F

    .line 367
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->width()F

    move-result p2

    const p3, 0x3df5c28f    # 0.12f

    mul-float/2addr p2, p3

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    iget p3, p3, Landroid/graphics/RectF;->left:F

    add-float/2addr p2, p3

    iput p2, p1, Landroid/graphics/RectF;->left:F

    .line 368
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 369
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iput p2, p1, Landroid/graphics/RectF;->right:F

    .line 370
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 371
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 372
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 373
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 374
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p2

    const/high16 p3, 0x3f000000    # 0.5f

    mul-float/2addr p2, p3

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    iget p4, p4, Landroid/graphics/RectF;->left:F

    add-float/2addr p2, p4

    iput p2, p1, Landroid/graphics/RectF;->right:F

    .line 375
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p2

    mul-float/2addr p2, p3

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    iget p4, p4, Landroid/graphics/RectF;->top:F

    add-float/2addr p2, p4

    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    .line 376
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->right:F

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->width()F

    move-result p4

    mul-float/2addr p4, p3

    sub-float/2addr p2, p4

    iput p2, p1, Landroid/graphics/RectF;->left:F

    .line 377
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    iget p2, p1, Landroid/graphics/RectF;->bottom:F

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result p4

    mul-float/2addr p4, p3

    sub-float/2addr p2, p4

    iput p2, p1, Landroid/graphics/RectF;->top:F

    .line 378
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p3

    const p4, 0x3eb33333    # 0.35f

    mul-float/2addr p3, p4

    add-float/2addr p2, p3

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget p3, p3, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v0

    mul-float/2addr v0, p4

    add-float/2addr p3, v0

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget p4, p4, Landroid/graphics/RectF;->left:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v0

    const v1, 0x3f266666    # 0.65f

    mul-float/2addr v0, v1

    add-float/2addr p4, v0

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->height()F

    move-result v2

    mul-float/2addr v2, v1

    add-float/2addr v0, v2

    invoke-virtual {p1, p2, p3, p4, v0}, Landroid/graphics/RectF;->set(FFFF)V

    .line 380
    new-instance p1, Landroid/graphics/PointF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result p2

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->centerY()F

    move-result p3

    invoke-direct {p1, p2, p3}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButtonCenter:Landroid/graphics/PointF;

    .line 381
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->width()F

    move-result p1

    const p2, 0x3f8ccccd    # 1.1f

    mul-float/2addr p1, p2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButtonRadius:F

    .line 383
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->right:F

    iput p2, p1, Landroid/graphics/RectF;->left:F

    .line 384
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->top:F

    iput p2, p1, Landroid/graphics/RectF;->bottom:F

    .line 385
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iput p2, p1, Landroid/graphics/RectF;->right:F

    .line 386
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->bottom:F

    iput p2, p1, Landroid/graphics/RectF;->top:F

    .line 388
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editDrawable:Landroid/graphics/drawable/Drawable;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setDrawableBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;)V

    .line 389
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideDrawable:Landroid/graphics/drawable/Drawable;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setDrawableBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;)V

    .line 390
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockDrawable:Landroid/graphics/drawable/Drawable;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setDrawableBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;)V

    .line 391
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteDrawable:Landroid/graphics/drawable/Drawable;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setDrawableBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;)V

    .line 393
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->padding:I

    int-to-float p3, p2

    int-to-float p2, p2

    invoke-virtual {p1, p3, p2}, Landroid/graphics/RectF;->inset(FF)V

    .line 394
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/graphics/RectF;->height()F

    move-result p1

    const/high16 p2, 0x41900000    # 18.0f

    div-float/2addr p1, p2

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragCirclesRadii:F

    .line 396
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectButton:Landroid/graphics/RectF;

    invoke-virtual {p1, p2}, Landroid/graphics/RectF;->set(Landroid/graphics/RectF;)V

    .line 397
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    const/4 p2, 0x2

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p3

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    invoke-virtual {p1, p3, p2}, Landroid/graphics/RectF;->inset(FF)V

    .line 399
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkPath:Landroid/graphics/Path;

    invoke-virtual {p1}, Landroid/graphics/Path;->reset()V

    .line 400
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkPath:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p3

    const p4, 0x3e0b4396    # 0.136f

    mul-float/2addr p3, p4

    add-float/2addr p2, p3

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    iget p3, p3, Landroid/graphics/RectF;->top:F

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result p4

    const v0, 0x3ed78d50    # 0.421f

    mul-float/2addr p4, v0

    add-float/2addr p3, p4

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 401
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkPath:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p3

    const p4, 0x3ed47ae1    # 0.415f

    mul-float/2addr p3, p4

    add-float/2addr p2, p3

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    iget p3, p3, Landroid/graphics/RectF;->top:F

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result p4

    const v0, 0x3f31a9fc    # 0.694f

    mul-float/2addr p4, v0

    add-float/2addr p3, p4

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 402
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkPath:Landroid/graphics/Path;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    invoke-virtual {p3}, Landroid/graphics/RectF;->width()F

    move-result p3

    const p4, 0x3f58d4fe    # 0.847f

    mul-float/2addr p3, p4

    add-float/2addr p2, p3

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    iget p3, p3, Landroid/graphics/RectF;->top:F

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checkMarkBounds:Landroid/graphics/RectF;

    invoke-virtual {p4}, Landroid/graphics/RectF;->height()F

    move-result p4

    const v0, 0x3e86a7f0    # 0.263f

    mul-float/2addr p4, v0

    add-float/2addr p3, p4

    invoke-virtual {p1, p2, p3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 404
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->contentArea:Landroid/graphics/RectF;

    const/4 p2, 0x5

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p3

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result p2

    invoke-virtual {p1, p3, p2}, Landroid/graphics/RectF;->inset(FF)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 8

    .line 448
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result v0

    .line 449
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v1, :cond_a7

    if-eq v1, v3, :cond_33

    const/4 v4, 0x2

    if-eq v1, v4, :cond_16

    const/4 v0, 0x3

    if-eq v1, v0, :cond_33

    goto/16 :goto_e5

    .line 463
    :cond_16
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne p1, v1, :cond_e5

    .line 464
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->requestNoIntercept()V

    .line 465
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->previousY:F

    sub-float p1, v0, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dY:F

    .line 466
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getY()F

    move-result p1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dY:F

    add-float/2addr p1, v1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setConfinedY(F)V

    .line 467
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->previousY:F

    goto/16 :goto_e5

    .line 472
    :cond_33
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v4, 0x12c

    invoke-virtual {v0, v4, v5}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 474
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne v0, v1, :cond_5e

    .line 475
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->cancelAnimation()V

    .line 476
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->layerActionListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;

    if-eqz v0, :cond_5e

    .line 477
    invoke-interface {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;->dragLayerFinish(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;)V

    .line 480
    :cond_5e
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->updateTouchMode(Landroid/view/MotionEvent;)Z

    move-result p1

    if-eqz p1, :cond_9f

    .line 481
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_delete:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne p1, v0, :cond_6e

    .line 482
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickDelete()V

    goto :goto_9f

    .line 483
    :cond_6e
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_hide:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne p1, v0, :cond_78

    .line 484
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickHide()V

    goto :goto_9f

    .line 485
    :cond_78
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_lock:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne p1, v0, :cond_82

    .line 486
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickLock()V

    goto :goto_9f

    .line 487
    :cond_82
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_edit:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne p1, v0, :cond_8c

    .line 488
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickEdit()V

    goto :goto_9f

    .line 489
    :cond_8c
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_select:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne p1, v0, :cond_96

    .line 490
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickSelect()V

    goto :goto_9f

    .line 491
    :cond_96
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne p1, v0, :cond_9f

    .line 492
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->clickAll()V

    .line 495
    :cond_9f
    :goto_9f
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->invalidate()V

    .line 496
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto :goto_e5

    .line 451
    :cond_a7
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->updateTouchMode(Landroid/view/MotionEvent;)Z

    .line 452
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne p1, v1, :cond_d6

    .line 453
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bringToFront()V

    .line 454
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->previousY:F

    const/4 p1, 0x0

    .line 455
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dY:F

    .line 456
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const v0, 0x3f333333    # 0.7f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v0, 0xc8

    invoke-virtual {p1, v0, v1}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 v0, 0x3f400000    # 0.75f

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v2}, Landroid/view/ViewPropertyAnimator;->setListener(Landroid/animation/Animator$AnimatorListener;)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 458
    :cond_d6
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-eq p1, v0, :cond_e5

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-eq p1, v0, :cond_e5

    .line 459
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->invalidate()V

    :cond_e5
    :goto_e5
    return v3
.end method

.method public selectionChanged(Z)V
    .registers 2

    .line 102
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->postInvalidate()V

    return-void
.end method

.method setConfinedY(F)V
    .registers 12

    .line 557
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->cancelAnimation()V

    .line 558
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getLayerHolderScroll()Landroid/widget/ScrollView;

    move-result-object v0

    .line 559
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v1

    sget v2, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    add-int/2addr v1, v2

    .line 560
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v3

    add-int/2addr v2, v3

    sget v3, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    sub-int/2addr v2, v3

    sget v3, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    sub-int/2addr v2, v3

    int-to-float v3, v1

    cmpg-float v4, p1, v3

    const/4 v5, 0x2

    .line 561
    const-string v6, "Y"

    const-string v7, "scrollY"

    const/4 v8, 0x1

    const/4 v9, 0x0

    if-gtz v4, :cond_84

    .line 562
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setY(F)V

    .line 564
    sget p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    sub-int/2addr v1, p1

    .line 565
    invoke-static {v9, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    .line 566
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v2

    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 567
    filled-new-array {v9}, [I

    move-result-object v3

    invoke-static {v0, v7, v3}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->durationFromDistance(I)J

    move-result-wide v2

    invoke-virtual {v0, v2, v3}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 568
    new-instance v2, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v2}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v2}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-float p1, p1

    .line 569
    new-array v2, v8, [F

    aput p1, v2, v9

    invoke-static {p0, v6, v2}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->durationFromDistance(I)J

    move-result-wide v1

    invoke-virtual {p1, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 570
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 571
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->scrollAnimation:Landroid/animation/AnimatorSet;

    .line 572
    new-array v2, v5, [Landroid/animation/Animator;

    aput-object v0, v2, v9

    aput-object p1, v2, v8

    invoke-virtual {v1, v2}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 573
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->scrollAnimation:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    return-void

    :cond_84
    int-to-float v1, v2

    cmpl-float v3, p1, v1

    if-ltz v3, :cond_102

    .line 575
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setY(F)V

    .line 576
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getParent()Landroid/view/ViewParent;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getHeight()I

    move-result p1

    invoke-virtual {v0}, Landroid/widget/ScrollView;->getHeight()I

    move-result v1

    sub-int/2addr p1, v1

    .line 577
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getHeight()I

    move-result v1

    sget v3, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->height:I

    sub-int/2addr v1, v3

    sget v3, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->verticalMargin:I

    sub-int/2addr v1, v3

    sub-int v2, v1, v2

    .line 578
    invoke-static {v9, v2}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 579
    invoke-virtual {v0}, Landroid/widget/ScrollView;->getScrollY()I

    move-result v3

    sub-int v3, p1, v3

    invoke-static {v9, v3}, Ljava/lang/Math;->max(II)I

    move-result v3

    .line 580
    filled-new-array {p1}, [I

    move-result-object p1

    invoke-static {v0, v7, p1}, Landroid/animation/ObjectAnimator;->ofInt(Ljava/lang/Object;Ljava/lang/String;[I)Landroid/animation/ObjectAnimator;

    move-result-object p1

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->durationFromDistance(I)J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object p1

    .line 581
    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {p1, v0}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    int-to-float v0, v1

    .line 582
    new-array v1, v8, [F

    aput v0, v1, v9

    invoke-static {p0, v6, v1}, Landroid/animation/ObjectAnimator;->ofFloat(Ljava/lang/Object;Ljava/lang/String;[F)Landroid/animation/ObjectAnimator;

    move-result-object v0

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->durationFromDistance(I)J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroid/animation/ObjectAnimator;->setDuration(J)Landroid/animation/ObjectAnimator;

    move-result-object v0

    .line 583
    new-instance v1, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v1}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-virtual {v0, v1}, Landroid/animation/ObjectAnimator;->setInterpolator(Landroid/animation/TimeInterpolator;)V

    .line 584
    new-instance v1, Landroid/animation/AnimatorSet;

    invoke-direct {v1}, Landroid/animation/AnimatorSet;-><init>()V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->scrollAnimation:Landroid/animation/AnimatorSet;

    .line 585
    new-array v2, v5, [Landroid/animation/Animator;

    aput-object p1, v2, v9

    aput-object v0, v2, v8

    invoke-virtual {v1, v2}, Landroid/animation/AnimatorSet;->playTogether([Landroid/animation/Animator;)V

    .line 586
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->scrollAnimation:Landroid/animation/AnimatorSet;

    invoke-virtual {p1}, Landroid/animation/AnimatorSet;->start()V

    return-void

    .line 588
    :cond_102
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->setY(F)V

    return-void
.end method

.method setDrawableBounds(Landroid/graphics/drawable/Drawable;Landroid/graphics/RectF;)V
    .registers 6

    if-eqz p1, :cond_37

    if-nez p2, :cond_5

    goto :goto_37

    .line 410
    :cond_5
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    sub-float/2addr v1, v2

    invoke-virtual {p2}, Landroid/graphics/RectF;->centerY()F

    move-result p2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    sub-float/2addr p2, v2

    invoke-virtual {v0, v1, p2}, Landroid/graphics/RectF;->offset(FF)V

    .line 411
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    iget p2, p2, Landroid/graphics/RectF;->left:F

    float-to-int p2, p2

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    iget v0, v0, Landroid/graphics/RectF;->top:F

    float-to-int v0, v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    float-to-int v1, v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->drawableBounds:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->bottom:F

    float-to-int v2, v2

    invoke-virtual {p1, p2, v0, v1, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    :cond_37
    :goto_37
    return-void
.end method

.method public setLayerActionListener(Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;)V
    .registers 2

    .line 127
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->layerActionListener:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$OnLayerAction;

    return-void
.end method

.method public setSelectionMode(Z)V
    .registers 3

    const/4 v0, 0x0

    .line 113
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->checked:Z

    .line 114
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectionMode:Z

    .line 115
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->invalidate()V

    return-void
.end method

.method public textChanged()V
    .registers 2

    const/4 v0, 0x1

    .line 81
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->textViewNeedsRedraw:Z

    .line 82
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->postInvalidate()V

    return-void
.end method

.method updateTouchMode(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 415
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    .line 416
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->bounds:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_ba

    .line 417
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->selectionMode:Z

    if-eqz v1, :cond_4a

    .line 418
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    if-eqz v1, :cond_2e

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_2e

    .line 419
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto/16 :goto_be

    .line 420
    :cond_2e
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->buttonsArea:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v1, v2, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_44

    .line 421
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_select:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto/16 :goto_be

    .line 423
    :cond_44
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto/16 :goto_be

    .line 426
    :cond_4a
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->dragArea:Landroid/graphics/RectF;

    if-eqz v1, :cond_61

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_61

    .line 427
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto :goto_be

    .line 428
    :cond_61
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->deleteButton:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_76

    .line 429
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_delete:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto :goto_be

    .line 430
    :cond_76
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->hideButton:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_8b

    .line 431
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_hide:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto :goto_be

    .line 432
    :cond_8b
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->lockButton:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_a0

    .line 433
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_lock:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto :goto_be

    .line 434
    :cond_a0
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->editButton:Landroid/graphics/RectF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    invoke-virtual {v1, v2, p1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_b5

    .line 435
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_edit:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto :goto_be

    .line 437
    :cond_b5
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    goto :goto_be

    .line 441
    :cond_ba
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    .line 443
    :goto_be
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;->touchMode:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    if-ne v0, p1, :cond_c4

    const/4 p1, 0x1

    return p1

    :cond_c4
    const/4 p1, 0x0

    return p1
.end method
