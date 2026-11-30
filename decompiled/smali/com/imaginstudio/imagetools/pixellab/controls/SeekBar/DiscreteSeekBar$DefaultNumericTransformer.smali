.class Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$DefaultNumericTransformer;
.super Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;
.source "DiscreteSeekBar.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "DefaultNumericTransformer"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    .line 121
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$1;)V
    .registers 2

    .line 121
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$DefaultNumericTransformer;-><init>()V

    return-void
.end method


# virtual methods
.method public transform(I)I
    .registers 2

    return p1
.end method
