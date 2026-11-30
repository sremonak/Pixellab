.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createMainMenu()V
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

    .line 3673
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 2

    .line 3676
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$78;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->aboutDialog()V
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$3000(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void
.end method
