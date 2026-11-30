.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$1;
.super Ljava/lang/Object;
.source "slider_ui.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->init()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V
    .registers 2

    .line 48
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 51
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->seekBar:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getProgress()I

    move-result v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->step:I
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)I

    move-result v1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setProgressAsIfTheUserHadDoneSo(I)V

    return-void
.end method
