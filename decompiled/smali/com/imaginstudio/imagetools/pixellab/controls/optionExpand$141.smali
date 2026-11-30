.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;
.super Ljava/lang/Object;
.source "optionExpand.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;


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

.field final synthetic val$colorPickPrompt:Landroid/widget/LinearLayout;

.field final synthetic val$colorTools:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

.field final synthetic val$currRemoveColorCT:Ljava/util/ArrayList;

.field final synthetic val$removeColorSwitch:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

.field final synthetic val$toggleablePanel:Landroid/widget/LinearLayout;

.field final synthetic val$tolerance:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Ljava/util/ArrayList;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;Landroid/widget/LinearLayout;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Landroid/widget/LinearLayout;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2800
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$tolerance:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$currRemoveColorCT:Ljava/util/ArrayList;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorTools:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$toggleablePanel:Landroid/widget/LinearLayout;

    iput-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$removeColorSwitch:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iput-object p7, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorPickPrompt:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public changedColor(I)V
    .registers 4

    .line 2806
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorTools:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$currRemoveColorCT:Ljava/util/ArrayList;

    invoke-virtual {v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->modifyCurrentColor(Ljava/util/ArrayList;I)V

    .line 2807
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    .line 2808
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorTools:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->setCurrColor(I)V

    return-void
.end method

.method public pickColor()V
    .registers 7

    .line 2813
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-result-object v0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->colorPickerTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

    if-eqz v0, :cond_70

    .line 2814
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$toggleablePanel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2815
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$removeColorSwitch:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->setVisibility(I)V

    .line 2816
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorPickPrompt:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2817
    new-instance v0, Landroid/graphics/RectF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeWidth()F

    move-result v4

    add-float/2addr v3, v4

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v5

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeHeight()F

    move-result v5

    add-float/2addr v4, v5

    invoke-direct {v0, v1, v2, v3, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 2818
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-result-object v1

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->colorPickerTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    invoke-virtual {v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->enable(Landroid/graphics/RectF;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    :cond_70
    return-void
.end method

.method public requestAdd()V
    .registers 5

    .line 2824
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$currRemoveColorCT:Ljava/util/ArrayList;

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    const/4 v2, -0x1

    const/16 v3, 0x64

    invoke-direct {v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;-><init>(II)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 2825
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    .line 2826
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorTools:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$currRemoveColorCT:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->setCurrIndex(Ljava/util/ArrayList;I)V

    .line 2827
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->updateDisplayedTolerance()V

    return-void
.end method

.method public requestNext()V
    .registers 4

    .line 2842
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorTools:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->getCurrIndex()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$currRemoveColorCT:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v0, v1, :cond_20

    .line 2843
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorTools:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$currRemoveColorCT:Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->getCurrIndex()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->setCurrIndex(Ljava/util/ArrayList;I)V

    .line 2844
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->updateDisplayedTolerance()V

    :cond_20
    return-void
.end method

.method public requestPrev()V
    .registers 4

    .line 2850
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorTools:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->getCurrIndex()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    if-ltz v0, :cond_1a

    .line 2851
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorTools:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$currRemoveColorCT:Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->getCurrIndex()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->setCurrIndex(Ljava/util/ArrayList;I)V

    .line 2852
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->updateDisplayedTolerance()V

    :cond_1a
    return-void
.end method

.method public requestRemove()V
    .registers 5

    .line 2832
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$currRemoveColorCT:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x1

    if-le v0, v1, :cond_3f

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorTools:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->getCurrIndex()I

    move-result v0

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$currRemoveColorCT:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_3f

    .line 2833
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$currRemoveColorCT:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorTools:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->getCurrIndex()I

    move-result v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 2834
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->fullRedraw()V

    .line 2835
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorTools:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$currRemoveColorCT:Ljava/util/ArrayList;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->getCurrIndex()I

    move-result v3

    sub-int/2addr v3, v1

    const/4 v1, 0x0

    invoke-static {v3, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    invoke-virtual {v0, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->setCurrIndex(Ljava/util/ArrayList;I)V

    .line 2836
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->updateDisplayedTolerance()V

    :cond_3f
    return-void
.end method

.method updateDisplayedTolerance()V
    .registers 4

    .line 2802
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$tolerance:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$currRemoveColorCT:Ljava/util/ArrayList;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;->val$colorTools:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->getCurrIndex()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->t:I

    div-int/lit8 v1, v1, 0xa

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/uniformScale;->removeColorToleranceInverse(I)I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    return-void
.end method
