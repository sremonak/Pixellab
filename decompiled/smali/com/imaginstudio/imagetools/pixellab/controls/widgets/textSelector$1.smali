.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$1;
.super Ljava/lang/Object;
.source "textSelector.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateText(Ljava/lang/String;)V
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

    .line 127
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .registers 2

    .line 130
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateFonts()V
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    return-void
.end method
