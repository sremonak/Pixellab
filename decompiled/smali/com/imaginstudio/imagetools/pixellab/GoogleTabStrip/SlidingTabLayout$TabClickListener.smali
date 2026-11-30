.class Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$TabClickListener;
.super Ljava/lang/Object;
.source "SlidingTabLayout.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TabClickListener"
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;


# direct methods
.method private constructor <init>(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)V
    .registers 2

    .line 301
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$TabClickListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$1;)V
    .registers 3

    .line 301
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$TabClickListener;-><init>(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    const/4 v0, 0x0

    .line 304
    :goto_1
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$TabClickListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mTabStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$200(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;

    move-result-object v1

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_26

    .line 305
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$TabClickListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mTabStrip:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$200(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabStrip;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-ne p1, v1, :cond_23

    .line 306
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout$TabClickListener;->this$0:Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->mViewPager:Landroidx/viewpager/widget/ViewPager;
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;->access$500(Lcom/imaginstudio/imagetools/pixellab/GoogleTabStrip/SlidingTabLayout;)Landroidx/viewpager/widget/ViewPager;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void

    :cond_23
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_26
    return-void
.end method
