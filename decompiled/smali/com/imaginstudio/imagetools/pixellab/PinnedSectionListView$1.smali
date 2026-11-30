.class Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;
.super Ljava/lang/Object;
.source "PinnedSectionListView.java"

# interfaces
.implements Landroid/widget/AbsListView$OnScrollListener;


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

    .line 88
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onScroll(Landroid/widget/AbsListView;III)V
    .registers 6

    .line 99
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDelegateOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    if-eqz v0, :cond_d

    .line 100
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDelegateOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    invoke-interface {v0, p1, p2, p3, p4}, Landroid/widget/AbsListView$OnScrollListener;->onScroll(Landroid/widget/AbsListView;III)V

    .line 104
    :cond_d
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getAdapter()Landroid/widget/ListAdapter;

    move-result-object p1

    if-eqz p1, :cond_55

    if-nez p3, :cond_18

    goto :goto_55

    .line 108
    :cond_18
    invoke-interface {p1, p2}, Landroid/widget/ListAdapter;->getItemViewType(I)I

    move-result p4

    invoke-static {p1, p4}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->isItemViewTypePinned(Landroid/widget/ListAdapter;I)Z

    move-result p1

    if-eqz p1, :cond_41

    .line 111
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    const/4 p4, 0x0

    invoke-virtual {p1, p4}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getChildAt(I)Landroid/view/View;

    move-result-object p1

    .line 112
    invoke-virtual {p1}, Landroid/view/View;->getTop()I

    move-result p1

    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->getPaddingTop()I

    move-result p4

    if-ne p1, p4, :cond_3b

    .line 113
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->destroyPinnedShadow()V

    return-void

    .line 115
    :cond_3b
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {p1, p2, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->ensureShadowForPosition(III)V

    return-void

    .line 119
    :cond_41
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->findCurrentSectionPosition(I)I

    move-result p1

    const/4 p4, -0x1

    if-le p1, p4, :cond_50

    .line 121
    iget-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {p4, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->ensureShadowForPosition(III)V

    return-void

    .line 123
    :cond_50
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->destroyPinnedShadow()V

    :cond_55
    :goto_55
    return-void
.end method

.method public onScrollStateChanged(Landroid/widget/AbsListView;I)V
    .registers 4

    .line 91
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDelegateOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    if-eqz v0, :cond_d

    .line 92
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->mDelegateOnScrollListener:Landroid/widget/AbsListView$OnScrollListener;

    invoke-interface {v0, p1, p2}, Landroid/widget/AbsListView$OnScrollListener;->onScrollStateChanged(Landroid/widget/AbsListView;I)V

    :cond_d
    return-void
.end method
