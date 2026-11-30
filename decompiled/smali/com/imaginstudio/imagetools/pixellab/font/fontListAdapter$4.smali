.class Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;
.super Ljava/lang/Object;
.source "fontListAdapter.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->removeSection(Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

.field final synthetic val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 171
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;->val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 174
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-direct {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    .line 175
    const-string p2, "userFontDirs"

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 176
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;->val$item:Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->category_name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    .line 177
    invoke-virtual {p1, p2, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putList(Ljava/lang/String;Ljava/util/ArrayList;Z)V

    .line 178
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;->this$0:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->changeListener:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;

    invoke-interface {p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;->contentInvalidated()V

    return-void
.end method
