.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;
.super Ljava/lang/Object;
.source "textureSelector.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;-><init>(Landroid/content/Context;ZLcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZILcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;

.field final synthetic val$forShape:Z

.field final synthetic val$scaleLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

.field final synthetic val$selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;ZLcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 72
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->val$forShape:Z

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->val$scaleLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->val$selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 4

    .line 75
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->val$forShape:Z

    if-eqz p1, :cond_9

    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/uniformScale;->textureSizeShape(I)I

    move-result p1

    goto :goto_d

    :cond_9
    invoke-static {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/uniformScale;->textureSize(I)I

    move-result p1

    .line 76
    :goto_d
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->val$scaleLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 77
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$3;->val$selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

    div-int/lit8 p1, p1, 0xa

    invoke-interface {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;->scaleChanged(I)V

    return-void
.end method

.method public onStartTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 2

    return-void
.end method

.method public onStopTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 2

    return-void
.end method
