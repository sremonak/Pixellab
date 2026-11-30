.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$65;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->createAddNewMenu()V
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

    .line 3577
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$65;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    .line 3580
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$65;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const/16 v1, 0x15

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doActionFor(I)V

    return-void
.end method
