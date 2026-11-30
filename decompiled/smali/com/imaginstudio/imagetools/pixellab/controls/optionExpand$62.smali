.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;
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
.field enabled:Z

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

.field final synthetic val$color_selector:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

.field final synthetic val$eraser:Landroid/widget/ImageButton;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/ImageButton;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1473
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;->val$eraser:Landroid/widget/ImageButton;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;->val$color_selector:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 p1, 0x0

    .line 1474
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;->enabled:Z

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 1477
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;->enabled:Z

    xor-int/lit8 p1, p1, 0x1

    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;->enabled:Z

    .line 1478
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;->val$eraser:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setSelected(Z)V

    .line 1479
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$100(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-result-object p1

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;->enabled:Z

    if-eqz v0, :cond_1a

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->eraser:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    goto :goto_1c

    :cond_1a
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;->default_pen:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;

    :goto_1c
    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setCurrPenType(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel$PenType;)V

    .line 1480
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;->val$color_selector:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;->enabled:Z

    if-eqz v0, :cond_28

    const/16 v0, 0x8

    goto :goto_29

    :cond_28
    const/4 v0, 0x0

    :goto_29
    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setVisibility(I)V

    return-void
.end method
