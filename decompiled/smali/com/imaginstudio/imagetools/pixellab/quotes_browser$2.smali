.class Lcom/imaginstudio/imagetools/pixellab/quotes_browser$2;
.super Ljava/lang/Object;
.source "quotes_browser.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemSelectedListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->onCreate(Landroid/os/Bundle;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V
    .registers 2

    .line 97
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemSelected(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 100
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object p2, p1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->spinnerArray:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    iput-object p2, p1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangDir:Ljava/lang/String;

    .line 101
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iput p3, p1, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->selectedLangId:I

    .line 102
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadSections()V
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->access$000(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;)V

    return-void
.end method

.method public onNothingSelected(Landroid/widget/AdapterView;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;)V"
        }
    .end annotation

    return-void
.end method
