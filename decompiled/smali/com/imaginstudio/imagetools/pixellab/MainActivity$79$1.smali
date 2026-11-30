.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$79$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;->run()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;)V
    .registers 2

    .line 3686
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 4

    .line 3689
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->tinydb:Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    const-string p2, "exitedByUser"

    const/4 v0, 0x1

    invoke-virtual {p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putBoolean(Ljava/lang/String;Z)V

    .line 3690
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$79;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->finish()V

    return-void
.end method
