.class Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;
.super Ljava/lang/Object;
.source "ItemHolder.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->bind(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;Z)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;

.field final synthetic val$item:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;->val$item:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    if-eqz p2, :cond_e

    .line 48
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->itemClickListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;)Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;

    move-result-object p1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;->val$item:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;->onItemCheck(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V

    return-void

    .line 50
    :cond_e
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->itemClickListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder;)Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;

    move-result-object p1

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$2;->val$item:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;->onItemUnCheck(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V

    return-void
.end method
