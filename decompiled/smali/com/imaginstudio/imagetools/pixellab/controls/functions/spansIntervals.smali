.class public Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
.super Ljava/lang/Object;
.source "spansIntervals.java"


# instance fields
.field intervals:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;",
            ">;"
        }
    .end annotation
.end field

.field tmpIntervals:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 16
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 14
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    .line 15
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public addInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V
    .registers 6

    .line 38
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->isInterval()Z

    move-result v0

    if-eqz v0, :cond_43

    .line 39
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 40
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v2

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->contains(Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;)Z

    move-result v2

    if-nez v2, :cond_10

    .line 41
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_10

    .line 44
    :cond_30
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    .line 45
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 46
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_43
    return-void
.end method

.method public addIntervalNoCheck(Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;)V
    .registers 3

    .line 50
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public clear()V
    .registers 2

    .line 20
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    return-void
.end method

.method public copy()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;
    .registers 4

    .line 94
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 95
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 96
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->copy()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_b

    .line 98
    :cond_1f
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;-><init>()V

    .line 99
    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->setIntervals(Ljava/util/List;)V

    return-object v1
.end method

.method public getIntervals()Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;",
            ">;"
        }
    .end annotation

    .line 76
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    return-object v0
.end method

.method public getLastAttr()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;
    .registers 3

    .line 32
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_17

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    return-object v0

    :cond_17
    const/4 v0, 0x0

    return-object v0
.end method

.method public getLastColor()I
    .registers 2

    .line 35
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getLastAttr()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getLastAttr()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getColor()I

    move-result v0

    return v0

    :cond_f
    const/high16 v0, -0x1000000

    return v0
.end method

.method public isCoverAll(I)Z
    .registers 5

    .line 83
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_34

    .line 84
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v0

    if-eqz v0, :cond_34

    .line 85
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    sub-int/2addr v1, v2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getLength()I

    move-result v0

    if-ne v0, p1, :cond_34

    return v2

    :cond_34
    const/4 p1, 0x0

    return p1
.end method

.method public removeInterval(II)V
    .registers 9

    .line 60
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_58

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 61
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v2

    invoke-virtual {v2, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->isNoOverlapInterval(II)Z

    move-result v2

    if-eqz v2, :cond_22

    .line 62
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 64
    :cond_22
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v1

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    invoke-direct {v2, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;-><init>(II)V

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->removeInterval(Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;)Ljava/util/List;

    move-result-object v1

    .line 65
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_33
    :goto_33
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    .line 66
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->isInterval()Z

    move-result v3

    if-eqz v3, :cond_33

    .line 67
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getStart()I

    move-result v5

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result v2

    invoke-direct {v4, v5, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;-><init>(II)V

    invoke-interface {v3, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_33

    .line 72
    :cond_58
    new-instance p1, Ljava/util/ArrayList;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    invoke-direct {p1, p2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    .line 73
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->tmpIntervals:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->clear()V

    return-void
.end method

.method public setIntervals(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;",
            ">;)V"
        }
    .end annotation

    .line 79
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    return-void
.end method

.method public updateEnds(II)V
    .registers 6

    .line 53
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->intervals:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    .line 54
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->getEnd()I

    move-result v2

    if-ne v2, p1, :cond_6

    .line 55
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getBase()Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;

    move-result-object v1

    invoke-virtual {v1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/baseInterval;->setEnd(I)V

    goto :goto_6

    :cond_24
    return-void
.end method
