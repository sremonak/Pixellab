.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$58;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrentAsPreset(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field final synthetic val$chosenName:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3267
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$58;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$58;->val$chosenName:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 3270
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$58;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$58;->val$chosenName:Ljava/lang/String;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveCurrentAsPresetOverwrite(Ljava/lang/String;)V
    invoke-static {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$2700(Lcom/imaginstudio/imagetools/pixellab/MainActivity;Ljava/lang/String;)V

    return-void
.end method
