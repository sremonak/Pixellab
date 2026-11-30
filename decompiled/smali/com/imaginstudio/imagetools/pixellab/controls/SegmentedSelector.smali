.class public Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;
.super Landroid/view/View;
.source "SegmentedSelector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;,
        Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;
    }
.end annotation


# instance fields
.field aChoiceArea:Landroid/graphics/RectF;

.field additionalHorPadding:I

.field anIconArea:Landroid/graphics/RectF;

.field choices:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;",
            ">;"
        }
    .end annotation
.end field

.field fullArea:Landroid/graphics/RectF;

.field hoverColor:I

.field itemHeight:I

.field itemWidth:I

.field listener:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;

.field padding:I

.field pntArrow:Landroid/graphics/Paint;

.field pntFill:Landroid/graphics/Paint;

.field pntStroke:Landroid/graphics/Paint;

.field pntText:Landroid/graphics/Paint;

.field pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

.field radius:I

.field selectedColor:I

.field selectedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

.field unselectedColor:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 4

    .line 55
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 34
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;

    const/16 v0, 0x18

    .line 35
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemWidth:I

    .line 36
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemHeight:I

    const/16 v0, 0x8

    .line 37
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->padding:I

    .line 38
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->additionalHorPadding:I

    const/4 v0, 0x4

    .line 39
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->radius:I

    .line 40
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    .line 43
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntArrow:Landroid/graphics/Paint;

    .line 44
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    .line 46
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    .line 47
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    const/high16 v0, -0x1000000

    .line 48
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedColor:I

    .line 49
    const-string v0, "#f5f3f0"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->unselectedColor:I

    .line 50
    const-string v0, "#9d9d9d"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->hoverColor:I

    .line 51
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    .line 52
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    .line 53
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    .line 141
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    .line 56
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    .line 71
    invoke-direct {p0, p1, p2}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    .line 34
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;

    const/16 p2, 0x18

    .line 35
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemWidth:I

    .line 36
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemHeight:I

    const/16 p2, 0x8

    .line 37
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->padding:I

    .line 38
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->additionalHorPadding:I

    const/4 p2, 0x4

    .line 39
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->radius:I

    .line 40
    new-instance p2, Landroid/graphics/Paint;

    const/4 v0, 0x1

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    .line 43
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntArrow:Landroid/graphics/Paint;

    .line 44
    new-instance p2, Landroid/graphics/Paint;

    invoke-direct {p2, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    .line 46
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    .line 47
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    const/high16 p2, -0x1000000

    .line 48
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedColor:I

    .line 49
    const-string p2, "#f5f3f0"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->unselectedColor:I

    .line 50
    const-string p2, "#9d9d9d"

    invoke-static {p2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result p2

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->hoverColor:I

    .line 51
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    .line 52
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    .line 53
    new-instance p2, Landroid/graphics/RectF;

    invoke-direct {p2}, Landroid/graphics/RectF;-><init>()V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    .line 141
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    .line 72
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->init()V

    return-void
.end method

.method private actionClick(FF)V
    .registers 4

    .line 126
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    if-eqz v0, :cond_1c

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->getItemAtPos(FF)Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    move-result-object p1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    if-ne p1, p2, :cond_1c

    .line 127
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result p1

    .line 128
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setSelected(I)V

    .line 129
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;

    if-eqz p2, :cond_1c

    invoke-interface {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;->selected(I)V

    :cond_1c
    return-void
.end method

.method private actionPress(FF)V
    .registers 3

    .line 133
    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->getItemAtPos(FF)Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    move-result-object p1

    if-eqz p1, :cond_10

    const/4 p2, 0x0

    .line 135
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->playSoundEffect(I)V

    const/4 p2, 0x1

    .line 136
    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->setHovered(Z)V

    .line 137
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    :cond_10
    return-void
.end method


# virtual methods
.method public varargs addItems([I)V
    .registers 8

    .line 163
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_14

    aget v3, p1, v2

    .line 164
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    invoke-direct {v5, p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;I)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 166
    :cond_14
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->requestLayout()V

    .line 167
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setSelected(I)V

    return-void
.end method

.method public varargs addItems([Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V
    .registers 8

    .line 178
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_14

    aget-object v3, p1, v2

    .line 179
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    invoke-direct {v5, p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 181
    :cond_14
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->requestLayout()V

    .line 182
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setSelected(I)V

    return-void
.end method

.method public varargs addItems([Ljava/lang/String;)V
    .registers 8

    .line 170
    array-length v0, p1

    const/4 v1, 0x0

    move v2, v1

    :goto_3
    if-ge v2, v0, :cond_14

    aget-object v3, p1, v2

    .line 171
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    invoke-direct {v5, p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;Ljava/lang/String;)V

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_3

    .line 173
    :cond_14
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->requestLayout()V

    .line 174
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setSelected(I)V

    return-void
.end method

.method public getArrowHeadFromId(I)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;
    .registers 3

    .line 195
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->arrowHead:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    if-eqz p1, :cond_d

    return-object p1

    .line 196
    :cond_d
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead1;-><init>()V

    return-object p1
.end method

.method getItemAtPos(FF)Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;
    .registers 7

    .line 116
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    invoke-virtual {v0, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-eqz v0, :cond_3c

    .line 117
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offsetTo(FF)V

    const/4 v0, 0x0

    .line 118
    :goto_16
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_3c

    .line 119
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v1, p1, p2}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v1

    if-eqz v1, :cond_2f

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    return-object p1

    .line 120
    :cond_2f
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_16

    :cond_3c
    const/4 p1, 0x0

    return-object p1
.end method

.method init()V
    .registers 4

    .line 75
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f06003f

    invoke-static {v1, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setColor(I)V

    .line 76
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 77
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    const/4 v1, 0x1

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPx(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 78
    new-instance v0, Landroid/graphics/Paint;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(Landroid/graphics/Paint;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntFill:Landroid/graphics/Paint;

    .line 79
    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 80
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    const/16 v1, 0xe

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->spToPx(I)F

    move-result v1

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 81
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntText:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 82
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedColor:I

    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 10

    .line 100
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->radius:I

    int-to-float v3, v2

    int-to-float v2, v2

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v3, v2, v4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 101
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->top:F

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offsetTo(FF)V

    .line 102
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    const/4 v6, 0x0

    move v7, v6

    .line 103
    :goto_39
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v7, v1, :cond_c6

    .line 104
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->isSelected()Z

    move-result v1

    const/4 v2, 0x1

    if-eqz v1, :cond_6c

    .line 105
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->radius:I

    int-to-float v1, v1

    move v3, v2

    if-nez v7, :cond_59

    goto :goto_5a

    :cond_59
    move v2, v6

    :goto_5a
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    sub-int/2addr v4, v3

    if-ne v7, v4, :cond_64

    goto :goto_65

    :cond_64
    move v3, v6

    :goto_65
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntFill:Landroid/graphics/Paint;

    move-object v5, p1

    invoke-static/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->drawRoundedRectCustom(Landroid/graphics/RectF;FZZLandroid/graphics/Paint;Landroid/graphics/Canvas;)V

    goto :goto_8c

    :cond_6c
    move v3, v2

    .line 106
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    sub-int/2addr v0, v3

    if-eq v7, v0, :cond_8c

    .line 107
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    iget v1, v0, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    iget v2, v0, Landroid/graphics/RectF;->top:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    iget v3, v0, Landroid/graphics/RectF;->right:F

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    iget v4, v0, Landroid/graphics/RectF;->bottom:F

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 109
    :cond_8c
    :goto_8c
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    invoke-virtual {v1, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->drawIcon(Landroid/graphics/Canvas;Landroid/graphics/RectF;)V

    .line 110
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    .line 111
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerX()F

    move-result v3

    sub-float/2addr v2, v3

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    sub-float/2addr v3, v4

    invoke-virtual {v1, v2, v3}, Landroid/graphics/RectF;->offset(FF)V

    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_39

    :cond_c6
    return-void
.end method

.method protected onMeasure(II)V
    .registers 5

    .line 65
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->padding:I

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->additionalHorPadding:I

    add-int/2addr p1, p2

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, 0x1

    sub-int/2addr p2, v0

    const/4 v1, 0x0

    invoke-static {p2, v1}, Ljava/lang/Math;->max(II)I

    move-result p2

    add-int/lit8 p2, p2, 0x2

    mul-int/2addr p1, p2

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemWidth:I

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    mul-int/2addr p2, v0

    add-int/2addr p1, p2

    .line 66
    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemHeight:I

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->padding:I

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr p2, v0

    .line 67
    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 5

    .line 94
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 95
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->updateAreas()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 144
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 145
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 146
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v2, 0x1

    if-eqz p1, :cond_27

    if-eq p1, v2, :cond_15

    const/4 v3, 0x3

    if-eq p1, v3, :cond_15

    goto :goto_2d

    .line 153
    :cond_15
    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->actionClick(FF)V

    .line 154
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    if-eqz p1, :cond_20

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->setHovered(Z)V

    :cond_20
    const/4 p1, 0x0

    .line 155
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pressedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    .line 156
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->invalidate()V

    goto :goto_2d

    .line 148
    :cond_27
    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->actionPress(FF)V

    .line 149
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->invalidate()V

    :goto_2d
    return v2
.end method

.method public setListener(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;)V
    .registers 2

    .line 60
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->listener:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;

    return-void
.end method

.method public setSelected(I)V
    .registers 6

    .line 186
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    return-void

    .line 187
    :cond_9
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 188
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    .line 189
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_41

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    .line 190
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->selectedItem:Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;

    if-ne v0, v3, :cond_3c

    move v3, v1

    goto :goto_3d

    :cond_3c
    move v3, v2

    :goto_3d
    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$SegmentedItem;->setSelected(Z)V

    goto :goto_2a

    .line 192
    :cond_41
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->invalidate()V

    return-void
.end method

.method updateAreas()V
    .registers 9

    .line 85
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->getHeight()I

    move-result v2

    int-to-float v2, v2

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v3, v1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 86
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    invoke-virtual {v1}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->pntStroke:Landroid/graphics/Paint;

    invoke-virtual {v2}, Landroid/graphics/Paint;->getStrokeWidth()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->inset(FF)V

    .line 87
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->top:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->width()F

    move-result v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->choices:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v7, 0x1

    invoke-static {v7, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    int-to-float v6, v6

    div-float/2addr v5, v6

    add-float/2addr v4, v5

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->fullArea:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v0, v1, v2, v4, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 88
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->itemWidth:I

    int-to-float v2, v1

    int-to-float v1, v1

    invoke-virtual {v0, v3, v3, v2, v1}, Landroid/graphics/RectF;->set(FFFF)V

    .line 89
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    sub-float/2addr v1, v2

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->aChoiceArea:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->centerY()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->anIconArea:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    sub-float/2addr v2, v3

    invoke-virtual {v0, v1, v2}, Landroid/graphics/RectF;->offset(FF)V

    return-void
.end method
