.class synthetic Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;
.super Ljava/lang/Object;
.source "BoundedShape.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    .line 82
    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->values()[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    :try_start_9
    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->arrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->darrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->varrow:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    :try_start_28
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->bubble1:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_33
    .catch Ljava/lang/NoSuchFieldError; {:try_start_28 .. :try_end_33} :catch_33

    :catch_33
    :try_start_33
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->bubble2:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_3e
    .catch Ljava/lang/NoSuchFieldError; {:try_start_33 .. :try_end_3e} :catch_3e

    :catch_3e
    :try_start_3e
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->post:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_49
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3e .. :try_end_49} :catch_49

    :catch_49
    :try_start_49
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->cpost:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/4 v2, 0x7

    aput v2, v0, v1
    :try_end_54
    .catch Ljava/lang/NoSuchFieldError; {:try_start_49 .. :try_end_54} :catch_54

    :catch_54
    :try_start_54
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->arc:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x8

    aput v2, v0, v1
    :try_end_60
    .catch Ljava/lang/NoSuchFieldError; {:try_start_54 .. :try_end_60} :catch_60

    :catch_60
    :try_start_60
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->tri1:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x9

    aput v2, v0, v1
    :try_end_6c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_60 .. :try_end_6c} :catch_6c

    :catch_6c
    :try_start_6c
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->tri2:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0xa

    aput v2, v0, v1
    :try_end_78
    .catch Ljava/lang/NoSuchFieldError; {:try_start_6c .. :try_end_78} :catch_78

    :catch_78
    :try_start_78
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->oval:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0xb

    aput v2, v0, v1
    :try_end_84
    .catch Ljava/lang/NoSuchFieldError; {:try_start_78 .. :try_end_84} :catch_84

    :catch_84
    :try_start_84
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->rect:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0xc

    aput v2, v0, v1
    :try_end_90
    .catch Ljava/lang/NoSuchFieldError; {:try_start_84 .. :try_end_90} :catch_90

    :catch_90
    :try_start_90
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->star:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0xd

    aput v2, v0, v1
    :try_end_9c
    .catch Ljava/lang/NoSuchFieldError; {:try_start_90 .. :try_end_9c} :catch_9c

    :catch_9c
    :try_start_9c
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->heart:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0xe

    aput v2, v0, v1
    :try_end_a8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9c .. :try_end_a8} :catch_a8

    :catch_a8
    :try_start_a8
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->lightning:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0xf

    aput v2, v0, v1
    :try_end_b4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_a8 .. :try_end_b4} :catch_b4

    :catch_b4
    :try_start_b4
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->diamond:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x10

    aput v2, v0, v1
    :try_end_c0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_b4 .. :try_end_c0} :catch_c0

    :catch_c0
    :try_start_c0
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->pent:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x11

    aput v2, v0, v1
    :try_end_cc
    .catch Ljava/lang/NoSuchFieldError; {:try_start_c0 .. :try_end_cc} :catch_cc

    :catch_cc
    :try_start_cc
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->hex:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x12

    aput v2, v0, v1
    :try_end_d8
    .catch Ljava/lang/NoSuchFieldError; {:try_start_cc .. :try_end_d8} :catch_d8

    :catch_d8
    :try_start_d8
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->bubble3:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x13

    aput v2, v0, v1
    :try_end_e4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_d8 .. :try_end_e4} :catch_e4

    :catch_e4
    :try_start_e4
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->oct:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x14

    aput v2, v0, v1
    :try_end_f0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_e4 .. :try_end_f0} :catch_f0

    :catch_f0
    :try_start_f0
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->exit:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x15

    aput v2, v0, v1
    :try_end_fc
    .catch Ljava/lang/NoSuchFieldError; {:try_start_f0 .. :try_end_fc} :catch_fc

    :catch_fc
    :try_start_fc
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$1;->$SwitchMap$com$imaginstudio$imagetools$pixellab$ShapeObject$BoundedShape$ShapeLabel:[I

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->drop:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->ordinal()I

    move-result v1

    const/16 v2, 0x16

    aput v2, v0, v1
    :try_end_108
    .catch Ljava/lang/NoSuchFieldError; {:try_start_fc .. :try_end_108} :catch_108

    :catch_108
    return-void
.end method
