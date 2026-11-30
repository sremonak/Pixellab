.class public Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;
.super Ljava/lang/Object;
.source "baseInterval.java"


# instance fields
.field end:I

.field start:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    .line 10
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 11
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->start:I

    .line 12
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->end:I

    return-void
.end method


# virtual methods
.method public contains(Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;)Z
    .registers 4

    .line 22
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v0

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v1

    if-gt v0, v1, :cond_16

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result v0

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result p1

    if-lt v0, p1, :cond_16

    const/4 p1, 0x1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method public describe()Ljava/lang/String;
    .registers 3

    .line 28
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "-->"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getEnd()I
    .registers 2

    .line 42
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->end:I

    return v0
.end method

.method public getLength()I
    .registers 3

    .line 15
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v1

    sub-int/2addr v0, v1

    const/4 v1, 0x0

    invoke-static {v0, v1}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method public getStart()I
    .registers 2

    .line 49
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->start:I

    return v0
.end method

.method intersect(Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;)Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;
    .registers 6

    .line 39
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v1

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v2

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result p1

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result p2

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-direct {v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;-><init>(II)V

    return-object v0
.end method

.method public isInterval()Z
    .registers 3

    .line 18
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->start:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->end:I

    if-ge v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public isNoOverlapInterval(II)Z
    .registers 4

    .line 25
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v0

    if-lt p2, v0, :cond_f

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result p2

    if-le p1, p2, :cond_d

    goto :goto_f

    :cond_d
    const/4 p1, 0x0

    return p1

    :cond_f
    :goto_f
    const/4 p1, 0x1

    return p1
.end method

.method public removeInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;",
            ")",
            "Ljava/util/List<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;",
            ">;"
        }
    .end annotation

    .line 31
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 32
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v3

    invoke-direct {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;-><init>(II)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 33
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result v2

    invoke-direct {v1, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;-><init>(II)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public setEnd(I)V
    .registers 2

    .line 46
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->end:I

    return-void
.end method

.method public setStart(I)V
    .registers 2

    .line 53
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->start:I

    return-void
.end method
