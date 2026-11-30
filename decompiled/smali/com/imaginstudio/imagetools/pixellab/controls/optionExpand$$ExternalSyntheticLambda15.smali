.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;


# instance fields
.field public final synthetic f$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

.field public final synthetic f$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

.field public final synthetic f$2:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

.field public final synthetic f$3:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

.field public final synthetic f$4:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

.field public final synthetic f$5:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;


# direct methods
.method public synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V
    .registers 7

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;->f$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;->f$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;->f$2:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;->f$3:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;->f$4:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iput-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;->f$5:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    return-void
.end method


# virtual methods
.method public final onProgressChanged(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 13

    .line 0
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;->f$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;->f$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;->f$2:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;->f$3:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;->f$4:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;->f$5:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move-object v6, p1

    move v7, p2

    move v8, p3

    invoke-virtual/range {v0 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->lambda$addControlsForMessage$14$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V

    return-void
.end method

.method public synthetic onStartTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener$-CC;->$default$onStartTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V

    return-void
.end method

.method public synthetic onStopTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 2

    .line 0
    invoke-static {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener$-CC;->$default$onStopTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V

    return-void
.end method
