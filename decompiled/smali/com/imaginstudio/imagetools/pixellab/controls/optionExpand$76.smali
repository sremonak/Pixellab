.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$76;
.super Ljava/lang/Object;
.source "optionExpand.java"

# interfaces
.implements Landroid/widget/RadioGroup$OnCheckedChangeListener;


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

.field final synthetic val$message:I

.field final synthetic val$presetsHolder:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;

.field final synthetic val$typeChoice:Linfo/hoang8f/android/segmented/SegmentedGroup;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Linfo/hoang8f/android/segmented/SegmentedGroup;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1687
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$76;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$76;->val$typeChoice:Linfo/hoang8f/android/segmented/SegmentedGroup;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$76;->val$presetsHolder:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$76;->val$message:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/RadioGroup;I)V
    .registers 5

    const p1, 0x7f0a01d5

    const/4 v0, 0x1

    const v1, 0x7f0a024b

    if-ne p2, p1, :cond_22

    .line 1690
    sget-boolean p1, Lcom/imaginstudio/imagetools/pixellab/appDefault;->isPremium:Z

    if-nez p1, :cond_22

    .line 1691
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$76;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-result-object p1

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->unlockPremium()V

    .line 1692
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$76;->val$typeChoice:Linfo/hoang8f/android/segmented/SegmentedGroup;

    invoke-virtual {p1, v1}, Linfo/hoang8f/android/segmented/SegmentedGroup;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RadioButton;

    invoke-virtual {p1, v0}, Landroid/widget/RadioButton;->setChecked(Z)V

    return-void

    :cond_22
    if-ne p2, v1, :cond_25

    goto :goto_2d

    :cond_25
    const p1, 0x7f0a012a

    if-ne p2, p1, :cond_2c

    const/4 v0, 0x2

    goto :goto_2d

    :cond_2c
    const/4 v0, 0x4

    .line 1696
    :goto_2d
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$76;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$76;->val$presetsHolder:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$76;->val$message:I

    invoke-virtual {p1, p2, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->DoStickersJob(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;II)V

    return-void
.end method
