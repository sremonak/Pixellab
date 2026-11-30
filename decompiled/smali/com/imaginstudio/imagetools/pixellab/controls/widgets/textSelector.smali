.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;
.super Landroidx/appcompat/widget/AppCompatTextView;
.source "textSelector.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$circle;
    }
.end annotation


# instance fields
.field DRAG_HANDLE_1:I

.field DRAG_HANDLE_2:I

.field currText:Ljava/lang/String;

.field dragId:I

.field escapeTouchFor:Landroid/widget/ScrollView;

.field fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

.field private frozen:Z

.field handle:Landroid/graphics/Rect;

.field handle1:Landroid/graphics/PointF;

.field handle1F:Landroid/graphics/PointF;

.field handle2:Landroid/graphics/PointF;

.field handle2F:Landroid/graphics/PointF;

.field handleDrawable:Landroid/graphics/Bitmap;

.field handleDrawable1:Landroid/graphics/Bitmap;

.field handleMargin:I

.field private maxHeight:I

.field paddingSides:I

.field previousPos:Landroid/graphics/PointF;

.field public selectionEnd:I

.field public selectionStart:I

.field showBackground:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    .line 63
    invoke-direct {p0, p1}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;)V

    const/4 p1, -0x1

    .line 40
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dragId:I

    const/4 p1, 0x1

    .line 41
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_2:I

    const/4 v0, 0x2

    .line 42
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_1:I

    const/4 v0, 0x0

    .line 43
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    .line 44
    new-instance v1, Landroid/graphics/PointF;

    const/4 v2, 0x0

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    .line 45
    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2F:Landroid/graphics/PointF;

    .line 46
    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    .line 47
    new-instance v1, Landroid/graphics/PointF;

    invoke-direct {v1, v2, v2}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1F:Landroid/graphics/PointF;

    const/4 v1, 0x0

    .line 48
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    .line 49
    new-instance v2, Landroid/graphics/Rect;

    const/16 v3, 0x19

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v4

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v3

    invoke-direct {v2, v0, v0, v4, v3}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    const/4 v2, 0x4

    .line 52
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->paddingSides:I

    .line 53
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    .line 54
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    .line 55
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->showBackground:Z

    .line 56
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->escapeTouchFor:Landroid/widget/ScrollView;

    .line 57
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    .line 58
    const-string p1, "new text"

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->currText:Ljava/lang/String;

    .line 59
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    .line 64
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->init()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 7

    .line 194
    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, -0x1

    .line 40
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dragId:I

    const/4 p1, 0x1

    .line 41
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_2:I

    const/4 p2, 0x2

    .line 42
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_1:I

    const/4 p2, 0x0

    .line 43
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    .line 44
    new-instance v0, Landroid/graphics/PointF;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    .line 45
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2F:Landroid/graphics/PointF;

    .line 46
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    .line 47
    new-instance v0, Landroid/graphics/PointF;

    invoke-direct {v0, v1, v1}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1F:Landroid/graphics/PointF;

    const/4 v0, 0x0

    .line 48
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    .line 49
    new-instance v1, Landroid/graphics/Rect;

    const/16 v2, 0x19

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v3

    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v2

    invoke-direct {v1, p2, p2, v3, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    const/4 v1, 0x4

    .line 52
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v1

    iput v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->paddingSides:I

    .line 53
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    .line 54
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    .line 55
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->showBackground:Z

    .line 56
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->escapeTouchFor:Landroid/widget/ScrollView;

    .line 57
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    .line 58
    const-string p1, "new text"

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->currText:Ljava/lang/String;

    .line 59
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    .line 195
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->init()V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V
    .registers 1

    .line 39
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateFonts()V

    return-void
.end method

.method private getRectToLeft(Landroid/graphics/PointF;)Landroid/graphics/RectF;
    .registers 5

    .line 210
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 211
    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->offsetTo(FF)V

    return-object v0
.end method

.method private getRectToRight(Landroid/graphics/PointF;)Landroid/graphics/RectF;
    .registers 4

    .line 205
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-direct {v0, v1}, Landroid/graphics/RectF;-><init>(Landroid/graphics/Rect;)V

    .line 206
    iget v1, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v0, v1, p1}, Landroid/graphics/RectF;->offsetTo(FF)V

    return-object v0
