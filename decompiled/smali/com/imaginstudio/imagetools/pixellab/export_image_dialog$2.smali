.class Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;
.super Ljava/lang/Object;
.source "export_image_dialog.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;-><init>(Landroid/content/Context;IIZIIZ)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

.field final synthetic val$aspectX:I

.field final synthetic val$aspectY:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 76
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    const/16 p1, 0x8

    packed-switch p3, :pswitch_data_82

    return-void

    .line 104
    :pswitch_6
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    sget p3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_ULTRA:I

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    iget p5, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

    # invokes: Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->applyRes(III)V
    invoke-static {p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V

    .line 105
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 100
    :pswitch_19
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    sget p3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_VERY_HIGH:I

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    iget p5, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

    # invokes: Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->applyRes(III)V
    invoke-static {p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V

    .line 101
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 96
    :pswitch_2c
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    sget p3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_HIGH:I

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    iget p5, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

    # invokes: Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->applyRes(III)V
    invoke-static {p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V

    .line 97
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 92
    :pswitch_3f
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    sget p3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_DEFAULT:I

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    iget p5, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

    # invokes: Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->applyRes(III)V
    invoke-static {p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V

    .line 93
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 88
    :pswitch_52
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    sget p3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_LOW:I

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    iget p5, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

    # invokes: Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->applyRes(III)V
    invoke-static {p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V

    .line 89
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 85
    :pswitch_65
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    .line 81
    :pswitch_6e
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    sget p3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->DIM_PRESET_DEFAULT:I

    iget p4, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectX:I

    iget p5, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->val$aspectY:I

    # invokes: Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->applyRes(III)V
    invoke-static {p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;III)V

    .line 82
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/export_image_dialog;->customDims:Landroid/widget/LinearLayout;

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void

    nop

    :pswitch_data_82
    .packed-switch 0x0
        :pswitch_6e
        :pswitch_65
        :pswitch_52
        :pswitch_3f
        :pswitch_2c
        :pswitch_19
        :pswitch_6
    .end packed-switch
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
