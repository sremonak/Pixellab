.class Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;
.super Ljava/lang/Object;
.source "CustomTextView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "CurveText"
.end annotation


# instance fields
.field curveSpacing:I

.field spacedText:Ljava/lang/String;

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

.field unspacedText:Ljava/lang/String;


# direct methods
.method private constructor <init>(Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;)V
    .registers 2

    .line 837
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->this$0:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$1;)V
    .registers 3

    .line 833
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;-><init>(Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;)V

    return-void
.end method


# virtual methods
.method applySpacing()V
    .registers 4

    .line 854
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->curveSpacing:I

    if-lez v0, :cond_34

    .line 855
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "$0"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 857
    :goto_c
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->curveSpacing:I

    div-int/lit8 v2, v2, 0xa

    if-ge v1, v2, :cond_1a

    .line 858
    const-string v2, "\u200a"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_c

    .line 861
    :cond_1a
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->unspacedText:Ljava/lang/String;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->this$0:Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->wordSpacing:Z
    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;->access$100(Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView;)Z

    move-result v2

    if-eqz v2, :cond_27

    const-string v2, ".(?=\\s)"

    goto :goto_29

    :cond_27
    const-string v2, ".(?=.)"

    :goto_29
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v2, v0}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->spacedText:Ljava/lang/String;

    return-void

    :cond_34
    if-nez v0, :cond_3b

    .line 863
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->unspacedText:Ljava/lang/String;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->spacedText:Ljava/lang/String;

    return-void

    .line 865
    :cond_3b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->unspacedText:Ljava/lang/String;

    const-string v1, "\\s"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->spacedText:Ljava/lang/String;

    return-void
.end method

.method getSpacedText()Ljava/lang/String;
    .registers 2

    .line 849
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->spacedText:Ljava/lang/String;

    return-object v0
.end method

.method setText(Ljava/lang/String;I)V
    .registers 4

    .line 841
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->unspacedText:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->curveSpacing:I

    if-eq v0, p2, :cond_d

    goto :goto_e

    :cond_d
    return-void

    .line 842
    :cond_e
    :goto_e
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->unspacedText:Ljava/lang/String;

    .line 843
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->curveSpacing:I

    .line 844
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/CustomTextView$CurveText;->applySpacing()V

    return-void
.end method
