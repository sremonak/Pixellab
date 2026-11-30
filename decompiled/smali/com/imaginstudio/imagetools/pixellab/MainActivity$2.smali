.class Lcom/imaginstudio/imagetools/pixellab/MainActivity$2;
.super Ljava/lang/Object;
.source "MainActivity.java"

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;->onBackPressed()V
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

    .line 322
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    .line 325
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    # invokes: Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->access$201(Lcom/imaginstudio/imagetools/pixellab/MainActivity;)V

    return-void
.end method
