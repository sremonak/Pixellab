.class public final synthetic Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;

.field public final synthetic f$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;


# direct methods
.method public synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V
    .registers 3

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick$$ExternalSyntheticLambda0;->f$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick$$ExternalSyntheticLambda0;->f$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    .line 0
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick$$ExternalSyntheticLambda0;->f$0:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick$$ExternalSyntheticLambda0;->f$1:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageShowPick;->lambda$selected$0$com-imaginstudio-imagetools-pixellab-controls-widgets-ImageShowPick(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImportedImageList$ResImage;)V

    return-void
.end method
