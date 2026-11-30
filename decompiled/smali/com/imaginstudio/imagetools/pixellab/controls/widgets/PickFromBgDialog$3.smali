.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$3;
.super Ljava/lang/Object;
.source "PickFromBgDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$OnColorPickedBg;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog;

.field final synthetic val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$OnColorPickedBg;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$OnColorPickedBg;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 67
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$3;->val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$OnColorPickedBg;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 3

    .line 70
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$3;->val$listener:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$OnColorPickedBg;

    if-eqz p1, :cond_d

    .line 71
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog;->imgShow:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->currColor:I

    invoke-interface {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$OnColorPickedBg;->colorPicked(I)V

    .line 73
    :cond_d
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog$3;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/PickFromBgDialog;->dismiss()V

    return-void
.end method
