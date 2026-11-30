.class Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$2;
.super Landroid/database/DataSetObserver;
.source "PinnedSectionListView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;)V
    .registers 2

    .line 131
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-direct {p0}, Landroid/database/DataSetObserver;-><init>()V

    return-void
.end method


# virtual methods
.method public onChanged()V
    .registers 2

    .line 133
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->recreatePinnedShadow()V

    return-void
.end method

.method public onInvalidated()V
    .registers 2

    .line 136
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$2;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->recreatePinnedShadow()V

    return-void
.end method
