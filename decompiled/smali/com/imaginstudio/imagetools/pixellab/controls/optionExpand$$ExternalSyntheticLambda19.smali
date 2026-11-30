.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;


# instance fields
.field public final synthetic f$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

.field public final synthetic f$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;


# direct methods
.method public synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda19;->f$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda19;->f$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    return-void
.end method


# virtual methods
.method public final resized()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda19;->f$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda19;->f$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->lambda$addControlsForMessage$18$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    return-void
.end method
