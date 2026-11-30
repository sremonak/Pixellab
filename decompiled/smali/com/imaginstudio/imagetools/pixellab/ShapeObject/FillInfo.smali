.class public Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;
.super Ljava/lang/Object;
.source "FillInfo.java"


# instance fields
.field private fill_color:I

.field private fill_gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field private fill_type:I

.field private stroke_cap:Landroid/graphics/Paint$Cap;

.field private stroke_color:I

.field private stroke_gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field private stroke_type:I

.field private stroke_width:I


# direct methods
.method public constructor <init>()V
    .registers 1
    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    .line 37
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;ILandroid/graphics/Paint$Cap;)V
    .registers 9

    .line 25
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 26
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_type:I

    .line 27
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_color:I

    .line 28
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 29
    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_type:I

    .line 30
    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_color:I

    .line 31
    iput-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 32
    iput p7, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_width:I

    .line 33
    iput-object p8, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_cap:Landroid/graphics/Paint$Cap;

    return-void
.end method

.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;)V
    .registers 11

    .line 42
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_type()I

    move-result v1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_color()I

    move-result v2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v0

    const/4 v3, 0x0

    if-eqz v0, :cond_18

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getFill_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v0

    goto :goto_19

    :cond_18
    move-object v0, v3

    :goto_19
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_type()I

    move-result v4

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_color()I

    move-result v5

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v6

    if-eqz v6, :cond_2f

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v3

    :cond_2f
    move-object v6, v3

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v7

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_cap()Landroid/graphics/Paint$Cap;

    move-result-object v8

    move-object v3, v0

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;-><init>(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;ILandroid/graphics/Paint$Cap;)V

    return-void
.end method


# virtual methods
.method applyCapOnPaint(Landroid/graphics/Paint;)V
    .registers 4

    .line 133
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_cap:Landroid/graphics/Paint$Cap;

    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 134
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_cap:Landroid/graphics/Paint$Cap;

    sget-object v1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    if-ne v0, v1, :cond_e

    sget-object v0, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    goto :goto_19

    :cond_e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_cap:Landroid/graphics/Paint$Cap;

    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    if-ne v0, v1, :cond_17

    sget-object v0, Landroid/graphics/Paint$Join;->BEVEL:Landroid/graphics/Paint$Join;

    goto :goto_19

    :cond_17
    sget-object v0, Landroid/graphics/Paint$Join;->MITER:Landroid/graphics/Paint$Join;

    :goto_19
    invoke-virtual {p1, v0}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    return-void
.end method

.method copy()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;
    .registers 2

    .line 138
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;-><init>(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;)V

    return-object v0
.end method

.method fromBundle(Landroid/os/Bundle;)V
    .registers 4

    if-nez p1, :cond_3

    return-void

    .line 59
    :cond_3
    const-string v0, "yMR4"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_f

    .line 60
    sget-object v0, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    goto :goto_17

    :cond_f
    const/4 v1, 0x1

    if-ne v0, v1, :cond_15

    sget-object v0, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    goto :goto_17

    :cond_15
    sget-object v0, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    :goto_17
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_cap:Landroid/graphics/Paint$Cap;

    .line 61
    const-string v0, "NyqG"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_type:I

    .line 62
    const-string v0, "9vwh"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_color:I

    .line 63
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const-string v1, "A67W"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 64
    const-string v0, "JrtC"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_type:I

    .line 65
    const-string v0, "UJ3K"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_color:I

    .line 66
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    const-string v1, "5CVh"

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    .line 67
    const-string v0, "vtf8"

    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_width:I

    return-void
.end method

.method public getFill_color()I
    .registers 2

    .line 78
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_color:I

    return v0
.end method

.method public getFill_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 2

    .line 86
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-object v0
.end method

.method public getFill_type()I
    .registers 2

    .line 70
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_type:I

    return v0
.end method

.method public getStroke_cap()Landroid/graphics/Paint$Cap;
    .registers 2

    .line 126
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_cap:Landroid/graphics/Paint$Cap;

    return-object v0
.end method

.method public getStroke_color()I
    .registers 2

    .line 102
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_color:I

    return v0
.end method

.method public getStroke_gradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;
    .registers 2

    .line 110
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-object v0
.end method

.method public getStroke_type()I
    .registers 2

    .line 94
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_type:I

    return v0
.end method

.method public getStroke_width()I
    .registers 2

    .line 118
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_width:I

    return v0
.end method

.method public setFill_color(I)V
    .registers 2

    .line 82
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_color:I

    return-void
.end method

.method public setFill_gradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 2

    if-eqz p1, :cond_7

    .line 90
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-void
.end method

.method public setFill_type(I)V
    .registers 2

    .line 74
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_type:I

    return-void
.end method

.method public setStroke_cap(Landroid/graphics/Paint$Cap;)V
    .registers 2

    .line 130
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_cap:Landroid/graphics/Paint$Cap;

    return-void
.end method

.method public setStroke_color(I)V
    .registers 2

    .line 106
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_color:I

    return-void
.end method

.method public setStroke_gradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 2

    if-eqz p1, :cond_7

    .line 114
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->copy()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p1

    goto :goto_8

    :cond_7
    const/4 p1, 0x0

    :goto_8
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    return-void
.end method

.method public setStroke_type(I)V
    .registers 2

    .line 98
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_type:I

    return-void
.end method

.method public setStroke_width(I)V
    .registers 2

    .line 122
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_width:I

    return-void
.end method

.method toBundle()Landroid/os/Bundle;
    .registers 4

    .line 46
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 47
    const-string v1, "NyqG"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_type:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 48
    const-string v1, "9vwh"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_color:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 49
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->fill_gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->convertToStringV2()Ljava/lang/String;

    move-result-object v1

    const-string v2, "A67W"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 50
    const-string v1, "JrtC"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_type:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 51
    const-string v1, "UJ3K"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_color:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 52
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_gradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->convertToStringV2()Ljava/lang/String;

    move-result-object v1

    const-string v2, "5CVh"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 53
    const-string v1, "vtf8"

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_width:I

    invoke-virtual {v0, v1, v2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 54
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_cap:Landroid/graphics/Paint$Cap;

    sget-object v2, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    if-ne v1, v2, :cond_46

    const/4 v1, 0x0

    goto :goto_4f

    :cond_46
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->stroke_cap:Landroid/graphics/Paint$Cap;

    sget-object v2, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    if-ne v1, v2, :cond_4e

    const/4 v1, 0x1

    goto :goto_4f

    :cond_4e
    const/4 v1, 0x2

    :goto_4f
    const-string v2, "yMR4"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    return-object v0
.end method
