.class Lcom/imaginstudio/imagetools/pixellab/GradientMaker$2;
.super Ljava/lang/Object;
.source "GradientMaker.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/GradientMaker;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/GradientMaker;)V
    .registers 2

    .line 84
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    const/4 v0, -0x2

    if-eq p2, v0, :cond_21

    const/4 p1, -0x1

    if-eq p2, p1, :cond_7

    goto :goto_20

    .line 88
    :cond_7
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->onGradientSelectedListener:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->access$000(Lcom/imaginstudio/imagetools/pixellab/GradientMaker;)Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;

    move-result-object p1

    if-eqz p1, :cond_20

    .line 89
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->onGradientSelectedListener:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->access$000(Lcom/imaginstudio/imagetools/pixellab/GradientMaker;)Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;

    move-result-object p1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/GradientMaker;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/GradientMaker;->gradientPreview:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;->getCurrentGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$OnGradientSelectedListener;->onGradientSelected(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    :cond_20
    :goto_20
    return-void

    .line 93
    :cond_21
    invoke-interface {p1}, Landroid/content/DialogInterface;->dismiss()V

    return-void
.end method