.end method

.method private updateFonts()V
    .registers 8

    .line 87
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    .line 88
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const-class v2, Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;

    .line 89
    array-length v2, v1

    move v4, v3

    :goto_19
    if-ge v4, v2, :cond_23

    aget-object v5, v1, v4

    .line 90
    invoke-virtual {v0, v5}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    .line 93
    :cond_23
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getIntervals()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_2d
    :goto_2d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 94
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getStart()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    .line 95
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getEnd()I

    move-result v5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->min(II)I

    move-result v5

    .line 96
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v6

    if-ge v4, v6, :cond_2d

    .line 97
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getFont()Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;->getTypeface()Landroid/graphics/Typeface;

    move-result-object v2

    invoke-direct {v6, v2}, Lcom/imaginstudio/imagetools/pixellab/font/CustomTypefaceSpan;-><init>(Landroid/graphics/Typeface;)V

    const/16 v2, 0x22

    invoke-virtual {v0, v6, v4, v5, v2}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_2d

    .line 100
    :cond_6e
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setSelection(II)V

    return-void
.end method


# virtual methods
.method public createFontFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;
    .registers 4

    .line 104
    sget-object v0, Landroid/graphics/Typeface;->DEFAULT:Landroid/graphics/Typeface;

    .line 106
    :try_start_2
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    invoke-static {v1, p1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_e} :catch_f

    return-object p1

    .line 109
    :catch_f
    :try_start_f
    invoke-static {p1}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_13} :catch_13

    :catch_13
    return-object v0
.end method

