.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;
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

.field final synthetic val$old3dDepth:I

.field final synthetic val$old3dDepthColorAutomatic:Z

.field final synthetic val$old3dDepthColorFill:I

.field final synthetic val$old3dDepthDarken:I

.field final synthetic val$old3dDepthFillType:I

.field final synthetic val$old3dDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

.field final synthetic val$old3dEnabled:Z

.field final synthetic val$old3dStokeInclude:Z

.field final synthetic val$old3dViewType:I

.field final synthetic val$old3dXRot:I

.field final synthetic val$old3dYRot:I

.field final synthetic val$old3dZRot:I

.field final synthetic val$oldLightAngle:I

.field final synthetic val$oldLightingEnabled:Z

.field final synthetic val$oldLightingIntensity:I

.field final synthetic val$oldLightingShadow:I

.field final synthetic val$oldLightingSpecularHardness:I

.field final synthetic val$oldObliqueAngle:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZIIIZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;ZZIIIIIIII)V
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2390
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dEnabled:Z

    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dViewType:I

    iput p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dDepth:I

    iput p5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dDepthDarken:I

    iput-boolean p6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dStokeInclude:Z

    iput p7, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dDepthFillType:I

    iput p8, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dDepthColorFill:I

    iput-object p9, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iput-boolean p10, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dDepthColorAutomatic:Z

    iput-boolean p11, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$oldLightingEnabled:Z

    iput p12, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$oldLightAngle:I

    iput p13, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$oldLightingIntensity:I

    iput p14, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$oldLightingShadow:I

    iput p15, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$oldLightingSpecularHardness:I

    move/from16 p1, p16

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$oldObliqueAngle:I

    move/from16 p1, p17

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dXRot:I

    move/from16 p1, p18

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dYRot:I

    move/from16 p1, p19

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dZRot:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 8

    .line 2393
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->freezeFullRedraw()V

    .line 2394
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dEnabled:Z

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->set3dEnabled(Z)V

    .line 2395
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dViewType:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->set3dViewType(I)V

    .line 2396
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dDepth:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dDepthDarken:I

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDQuality()I

    move-result v3

    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dStokeInclude:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->set3dDepth(IIIZ)V

    .line 2397
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dDepthFillType:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dDepthColorFill:I

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dDepthGradientFill:Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dDepthColorAutomatic:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->set3dDepthColor(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;Z)V

    .line 2398
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v1

    iget-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$oldLightingEnabled:Z

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$oldLightAngle:I

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$oldLightingIntensity:I

    iget v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$oldLightingShadow:I

    iget v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$oldLightingSpecularHardness:I

    invoke-virtual/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->set3dLighting(ZIIII)V

    .line 2399
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$oldObliqueAngle:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->set3dObliqueAngle(I)V

    .line 2400
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dXRot:I

    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dYRot:I

    invoke-virtual {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotate3d(II)V

    .line 2401
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->UnFreezeFullRedraw()V

    .line 2402
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;->val$old3dZRot:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->rotateShape(I)V

    return-void
.end method
