.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;
.super Ljava/lang/Object;
.source "gradientTool_Preview.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->setDirection(I[I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

.field final synthetic val$direction:[I

.field final synthetic val$type:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;I[I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->val$type:I

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->val$direction:[I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    .line 47
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->drawingGradient:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->val$type:I

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->val$direction:[I

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->setV2Direction(I[I)V

    .line 48
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->updatePointsFromGradient()V

    .line 49
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->postInvalidate()V

    return-void
.end method
