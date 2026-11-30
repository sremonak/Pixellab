.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;
.super Landroid/widget/PopupWindow;
.source "CustomTextMenu.java"


# instance fields
.field private currContext:Landroid/content/Context;

.field private final horPadding:I

.field private itemsContainer:Landroid/widget/LinearLayout;

.field lParamsSep:Landroid/widget/LinearLayout$LayoutParams;

.field lParamsText:Landroid/widget/LinearLayout$LayoutParams;

.field private largestChildWidth:I

.field private final maxWidth:I

.field private popupView:Landroid/widget/ScrollView;

.field private proItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private final verPadding:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 7

    .line 42
    invoke-direct {p0, p1}, Landroid/widget/PopupWindow;-><init>(Landroid/content/Context;)V

    const/16 v0, 0xd

    .line 34
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->horPadding:I

    const/4 v0, 0x3

    .line 35
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->verPadding:I

    const/16 v0, 0x12c

    .line 36
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->maxWidth:I

    const/16 v0, 0x1e

    .line 37
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->largestChildWidth:I

    .line 117
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->proItems:Ljava/util/ArrayList;

    .line 43
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    .line 44
    new-instance v0, Landroid/widget/ScrollView;

    invoke-direct {v0, p1}, Landroid/widget/ScrollView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->popupView:Landroid/widget/ScrollView;

    .line 45
    new-instance v0, Landroid/widget/LinearLayout;

    invoke-direct {v0, p1}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    const/4 v1, 0x1

    .line 46
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 47
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v2, -0x1

    const/4 v3, -0x2

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->lParamsText:Landroid/widget/LinearLayout$LayoutParams;

    const/4 v4, 0x2

    .line 48
    invoke-static {v4}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v4

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput v4, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 49
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->popupView:Landroid/widget/ScrollView;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/ScrollView;->addView(Landroid/view/View;)V

    .line 50
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->popupView:Landroid/widget/ScrollView;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->setContentView(Landroid/view/View;)V

    .line 51
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->setWidth(I)V

    .line 52
    invoke-virtual {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->setHeight(I)V

    const v0, 0x7f08020a

    .line 53
    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 54
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->setFocusable(Z)V

    .line 55
    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    invoke-direct {p1, v2, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->lParamsSep:Landroid/widget/LinearLayout$LayoutParams;

    .line 56
    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v0

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v0, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    return-void
.end method

.method private addSeparator(Z)V
    .registers 5

    .line 97
    new-instance v0, Landroid/view/View;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 98
    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const-string v2, "#e5e5e5"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 99
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->lParamsSep:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v1, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    if-eqz p1, :cond_23

    .line 100
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->proItems:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_23
    return-void
.end method

.method private createItem(ILjava/lang/Runnable;Z)Landroid/view/View;
    .registers 6

    .line 60
    new-instance v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    invoke-direct {v0, v1}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    .line 61
    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(I)V

    .line 62
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu$1;

    invoke-direct {p1, p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;Ljava/lang/Runnable;)V

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 69
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->defaultTextSettings(Landroid/widget/TextView;)V

    if-eqz p3, :cond_45

    .line 71
    new-instance p1, Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    invoke-direct {p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/16 p2, 0x10

    .line 72
    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setGravity(I)V

    .line 73
    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu$$ExternalSyntheticLambda0;

    invoke-direct {p2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;)V

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 75
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    const p3, 0x7f08017e

    invoke-static {p2, p3}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p2

    .line 76
    new-instance p3, Landroid/widget/ImageView;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    invoke-direct {p3, v0}, Landroid/widget/ImageView;-><init>(Landroid/content/Context;)V

    .line 77
    invoke-virtual {p3, p2}, Landroid/widget/ImageView;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 78
    invoke-virtual {p1, p3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-object p1

    :cond_45
    return-object v0
.end method

.method private defaultTextSettings(Landroid/widget/TextView;)V
    .registers 4

    const/4 v0, 0x2

    const/high16 v1, 0x41900000    # 18.0f

    .line 86
    invoke-virtual {p1, v0, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    .line 87
    const-string v0, "#535353"

    invoke-static {v0}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    const/4 v0, 0x1

    .line 88
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxLines(I)V

    .line 89
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 90
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->maxWidth:I

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setMaxWidth(I)V

    .line 91
    sget-object v0, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setEllipsize(Landroid/text/TextUtils$TruncateAt;)V

    .line 92
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->horPadding:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->verPadding:I

    invoke-virtual {p1, v0, v1, v0, v1}, Landroid/widget/TextView;->setPadding(IIII)V

    .line 93
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->currContext:Landroid/content/Context;

    const v1, 0x7f0801dd

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    return-void
.end method

.method static synthetic lambda$createItem$0(Landroid/widget/TextView;Landroid/view/View;)V
    .registers 2

    .line 73
    invoke-virtual {p0}, Landroid/widget/TextView;->performClick()Z

    return-void
.end method


# virtual methods
.method public addItem(ILjava/lang/Runnable;)V
    .registers 4

    const/4 v0, 0x0

    .line 119
    invoke-virtual {p0, p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addItem(ILjava/lang/Runnable;Z)V

    return-void
.end method

.method public addItem(ILjava/lang/Runnable;Z)V
    .registers 5

    .line 122
    invoke-direct {p0, p1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->createItem(ILjava/lang/Runnable;Z)Landroid/view/View;

    move-result-object p1

    const/4 p2, 0x0

    .line 123
    invoke-virtual {p1, p2, p2}, Landroid/view/View;->measure(II)V

    .line 124
    invoke-virtual {p1}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    .line 125
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->largestChildWidth:I

    if-le p2, v0, :cond_12

    .line 126
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->largestChildWidth:I

    .line 128
    :cond_12
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->lParamsText:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p2, p1, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 129
    invoke-direct {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->addSeparator(Z)V

    if-eqz p3, :cond_23

    .line 130
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->proItems:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_23
    return-void
.end method

.method public done()V
    .registers 5

    .line 104
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_17

    .line 105
    instance-of v1, v0, Landroid/widget/TextView;

    if-nez v1, :cond_17

    .line 106
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 108
    :cond_17
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->largestChildWidth:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->maxWidth:I

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->largestChildWidth:I

    const/4 v0, 0x0

    .line 109
    :goto_22
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_42

    .line 110
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v1, v0}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 111
    instance-of v2, v1, Landroid/widget/TextView;

    if-eqz v2, :cond_3f

    .line 112
    invoke-virtual {v1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->largestChildWidth:I

    iput v3, v2, Landroid/view/ViewGroup$LayoutParams;->width:I

    .line 113
    invoke-virtual {v1}, Landroid/view/View;->requestLayout()V

    :cond_3f
    add-int/lit8 v0, v0, 0x1

    goto :goto_22

    :cond_42
    return-void
.end method

.method public hideFirstItem(Z)V
    .registers 6

    .line 135
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    const/16 v2, 0x8

    if-eqz p1, :cond_d

    move v3, v2

    goto :goto_e

    :cond_d
    move v3, v1

    :goto_e
    invoke-virtual {v0, v3}, Landroid/view/View;->setVisibility(I)V

    .line 136
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result v0

    const/4 v3, 0x2

    if-le v0, v3, :cond_27

    .line 137
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->itemsContainer:Landroid/widget/LinearLayout;

    const/4 v3, 0x1

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    if-eqz p1, :cond_24

    move v1, v2

    :cond_24
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_27
    return-void
.end method

.method public toggleProItems(Z)V
    .registers 5

    .line 141
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "mylog toggleProItems: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "test"

    invoke-static {v1, v0}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 142
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/CustomTextMenu;->proItems:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz p1, :cond_29

    const/4 v2, 0x0

    goto :goto_2b

    :cond_29
    const/16 v2, 0x8

    .line 143
    :goto_2b
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_19

    :cond_2f
    return-void
.end method
