.class Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$3;
.super Ljava/lang/Object;
.source "stylesBrowser.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V
    .registers 2

    .line 104
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 107
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->loadDefaultStyles()V
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->access$100(Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;)V

    return-void
.end method
