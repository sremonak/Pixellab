.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->addClickListenersTo(Landroid/view/ViewGroup;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

.field final synthetic val$type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3757
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->val$type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 3761
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_17

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_17

    .line 3762
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickTextMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 3764
    :cond_17
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_2e

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_2e

    .line 3765
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickShapeMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 3767
    :cond_2e
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_45

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_45

    .line 3768
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quickMultipleMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 3770
    :cond_45
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    if-eqz p1, :cond_5c

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->isShowing()Z

    move-result p1

    if-eqz p1, :cond_5c

    .line 3771
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textStylesMenu:Landroid/widget/PopupWindow;

    invoke-virtual {p1}, Landroid/widget/PopupWindow;->dismiss()V

    .line 3773
    :cond_5c
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->val$type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->multiple:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p1, v0, :cond_6b

    .line 3774
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersHolder:Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/layers/LayersHolder;->getSelectedReferences()Ljava/util/ArrayList;

    move-result-object p1

    goto :goto_6c

    :cond_6b
    const/4 p1, 0x0

    .line 3776
    :goto_6c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->val$childOptionUi:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;

    iget v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_ui;->actionDo:I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$80;->val$type:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    invoke-virtual {v0, v1, v2, p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V

    return-void
.end method
