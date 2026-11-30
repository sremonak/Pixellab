.class public Lcom/imaginstudio/imagetools/pixellab/textContainer;
.super Landroid/widget/RelativeLayout;
.source "textContainer.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;,
        Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;,
        Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;
    }
.end annotation


# static fields
.field public static final AB:Ljava/lang/String; = "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

.field static final abLength:I

.field static rnd:Ljava/security/SecureRandom;


# instance fields
.field public curr_id:I

.field public curr_id_shape:I

.field lastInserted:I

.field lastInserted_shape:I

.field layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

.field mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

.field public shapes:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;",
            ">;"
        }
    .end annotation
.end field

.field public texts:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;",
            ">;"
        }
    .end annotation
.end field

.field touchDownId:I

.field public willResize:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    .line 732
    new-instance v0, Ljava/security/SecureRandom;

    invoke-direct {v0}, Ljava/security/SecureRandom;-><init>()V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->rnd:Ljava/security/SecureRandom;

    const/16 v0, 0x3e

    .line 733
    sput v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->abLength:I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    .line 111
    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    .line 41
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    .line 42
    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 p1, -0x1

    .line 43
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    .line 44
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    .line 45
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    .line 46
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    .line 121
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->touchDownId:I

    const/4 p1, 0x0

    .line 112
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setClipChildren(Z)V

    const/4 v0, 0x0

    .line 113
    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setLayerType(ILandroid/graphics/Paint;)V

    const/4 p1, 0x1

    .line 114
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setDrawingCacheEnabled(Z)V

    return-void
.end method

.method private clickedNothing()V
    .registers 2

    const/4 v0, -0x1

    .line 156
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    .line 157
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    return-void
.end method

.method private getCurrentOrFirstShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    .registers 3

    .line 226
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_26

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1a

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_17
    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    return-object v0

    :cond_1a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_17

    :cond_26
    const/4 v0, 0x0

    return-object v0
.end method

.method private getCurrentOrFirstText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;
    .registers 3

    .line 229
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    if-lez v0, :cond_26

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1a

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    :goto_17
    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    return-object v0

    :cond_1a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    goto :goto_17

    :cond_26
    const/4 v0, 0x0

    return-object v0
.end method

.method private getObjectsBoundingBox(Ljava/util/ArrayList;)Landroid/graphics/RectF;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/graphics/RectF;"
        }
    .end annotation

    .line 972
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/high16 v1, 0x4f000000

    const/high16 v2, -0x31000000

    move v3, v2

    move v4, v3

    move v2, v1

    :cond_11
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_73

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 973
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 974
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 975
    iget-object v6, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_11

    .line 976
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v6

    cmpg-float v6, v6, v1

    if-gez v6, :cond_42

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v1

    .line 977
    :cond_42
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v6

    cmpg-float v6, v6, v2

    if-gez v6, :cond_4e

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v2

    .line 978
    :cond_4e
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v6

    iget v7, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    add-float/2addr v6, v7

    cmpl-float v6, v6, v3

    if-lez v6, :cond_60

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v3

    iget v6, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    add-float/2addr v3, v6

    .line 979
    :cond_60
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v6

    iget v7, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    add-float/2addr v6, v7

    cmpl-float v6, v6, v4

    if-lez v6, :cond_11

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v4

    iget v5, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    add-float/2addr v4, v5

    goto :goto_11

    .line 982
    :cond_73
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_7d
    :goto_7d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_e3

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    .line 983
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    .line 984
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v6, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 985
    iget-object v6, v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v6}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_7d

    .line 986
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v6

    cmpg-float v6, v6, v1

    if-gez v6, :cond_ae

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v1

    .line 987
    :cond_ae
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v6

    cmpg-float v6, v6, v2

    if-gez v6, :cond_ba

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v2

    .line 988
    :cond_ba
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v6

    iget v7, v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v7, v7

    add-float/2addr v6, v7

    cmpl-float v6, v6, v3

    if-lez v6, :cond_ce

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v3

    iget v6, v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v6, v6

    add-float/2addr v3, v6

    .line 989
    :cond_ce
    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v6

    iget v7, v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v7, v7

    add-float/2addr v6, v7

    cmpl-float v6, v6, v4

    if-lez v6, :cond_7d

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v4

    iget v5, v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v5, v5

    add-float/2addr v4, v5

    goto :goto_7d

    .line 992
    :cond_e3
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    return-object p1
.end method

