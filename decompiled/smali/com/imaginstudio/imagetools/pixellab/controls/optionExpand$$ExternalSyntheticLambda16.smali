.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda16;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:I

.field public final synthetic f$4:I


# direct methods
.method public synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;IIII)V
    .registers 6

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda16;->f$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda16;->f$1:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda16;->f$2:I

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda16;->f$3:I

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda16;->f$4:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    .line 0
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda16;->f$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda16;->f$1:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda16;->f$2:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda16;->f$3:I

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda16;->f$4:I

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->lambda$addControlsForMessage$15$com-imaginstudio-imagetools-pixellab-controls-optionExpand(IIII)V

    return-void
.end method
