.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$139;
.super Ljava/lang/Object;
.source "optionExpand.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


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

.field final synthetic val$removeColorSwitch:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

.field final synthetic val$toggleablePanel:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Landroid/widget/LinearLayout;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2776
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$139;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$139;->val$toggleablePanel:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$139;->val$removeColorSwitch:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$139;->val$colorPickPrompt:Landroid/widget/LinearLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 2779
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$139;->val$toggleablePanel:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$139;->val$removeColorSwitch:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->getState()Z

    move-result v0

    const/4 v1, 0x0

    const/16 v2, 0x8

    if-eqz v0, :cond_f

    move v0, v1

    goto :goto_10

    :cond_f
    move v0, v2

    :goto_10
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2780
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$139;->val$removeColorSwitch:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->setVisibility(I)V

    .line 2781
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$139;->val$colorPickPrompt:Landroid/widget/LinearLayout;

    invoke-virtual {p1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2782
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$139;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-result-object p1

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->colorPickerTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ColorPickerTool;->disable()V

    return-void
.end method
