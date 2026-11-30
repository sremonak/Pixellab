.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V
    .registers 2

    .line 1427
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 1430
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$26;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->takeCameraImage()V
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2000(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void
.end method
