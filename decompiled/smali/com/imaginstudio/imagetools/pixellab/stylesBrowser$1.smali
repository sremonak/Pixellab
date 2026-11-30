.class Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$1;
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

    .line 86
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    .line 89
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/stylesBrowser;->dismiss()V

    return-void
.end method
