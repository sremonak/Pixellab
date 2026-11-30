.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;
.super Ljava/lang/Object;
.source "optionExpand.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->addControlsForMessage(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

.field final synthetic val$OldEmbossAmbient:I

.field final synthetic val$OldEmbossBevel:I

.field final synthetic val$OldEmbossEnabled:Ljava/lang/Boolean;

.field final synthetic val$OldEmbossHardness:I

.field final synthetic val$OldEmbossIntensity:I

.field final synthetic val$OldEmbossLightAngle:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Ljava/lang/Boolean;IIIII)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2077
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->val$OldEmbossEnabled:Ljava/lang/Boolean;

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->val$OldEmbossLightAngle:I

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->val$OldEmbossIntensity:I

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->val$OldEmbossAmbient:I

    iput p6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->val$OldEmbossHardness:I

    iput p7, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->val$OldEmbossBevel:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 9

    .line 2081
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v1

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->val$OldEmbossEnabled:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->val$OldEmbossLightAngle:I

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->val$OldEmbossIntensity:I

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->val$OldEmbossAmbient:I

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->val$OldEmbossHardness:I

    iget v7, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;->val$OldEmbossBevel:I

    invoke-virtual/range {v1 .. v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setEmboss(ZIIIII)V

    return-void
.end method
