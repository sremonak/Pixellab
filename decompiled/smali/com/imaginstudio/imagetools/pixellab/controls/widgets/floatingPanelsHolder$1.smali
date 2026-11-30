.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder$1;
.super Landroid/graphics/drawable/Drawable;
.source "floatingPanelsHolder.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field pntGradient:Landroid/graphics/Paint;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder;)V
    .registers 3

    .line 25
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder;

    invoke-direct {p0}, Landroid/graphics/drawable/Drawable;-><init>()V

    .line 26
    new-instance p1, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p1, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder$1;->pntGradient:Landroid/graphics/Paint;

    return-void
.end method


# virtual methods
.method public draw(Landroid/graphics/Canvas;)V
    .registers 12

    .line 29
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getWidth()I

    move-result v0

    .line 30
    invoke-virtual {p1}, Landroid/graphics/Canvas;->getHeight()I

    move-result v1

    .line 31
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder$1;->pntGradient:Landroid/graphics/Paint;

    new-instance v3, Landroid/graphics/RadialGradient;

    int-to-float v0, v0

    const/high16 v4, 0x40000000    # 2.0f

    move v5, v4

    div-float v4, v0, v5

    int-to-float v1, v1

    div-float v5, v1, v5

    invoke-static {v4, v5}, Ljava/lang/Math;->max(FF)F

    move-result v6

    const-string v5, "#f6f6f6"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v7

    const-string v5, "#161616"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v5, 0x0

    invoke-direct/range {v3 .. v9}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 32
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder$1;->pntGradient:Landroid/graphics/Paint;

    const/16 v3, 0x9b

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v6, 0x0

    .line 33
    iget-object v9, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/floatingPanelsHolder$1;->pntGradient:Landroid/graphics/Paint;

    move-object v4, p1

    move v7, v0

    move v8, v1

    invoke-virtual/range {v4 .. v9}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    return-void
.end method

.method public getOpacity()I
    .registers 2

    const/4 v0, -0x3

    return v0
.end method

.method public setAlpha(I)V
    .registers 2

    return-void
.end method

.method public setColorFilter(Landroid/graphics/ColorFilter;)V
    .registers 2

    return-void
.end method
