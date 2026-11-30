.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->onClick(Landroid/content/DialogInterface;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

.field final synthetic val$item:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2418
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;->val$item:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 5

    .line 2421
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$autoSavePath:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v0, Ljava/io/File;->separator:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;->this$1:Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49;->val$autoSaves:[Ljava/lang/String;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$49$1;->val$item:I

    aget-object v0, v0, v1

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-virtual {p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->loadPresetFromFile(Ljava/lang/String;Z)V

    return-void
.end method
