.class Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;
.super Ljava/lang/Object;
.source "ControlsHolder.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->initTabsLogic(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)V
    .registers 2

    .line 105
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .registers 2

    return-void
.end method

.method public onPageScrolled(IFI)V
    .registers 4

    return-void
.end method

.method public onPageSelected(I)V
    .registers 7

    .line 113
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object v1, v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageButton;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->underLineTab(Landroid/widget/ImageButton;)V

    .line 114
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapeButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, -0x1

    if-ne p1, v0, :cond_52

    .line 115
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapestab:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    if-eqz p1, :cond_af

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p1

    if-eqz p1, :cond_af

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getTextContainer()Lcom/imaginstudio/imagetools/pixellab/textContainer;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object p1

    if-eqz p1, :cond_af

    .line 116
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->shapestab:Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getTextContainer()Lcom/imaginstudio/imagetools/pixellab/textContainer;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v0

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id_shape:I

    if-eq v0, v3, :cond_43

    goto :goto_44

    :cond_43
    move v1, v2

    :goto_44
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v0

    invoke-virtual {p1, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ShapesTab;->togglePanels(ZI)V

    return-void

    .line 119
    :cond_52
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->textButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ne p1, v0, :cond_82

    .line 120
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    if-eqz p1, :cond_af

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getTextContainer()Lcom/imaginstudio/imagetools/pixellab/textContainer;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object p1

    if-eqz p1, :cond_af

    .line 121
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->texttab:Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->getTextContainer()Lcom/imaginstudio/imagetools/pixellab/textContainer;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object v0

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/textContainer;->curr_id:I

    if-eq v0, v3, :cond_7d

    goto :goto_7e

    :cond_7d
    move v1, v2

    :goto_7e
    invoke-virtual {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/TextTab;->togglePanels(Z)V

    return-void

    .line 123
    :cond_82
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->buttonArrayList:Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    if-ne p1, v0, :cond_af

    .line 124
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgtab:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    if-eqz p1, :cond_af

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-result-object p1

    if-eqz p1, :cond_af

    .line 125
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->bgtab:Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/ControlsHolder;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->hasBitmapBg()Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/BgTab;->toggleCropButton(Z)V

    :cond_af
    return-void
.end method
