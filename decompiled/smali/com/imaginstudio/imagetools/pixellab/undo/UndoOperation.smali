.class public Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;
.super Ljava/lang/Object;
.source "UndoOperation.java"


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 19
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static forgetDuplicateHistory(Lcom/imaginstudio/imagetools/pixellab/undo/History;)V
    .registers 5

    .line 100
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_8

    goto :goto_3b

    .line 104
    :cond_8
    :goto_8
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getCount()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_3b

    .line 106
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getLast()Landroid/os/Bundle;

    move-result-object v0

    .line 107
    const-string v1, "histType"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v2

    check-cast v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-eqz v2, :cond_3b

    .line 108
    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-eq v2, v3, :cond_25

    sget-object v3, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v2, v3, :cond_3b

    .line 110
    :cond_25
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getBeforeLast()Landroid/os/Bundle;

    move-result-object v3

    .line 111
    invoke-virtual {v3, v1}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v1, v2, :cond_3b

    .line 113
    invoke-static {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->equalBundles(Landroid/os/Bundle;Landroid/os/Bundle;)Z

    move-result v0

    if-eqz v0, :cond_3b

    .line 114
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->undoneLast()V

    goto :goto_8

    :cond_3b
    :goto_3b
    return-void
.end method

.method private static forgetUnnecessaryHistory(Lcom/imaginstudio/imagetools/pixellab/undo/History;)V
    .registers 10

    .line 123
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getCount()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_8

    goto :goto_67

    :cond_8
    const/4 v0, 0x0

    move v1, v0

    move v2, v1

    :goto_b
    if-nez v1, :cond_67

    const/16 v1, 0xa

    if-gt v2, v1, :cond_67

    .line 128
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getCount()I

    move-result v1

    const/4 v3, 0x1

    if-le v1, v3, :cond_67

    add-int/lit8 v2, v2, 0x1

    .line 131
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getLast()Landroid/os/Bundle;

    move-result-object v1

    .line 132
    const-string v4, "histRef"

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 133
    const-string v6, "histType"

    invoke-virtual {v1, v6}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v7

    check-cast v7, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-eqz v5, :cond_65

    if-eqz v7, :cond_65

    .line 135
    const-string v8, "histGeo"

    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_65

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-eq v7, v1, :cond_40

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v7, v1, :cond_65

    .line 137
    :cond_40
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getBeforeLast()Landroid/os/Bundle;

    move-result-object v1

    .line 138
    invoke-virtual {v1, v8}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_65

    .line 139
    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 140
    invoke-virtual {v1, v6}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    .line 141
    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_65

    invoke-virtual {v7, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_65

    .line 142
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->undoneLast()V

    move v1, v0

    goto :goto_b

    :cond_65
    move v1, v3

    goto :goto_b

    :cond_67
    :goto_67
    return-void
.end method

.method private static getComponentType(Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;)Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;
    .registers 3

    .line 151
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->unspecified:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    .line 152
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$undo$HistoryType:[I

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->ordinal()I

    move-result p0

    aget p0, v1, p0

    packed-switch p0, :pswitch_data_18

    return-object v0

    .line 164
    :pswitch_e
    sget-object p0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->bg:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    return-object p0

    .line 161
    :pswitch_11
    sget-object p0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    return-object p0

    .line 156
    :pswitch_14
    sget-object p0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    return-object p0

    nop

    :pswitch_data_18
    .packed-switch 0x1
        :pswitch_14
        :pswitch_14
        :pswitch_14
        :pswitch_11
        :pswitch_11
        :pswitch_11
        :pswitch_e
    .end packed-switch
.end method

.method public static undo(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 10

    .line 24
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->hasHistory()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_17

    .line 25
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    const-string v0, "No undo left"

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p0

    invoke-virtual {p0}, Landroid/widget/Toast;->show()V

    return-void

    .line 29
    :cond_17
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getLast()Landroid/os/Bundle;

    move-result-object v0

    const-string v2, "histKeepGoing"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    .line 32
    :try_start_23
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->isOptionExpandOpen()Z

    move-result v2

    if-eqz v2, :cond_3b

    .line 33
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->isDrawing()Z

    move-result v1

    if-eqz v1, :cond_37

    .line 34
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->undo()V

    return-void

    .line 36
    :cond_37
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->optionExpandCancelAction()V

    return-void

    :cond_3b
    if-nez v0, :cond_47

    .line 41
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->forgetUnnecessaryHistory(Lcom/imaginstudio/imagetools/pixellab/undo/History;)V

    .line 42
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->forgetDuplicateHistory(Lcom/imaginstudio/imagetools/pixellab/undo/History;)V

    .line 45
    :cond_47
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->getLast()Landroid/os/Bundle;

    move-result-object v2

    if-eqz v2, :cond_e8

    .line 47
    const-string v3, "histType"

    invoke-virtual {v2, v3}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v3

    check-cast v3, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-eqz v3, :cond_e8

    .line 48
    const-string v4, "histRef"

    invoke-virtual {v2, v4}, Landroid/os/Bundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    .line 49
    const-string v5, "histData"

    invoke-virtual {v2, v5}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v5

    .line 50
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->getComponentType(Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;)Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    move-result-object v6

    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->bg:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v6, v7, :cond_76

    .line 51
    invoke-virtual {p0, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->recreatePreviewBg(Landroid/os/Bundle;)V

    const/4 v1, 0x1

    .line 52
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground(Z)V

    goto/16 :goto_e8

    .line 53
    :cond_76
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->getComponentType(Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;)Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    move-result-object v6

    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;
    :try_end_7c
    .catch Ljava/lang/Exception; {:try_start_23 .. :try_end_7c} :catch_e4

    const-string v8, "histLayId"

    if-ne v6, v7, :cond_ae

    .line 54
    :try_start_80
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v6, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getTextByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v6

    .line 55
    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v3, v7, :cond_92

    if-eqz v6, :cond_e8

    .line 57
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->undoCreateText(Ljava/lang/String;)V

    goto :goto_e8

    .line 59
    :cond_92
    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v3, v7, :cond_a2

    if-eqz v5, :cond_e8

    .line 61
    invoke-virtual {v2, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 62
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v2, v5, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->undoDeleteText(Landroid/os/Bundle;ILjava/lang/String;)V

    goto :goto_e8

    .line 64
    :cond_a2
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v3, v2, :cond_e8

    if-eqz v5, :cond_e8

    if-eqz v6, :cond_e8

    .line 66
    invoke-virtual {v6, v5, v1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->applyBundle(Landroid/os/Bundle;Z)V

    goto :goto_e8

    .line 70
    :cond_ae
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->getComponentType(Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;)Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    move-result-object v6

    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne v6, v7, :cond_e8

    .line 71
    iget-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v6, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getShapeByRef(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v6

    .line 72
    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v3, v7, :cond_c8

    if-eqz v6, :cond_e8

    .line 74
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->undoCreateShape(Ljava/lang/String;)V

    goto :goto_e8

    .line 77
    :cond_c8
    sget-object v7, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v3, v7, :cond_d8

    if-eqz v5, :cond_e8

    .line 79
    invoke-virtual {v2, v8}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v1

    .line 80
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v2, v5, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->undoDeleteShape(Landroid/os/Bundle;ILjava/lang/String;)V

    goto :goto_e8

    .line 83
    :cond_d8
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    if-ne v3, v2, :cond_e8

    if-eqz v6, :cond_e8

    if-eqz v5, :cond_e8

    .line 85
    invoke-virtual {v6, v5, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->applyBundle(Landroid/os/Bundle;Z)V
    :try_end_e3
    .catch Ljava/lang/Exception; {:try_start_80 .. :try_end_e3} :catch_e4

    goto :goto_e8

    :catch_e4
    move-exception v1

    .line 91
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 93
    :cond_e8
    :goto_e8
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->undoneLast()V

    if-eqz v0, :cond_f2

    .line 95
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/undo/UndoOperation;->undo(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    :cond_f2
    return-void
.end method
