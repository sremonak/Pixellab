.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;
.super Ljava/lang/Object;
.source "textSelector.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setSelection(II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V
    .registers 2

    .line 178
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    .line 181
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v0

    if-eqz v0, :cond_64

    .line 183
    :try_start_8
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle2:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    invoke-virtual {v1, v2}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionEnd:I

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V

    .line 184
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->handle1:Landroid/graphics/PointF;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    invoke-virtual {v1, v2}, Landroid/text/Layout;->getPrimaryHorizontal(I)F

    move-result v1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v2

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->getLayout()Landroid/text/Layout;

    move-result-object v3

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget v4, v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->selectionStart:I

    invoke-virtual {v3, v4}, Landroid/text/Layout;->getLineForOffset(I)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/Layout;->getLineBottom(I)I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/PointF;->set(FF)V
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_64} :catch_64

    .line 189
    :catch_64
    :cond_64
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->postInvalidate()V

    return-void
.end method
