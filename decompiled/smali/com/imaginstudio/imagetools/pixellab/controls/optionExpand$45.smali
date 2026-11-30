.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;
.super Ljava/lang/Object;
.source "optionExpand.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->addControlsForMessage(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

.field final synthetic val$beginArrowSize:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

.field final synthetic val$beginArrowSizeLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

.field final synthetic val$endArrowSize:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

.field final synthetic val$endArrowSizeLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1045
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$beginArrowSizeLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$beginArrowSize:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$endArrowSizeLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$endArrowSize:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public endChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V
    .registers 3

    .line 1058
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->isAdjustableSize()Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 1059
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$endArrowSizeLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$beginArrowSize:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 1060
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$endArrowSize:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setVisibility(I)V

    return-void

    .line 1062
    :cond_1a
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$endArrowSizeLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    const/16 v0, 0x64

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 1063
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$endArrowSize:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setVisibility(I)V

    return-void
.end method

.method public startChanged(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V
    .registers 3

    .line 1048
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;->isAdjustableSize()Z

    move-result p1

    if-eqz p1, :cond_1a

    .line 1049
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$beginArrowSizeLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$beginArrowSize:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result v0

    mul-int/lit8 v0, v0, 0xa

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 1050
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$beginArrowSize:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setVisibility(I)V

    return-void

    .line 1052
    :cond_1a
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$beginArrowSizeLabel:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    const/16 v0, 0x64

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 1053
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;->val$beginArrowSize:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setVisibility(I)V

    return-void
.end method
