.class Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$2;
.super Ljava/lang/Object;
.source "textureSelector.java"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;-><init>(Landroid/content/Context;ZLcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZILcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;

.field final synthetic val$selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 55
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$2;->val$selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .registers 3

    .line 58
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$2;->val$selectorInterface:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;

    if-eqz p1, :cond_7

    .line 59
    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;->maintainChanged(Z)V

    :cond_7
    return-void
.end method
