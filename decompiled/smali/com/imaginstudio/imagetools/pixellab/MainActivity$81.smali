.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->layersSelectClick(Landroid/view/View;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$references:Ljava/util/ArrayList;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/util/ArrayList;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3861
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->val$references:Ljava/util/ArrayList;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 3864
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->startGrouping()V

    .line 3865
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->val$references:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->mergeObjects(Ljava/util/ArrayList;)V

    .line 3866
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$81;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->endGrouping()V

    return-void
.end method