.method dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F
    .registers 6

    .line 198
    new-instance v0, Landroid/graphics/PointF;

    iget v1, p2, Landroid/graphics/PointF;->x:F

    iget v2, p1, Landroid/graphics/PointF;->x:F

    sub-float/2addr v1, v2

    iget p2, p2, Landroid/graphics/PointF;->y:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    sub-float/2addr p2, p1

    invoke-direct {v0, v1, p2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 199
    iget p1, v0, Landroid/graphics/PointF;->x:F

    iget p2, v0, Landroid/graphics/PointF;->x:F

    mul-float/2addr p1, p2

    iget p2, v0, Landroid/graphics/PointF;->y:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    mul-float/2addr p2, v0

    add-float/2addr p1, p2

    float-to-double p1, p1

    invoke-static {p1, p2}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide p1

    double-to-float p1, p1

    return p1
.end method

.method dpToPixels(I)I
    .registers 4

    .line 375
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 377
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method public freezeRedraw()V
    .registers 2

    const/4 v0, 0x1

    .line 423
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    return-void
.end method

.method public getCharIndexFromCoordinate(FF)I
    .registers 4

    .line 367
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v0

    if-eqz v0, :cond_18

    .line 368
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v0

    float-to-int p2, p2

    invoke-virtual {v0, p2}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result p2

    .line 369
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v0

    invoke-virtual {v0, p2, p1}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    return p1

    :cond_18
    const/4 p1, -0x1

    return p1
.end method

.method public getFontsIds()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 2

    .line 80
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    return-object v0
.end method

.method public init()V
    .registers 5

    const/16 v0, 0x11

    .line 67
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setGravity(I)V

    .line 69
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-virtual {v1}, Landroid/graphics/Rect;->width()I

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->height()I

    move-result v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    add-int/2addr v2, v3

    const/4 v3, 0x0

    invoke-virtual {p0, v0, v3, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setPadding(IIII)V

    .line 70
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0801b7

    .line 71
    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v1

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleDrawable:Landroid/graphics/Bitmap;

    const v1, 0x7f0801b8

    .line 72
    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleDrawable1:Landroid/graphics/Bitmap;

    return-void
.end method

.method public invalidate()V
    .registers 2

    .line 447
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatTextView;->invalidate()V

    :cond_7
    return-void
.end method

.method public invalidate(IIII)V
    .registers 6

    .line 457
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0, p1, p2, p3, p4}, Landroidx/appcompat/widget/AppCompatTextView;->invalidate(IIII)V

    :cond_7
    return-void
.end method

.method public invalidate(Landroid/graphics/Rect;)V
    .registers 3

    .line 452
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatTextView;->invalidate(Landroid/graphics/Rect;)V

    :cond_7
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .registers 6

    .line 333
    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatTextView;->onDraw(Landroid/graphics/Canvas;)V

    .line 334
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    .line 335
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    .line 338
    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    const/4 v1, 0x1

    .line 339
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setDither(Z)V

    .line 340
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setAntiAlias(Z)V

    .line 341
    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setFilterBitmap(Z)V

    .line 342
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    if-eqz v1, :cond_41

    .line 343
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleDrawable1:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getRectToLeft(Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object v2

    const/4 v3, 0x0

    invoke-virtual {p1, v1, v3, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 344
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleDrawable:Landroid/graphics/Bitmap;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getRectToRight(Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object v2

    invoke-virtual {p1, v1, v3, v2, v0}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 347
    :cond_41
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 9

    .line 218
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle:Landroid/graphics/Rect;

    invoke-virtual {v2}, Landroid/graphics/Rect;->width()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 219
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result p1

    and-int/lit16 p1, p1, 0xff

    const/4 v1, 0x1

    if-eqz p1, :cond_267

    if-eq p1, v1, :cond_25f

    const/4 v2, 0x2

    if-eq p1, v2, :cond_25

    goto/16 :goto_2f1

    .line 249
    :cond_25
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dragId:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_2:I

    if-ne p1, v3, :cond_143

    .line 251
    new-instance p1, Landroid/graphics/PointF;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    sub-float/2addr v3, v4

    iget v4, v0, Landroid/graphics/PointF;->y:F

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float/2addr v4, v5

    invoke-direct {p1, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 252
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v4, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v3, v4, p1}, Landroid/graphics/PointF;->offset(FF)V

    .line 253
    new-instance p1, Landroid/graphics/PointF;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLineHeight()I

    move-result v5

    div-int/2addr v5, v2

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-direct {p1, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2F:Landroid/graphics/PointF;

    .line 254
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object p1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2F:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    float-to-int v3, v3

    invoke-virtual {p1, v3}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result p1

    .line 255
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v3

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    .line 256
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2F:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    invoke-virtual {v5, p1, v6}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v4

    .line 257
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v5

    invoke-virtual {v5, p1, v4}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result v5

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    .line 259
    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    if-le v5, v6, :cond_c9

    .line 260
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateSelection()V

    .line 261
    new-instance p1, Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    sub-float v2, v4, v2

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float v5, v3, v5

    invoke-direct {p1, v2, v5}, Landroid/graphics/PointF;-><init>(FF)V

    .line 262
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    invoke-virtual {v2, v4, v3}, Landroid/graphics/PointF;->set(FF)V

    .line 263
    new-instance v2, Landroid/graphics/PointF;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {v2, v3, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    .line 264
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v0, p1}, Landroid/graphics/PointF;->offset(FF)V

    goto/16 :goto_2f1

    .line 267
    :cond_c9
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    float-to-int v4, v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    sub-int/2addr v4, v5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLineHeight()I

    move-result v5

    div-int/2addr v5, v2

    sub-int/2addr v4, v5

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 268
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    .line 269
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    .line 270
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v4

    invoke-virtual {v4, p1, v3}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    .line 271
    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    if-ne p1, v4, :cond_116

    add-int/2addr p1, v1

    .line 272
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    .line 273
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object p1

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    invoke-virtual {p1, v3}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v3

    .line 275
    :cond_116
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateSelection()V

    .line 276
    new-instance p1, Landroid/graphics/PointF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    sub-float v4, v3, v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float v5, v2, v5

    invoke-direct {p1, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    .line 277
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    invoke-virtual {v4, v3, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 278
    new-instance v2, Landroid/graphics/PointF;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {v2, v3, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    .line 279
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v0, p1}, Landroid/graphics/PointF;->offset(FF)V

    goto/16 :goto_2f1

    .line 283
    :cond_143
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_1:I

    if-ne p1, v3, :cond_2f1

    .line 286
    new-instance p1, Landroid/graphics/PointF;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    sub-float/2addr v3, v4

    iget v4, v0, Landroid/graphics/PointF;->y:F

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float/2addr v4, v5

    invoke-direct {p1, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    .line 287
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v4, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v3, v4, p1}, Landroid/graphics/PointF;->offset(FF)V

    .line 288
    new-instance p1, Landroid/graphics/PointF;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLineHeight()I

    move-result v5

    div-int/2addr v5, v2

    int-to-float v5, v5

    sub-float/2addr v4, v5

    invoke-direct {p1, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1F:Landroid/graphics/PointF;

    .line 289
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object p1

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1F:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->y:F

    float-to-int v3, v3

    invoke-virtual {p1, v3}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result p1

    .line 290
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v3

    invoke-virtual {v3, p1}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v3

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    add-int/2addr v3, v4

    int-to-float v3, v3

    .line 291
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1F:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->x:F

    invoke-virtual {v5, p1, v6}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v4

    .line 292
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v5

    invoke-virtual {v5, p1, v4}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result v5

    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    .line 294
    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    if-ge v5, v6, :cond_1e5

    .line 295
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateSelection()V

    .line 296
    new-instance p1, Landroid/graphics/PointF;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    sub-float v2, v4, v2

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float v5, v3, v5

    invoke-direct {p1, v2, v5}, Landroid/graphics/PointF;-><init>(FF)V

    .line 297
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    invoke-virtual {v2, v4, v3}, Landroid/graphics/PointF;->set(FF)V

    .line 298
    new-instance v2, Landroid/graphics/PointF;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {v2, v3, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    .line 299
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v0, p1}, Landroid/graphics/PointF;->offset(FF)V

    goto/16 :goto_2f1

    .line 302
    :cond_1e5
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->y:F

    float-to-int v4, v4

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    sub-int/2addr v4, v5

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLineHeight()I

    move-result v5

    div-int/2addr v5, v2

    sub-int/2addr v4, v5

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineForVertical(I)I

    move-result v2

    invoke-static {p1, v2}, Ljava/lang/Math;->min(II)I

    move-result p1

    .line 303
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handleMargin:I

    add-int/2addr v2, v3

    int-to-float v2, v2

    .line 304
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v3, v3, Landroid/graphics/PointF;->x:F

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v3

    .line 305
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v4

    invoke-virtual {v4, p1, v3}, Landroid/text/Layout;->getOffsetForHorizontal(IF)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    .line 306
    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    if-ne p1, v4, :cond_232

    sub-int/2addr p1, v1

    .line 307
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    .line 308
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object p1

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    invoke-virtual {p1, v3}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v3

    .line 310
    :cond_232
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateSelection()V

    .line 311
    new-instance p1, Landroid/graphics/PointF;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v4, v4, Landroid/graphics/PointF;->x:F

    sub-float v4, v3, v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget v5, v5, Landroid/graphics/PointF;->y:F

    sub-float v5, v2, v5

    invoke-direct {p1, v4, v5}, Landroid/graphics/PointF;-><init>(FF)V

    .line 312
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    invoke-virtual {v4, v3, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 313
    new-instance v2, Landroid/graphics/PointF;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {v2, v3, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    .line 314
    iget v0, p1, Landroid/graphics/PointF;->x:F

    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v0, p1}, Landroid/graphics/PointF;->offset(FF)V

    goto/16 :goto_2f1

    :cond_25f
    const/4 p1, -0x1

    .line 320
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dragId:I

    const/4 p1, 0x0

    .line 321
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    goto/16 :goto_2f1

    .line 222
    :cond_267
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getRectToRight(Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object p1

    .line 223
    iget v2, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLineHeight()I

    move-result v3

    int-to-float v3, v3

    sub-float/2addr v2, v3

    iput v2, p1, Landroid/graphics/RectF;->top:F

    .line 224
    iget v2, p1, Landroid/graphics/RectF;->right:F

    const/16 v3, 0xa

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v4

    int-to-float v4, v4

    add-float/2addr v2, v4

    iput v2, p1, Landroid/graphics/RectF;->right:F

    .line 225
    iget v2, p1, Landroid/graphics/RectF;->left:F

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v4

    int-to-float v4, v4

    sub-float/2addr v2, v4

    iput v2, p1, Landroid/graphics/RectF;->left:F

    .line 227
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    invoke-direct {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getRectToLeft(Landroid/graphics/PointF;)Landroid/graphics/RectF;

    move-result-object v2

    .line 228
    iget v4, v2, Landroid/graphics/RectF;->top:F

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLineHeight()I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iput v4, v2, Landroid/graphics/RectF;->top:F

    .line 229
    iget v4, v2, Landroid/graphics/RectF;->left:F

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v5

    int-to-float v5, v5

    sub-float/2addr v4, v5

    iput v4, v2, Landroid/graphics/RectF;->left:F

    .line 230
    iget v4, v2, Landroid/graphics/RectF;->right:F

    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dpToPixels(I)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v4, v3

    iput v4, v2, Landroid/graphics/RectF;->right:F

    .line 232
    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v4, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v3, v4}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_2d1

    .line 233
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_1:I

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dragId:I

    .line 234
    new-instance v2, Landroid/graphics/PointF;

    iget v3, v0, Landroid/graphics/PointF;->x:F

    iget v4, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {v2, v3, v4}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    .line 235
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->escapeTouchFor:Landroid/widget/ScrollView;

    if-eqz v2, :cond_2d1

    .line 236
    invoke-virtual {v2, v1}, Landroid/widget/ScrollView;->requestDisallowInterceptTouchEvent(Z)V

    .line 240
    :cond_2d1
    iget v2, v0, Landroid/graphics/PointF;->x:F

    iget v3, v0, Landroid/graphics/PointF;->y:F

    invoke-virtual {p1, v2, v3}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_2f1

    .line 241
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->DRAG_HANDLE_2:I

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->dragId:I

    .line 242
    new-instance p1, Landroid/graphics/PointF;

    iget v2, v0, Landroid/graphics/PointF;->x:F

    iget v0, v0, Landroid/graphics/PointF;->y:F

    invoke-direct {p1, v2, v0}, Landroid/graphics/PointF;-><init>(FF)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->previousPos:Landroid/graphics/PointF;

    .line 243
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->escapeTouchFor:Landroid/widget/ScrollView;

    if-eqz p1, :cond_2f1

    .line 244
    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->requestDisallowInterceptTouchEvent(Z)V

    .line 325
    :cond_2f1
    :goto_2f1
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->invalidate()V

    return v1
.end method

.method public postInvalidate()V
    .registers 2

    .line 437
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatTextView;->postInvalidate()V

    :cond_7
    return-void
.end method

.method public postInvalidate(IIII)V
    .registers 6

    .line 442
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0, p1, p2, p3, p4}, Landroidx/appcompat/widget/AppCompatTextView;->postInvalidate(IIII)V

    :cond_7
    return-void
.end method

.method public rectRad(Landroid/graphics/Rect;)F
    .registers 6

    .line 350
    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v0

    invoke-virtual {p1}, Landroid/graphics/Rect;->width()I

    move-result v1

    mul-int/2addr v0, v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result v1

    invoke-virtual {p1}, Landroid/graphics/Rect;->height()I

    move-result p1

    mul-int/2addr v1, p1

    add-int/2addr v0, v1

    int-to-double v0, v0

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    const-wide/high16 v2, 0x4000000000000000L    # 2.0

    div-double/2addr v0, v2

    double-to-float p1, v0

    return p1
.end method

.method public requestLayout()V
    .registers 2

    .line 432
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    if-nez v0, :cond_7

    invoke-super {p0}, Landroidx/appcompat/widget/AppCompatTextView;->requestLayout()V

    :cond_7
    return-void
.end method

.method public setFontToSelected(Ljava/lang/String;)V
    .registers 8

    .line 75
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->createFontFromPath(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v5

    invoke-direct {v4, p1, v5}, Lcom/imaginstudio/imagetools/pixellab/font/customTypeface;-><init>(Ljava/lang/String;Landroid/graphics/Typeface;)V

    invoke-direct {v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(IILcom/imaginstudio/imagetools/pixellab/font/customTypeface;)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->addInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V

    .line 76
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateFonts()V

    return-void
.end method

.method public setFonts(Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V
    .registers 2

    if-eqz p1, :cond_3

    goto :goto_8

    .line 382
    :cond_3
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    :goto_8
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->fontsIds:Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    return-void
.end method

.method public setParentTouchInterceptor(Landroid/widget/ScrollView;)V
    .registers 2

    .line 84
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->escapeTouchFor:Landroid/widget/ScrollView;

    return-void
.end method

.method public setSelection(II)V
    .registers 4

    .line 175
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    .line 176
    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    .line 177
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateSelection()V

    .line 178
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public setShowBackground(Z)V
    .registers 2

    .line 118
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->showBackground:Z

    return-void
.end method

.method public unfreezeRedraw()V
    .registers 2

    const/4 v0, 0x0

    .line 426
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->frozen:Z

    .line 427
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->requestLayout()V

    .line 428
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->invalidate()V

    return-void
.end method

.method public updateBackgroundColor()V
    .registers 2

    .line 136
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->showBackground:Z

    if-eqz v0, :cond_c

    .line 137
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_c
    return-void
.end method

.method public updateSelection()V
    .registers 8

    .line 355
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    check-cast v0, Landroid/text/SpannableString;

    .line 356
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v1

    invoke-interface {v1}, Ljava/lang/CharSequence;->length()I

    move-result v1

    const-class v2, Landroid/text/style/BackgroundColorSpan;

    const/4 v3, 0x0

    invoke-virtual {v0, v3, v1, v2}, Landroid/text/SpannableString;->getSpans(IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Landroid/text/style/BackgroundColorSpan;

    .line 357
    array-length v2, v1

    move v4, v3

    :goto_19
    if-ge v4, v2, :cond_23

    aget-object v5, v1, v4

    .line 358
    invoke-virtual {v0, v5}, Landroid/text/SpannableString;->removeSpan(Ljava/lang/Object;)V

    add-int/lit8 v4, v4, 0x1

    goto :goto_19

    .line 360
    :cond_23
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    invoke-static {v1, v3}, Ljava/lang/Math;->max(II)I

    move-result v1

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    invoke-static {v2, v4}, Ljava/lang/Math;->min(II)I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->min(II)I

    move-result v1

    .line 361
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object v4

    invoke-interface {v4}, Ljava/lang/CharSequence;->length()I

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 362
    new-instance v3, Landroid/text/style/BackgroundColorSpan;

    const/16 v4, 0xce

    const/16 v5, 0xff

    const/16 v6, 0x9c

    invoke-static {v6, v4, v5}, Landroid/graphics/Color;->rgb(III)I

    move-result v4

    invoke-direct {v3, v4}, Landroid/text/style/BackgroundColorSpan;-><init>(I)V

    const/16 v4, 0x21

    invoke-virtual {v0, v3, v1, v2, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    return-void
.end method

.method public updateText(Ljava/lang/String;)V
    .registers 3

    .line 122
    sget-object v0, Landroid/widget/TextView$BufferType;->SPANNABLE:Landroid/widget/TextView$BufferType;

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    .line 123
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateBackgroundColor()V

    const/4 p1, 0x0

    .line 124
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    .line 125
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    .line 126
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object p1

    .line 127
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    invoke-virtual {p1, v0}, Landroid/view/ViewTreeObserver;->addOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    return-void
.end method
