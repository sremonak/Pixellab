.class public abstract Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;
.super Ljava/lang/Object;
.source "DiscreteSeekBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "NumericTransformer"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract transform(I)I
.end method

.method public transformToString(I)Ljava/lang/String;
    .registers 2

    .line 107
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public useStringTransform()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method
