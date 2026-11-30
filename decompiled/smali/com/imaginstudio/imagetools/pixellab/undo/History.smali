.class public Lcom/imaginstudio/imagetools/pixellab/undo/History;
.super Ljava/lang/Object;
.source "History.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;,
        Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;
    }
.end annotation


# static fields
.field public static final HISTORY_DATA:Ljava/lang/String; = "histData"

.field public static final HISTORY_GEOMETRY_ONLY:Ljava/lang/String; = "histGeo"

.field public static final HISTORY_KEEP_GOING:Ljava/lang/String; = "histKeepGoing"

.field public static final HISTORY_LAYOUT_ID:Ljava/lang/String; = "histLayId"

.field private static final HISTORY_LIMIT:I = 0x96

.field public static final HISTORY_REFERENCE:Ljava/lang/String; = "histRef"

.field public static final HISTORY_TYPE:Ljava/lang/String; = "histType"


# instance fields
.field private currentHash:Ljava/lang/String;

.field private groupingOn:Z

.field private history:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation
.end field

.field private lastSavedHash:Ljava/lang/String;

.field private listener:Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;


# direct methods
.method public constructor <init>(Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;)V
    .registers 3

    .line 44
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 23
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    const/4 v0, 0x0

    .line 24
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->groupingOn:Z

    const/4 v0, 0x0

    .line 25
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->currentHash:Ljava/lang/String;

    .line 26
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->lastSavedHash:Ljava/lang/String;

    .line 45
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->listener:Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;

    return-void
.end method

.method private addStep(Landroid/os/Bundle;)V
    .registers 4

    .line 116
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->groupingOn:Z

    if-eqz v0, :cond_a

    .line 117
    const-string v0, "histKeepGoing"

    const/4 v1, 0x1

    invoke-virtual {p1, v0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 119
    :cond_a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 120
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/16 v0, 0x96

    if-le p1, v0, :cond_1f

    .line 121
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 123
    :cond_1f
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->countChanged()V

    return-void
.end method

.method private countChanged()V
    .registers 3

    .line 136
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->listener:Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;

    if-eqz v0, :cond_d

    .line 137
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History$OnHistoryListener;->countChange(I)V

    .line 139
    :cond_d
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/4 v1, 0x3

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getRandomString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->currentHash:Ljava/lang/String;

    return-void
.end method

.method private static createAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)Landroid/os/Bundle;
    .registers 5

    .line 86
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 87
    const-string v1, "histData"

    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 88
    const-string v1, "8PDnq"

    invoke-virtual {p0, v1}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_18

    const-string p0, "histGeo"

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 89
    :cond_18
    const-string p0, "histType"

    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 90
    const-string p0, "histRef"

    invoke-virtual {v0, p0, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0
.end method


# virtual methods
.method public addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V
    .registers 4

    .line 83
    invoke-static {p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->createAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addStep(Landroid/os/Bundle;)V

    return-void
.end method

.method public addObjectCreation(Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V
    .registers 5

    .line 95
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-eq p2, v0, :cond_a

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p2, v0, :cond_9

    goto :goto_a

    :cond_9
    return-void

    .line 96
    :cond_a
    :goto_a
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 97
    const-string v1, "histRef"

    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 99
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p2, p1, :cond_1b

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    goto :goto_1d

    :cond_1b
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    .line 98
    :goto_1d
    const-string p2, "histType"

    invoke-virtual {v0, p2, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 100
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addStep(Landroid/os/Bundle;)V

    return-void
.end method

.method public addObjectDeletion(Landroid/os/Bundle;ILjava/lang/String;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V
    .registers 7

    .line 104
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-eq p4, v0, :cond_a

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p4, v0, :cond_9

    goto :goto_a

    :cond_9
    return-void

    .line 105
    :cond_a
    :goto_a
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 106
    const-string v1, "histRef"

    invoke-virtual {v0, v1, p3}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    const-string p3, "histData"

    invoke-virtual {v0, p3, p1}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    .line 109
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p4, p1, :cond_20

    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    goto :goto_22

    :cond_20
    sget-object p1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    .line 108
    :goto_22
    const-string p3, "histType"

    invoke-virtual {v0, p3, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 110
    const-string p1, "histLayId"

    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 111
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addStep(Landroid/os/Bundle;)V

    return-void
.end method

.method public autoSaveDone()V
    .registers 2

    .line 71
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->currentHash:Ljava/lang/String;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->lastSavedHash:Ljava/lang/String;

    return-void
.end method

.method public clearHistory()I
    .registers 3

    .line 142
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    .line 143
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 144
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->countChanged()V

    return v0
.end method

.method public endGrouping()V
    .registers 2

    const/4 v0, 0x0

    .line 63
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->groupingOn:Z

    return-void
.end method

.method public fromBundle(Landroid/os/Bundle;)V
    .registers 6

    if-eqz p1, :cond_33

    .line 149
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 151
    :try_start_7
    invoke-virtual {p1}, Landroid/os/Bundle;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_33

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 152
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-virtual {p1, v1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v1

    invoke-interface {v2, v3, v1}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 153
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->countChanged()V
    :try_end_2f
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_2f} :catch_30

    goto :goto_f

    .line 156
    :catch_30
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->clearHistory()I

    :cond_33
    return-void
.end method

.method public getBeforeLast()Landroid/os/Bundle;
    .registers 3

    .line 34
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_18

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x2

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    return-object v0

    :cond_18
    const/4 v0, 0x0

    return-object v0
.end method

.method public getCount()I
    .registers 2

    .line 53
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getLast()Landroid/os/Bundle;
    .registers 3

    .line 30
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_17

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Bundle;

    return-object v0

    :cond_17
    const/4 v0, 0x0

    return-object v0
.end method

.method public hasHistory()Z
    .registers 2

    .line 49
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public saveToBundle()Landroid/os/Bundle;
    .registers 5

    .line 161
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const/4 v1, 0x0

    .line 163
    :goto_6
    :try_start_6
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_24

    .line 164
    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v3, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_1d} :catch_20

    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :catch_20
    move-exception v1

    .line 167
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_24
    return-object v0
.end method

.method public shouldAutoSave()Z
    .registers 3

    .line 67
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->lastSavedHash:Ljava/lang/String;

    if-eqz v0, :cond_11

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->currentHash:Ljava/lang/String;

    if-eqz v1, :cond_11

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_11

    :cond_f
    const/4 v0, 0x0

    return v0

    :cond_11
    :goto_11
    const/4 v0, 0x1

    return v0
.end method

.method public startGrouping()V
    .registers 4

    const/4 v0, 0x1

    .line 57
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->groupingOn:Z

    .line 58
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1, v0}, Landroid/os/Bundle;-><init>(I)V

    .line 59
    const-string v0, "histKeepGoing"

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 60
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public undoAddLastStep()V
    .registers 4

    .line 126
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    :goto_8
    if-ltz v0, :cond_32

    .line 127
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Bundle;

    const-string v2, "histType"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    .line 128
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-eq v1, v2, :cond_2a

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-eq v1, v2, :cond_2a

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->bg_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v1, v2, :cond_27

    goto :goto_2a

    :cond_27
    add-int/lit8 v0, v0, -0x1

    goto :goto_8

    .line 129
    :cond_2a
    :goto_2a
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 130
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->countChanged()V

    :cond_32
    return-void
.end method

.method public undoneLast()V
    .registers 3

    .line 38
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    if-lez v0, :cond_16

    .line 39
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/undo/History;->history:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 40
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->countChanged()V

    :cond_16
    return-void
.end method