.method static getRandomString(I)Ljava/lang/String;
    .registers 5

    .line 736
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, p0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/4 v1, 0x0

    :goto_6
    if-ge v1, p0, :cond_1c

    .line 738
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/textContainer;->rnd:Ljava/security/SecureRandom;

    sget v3, Lcom/imaginstudio/imagetools/pixellab/textContainer;->abLength:I

    invoke-virtual {v2, v3}, Ljava/security/SecureRandom;->nextInt(I)I

    move-result v2

    const-string v3, "0123456789ABCDEFGHIJKLMNOPQRSTUVWXYZabcdefghijklmnopqrstuvwxyz"

    invoke-virtual {v3, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    .line 739
    :cond_1c
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private msg(Ljava/lang/String;)V
    .registers 4

    .line 507
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {v0, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private passEventTo(Landroid/view/MotionEvent;I)V
    .registers 5

    if-ltz p2, :cond_1a

    .line 138
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v0

    if-ge p2, v0, :cond_1a

    .line 139
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    invoke-direct {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;-><init>(Landroid/view/MotionEvent;Landroid/view/View;)V

    .line 140
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->OnCustomTouchEvent(Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;)Z

    :cond_1a
    return-void
.end method

.method private passEventToAll(Landroid/view/MotionEvent;)I
    .registers 5

    .line 145
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;-><init>()V

    .line 146
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_b
    if-ltz v1, :cond_24

    .line 147
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    invoke-virtual {v0, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;->updateWith(Landroid/view/MotionEvent;Landroid/view/View;)V

    .line 148
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;

    invoke-virtual {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;->OnCustomTouchEvent(Lcom/imaginstudio/imagetools/pixellab/CustomMotionEvent;)Z

    move-result v2

    if-eqz v2, :cond_21

    return v1

    :cond_21
    add-int/lit8 v1, v1, -0x1

    goto :goto_b

    :cond_24
    const/4 p1, -0x1

    return p1
.end method

.method private removeCurrent()V
    .registers 3

    .line 472
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeText(IZ)V

    return-void
.end method

.method private removeCurrentShape()V
    .registers 3

    .line 469
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeShape(IZ)V

    return-void
.end method

.method private removeShape(IZ)V
    .registers 8

    const/4 v0, -0x1

    if-eq p1, v0, :cond_41

    .line 442
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v1, :cond_22

    .line 443
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 444
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v2

    .line 445
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v4

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-interface {v3, v2, v4, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onShapeDelete(Landroid/os/Bundle;ILjava/lang/String;)V

    .line 447
    :cond_22
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p0, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeView(Landroid/view/View;Z)V

    .line 448
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 449
    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-ne p1, p2, :cond_41

    .line 450
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    :cond_41
    return-void
.end method

.method private removeText(IZ)V
    .registers 8

    const/4 v0, -0x1

    if-eq p1, v0, :cond_41

    .line 456
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v1, :cond_22

    .line 457
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 458
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v2

    .line 459
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v4

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-interface {v3, v2, v4, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onTextDelete(Landroid/os/Bundle;ILjava/lang/String;)V

    .line 461
    :cond_22
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    invoke-virtual {p0, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeView(Landroid/view/View;Z)V

    .line 462
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p2, v1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 463
    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    if-ne p1, p2, :cond_41

    .line 464
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    :cond_41
    return-void
.end method


# virtual methods
.method public addNewShape(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZFFFF)Ljava/lang/String;
    .registers 16

    .line 192
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    const/4 v0, 0x5

    .line 194
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getRandomString(I)Ljava/lang/String;

    move-result-object v7

    .line 195
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v2

    move v3, p1

    move-object v4, p2

    move v5, p6

    move v6, p7

    invoke-direct/range {v1 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;FFLjava/lang/String;)V

    .line 196
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {p1, p2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 197
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    iput p1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    const/4 p1, -0x1

    .line 198
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    .line 199
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    .line 200
    invoke-virtual {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;)V

    if-eqz p3, :cond_46

    .line 202
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getViewOrigin()Landroid/graphics/PointF;

    move-result-object p1

    .line 203
    iget p2, p1, Landroid/graphics/PointF;->x:F

    invoke-virtual {v1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    .line 204
    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    goto :goto_4c

    .line 207
    :cond_46
    invoke-virtual {v1, p4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    .line 208
    invoke-virtual {v1, p5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    .line 210
    :goto_4c
    new-instance p1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 p2, -0x2

    invoke-direct {p1, p2, p2}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    .line 211
    invoke-virtual {p0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 212
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz p1, :cond_5c

    .line 213
    invoke-interface {p1, v7}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onShapeCreate(Ljava/lang/String;)V

    :cond_5c
    return-object v7
.end method

.method public addNewText(I)Ljava/lang/String;
    .registers 5

    .line 170
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    const/4 v0, 0x5

    .line 172
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getRandomString(I)Ljava/lang/String;

    move-result-object v0

    .line 173
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    .line 174
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-interface {p1, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 175
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    iput p1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    const/4 p1, -0x1

    .line 176
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    .line 177
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    .line 178
    invoke-virtual {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;)V

    .line 179
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getViewOrigin()Landroid/graphics/PointF;

    move-result-object p1

    .line 180
    iget v2, p1, Landroid/graphics/PointF;->x:F

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    .line 181
    iget p1, p1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v1, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    .line 182
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;)V

    .line 183
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz p1, :cond_49

    .line 184
    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onTextCreate(Ljava/lang/String;)V

    :cond_49
    return-object v0
.end method

.method public addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V
    .registers 4

    .line 796
    invoke-super {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 797
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    if-eqz p1, :cond_a

    .line 798
    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectCountChanged()V

    :cond_a
    return-void
.end method

.method public bundleObjects(Landroid/os/Bundle;)V
    .registers 9

    .line 259
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 260
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    .line 262
    :goto_b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v3

    if-ge v2, v3, :cond_89

    .line 263
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    if-eqz v3, :cond_4c

    .line 264
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 265
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "text"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 266
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_86

    .line 268
    :cond_4c
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    instance-of v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v3, :cond_86

    .line 269
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildAt(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 270
    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "shape"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v3

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 271
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_86
    :goto_86
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    .line 275
    :cond_89
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_95

    .line 276
    const-string v2, "objectsSkipEmpty"

    const/4 v3, 0x1

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 279
    :cond_95
    const-string v2, "objectsBundle"

    invoke-virtual {p1, v2, v0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 280
    const-string v0, "objectsIds"

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    return-void
.end method

.method public computeObjectsCenter(Ljava/util/ArrayList;)Landroid/graphics/PointF;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Landroid/graphics/PointF;"
        }
    .end annotation

    .line 808
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    move v3, v2

    move v2, v1

    :cond_e
    :goto_e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_6a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 809
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 810
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v5, v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_e

    .line 811
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPivotX()F

    move-result v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v6

    add-float/2addr v5, v6

    add-float/2addr v1, v5

    .line 812
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPivotY()F

    move-result v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v4

    add-float/2addr v5, v4

    add-float/2addr v2, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_e

    .line 816
    :cond_6a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_74
    :goto_74
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_d0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 817
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 818
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v5, v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_74

    .line 819
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getPivotX()F

    move-result v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v6

    add-float/2addr v5, v6

    add-float/2addr v1, v5

    .line 820
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getPivotY()F

    move-result v5

    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v6, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v4

    add-float/2addr v5, v4

    add-float/2addr v2, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_74

    :cond_d0
    int-to-float p1, v3

    div-float/2addr v1, p1

    div-float/2addr v2, p1

    .line 825
    new-instance p1, Landroid/graphics/PointF;

    invoke-direct {p1, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    return-object p1
.end method

.method public copyCurrentShape()V
    .registers 7

    .line 405
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    const/4 v0, 0x5

    .line 406
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getRandomString(I)Ljava/lang/String;

    move-result-object v0

    .line 407
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v4

    invoke-direct {v2, v3, v4, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;-><init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V

    .line 408
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 409
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    iput v1, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    const/4 v1, -0x1

    .line 410
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    .line 411
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    .line 412
    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;)V

    .line 413
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getViewOrigin()Landroid/graphics/PointF;

    move-result-object v1

    .line 414
    iget v3, v1, Landroid/graphics/PointF;->x:F

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    .line 415
    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    .line 416
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;)V

    .line 417
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v1, :cond_5b

    .line 418
    invoke-interface {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onShapeCreate(Ljava/lang/String;)V

    :cond_5b
    return-void
.end method

.method public copyCurrentText()V
    .registers 7

    .line 422
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    const/4 v0, 0x5

    .line 423
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getRandomString(I)Ljava/lang/String;

    move-result-object v0

    .line 424
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object v4

    invoke-direct {v2, v3, v4, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;-><init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V

    .line 425
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 426
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    iput v1, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    const/4 v1, -0x1

    .line 427
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    .line 428
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    .line 429
    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;)V

    .line 430
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getViewOrigin()Landroid/graphics/PointF;

    move-result-object v1

    .line 431
    iget v3, v1, Landroid/graphics/PointF;->x:F

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    .line 432
    iget v1, v1, Landroid/graphics/PointF;->y:F

    invoke-virtual {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    .line 433
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;)V

    .line 434
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v1, :cond_5b

    .line 435
    invoke-interface {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onTextCreate(Ljava/lang/String;)V

    :cond_5b
    return-void
.end method

.method public editCurrShape(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZII)V
    .registers 13

    .line 243
    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v0

    if-nez v0, :cond_7

    goto :goto_37

    .line 246
    :cond_7
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_37

    if-eqz p3, :cond_f

    goto :goto_11

    :cond_f
    const/4 p4, 0x1

    move p5, p4

    .line 253
    :goto_11
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->resetCropPortion()V

    .line 254
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    move-object v1, v0

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    int-to-float v5, p4

    int-to-float v6, p5

    move v2, p1

    move-object v3, p2

    move v4, p3

    invoke-virtual/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->editSrc(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZFF)V

    :cond_37
    :goto_37
    return-void
.end method

.method public editCurrentText(Ljava/lang/String;)V
    .registers 4

    .line 161
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_2d

    .line 162
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->returnText()Ljava/lang/String;

    move-result-object v0

    .line 163
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2d

    .line 164
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setText(Ljava/lang/String;Z)V

    :cond_2d
    return-void
.end method

.method public getCurrentSelectedType()Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;
    .registers 3

    .line 74
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_8

    .line 75
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    return-object v0

    .line 77
    :cond_8
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-eq v0, v1, :cond_f

    .line 78
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    return-object v0

    :cond_f
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    .registers 3

    .line 223
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_12

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    return-object v0

    :cond_12
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCurrentText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;
    .registers 3

    .line 232
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_12

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    return-object v0

    :cond_12
    const/4 v0, 0x0

    return-object v0
.end method

.method getGlobalCenter(Landroid/view/View;)Landroid/graphics/PointF;
    .registers 5

    .line 828
    new-instance v0, Landroid/graphics/PointF;

    invoke-virtual {p1}, Landroid/view/View;->getX()F

    move-result v1

    invoke-virtual {p1}, Landroid/view/View;->getPivotX()F

    move-result v2

    add-float/2addr v1, v2

    invoke-virtual {p1}, Landroid/view/View;->getY()F

    move-result v2

    invoke-virtual {p1}, Landroid/view/View;->getPivotY()F

    move-result p1

    add-float/2addr v2, p1

    invoke-direct {v0, v1, v2}, Landroid/graphics/PointF;-><init>(FF)V

    return-object v0
.end method

.method public getObjectByRef(Ljava/lang/String;)Landroid/view/View;
    .registers 3

    .line 644
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getTextByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    if-eqz v0, :cond_7

    return-object v0

    .line 645
    :cond_7
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getShapeByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p1

    return-object p1
.end method

.method public getSelectedComponent()Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;
    .registers 3

    .line 219
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_12

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;

    return-object v0

    :cond_12
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    return-object v0
.end method

.method public getSelectedReference()Ljava/lang/String;
    .registers 3

    .line 475
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_14

    .line 476
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    return-object v0

    .line 478
    :cond_14
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-eq v0, v1, :cond_27

    .line 479
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    return-object v0

    .line 481
    :cond_27
    const-string v0, "0"

    return-object v0
.end method

.method public getShapeByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    .registers 5

    .line 649
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 650
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 651
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-static {v2, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->compareStrings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 652
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    return-object p1

    :cond_38
    const/4 p1, 0x0

    return-object p1
.end method

.method public getTextByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;
    .registers 5

    .line 658
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 659
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 660
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-static {v2, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->compareStrings(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 661
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    return-object p1

    :cond_38
    const/4 p1, 0x0

    return-object p1
.end method

.method hideAllBut(Ljava/util/ArrayList;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .line 1039
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1040
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 1041
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz p1, :cond_31

    .line 1042
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    :cond_31
    if-eqz p2, :cond_37

    .line 1043
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hideTemp()V

    goto :goto_a

    .line 1044
    :cond_37
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->unhideTemp()V

    goto :goto_a

    .line 1047
    :cond_3b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_45
    :goto_45
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_76

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 1048
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 1049
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    if-eqz p1, :cond_6c

    .line 1050
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_45

    :cond_6c
    if-eqz p2, :cond_72

    .line 1051
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->hideTemp()V

    goto :goto_45

    .line 1052
    :cond_72
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->unhideTemp()V

    goto :goto_45

    :cond_76
    return-void
.end method

.method public hideLockObjects(Ljava/util/ArrayList;Z)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;Z)V"
        }
    .end annotation

    .line 858
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_45

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 859
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 860
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 861
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    if-eqz p2, :cond_3b

    .line 863
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isHidden()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setHidden(Z)V

    goto :goto_a

    .line 865
    :cond_3b
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isLocked()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setLocked(Z)V

    goto :goto_a

    .line 869
    :cond_45
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4f
    :goto_4f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_8a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 870
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 871
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 872
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4f

    if-eqz p2, :cond_80

    .line 874
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isHidden()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setHidden(Z)V

    goto :goto_4f

    .line 876
    :cond_80
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isLocked()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setLocked(Z)V

    goto :goto_4f

    :cond_8a
    return-void
.end method

.method public mergeObjects(Ljava/util/ArrayList;)V
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x0

    .line 1001
    :try_start_1
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getWidth()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x40000000    # 2.0f

    mul-float/2addr v1, v2

    float-to-int v1, v1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getHeight()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v2

    float-to-int v3, v3

    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1002
    new-instance v3, Landroid/graphics/Canvas;

    invoke-direct {v3, v1}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 1003
    invoke-virtual {v3, v2, v2}, Landroid/graphics/Canvas;->scale(FF)V

    const/4 v4, 0x4

    .line 1005
    invoke-virtual {p0, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setVisibility(I)V

    const/4 v4, 0x1

    .line 1006
    invoke-virtual {p0, v4, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setRenderMode(ZF)V

    .line 1007
    invoke-virtual {p0, p1, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->hideAllBut(Ljava/util/ArrayList;Z)V

    .line 1008
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->draw(Landroid/graphics/Canvas;)V

    .line 1010
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->getAutoCropBound(Landroid/graphics/Bitmap;)Landroid/graphics/Rect;

    move-result-object v3

    .line 1011
    iget v5, v3, Landroid/graphics/Rect;->right:I

    const/4 v6, -0x1

    if-eq v5, v6, :cond_8e

    iget v5, v3, Landroid/graphics/Rect;->left:I

    if-eq v5, v6, :cond_8e

    iget v5, v3, Landroid/graphics/Rect;->top:I

    if-eq v5, v6, :cond_8e

    iget v5, v3, Landroid/graphics/Rect;->bottom:I

    if-eq v5, v6, :cond_8e

    .line 1014
    invoke-static {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanelRenderer;->autoCropBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;)Landroid/graphics/Bitmap;

    move-result-object v1

    .line 1016
    const-string v5, "drawingMerged"

    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->generateName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1017
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-static {v5, v6}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getCacheFile(Ljava/lang/String;Landroid/content/Context;)Ljava/io/File;

    move-result-object v5

    .line 1018
    invoke-static {v1, v5, v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->saveFile(Landroid/graphics/Bitmap;Ljava/io/File;I)V

    .line 1019
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeObjectsByReferences(Ljava/util/ArrayList;)V

    const/high16 p1, 0x3f800000    # 1.0f

    .line 1020
    invoke-virtual {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setRenderMode(ZF)V

    .line 1021
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->unHideAll()V

    .line 1022
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setVisibility(I)V

    .line 1023
    iget p1, v3, Landroid/graphics/Rect;->left:I

    int-to-float p1, p1

    div-float v10, p1, v2

    .line 1024
    iget p1, v3, Landroid/graphics/Rect;->top:I

    int-to-float p1, p1

    div-float v11, p1, v2

    .line 1025
    invoke-virtual {v3}, Landroid/graphics/Rect;->width()I

    move-result p1

    int-to-float p1, p1

    div-float v12, p1, v2

    .line 1026
    invoke-virtual {v3}, Landroid/graphics/Rect;->height()I

    move-result p1

    int-to-float p1, p1

    div-float v13, p1, v2

    .line 1027
    sget v7, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_DRAWING:I

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v8, p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>(Ljava/lang/String;)V

    const/4 v9, 0x0

    move-object v6, p0

    invoke-virtual/range {v6 .. v13}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addNewShape(ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZFFFF)Ljava/lang/String;

    return-void

    .line 1012
    :cond_8e
    new-instance p1, Ljava/lang/Exception;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    throw p1
    :try_end_94
    .catchall {:try_start_1 .. :try_end_94} :catchall_94

    .line 1030
    :catchall_94
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object p1

    const v1, 0x7f110102

    invoke-static {p1, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;II)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public moveCurrShapeToBack()V
    .registers 6

    .line 351
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_39

    .line 352
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 353
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v1

    .line 354
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v2, :cond_22

    .line 355
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v4

    invoke-interface {v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onObjectZChanged(Ljava/lang/String;I)V

    :cond_22
    if-lez v1, :cond_2f

    .line 358
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->detachViewFromParent(I)V

    const/4 v1, 0x0

    .line 359
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 361
    :cond_2f
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    if-eqz v0, :cond_36

    .line 362
    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectZChange()V

    .line 364
    :cond_36
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->invalidate()V

    :cond_39
    return-void
.end method

.method public moveCurrShapeToFront()V
    .registers 5

    .line 320
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 321
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v1, :cond_1b

    .line 322
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v3

    invoke-interface {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onObjectZChanged(Ljava/lang/String;I)V

    .line 324
    :cond_1b
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->bringToFront()V

    .line 325
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    if-eqz v0, :cond_25

    .line 326
    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectZChange()V

    .line 328
    :cond_25
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->invalidate()V

    return-void
.end method

.method public moveCurrTextToBack()V
    .registers 6

    .line 332
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_39

    .line 333
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 334
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v1

    .line 335
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v2, :cond_22

    .line 336
    iget-object v3, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v4

    invoke-interface {v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onObjectZChanged(Ljava/lang/String;I)V

    :cond_22
    if-lez v1, :cond_2f

    .line 339
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->detachViewFromParent(I)V

    const/4 v1, 0x0

    .line 340
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    invoke-virtual {p0, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 342
    :cond_2f
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    if-eqz v0, :cond_36

    .line 343
    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectZChange()V

    .line 345
    :cond_36
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->invalidate()V

    :cond_39
    return-void
.end method

.method public moveCurrTextToFront()V
    .registers 5

    .line 308
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 309
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v1, :cond_1b

    .line 310
    iget-object v2, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result v3

    invoke-interface {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onObjectZChanged(Ljava/lang/String;I)V

    .line 312
    :cond_1b
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->bringToFront()V

    .line 313
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    if-eqz v0, :cond_25

    .line 314
    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectZChange()V

    .line 316
    :cond_25
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->invalidate()V

    return-void
.end method

.method public onEvent_SelectShape(I)V
    .registers 3

    .line 631
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v0, :cond_7

    .line 632
    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->objectTouch()V

    :cond_7
    const/4 v0, -0x1

    .line 634
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    .line 635
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    return-void
.end method

.method public onEvent_SelectText(I)V
    .registers 3

    .line 609
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v0, :cond_7

    .line 610
    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->objectTouch()V

    :cond_7
    const/4 v0, -0x1

    .line 612
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    .line 613
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    return-void
.end method

.method public onEvent_ShapeGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 4

    .line 640
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onShapeGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public onEvent_TextGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V
    .registers 4

    .line 625
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onTextGeometryChanged(Landroid/os/Bundle;Ljava/lang/String;)V

    :cond_7
    return-void
.end method

.method public onEvent_doubleTapText()V
    .registers 2

    .line 618
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v0, :cond_7

    .line 619
    invoke-interface {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onTextDoubleTap()V

    :cond_7
    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 8

    .line 388
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;->onSizeChanged(IIII)V

    if-ne p1, p3, :cond_7

    if-eq p2, p4, :cond_64

    .line 390
    :cond_7
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->willResize:Z

    if-eqz v0, :cond_64

    .line 391
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 392
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 393
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rearrange(IIII)V

    goto :goto_15

    .line 395
    :cond_36
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_40
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_61

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 396
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 397
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v1, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rearrange(IIII)V

    goto :goto_40

    :cond_61
    const/4 p1, 0x0

    .line 399
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->willResize:Z

    :cond_64
    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 5

    .line 124
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_e

    .line 125
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->passEventToAll(Landroid/view/MotionEvent;)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->touchDownId:I

    goto :goto_30

    .line 126
    :cond_e
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-eq v0, v1, :cond_22

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    const/4 v2, 0x3

    if-ne v0, v2, :cond_1c

    goto :goto_22

    .line 131
    :cond_1c
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->touchDownId:I

    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->passEventTo(Landroid/view/MotionEvent;I)V

    goto :goto_30

    .line 127
    :cond_22
    :goto_22
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->touchDownId:I

    const/4 v2, -0x1

    if-ne v0, v2, :cond_2b

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->clickedNothing()V

    goto :goto_2e

    .line 128
    :cond_2b
    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->passEventTo(Landroid/view/MotionEvent;I)V

    .line 129
    :goto_2e
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->touchDownId:I

    :goto_30
    return v1
.end method

.method public positionObjects(Ljava/util/ArrayList;FF)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;FF)V"
        }
    .end annotation

    .line 882
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 883
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 884
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 885
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    .line 886
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v2

    add-float/2addr v2, p2

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    .line 887
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v2

    add-float/2addr v2, p3

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    goto :goto_a

    .line 890
    :cond_40
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_4a
    :goto_4a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_80

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 891
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 892
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 893
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4a

    .line 894
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v2

    add-float/2addr v2, p2

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    .line 895
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v2

    add-float/2addr v2, p3

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    goto :goto_4a

    :cond_80
    return-void
.end method

.method public recreateObjects(Landroid/os/Bundle;Ljava/util/ArrayList;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/os/Bundle;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p2, :cond_86

    .line 285
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_86

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 286
    const-string v2, "shape"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const/4 v3, 0x5

    const/4 v4, 0x0

    if-eqz v2, :cond_4d

    .line 287
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    .line 288
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getRandomString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v5, v6, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;-><init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V

    .line 289
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 290
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    iput v3, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    .line 291
    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;)V

    .line 292
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;I)V

    goto :goto_6

    .line 294
    :cond_4d
    const-string v2, "text"

    invoke-virtual {v1, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_6

    .line 295
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    add-int/lit8 v2, v2, 0x1

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    .line 296
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v6

    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getRandomString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v5, v6, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;-><init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V

    .line 297
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 298
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    iput v3, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    .line 299
    invoke-virtual {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;)V

    .line 300
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v1

    invoke-virtual {p0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;I)V

    goto :goto_6

    :cond_86
    return-void
.end method

.method public redrawAll()V
    .registers 4

    .line 558
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 559
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 560
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->postInvalidate()V

    goto :goto_a

    .line 562
    :cond_2b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_35
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_56

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 563
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 564
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->postInvalidate()V

    goto :goto_35

    :cond_56
    return-void
.end method

.method public relativePosObjects(Ljava/util/ArrayList;Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;",
            ")V"
        }
    .end annotation

    .line 927
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getObjectsBoundingBox(Ljava/util/ArrayList;)Landroid/graphics/RectF;

    move-result-object v0

    .line 930
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/textContainer$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$textContainer$floatObject:[I

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer$floatObject;->ordinal()I

    move-result p2

    aget p2, v1, p2

    const/high16 v1, 0x3f000000    # 0.5f

    const/high16 v2, -0x40800000    # -1.0f

    const/4 v3, 0x0

    packed-switch p2, :pswitch_data_da

    move p2, v3

    move v0, p2

    goto :goto_51

    .line 947
    :pswitch_17
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result p2

    int-to-float p2, p2

    mul-float/2addr p2, v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerY()F

    move-result v0

    goto :goto_3e

    .line 944
    :pswitch_24
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result p2

    int-to-float p2, p2

    mul-float/2addr p2, v1

    invoke-virtual {v0}, Landroid/graphics/RectF;->centerX()F

    move-result v0

    goto :goto_4b

    .line 941
    :pswitch_31
    iget p2, v0, Landroid/graphics/RectF;->top:F

    mul-float/2addr p2, v2

    goto :goto_3f

    .line 938
    :pswitch_35
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result p2

    int-to-float p2, p2

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    :goto_3e
    sub-float/2addr p2, v0

    :goto_3f
    move v0, p2

    move p2, v3

    goto :goto_51

    .line 935
    :pswitch_42
    sget-object p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result p2

    int-to-float p2, p2

    iget v0, v0, Landroid/graphics/RectF;->right:F

    :goto_4b
    sub-float/2addr p2, v0

    goto :goto_50

    .line 932
    :pswitch_4d
    iget p2, v0, Landroid/graphics/RectF;->left:F

    mul-float/2addr p2, v2

    :goto_50
    move v0, v3

    :goto_51
    cmpl-float v1, p2, v3

    if-nez v1, :cond_59

    cmpl-float v1, v0, v3

    if-eqz v1, :cond_d9

    .line 951
    :cond_59
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_63
    :goto_63
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_99

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 952
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 953
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 954
    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_63

    .line 955
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v3

    add-float/2addr v3, p2

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    .line 956
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v3

    add-float/2addr v3, v0

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    goto :goto_63

    .line 959
    :cond_99
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_a3
    :goto_a3
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d9

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 960
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 961
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 962
    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a3

    .line 963
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v3

    add-float/2addr v3, p2

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    .line 964
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v3

    add-float/2addr v3, v0

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    goto :goto_a3

    :cond_d9
    return-void

    :pswitch_data_da
    .packed-switch 0x1
        :pswitch_4d
        :pswitch_42
        :pswitch_35
        :pswitch_31
        :pswitch_24
        :pswitch_17
    .end packed-switch
.end method

.method public removeCurrentObject()V
    .registers 3

    .line 511
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_9

    .line 512
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeCurrent()V

    return-void

    .line 514
    :cond_9
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-eq v0, v1, :cond_10

    .line 515
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeCurrentShape()V

    :cond_10
    return-void
.end method

.method public removeObjectByReference(Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/lang/String;Z)V
    .registers 8

    .line 763
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->unspecified:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-eq p1, v0, :cond_8

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p1, v0, :cond_3c

    .line 764
    :cond_8
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 765
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 766
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {v1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_12

    .line 767
    invoke-direct {p0, v2, p3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeText(IZ)V

    return-void

    .line 772
    :cond_3c
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->unspecified:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-eq p1, v0, :cond_44

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p1, v0, :cond_77

    .line 773
    :cond_44
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_77

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 774
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v1

    .line 775
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4e

    .line 776
    invoke-direct {p0, v1, p3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeShape(IZ)V

    :cond_77
    return-void
.end method

.method public removeObjectsByReferences(Ljava/util/ArrayList;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_1f

    .line 753
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_1f

    .line 754
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1f

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 755
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->unspecified:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeObjectByReference(Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/lang/String;Z)V

    goto :goto_c

    .line 758
    :cond_1f
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    if-eqz p1, :cond_26

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectCountChanged()V

    :cond_26
    return-void
.end method

.method public removeView(Landroid/view/View;)V
    .registers 2

    .line 788
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->removeView(Landroid/view/View;)V

    .line 789
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    if-eqz p1, :cond_a

    .line 790
    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectCountChanged()V

    :cond_a
    return-void
.end method

.method public removeView(Landroid/view/View;Z)V
    .registers 3

    if-eqz p2, :cond_6

    .line 783
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeView(Landroid/view/View;)V

    return-void

    .line 784
    :cond_6
    invoke-super {p0, p1}, Landroid/widget/RelativeLayout;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public resetAll()V
    .registers 2

    .line 53
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeAllViews()V

    .line 54
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 55
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    const/4 v0, -0x1

    .line 56
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    .line 57
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    .line 58
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    .line 59
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    return-void
.end method

.method public rotateObjects(Ljava/util/ArrayList;I)V
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;I)V"
        }
    .end annotation

    .line 831
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->computeObjectsCenter(Ljava/util/ArrayList;)Landroid/graphics/PointF;

    move-result-object v0

    .line 832
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e
    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_81

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 833
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 834
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 835
    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 836
    iget v3, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    add-int/2addr v3, p2

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotateShape(I)V

    .line 837
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getGlobalCenter(Landroid/view/View;)Landroid/graphics/PointF;

    move-result-object v3

    int-to-double v4, p2

    .line 838
    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    iget v6, v3, Landroid/graphics/PointF;->y:F

    iget v7, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v6, v7

    float-to-double v6, v6

    iget v8, v3, Landroid/graphics/PointF;->x:F

    iget v9, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v6

    add-double/2addr v4, v6

    double-to-float v4, v4

    .line 839
    invoke-static {v3, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result v3

    .line 840
    iget v5, v0, Landroid/graphics/PointF;->x:F

    float-to-double v5, v5

    float-to-double v7, v3

    float-to-double v3, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    mul-double/2addr v9, v7

    add-double/2addr v5, v9

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPivotX()F

    move-result v9

    float-to-double v9, v9

    sub-double/2addr v5, v9

    double-to-float v5, v5

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    .line 841
    iget v5, v0, Landroid/graphics/PointF;->y:F

    float-to-double v5, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    mul-double/2addr v7, v3

    add-double/2addr v5, v7

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPivotY()F

    move-result v3

    float-to-double v3, v3

    sub-double/2addr v5, v3

    double-to-float v3, v5

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    goto :goto_e

    .line 844
    :cond_81
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8b
    :goto_8b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_fe

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 845
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 846
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 847
    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_8b

    .line 848
    iget v3, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    add-int/2addr v3, p2

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->rotateText(I)V

    .line 849
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getGlobalCenter(Landroid/view/View;)Landroid/graphics/PointF;

    move-result-object v3

    int-to-double v4, p2

    .line 850
    invoke-static {v4, v5}, Ljava/lang/Math;->toRadians(D)D

    move-result-wide v4

    iget v6, v3, Landroid/graphics/PointF;->y:F

    iget v7, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v6, v7

    float-to-double v6, v6

    iget v8, v3, Landroid/graphics/PointF;->x:F

    iget v9, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v8, v9

    float-to-double v8, v8

    invoke-static {v6, v7, v8, v9}, Ljava/lang/Math;->atan2(DD)D

    move-result-wide v6

    add-double/2addr v4, v6

    double-to-float v4, v4

    .line 851
    invoke-static {v3, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dist(Landroid/graphics/PointF;Landroid/graphics/PointF;)F

    move-result v3

    .line 852
    iget v5, v0, Landroid/graphics/PointF;->x:F

    float-to-double v5, v5

    float-to-double v7, v3

    float-to-double v3, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v9

    mul-double/2addr v9, v7

    add-double/2addr v5, v9

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getPivotX()F

    move-result v9

    float-to-double v9, v9

    sub-double/2addr v5, v9

    double-to-float v5, v5

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    .line 853
    iget v5, v0, Landroid/graphics/PointF;->y:F

    float-to-double v5, v5

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    mul-double/2addr v7, v3

    add-double/2addr v5, v7

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getPivotY()F

    move-result v3

    float-to-double v3, v3

    sub-double/2addr v5, v3

    double-to-float v3, v5

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    goto :goto_8b

    :cond_fe
    return-void
.end method

.method public scaleObjects(Ljava/util/ArrayList;F)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;F)V"
        }
    .end annotation

    .line 900
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->computeObjectsCenter(Ljava/util/ArrayList;)Landroid/graphics/PointF;

    move-result-object v0

    .line 901
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_e
    :goto_e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 902
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 903
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 904
    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e

    .line 905
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getGlobalCenter(Landroid/view/View;)Landroid/graphics/PointF;

    move-result-object v3

    .line 906
    iget v4, v3, Landroid/graphics/PointF;->x:F

    iget v5, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v4, v5

    mul-float/2addr v4, p2

    .line 907
    iget v3, v3, Landroid/graphics/PointF;->y:F

    iget v5, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v3, v5

    mul-float/2addr v3, p2

    .line 908
    iget v5, v0, Landroid/graphics/PointF;->x:F

    add-float/2addr v5, v4

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPivotX()F

    move-result v4

    sub-float/2addr v5, v4

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setX(F)V

    .line 909
    iget v4, v0, Landroid/graphics/PointF;->y:F

    add-float/2addr v4, v3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getPivotY()F

    move-result v3

    sub-float/2addr v4, v3

    invoke-virtual {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setY(F)V

    .line 910
    invoke-virtual {v2, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->relativeScale(F)V

    goto :goto_e

    .line 913
    :cond_5d
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_67
    :goto_67
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_b6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    .line 914
    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    .line 915
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    .line 916
    iget-object v3, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_67

    .line 917
    invoke-virtual {v2, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->relativeScale(F)V

    .line 918
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getGlobalCenter(Landroid/view/View;)Landroid/graphics/PointF;

    move-result-object v3

    .line 919
    iget v4, v3, Landroid/graphics/PointF;->x:F

    iget v5, v0, Landroid/graphics/PointF;->x:F

    sub-float/2addr v4, v5

    mul-float/2addr v4, p2

    .line 920
    iget v3, v3, Landroid/graphics/PointF;->y:F

    iget v5, v0, Landroid/graphics/PointF;->y:F

    sub-float/2addr v3, v5

    mul-float/2addr v3, p2

    .line 921
    iget v5, v0, Landroid/graphics/PointF;->x:F

    add-float/2addr v5, v4

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getPivotX()F

    move-result v4

    sub-float/2addr v5, v4

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setX(F)V

    .line 922
    iget v4, v0, Landroid/graphics/PointF;->y:F

    add-float/2addr v4, v3

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getPivotY()F

    move-result v3

    sub-float/2addr v4, v3

    invoke-virtual {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setY(F)V

    goto :goto_67

    :cond_b6
    return-void
.end method

.method public selectByReference(Ljava/lang/String;)V
    .registers 7

    .line 487
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, -0x1

    if-eqz v1, :cond_3b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 488
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 489
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 490
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    goto :goto_3c

    :cond_3b
    move v0, v2

    .line 494
    :goto_3c
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_46
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_75

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/util/Map$Entry;

    .line 495
    invoke-interface {v3}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    .line 496
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v4, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_46

    .line 497
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    .line 502
    :cond_75
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    .line 503
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    return-void
.end method

.method public selectShapeId(I)V
    .registers 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne p1, v2, :cond_3e

    .line 570
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_f
    :goto_f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_94

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 571
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 572
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected()Z

    move-result v5

    if-eqz v5, :cond_f

    .line 573
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v4, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->toggleSelect(Z)V

    goto :goto_f

    .line 578
    :cond_3e
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_48
    :goto_48
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_94

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 579
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-eq v5, p1, :cond_7a

    .line 581
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected()Z

    move-result v5

    if-eqz v5, :cond_48

    .line 582
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v4, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->toggleSelect(Z)V

    goto :goto_48

    .line 586
    :cond_7a
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isSelected()Z

    move-result v5

    if-nez v5, :cond_48

    .line 587
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v4, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->toggleSelect(Z)V

    goto :goto_48

    .line 595
    :cond_94
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a3

    .line 596
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    goto :goto_a5

    .line 599
    :cond_a3
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    .line 601
    :goto_a5
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz p1, :cond_ca

    .line 602
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-ne p1, v2, :cond_af

    move p1, v1

    goto :goto_bf

    :cond_af
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result p1

    .line 603
    :goto_bf
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-eq v4, v2, :cond_c6

    goto :goto_c7

    :cond_c6
    move v0, v1

    :goto_c7
    invoke-interface {v3, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onShapeSelectionChanged(ZI)V

    :cond_ca
    return-void
.end method

.method public selectTextId(I)V
    .registers 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne p1, v2, :cond_3e

    .line 522
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_f
    :goto_f
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_94

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 523
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    .line 524
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected()Z

    move-result v5

    if-eqz v5, :cond_f

    .line 525
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v4, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->toggleSelect(Z)V

    goto :goto_f

    .line 530
    :cond_3e
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_48
    :goto_48
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_94

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map$Entry;

    .line 531
    invoke-interface {v4}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v5

    if-eq v5, p1, :cond_7a

    .line 533
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected()Z

    move-result v5

    if-eqz v5, :cond_48

    .line 534
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v4, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->toggleSelect(Z)V

    goto :goto_48

    .line 538
    :cond_7a
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSelected()Z

    move-result v5

    if-nez v5, :cond_48

    .line 539
    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v5, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v4, v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->toggleSelect(Z)V

    goto :goto_48

    .line 546
    :cond_94
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a3

    .line 547
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    goto :goto_a5

    .line 550
    :cond_a3
    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    .line 552
    :goto_a5
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz p1, :cond_b2

    .line 553
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    if-eq v3, v2, :cond_ae

    goto :goto_af

    :cond_ae
    move v0, v1

    :goto_af
    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onTextSelectionChanged(Z)V

    :cond_b2
    return-void
.end method

.method public setLayersListener(Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;)V
    .registers 2

    .line 746
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    return-void
.end method

.method public setObjectIdInLayout(Ljava/lang/String;Landroid/view/View;IZ)V
    .registers 6

    if-ltz p3, :cond_2a

    .line 369
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getChildCount()I

    move-result v0

    if-lt p3, v0, :cond_9

    goto :goto_2a

    :cond_9
    if-eqz p4, :cond_16

    .line 373
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->indexOfChild(Landroid/view/View;)I

    move-result p4

    .line 374
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    if-eqz v0, :cond_16

    .line 375
    invoke-interface {v0, p1, p4}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;->onObjectZChanged(Ljava/lang/String;I)V

    .line 378
    :cond_16
    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->detachViewFromParent(Landroid/view/View;)V

    .line 379
    invoke-virtual {p2}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-virtual {p0, p2, p3, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->attachViewToParent(Landroid/view/View;ILandroid/view/ViewGroup$LayoutParams;)V

    .line 380
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->invalidate()V

    .line 381
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->layersListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;

    if-eqz p1, :cond_2a

    .line 382
    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer$OnLayersListener;->objectZChange()V

    :cond_2a
    :goto_2a
    return-void
.end method

.method public setRenderMode(ZF)V
    .registers 6

    .line 63
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 64
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 65
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v1, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setRenderMode(ZF)V

    goto :goto_a

    .line 67
    :cond_2b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_35
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_56

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 68
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    .line 69
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v2, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {v1, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setRenderMode(ZF)V

    goto :goto_35

    :cond_56
    return-void
.end method

.method public setSelectionListener(Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;)V
    .registers 2

    .line 107
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mSelectionListener:Lcom/imaginstudio/imagetools/pixellab/textContainer$OnSelectionChangedListener;

    return-void
.end method

.method unHideAll()V
    .registers 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1034
    invoke-virtual {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->hideAllBut(Ljava/util/ArrayList;Z)V

    return-void
.end method

.method public undoCreateShape(Ljava/lang/String;)V
    .registers 6

    .line 689
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 690
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 691
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 692
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeView(Landroid/view/View;)V

    .line 693
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 694
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-ne v2, p1, :cond_54

    const/4 p1, -0x1

    .line 695
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    :cond_54
    return-void
.end method

.method public undoCreateText(Ljava/lang/String;)V
    .registers 6

    .line 668
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    .line 669
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    .line 670
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {v3, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a

    .line 671
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/View;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->removeView(Landroid/view/View;)V

    .line 672
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 673
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    if-ne v2, p1, :cond_54

    const/4 p1, -0x1

    .line 674
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    :cond_54
    return-void
.end method

.method public undoDeleteShape(Landroid/os/Bundle;ILjava/lang/String;)V
    .registers 7

    .line 718
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    .line 719
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;-><init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V

    .line 720
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->shapes:Ljava/util/Map;

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p1, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 721
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->assigned_id_shape:I

    .line 722
    invoke-virtual {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$OnSelectEventListener_shape;)V

    const/4 p1, -0x1

    .line 723
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    .line 724
    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted_shape:I

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    if-eq p2, p1, :cond_31

    .line 726
    invoke-virtual {p0, v0, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;I)V

    return-void

    .line 728
    :cond_31
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;)V

    return-void
.end method

.method public undoDeleteText(Landroid/os/Bundle;ILjava/lang/String;)V
    .registers 7

    .line 703
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    .line 704
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, v1, p1, v2, p3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;-><init>(Landroid/content/Context;Landroid/os/Bundle;ZLjava/lang/String;)V

    .line 705
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->texts:Ljava/util/Map;

    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    invoke-static {p3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-interface {p1, p3, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 706
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    iput p1, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->assigned_id:I

    .line 707
    invoke-virtual {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setTouchEventListener(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent$OnSelectEventListener;)V

    const/4 p1, -0x1

    .line 708
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectShapeId(I)V

    .line 709
    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->lastInserted:I

    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->selectTextId(I)V

    if-eq p2, p1, :cond_31

    .line 711
    invoke-virtual {p0, v0, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;I)V

    return-void

    .line 713
    :cond_31
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->addView(Landroid/view/View;)V

    return-void
.end method

.method public undoObjectZChange(Ljava/lang/String;I)V
    .registers 5

    .line 682
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getObjectByRef(Ljava/lang/String;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_d

    const/4 v1, -0x1

    if-le p2, v1, :cond_d

    const/4 v1, 0x0

    .line 684
    invoke-virtual {p0, p1, v0, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->setObjectIdInLayout(Ljava/lang/String;Landroid/view/View;IZ)V

    :cond_d
    return-void
.end method
