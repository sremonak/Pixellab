.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$3;
.super Ljava/lang/Object;
.source "unifiedColor_selector.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

.field final synthetic val$gradientsListLast:Landroid/widget/LinearLayout;

.field final synthetic val$lpa:Landroid/widget/LinearLayout$LayoutParams;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout$LayoutParams;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 168
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$3;->val$gradientsListLast:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$3;->val$lpa:Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 5

    .line 171
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->currGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$3$1;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$3$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$3;)V

    invoke-direct {p1, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;)V

    .line 191
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->show()V

    return-void
.end method
