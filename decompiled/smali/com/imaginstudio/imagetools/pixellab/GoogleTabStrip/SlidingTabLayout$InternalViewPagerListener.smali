.class Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;
.super Ljava/lang/Object;
.source "SlidingTabLayout.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "InternalViewPagerListener"
.end annotation


# instance fields
.field private mScrollState:I

.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;


# direct methods
.method private constructor <init>(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)V
    .registers 2

    .line 252
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$1;)V
    .registers 3

    .line 252
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;-><init>(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .registers 3

    .line 278
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->mScrollState:I

    .line 280
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mViewPagerPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$400(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_13

    .line 281
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mViewPagerPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$400(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageScrollStateChanged(I)V

    :cond_13
    return-void
.end method

.method public onPageScrolled(IFI)V
    .registers 6

    .line 257
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mTabStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$200(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->getChildCount()I

    move-result v0

    if-eqz v0, :cond_45

    if-ltz p1, :cond_45

    if-lt p1, v0, :cond_11

    goto :goto_45

    .line 262
    :cond_11
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mTabStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$200(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->onViewPagerPageChanged(IF)V

    .line 264
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mTabStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$200(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_2e

    .line 266
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    int-to-float v0, v0

    mul-float/2addr v0, p2

    float-to-int v0, v0

    goto :goto_2f

    :cond_2e
    const/4 v0, 0x0

    .line 268
    :goto_2f
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->scrollToTab(II)V
    invoke-static {v1, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$300(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;II)V

    .line 270
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mViewPagerPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$400(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_45

    .line 271
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mViewPagerPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$400(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageScrolled(IFI)V

    :cond_45
    :goto_45
    return-void
.end method

.method public onPageSelected(I)V
    .registers 6

    .line 287
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->mScrollState:I

    const/4 v1, 0x0

    if-nez v0, :cond_14

    .line 288
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mTabStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$200(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->onViewPagerPageChanged(IF)V

    .line 289
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # invokes: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->scrollToTab(II)V
    invoke-static {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$300(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;II)V

    :cond_14
    move v0, v1

    .line 291
    :goto_15
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mTabStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;
    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$200(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->getChildCount()I

    move-result v2

    if-ge v0, v2, :cond_36

    .line 292
    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mTabStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;
    invoke-static {v2}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$200(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;

    move-result-object v2

    invoke-virtual {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    if-ne p1, v0, :cond_2f

    const/4 v3, 0x1

    goto :goto_30

    :cond_2f
    move v3, v1

    :goto_30
    invoke-virtual {v2, v3}, Landroid/view/View;->setSelected(Z)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_15

    .line 294
    :cond_36
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mViewPagerPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$400(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    if-eqz v0, :cond_47

    .line 295
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$InternalViewPagerListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mViewPagerPageChangeListener:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$400(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    move-result-object v0

    invoke-interface {v0, p1}, Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;->onPageSelected(I)V

    :cond_47
    return-void
.end method
