.class public Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;
.super Landroidx/fragment/app/Fragment;
.source "optionExpand.java"


# static fields
.field static final STICKER_TYPE_EMOJI:I = 0x2

.field static final STICKER_TYPE_PRO:I = 0x4

.field static final STICKER_TYPE_STICKER:I = 0x1


# instance fields
.field private callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

.field cancelAbility:Landroid/widget/ImageButton;

.field cancelAction:Ljava/lang/Runnable;

.field cancelButtonListener:Landroid/view/View$OnClickListener;

.field cancelled:Z

.field controlsLayout:Landroid/widget/LinearLayout;

.field currentStickersJob:I

.field doneAbility:Landroid/widget/ImageButton;

.field doneButtonListener:Landroid/view/View$OnClickListener;

.field newShapeSize:I

.field positiveAction:Ljava/lang/Runnable;

.field references:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field resetAbility:Landroid/widget/ImageButton;

.field v:Landroid/view/View;


# direct methods
.method public constructor <init>()V
    .registers 2

    .line 358
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x0

    .line 94
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelled:Z

    const/4 v0, 0x1

    .line 106
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->currentStickersJob:I

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/textContainer;
    .registers 1

    .line 89
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getTextContainer()Lcom/imaginstudio/imagetools/pixellab/textContainer;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/MainActivity;
    .registers 1

    .line 89
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    return-object p0
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    .registers 1

    .line 89
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$300(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;
    .registers 1

    .line 89
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object p0

    return-object p0
.end method

.method private addControlsForMessage(I)V
    .registers 91

    move-object/from16 v1, p0

    move/from16 v8, p1

    .line 471
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v2, "type"

    invoke-virtual {v0, v2}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    .line 473
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    if-eqz v2, :cond_45fe

    .line 474
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    if-eqz v2, :cond_45fe

    .line 475
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->multiple:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    const/16 v15, 0x11

    const/16 v3, 0x8

    const/16 v4, 0x32

    const/4 v5, 0x5

    const v6, 0x7f08022d

    const/4 v10, -0x2

    if-ne v0, v2, :cond_387

    .line 476
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAbility:Landroid/widget/ImageButton;

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    const/16 v0, 0x4a

    if-ne v8, v0, :cond_1b1

    .line 478
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;-><init>(Landroid/content/Context;)V

    .line 479
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;-><init>(Landroid/content/Context;)V

    .line 480
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v3, v10, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 481
    new-instance v13, Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v12

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v14

    invoke-direct {v13, v12, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 482
    new-instance v12, Landroid/widget/ImageButton;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v12, v14}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 483
    new-instance v14, Landroid/widget/ImageButton;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v14, v4}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 484
    new-instance v4, Landroid/widget/ImageButton;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v4, v10}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 485
    new-instance v10, Landroid/widget/ImageButton;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v10, v9}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 486
    new-instance v9, Landroid/widget/ImageButton;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v9, v7}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 487
    new-instance v7, Landroid/widget/ImageButton;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v7, v11}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 488
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v12, v11}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 489
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v4, v11}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 490
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 491
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 492
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v14, v11}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 493
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    invoke-virtual {v11, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 494
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v12, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 495
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v4, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 496
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v10, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 497
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v7, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 498
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v14, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 499
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v9, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 501
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v6, 0x7f080099

    invoke-virtual {v11, v6}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v12, v6}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 502
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v11, 0x7f08009b

    invoke-virtual {v6, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v4, v6}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 503
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v11, 0x7f08009c

    invoke-virtual {v6, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v10, v6}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 504
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v11, 0x7f080095

    invoke-virtual {v6, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v7, v6}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 505
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v11, 0x7f080097

    invoke-virtual {v6, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v14, v6}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 506
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    const v11, 0x7f08009d

    invoke-virtual {v6, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    invoke-virtual {v9, v6}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 508
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$5;

    invoke-direct {v6, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v12, v6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 514
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$6;

    invoke-direct {v6, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v14, v6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 520
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$7;

    invoke-direct {v6, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$7;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v4, v6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 526
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$8;

    invoke-direct {v6, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$8;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v10, v6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 532
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$9;

    invoke-direct {v6, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$9;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v9, v6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 538
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$10;

    invoke-direct {v6, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$10;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v7, v6}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 545
    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v6

    iput v6, v13, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 546
    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v6

    iput v6, v13, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 547
    iput v15, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/4 v6, 0x7

    .line 548
    invoke-virtual {v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    iput v11, v3, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 549
    invoke-virtual {v0, v12, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 550
    invoke-virtual {v0, v14, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 551
    invoke-virtual {v0, v4, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 552
    invoke-virtual {v2, v10, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 553
    invoke-virtual {v2, v9, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 554
    invoke-virtual {v2, v7, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 556
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 557
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto/16 :goto_387

    :cond_1b1
    const/16 v0, 0x46

    if-ne v8, v0, :cond_1ef

    .line 560
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x6

    const/16 v6, 0x14

    invoke-direct {v2, v3, v4, v0, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 561
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f1100d8

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/16 v13, 0x64

    const/4 v14, 0x2

    const/4 v12, 0x1

    invoke-direct/range {v9 .. v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 562
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$11;

    invoke-direct {v0, v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$11;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 573
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 574
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_387

    :cond_1ef
    const/16 v0, 0x49

    if-ne v8, v0, :cond_34a

    .line 577
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;-><init>(Landroid/content/Context;)V

    .line 579
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v2, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 580
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x32

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v6

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v7

    invoke-direct {v3, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 581
    new-instance v4, Landroid/widget/ImageButton;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v4, v6}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 582
    new-instance v6, Landroid/widget/ImageButton;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 583
    new-instance v7, Landroid/widget/ImageButton;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v7, v9}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 584
    new-instance v9, Landroid/widget/ImageButton;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 585
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f08022d

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 586
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 587
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 588
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 590
    sget v10, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v4, v10}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 591
    sget v10, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v6, v10}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 592
    sget v10, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v7, v10}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 593
    sget v10, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 595
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f08014a

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v4, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 596
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f080159

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 597
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f080170

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 598
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f080132

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 599
    new-instance v29, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v30

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v11, 0x7f11016d

    invoke-virtual {v10, v11}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v31

    const/4 v10, 0x3

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v33

    const/16 v34, 0x5

    const/16 v32, 0x1

    invoke-direct/range {v29 .. v34}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v11, v29

    .line 600
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    const/16 v14, 0xa

    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v15

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v14

    const/4 v10, 0x1

    invoke-direct {v12, v13, v10, v15, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 601
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$12;

    invoke-direct {v10, v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$12;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v12, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 610
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$13;

    invoke-direct {v10, v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$13;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v4, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 616
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$14;

    invoke-direct {v10, v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$14;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v6, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 622
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$15;

    invoke-direct {v10, v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$15;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v7, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 628
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$16;

    invoke-direct {v10, v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$16;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 635
    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v10

    iput v10, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 636
    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v10

    iput v10, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/16 v10, 0x11

    .line 637
    iput v10, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/4 v10, 0x7

    .line 638
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v13

    iput v13, v2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 639
    invoke-virtual {v0, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 640
    invoke-virtual {v0, v6, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 641
    invoke-virtual {v0, v7, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 642
    invoke-virtual {v0, v9, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 643
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 644
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 645
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    goto :goto_387

    :cond_34a
    const/16 v0, 0x44

    if-ne v8, v0, :cond_387

    .line 649
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v3, -0xb4

    const/16 v4, 0xb4

    const/4 v6, 0x0

    invoke-direct {v0, v2, v3, v4, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 650
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f11015f

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/4 v13, 0x0

    const/4 v14, 0x1

    const/4 v12, 0x1

    invoke-direct/range {v9 .. v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 652
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$17;

    invoke-direct {v2, v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$17;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 663
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 664
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 667
    :cond_387
    :goto_387
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    const/16 v9, 0x64

    if-eqz v0, :cond_497

    const/16 v0, 0x35

    if-ne v8, v0, :cond_3e8

    .line 670
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getBrightness()I

    move-result v14

    .line 671
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v3, -0x64

    invoke-direct {v0, v2, v3, v9, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 672
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f1100f4

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x1

    const/4 v15, 0x3

    invoke-direct/range {v10 .. v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 674
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$18;

    invoke-direct {v2, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$18;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 682
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 683
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 685
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$19;

    invoke-direct {v2, v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$19;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;I)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 691
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 692
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$20;

    invoke-direct {v3, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$20;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_43f

    :cond_3e8
    const/16 v0, 0x36

    if-ne v8, v0, :cond_43f

    .line 701
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getContrast()I

    move-result v14

    .line 702
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/4 v6, 0x0

    invoke-direct {v0, v2, v6, v9, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 703
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f1100f5

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x1

    const/4 v15, 0x3

    invoke-direct/range {v10 .. v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 705
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$21;

    invoke-direct {v2, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$21;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 716
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 717
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 720
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$22;

    invoke-direct {v2, v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$22;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;I)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 726
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 727
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$23;

    invoke-direct {v3, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$23;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_43f
    :goto_43f
    const/16 v0, 0x38

    if-ne v8, v0, :cond_497

    .line 736
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getSaturation()I

    move-result v14

    .line 737
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v3, -0x64

    invoke-direct {v0, v2, v3, v9, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 738
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f1100f7

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x1

    const/4 v15, 0x3

    invoke-direct/range {v10 .. v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 740
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$24;

    invoke-direct {v2, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$24;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 752
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 753
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 755
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$25;

    invoke-direct {v2, v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$25;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;I)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 761
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 762
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$26;

    invoke-direct {v3, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$26;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_497
    const/16 v0, 0x37

    if-ne v8, v0, :cond_4f1

    .line 772
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->getHue()I

    move-result v14

    .line 773
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v3, -0xb4

    const/16 v4, 0xb4

    invoke-direct {v0, v2, v3, v4, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 774
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f1100f6

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x1

    const/4 v15, 0x3

    invoke-direct/range {v10 .. v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 776
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda0;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 781
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 782
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 784
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$27;

    invoke-direct {v2, v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$27;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;I)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 790
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 791
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$28;

    invoke-direct {v3, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$28;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_4f1
    const/16 v10, 0x28

    const/4 v11, -0x1

    if-ne v8, v10, :cond_5bc

    .line 799
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->getVisibility()I

    move-result v0

    .line 800
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->getVisibility()I

    move-result v2

    if-nez v2, :cond_50a

    const/4 v2, 0x1

    goto :goto_50b

    :cond_50a
    const/4 v2, 0x0

    .line 801
    :goto_50b
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->getVignetteColor()I

    move-result v34

    .line 802
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->vignetteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/effects/vignette_fg;->getVignetteColorAlpha()I

    move-result v39

    .line 804
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v2, :cond_52a

    const/4 v4, 0x0

    goto :goto_52c

    :cond_52a
    const/16 v4, 0x8

    .line 805
    :goto_52c
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v4, 0x1

    .line 806
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 808
    new-instance v30, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v31

    sget v33, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const/16 v35, 0x0

    const/16 v32, 0x0

    invoke-direct/range {v30 .. v35}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    move-object/from16 v6, v30

    move/from16 v4, v34

    .line 810
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$29;

    invoke-direct {v13, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$29;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v7, v12, v2, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 819
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$30;

    invoke-direct {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$30;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v6, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 825
    new-instance v35, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v36

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f110160

    invoke-virtual {v2, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v37

    const/16 v38, 0x1

    const/16 v40, 0x3

    invoke-direct/range {v35 .. v40}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v12, v35

    move/from16 v2, v39

    .line 827
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    const/16 v15, 0x1e

    const/16 v10, 0xff

    invoke-direct {v13, v14, v15, v10, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 828
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$31;

    invoke-direct {v10, v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$31;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v13, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 836
    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 838
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v10, -0x2

    invoke-direct {v7, v11, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v10, 0x7

    .line 839
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v14

    iput v14, v7, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 840
    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 841
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 842
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 843
    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 845
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$32;

    invoke-direct {v3, v1, v2, v4, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$32;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;III)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto/16 :goto_77a

    :cond_5bc
    const/16 v0, 0x29

    if-ne v8, v0, :cond_69c

    .line 855
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getVisibility()I

    move-result v0

    .line 856
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getVisibility()I

    move-result v2

    if-nez v2, :cond_5d4

    const/4 v2, 0x1

    goto :goto_5d5

    :cond_5d4
    const/4 v2, 0x0

    .line 857
    :goto_5d5
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getEffectAlpha()I

    move-result v35

    .line 858
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->quoteEffect:Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/effects/noise_bg;->getNumberToRepeat()I

    move-result v40

    .line 860
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v2, :cond_5f4

    const/4 v4, 0x0

    goto :goto_5f6

    :cond_5f4
    const/16 v4, 0x8

    .line 861
    :goto_5f6
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v4, 0x1

    .line 862
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 865
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$33;

    invoke-direct {v7, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$33;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v4, v6, v2, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 874
    new-instance v31, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v32

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v6, 0x7f110160

    invoke-virtual {v2, v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v33

    const/16 v34, 0x1

    const/16 v36, 0x3

    invoke-direct/range {v31 .. v36}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v6, v31

    move/from16 v2, v35

    .line 875
    new-instance v36, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v37

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v10, 0x7f110166

    invoke-virtual {v7, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v38

    const/16 v39, 0x1

    const/16 v41, 0x3

    invoke-direct/range {v36 .. v41}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v10, v36

    move/from16 v7, v40

    .line 877
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    const/16 v14, 0x1e

    invoke-direct {v12, v13, v14, v9, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 878
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$34;

    invoke-direct {v13, v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$34;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v12, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 886
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    const/4 v15, 0x2

    const/16 v9, 0xf

    invoke-direct {v13, v14, v15, v9, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 887
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$35;

    invoke-direct {v9, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$35;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v13, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 895
    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 897
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v9, -0x2

    invoke-direct {v4, v11, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v9, 0x7

    .line 898
    invoke-virtual {v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v14

    iput v14, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 899
    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 900
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 901
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 902
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 903
    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 905
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$36;

    invoke-direct {v3, v1, v2, v7, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$36;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;III)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto/16 :goto_77a

    :cond_69c
    const/16 v0, 0x2a

    if-ne v8, v0, :cond_77a

    .line 915
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->getVisibility()I

    move-result v0

    .line 916
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->getVisibility()I

    move-result v2

    if-nez v2, :cond_6b4

    const/4 v2, 0x1

    goto :goto_6b5

    :cond_6b4
    const/4 v2, 0x0

    .line 917
    :goto_6b5
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->getEffectAlpha()I

    move-result v36

    .line 918
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->stripesEffect:Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/effects/stripes_bg;->getNumberToRepeat()I

    move-result v41

    .line 920
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v2, :cond_6d4

    const/4 v4, 0x0

    goto :goto_6d6

    :cond_6d4
    const/16 v4, 0x8

    .line 921
    :goto_6d6
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v4, 0x1

    .line 922
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 925
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$37;

    invoke-direct {v7, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$37;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v4, v6, v2, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 934
    new-instance v32, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v33

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v6, 0x7f110160

    invoke-virtual {v2, v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v34

    const/16 v35, 0x1

    const/16 v37, 0x3

    invoke-direct/range {v32 .. v37}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v6, v32

    move/from16 v2, v36

    .line 935
    new-instance v37, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v38

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v9, 0x7f110177

    invoke-virtual {v7, v9}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v39

    const/16 v40, 0x1

    const/16 v42, 0x3

    invoke-direct/range {v37 .. v42}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v9, v37

    move/from16 v7, v41

    .line 937
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    const/16 v13, 0xff

    invoke-direct {v10, v12, v5, v13, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 938
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$38;

    invoke-direct {v12, v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$38;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v10, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 948
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    const/4 v14, 0x2

    const/16 v15, 0xf

    invoke-direct {v12, v13, v14, v15, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 949
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$39;

    invoke-direct {v13, v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$39;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v12, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 959
    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 961
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v4, v11, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v13, 0x7

    .line 962
    invoke-virtual {v1, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v14

    iput v14, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 963
    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 964
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 965
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 966
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 967
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 969
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$40;

    invoke-direct {v3, v1, v2, v7, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$40;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;III)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 978
    :cond_77a
    :goto_77a
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    if-eqz v0, :cond_8d6

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    if-eqz v0, :cond_8d6

    const/16 v0, 0x33

    if-ne v8, v0, :cond_8d6

    .line 980
    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-direct {v3, v0, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 981
    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-direct {v4, v0, v2}, Landroid/graphics/PointF;-><init>(FF)V

    move v0, v5

    .line 982
    new-instance v5, Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v6

    iget-object v6, v6, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v6, v6, Landroid/graphics/PointF;->y:F

    invoke-direct {v5, v2, v6}, Landroid/graphics/PointF;-><init>(FF)V

    .line 983
    new-instance v6, Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->x:F

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v7

    iget-object v7, v7, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v7, v7, Landroid/graphics/PointF;->y:F

    invoke-direct {v6, v2, v7}, Landroid/graphics/PointF;-><init>(FF)V

    .line 984
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isPerspectiveEnabled()Z

    move-result v2

    .line 985
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v7, v7, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v9

    invoke-virtual {v7, v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;->setComponentReference(Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;)V

    .line 986
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v7, v7, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    const/4 v9, 0x0

    invoke-virtual {v7, v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;->setVisibility(I)V

    .line 988
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v7, v7, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$41;

    invoke-direct {v9, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$41;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v7, v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;->setPerspectiveToolInterface(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool$PerspectiveToolInterface;)V

    .line 995
    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v9

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v9

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v10

    invoke-virtual {v10}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v10

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v12

    invoke-virtual {v12}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v12

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v13

    invoke-virtual {v13}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeWidth()F

    move-result v13

    add-float/2addr v12, v13

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v13

    invoke-virtual {v13}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v13

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v14

    invoke-virtual {v14}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeHeight()F

    move-result v14

    add-float/2addr v13, v14

    invoke-direct {v7, v9, v10, v12, v13}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 997
    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v9, v9, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v10

    iget-object v10, v10, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint1:Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v12

    iget-object v12, v12, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint2:Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v13

    iget-object v13, v13, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint3:Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v14

    iget-object v14, v14, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->perspectivePoint4:Landroid/graphics/PointF;

    move-object/from16 v37, v7

    move-object/from16 v32, v9

    move-object/from16 v33, v10

    move-object/from16 v34, v12

    move-object/from16 v35, v13

    move-object/from16 v36, v14

    invoke-virtual/range {v32 .. v37}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;->setHandles(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/RectF;)V

    .line 999
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$42;

    invoke-direct {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$42;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-direct {v7, v9, v2, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1006
    new-instance v9, Landroid/widget/ImageButton;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1007
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v12, 0x7f08022d

    invoke-virtual {v10, v12}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1008
    sget v10, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1009
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v13, 0x7f080135

    invoke-virtual {v10, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1010
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$43;

    invoke-direct {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$43;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1017
    new-instance v10, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x32

    invoke-virtual {v1, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v14

    invoke-virtual {v1, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v15

    invoke-direct {v10, v14, v15}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v14, 0x1

    .line 1018
    iput v14, v10, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1019
    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v14, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1020
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    move v7, v0

    .line 1021
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$44;

    move v10, v13

    const/16 v9, 0x8

    move v13, v12

    move v12, v7

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$44;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZLandroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto :goto_8de

    :cond_8d6
    move v12, v5

    const/16 v9, 0x8

    const/16 v10, 0x32

    const v13, 0x7f08022d

    .line 1030
    :goto_8de
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    if-eqz v0, :cond_bd7

    const/16 v0, -0x54

    if-ne v8, v0, :cond_bd7

    .line 1032
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const v0, 0x7f110086

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v6, 0xc8

    const/4 v7, 0x2

    const/4 v5, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 1033
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/16 v4, 0x3c

    const/16 v5, 0xa

    const/16 v6, 0x14

    invoke-direct {v3, v0, v5, v4, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1034
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v6, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;-><init>(Landroid/content/Context;)V

    .line 1035
    new-instance v7, Landroid/widget/HorizontalScrollView;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v7, v0}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 1036
    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getArrowInstances()[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    move-result-object v0

    invoke-virtual {v6, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->addItems([Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V

    .line 1037
    new-instance v15, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v15, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;-><init>(Landroid/content/Context;)V

    .line 1038
    new-instance v0, Landroid/widget/HorizontalScrollView;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/widget/HorizontalScrollView;-><init>(Landroid/content/Context;)V

    .line 1039
    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->getArrowInstances()[Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;

    move-result-object v4

    invoke-virtual {v15, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->addItems([Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$ArrowHead;)V

    .line 1040
    new-instance v32, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v33

    const v4, 0x7f1100fa

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getString(I)Ljava/lang/String;

    move-result-object v34

    const/16 v36, 0xc8

    const/16 v37, 0x2

    const/16 v35, 0x1

    invoke-direct/range {v32 .. v37}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 1041
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const/16 v9, 0x3c

    const/16 v11, 0x14

    const/16 v13, 0xa

    invoke-direct {v5, v4, v13, v9, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1042
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v4, :cond_983

    .line 1043
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hideTemp()V

    .line 1045
    :cond_983
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v9, v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    move-object v4, v0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;

    move-object v11, v4

    move-object/from16 v4, v32

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$45;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v9, v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->initiate(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel$OnArrowListener;)V

    .line 1068
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$46;

    invoke-direct {v0, v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$46;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;)V

    invoke-virtual {v6, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setListener(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;)V

    .line 1074
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$47;

    invoke-direct {v0, v1, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$47;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;)V

    invoke-virtual {v15, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setListener(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;)V

    const/4 v0, 0x1

    .line 1080
    invoke-virtual {v15, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setSelected(I)V

    const/4 v9, 0x0

    .line 1081
    invoke-virtual {v6, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setSelected(I)V

    .line 1084
    new-instance v32, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v33

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v9, 0x7f1100d8

    invoke-virtual {v0, v9}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v34

    sget v36, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->defaultMiddleSize:I

    const/16 v37, 0x3

    const/16 v35, 0x1

    invoke-direct/range {v32 .. v37}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v0, v32

    .line 1085
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v12

    sget v10, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->defaultMiddleSize:I

    const/4 v14, 0x1

    invoke-direct {v9, v13, v14, v12, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1086
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$48;

    invoke-direct {v10, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$48;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v3, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1093
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$49;

    invoke-direct {v10, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$49;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v5, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1100
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$50;

    invoke-direct {v10, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$50;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v9, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1108
    new-instance v35, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v36

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f1100cc

    invoke-virtual {v10, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v37

    const/16 v39, 0x64

    const/16 v40, 0x2

    const/16 v38, 0x1

    invoke-direct/range {v35 .. v40}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v10, v35

    .line 1109
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    const/4 v8, 0x0

    const/16 v14, 0x64

    invoke-direct {v12, v13, v8, v14, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1110
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$51;

    invoke-direct {v8, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$51;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v12, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1119
    new-instance v35, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v36

    sget v38, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    new-instance v40, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct/range {v40 .. v40}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    const/16 v37, 0x1

    const/16 v39, -0x1

    invoke-direct/range {v35 .. v40}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    move-object/from16 v8, v35

    .line 1120
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$52;

    invoke-direct {v13, v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$52;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v8, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 1129
    new-instance v35, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v36

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v14, 0x7f11017b

    invoke-virtual {v13, v14}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v37

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v13, v13, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v13, v13, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v13}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v39

    const/16 v40, 0x3

    const/16 v38, 0x1

    invoke-direct/range {v35 .. v40}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v13, v35

    .line 1130
    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move-object/from16 v35, v8

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    move-object/from16 v37, v10

    move-object/from16 v36, v12

    const/16 v12, 0x14

    invoke-virtual {v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v10

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v12, v12, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->arrowPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;

    iget-object v12, v12, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ArrowPanel;->fillOptions:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;

    invoke-virtual {v12}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/FillInfo;->getStroke_width()I

    move-result v12

    move-object/from16 v38, v5

    const/4 v5, 0x0

    invoke-direct {v14, v8, v5, v10, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1131
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$53;

    invoke-direct {v5, v1, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$53;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v14, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1138
    new-instance v39, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v40

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f1100cc

    invoke-virtual {v5, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v41

    const/16 v43, 0x32

    const/16 v44, 0x2

    const/16 v42, 0x1

    invoke-direct/range {v39 .. v44}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v5, v39

    .line 1139
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    move-object/from16 v40, v13

    move-object/from16 v39, v14

    const/16 v12, 0x32

    const/4 v13, 0x0

    const/16 v14, 0x64

    invoke-direct {v8, v10, v13, v14, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1140
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$54;

    invoke-direct {v10, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$54;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v8, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1149
    new-instance v41, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v42

    sget v44, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    new-instance v46, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct/range {v46 .. v46}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    const/16 v43, 0x1

    const v45, -0x777778

    invoke-direct/range {v41 .. v46}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    move-object/from16 v10, v41

    .line 1150
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$55;

    invoke-direct {v12, v1, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$55;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v10, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 1158
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v12, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v14, 0x1

    .line 1159
    iput v14, v12, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v21, 0xa

    .line 1160
    invoke-static/range {v21 .. v21}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v13

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iput v13, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1162
    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1163
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1164
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1165
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1166
    invoke-virtual {v7, v6}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 1167
    invoke-virtual {v11, v15}, Landroid/widget/HorizontalScrollView;->addView(Landroid/view/View;)V

    .line 1168
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1169
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1170
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v2, v38

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1171
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1173
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v6, 0x7f11011c

    invoke-virtual {v4, v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1174
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v2, v37

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1175
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v2, v36

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1176
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    new-instance v41, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v42

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f11011b

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v43

    const/16 v45, 0x0

    const/16 v46, 0x3

    const/16 v44, 0x0

    invoke-direct/range {v41 .. v46}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v2, v41

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1177
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v2, v35

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1178
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v6, 0x7f11011d

    invoke-virtual {v4, v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1179
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v13, v40

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1180
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v2, v39

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1181
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1182
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1183
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f1101c0

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x3

    const/4 v5, 0x0

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1184
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1186
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$56;

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$56;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->positiveAction:Ljava/lang/Runnable;

    .line 1228
    :cond_bd7
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    if-eqz v0, :cond_c37

    const/16 v0, -0x52

    move/from16 v8, p1

    if-ne v8, v0, :cond_c39

    .line 1230
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    const/4 v6, 0x0

    invoke-direct {v0, v2, v3, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;Z)V

    .line 1231
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 1232
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->restoreOptions()V

    .line 1233
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iput-object v2, v3, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    .line 1234
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v2, :cond_c17

    .line 1235
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hideTemp()V

    .line 1237
    :cond_c17
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->initiate()V

    .line 1238
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$57;

    invoke-direct {v3, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$57;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;)V

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;)V

    .line 1255
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$58;

    invoke-direct {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$58;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->positiveAction:Ljava/lang/Runnable;

    .line 1298
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_c39

    :cond_c37
    move/from16 v8, p1

    .line 1301
    :cond_c39
    :goto_c39
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    const v9, 0x7f110164

    const/16 v10, 0x19

    if-eqz v0, :cond_ee8

    const/16 v0, -0x3c

    if-ne v8, v0, :cond_ee8

    .line 1303
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->init()V

    .line 1304
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    if-eqz v0, :cond_c60

    .line 1305
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->editShapeReference:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->hideTemp()V

    .line 1307
    :cond_c60
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const v0, 0x7f110176

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v5, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 1308
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v6, 0x0

    const/16 v14, 0x64

    invoke-direct {v0, v3, v6, v14, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1309
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    sget-object v5, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->rect:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    invoke-direct {v3, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V

    .line 1310
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v6, 0x46

    invoke-virtual {v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v5

    const/16 v7, 0x37

    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v7

    invoke-direct {v4, v5, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v5, 0x11

    .line 1311
    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/4 v7, 0x5

    .line 1312
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v5

    iput v5, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1313
    new-instance v35, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v36

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f1100cc

    invoke-virtual {v5, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v37

    const/16 v39, 0x64

    const/16 v40, 0x2

    const/16 v38, 0x1

    invoke-direct/range {v35 .. v40}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 1314
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    const/4 v13, 0x0

    const/16 v14, 0x64

    invoke-direct {v5, v7, v13, v14, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1315
    new-instance v36, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v37

    sget v39, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    new-instance v41, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct/range {v41 .. v41}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    const/16 v40, -0x1

    invoke-direct/range {v36 .. v41}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 1316
    new-instance v37, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v38

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v11, 0x7f11017b

    invoke-virtual {v7, v11}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v39

    const/16 v41, 0x0

    const/16 v42, 0x3

    const/16 v40, 0x1

    invoke-direct/range {v37 .. v42}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 1317
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    const/16 v12, 0x14

    invoke-virtual {v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v13

    const/4 v14, 0x0

    invoke-direct {v7, v11, v14, v13, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1318
    new-instance v38, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v39

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v13, 0x7f1100cc

    invoke-virtual {v11, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v40

    const/16 v42, 0x64

    const/16 v43, 0x2

    const/16 v41, 0x1

    invoke-direct/range {v38 .. v43}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 1319
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    const/4 v6, 0x0

    const/16 v15, 0x64

    invoke-direct {v11, v14, v6, v15, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1320
    new-instance v46, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v40

    sget v42, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    new-instance v44, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    invoke-direct/range {v44 .. v44}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;-><init>()V

    const/16 v43, -0x1

    move-object/from16 v39, v46

    invoke-direct/range {v39 .. v44}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 1321
    new-instance v48, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v40

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {v6, v9}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v41

    const/16 v43, 0x0

    const/16 v44, 0x3

    const/16 v42, 0x1

    move-object/from16 v39, v48

    invoke-direct/range {v39 .. v44}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 1322
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    const/4 v15, 0x0

    invoke-direct {v6, v14, v15, v10, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1323
    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-direct {v14, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;-><init>(Landroid/content/Context;)V

    const v15, 0x7f080109

    const v12, 0x7f080244

    const v13, 0x7f08022e

    .line 1324
    filled-new-array {v13, v15, v12}, [I

    move-result-object v12

    invoke-virtual {v14, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->addItems([I)V

    .line 1326
    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v12, v12, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    move-object/from16 v40, v5

    move-object/from16 v49, v6

    move-object/from16 v43, v7

    move-object/from16 v45, v11

    move-object/from16 v47, v14

    move-object/from16 v39, v35

    move-object/from16 v41, v36

    move-object/from16 v42, v37

    move-object/from16 v44, v38

    move-object/from16 v38, v0

    move-object/from16 v37, v2

    move-object/from16 v36, v3

    move-object/from16 v35, v12

    invoke-virtual/range {v35 .. v49}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->updateControlsFromBundle(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    move-object/from16 v5, v39

    move-object/from16 v6, v40

    move-object/from16 v7, v41

    move-object/from16 v11, v42

    move-object/from16 v12, v43

    move-object/from16 v13, v44

    move-object/from16 v14, v45

    move-object/from16 v15, v46

    move-object/from16 v8, v47

    move-object/from16 v10, v48

    move-object/from16 v9, v49

    move-object/from16 v37, v4

    .line 1328
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v8, -0x2

    invoke-direct {v4, v8, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v8, 0x11

    .line 1329
    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v21, 0xa

    .line 1330
    invoke-static/range {v21 .. v21}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 1332
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda2;

    invoke-direct {v8, v1, v2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v3, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId;->setChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ShapeChoiceId$shapeChangeEvent;)V

    .line 1338
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda3;

    invoke-direct {v8, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1342
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda4;

    invoke-direct {v8, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda4;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v6, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1346
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda5;

    invoke-direct {v8, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda5;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v7, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 1354
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda6;

    invoke-direct {v8, v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda6;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v12, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1358
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda7;

    invoke-direct {v8, v1, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda7;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v14, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1362
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda8;

    invoke-direct {v8, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda8;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v15, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 1370
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda9;

    invoke-direct {v8, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda9;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v9, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1374
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda10;

    invoke-direct {v8, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda10;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    move-object/from16 v9, v47

    invoke-virtual {v9, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector;->setListener(Lcom/imaginstudio/imagetools/pixellab/controls/SegmentedSelector$OnSegmentedSelect;)V

    .line 1376
    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v39, v10

    move-object/from16 v10, v37

    invoke-virtual {v8, v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1377
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1378
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1379
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v10, 0x7f11011c

    invoke-virtual {v8, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v2, v3, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1380
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1381
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1382
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    new-instance v40, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v41

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f11011b

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v42

    const/16 v44, 0x0

    const/16 v45, 0x3

    const/16 v43, 0x0

    invoke-direct/range {v40 .. v45}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v2, v40

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1383
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1384
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v6, 0x7f11011d

    invoke-virtual {v5, v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v2, v3, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1385
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1386
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1387
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1388
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1389
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    new-instance v40, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v41

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f1101c0

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v42

    invoke-direct/range {v40 .. v45}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v2, v40

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1390
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1391
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1392
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v10, v39

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1393
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v9, v49

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1394
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$59;

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$59;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->positiveAction:Ljava/lang/Runnable;

    .line 1431
    :cond_ee8
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    const/4 v8, 0x0

    if-eqz v0, :cond_116f

    const/16 v0, -0x1e

    move/from16 v9, p1

    if-ne v9, v0, :cond_1171

    .line 1433
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setVisibility(I)V

    .line 1434
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->restoreOptions()V

    .line 1435
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    const/high16 v2, -0x1000000

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setCurrColor(I)V

    .line 1436
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    const/4 v7, 0x5

    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v2

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setCurrStrokeWidth(I)V

    .line 1437
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setCurrBlur(I)V

    .line 1438
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setCurrFill(Z)V

    .line 1439
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setCurrNeon(Z)V

    .line 1440
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->setCurrDashed(Z)V

    .line 1442
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1443
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1444
    new-instance v2, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v2, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1445
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v4, 0x28

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v5

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v6

    invoke-direct {v3, v5, v6}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1446
    new-instance v4, Landroid/widget/ImageButton;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1447
    new-instance v5, Landroid/widget/ImageButton;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1448
    new-instance v6, Landroid/widget/ImageButton;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1450
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    const v11, 0x7f08022d

    invoke-static {v7, v11}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1451
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v11}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1452
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-static {v7, v11}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1453
    sget v7, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v4, v7}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1454
    sget v7, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v5, v7}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1455
    sget v7, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v6, v7}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1456
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v10, 0x7f080171

    invoke-virtual {v7, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v4, v7}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1457
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    const v10, 0x7f080135

    invoke-virtual {v7, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v5, v7}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1458
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    const v10, 0x7f08018b

    invoke-static {v7, v10}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1459
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$60;

    invoke-direct {v7, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$60;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v4, v7}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1465
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$61;

    invoke-direct {v7, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$61;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v5, v7}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1472
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    sget v13, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const/high16 v14, -0x1000000

    const/4 v15, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v10 .. v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 1473
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;

    invoke-direct {v7, v1, v6, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$62;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/ImageButton;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;)V

    invoke-virtual {v6, v7}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v7, 0x5

    .line 1484
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    iput v11, v3, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1485
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    iput v11, v3, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/16 v7, 0x11

    .line 1486
    iput v7, v2, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1487
    invoke-virtual {v0, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1488
    invoke-virtual {v0, v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1489
    invoke-virtual {v0, v6, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1490
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1491
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$63;

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$63;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v10, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 1497
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v4, 0x7f110175

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x5

    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v6

    const/4 v7, 0x3

    const/4 v5, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 1498
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/16 v11, 0x28

    invoke-virtual {v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v4

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v5, v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getCurrStrokeWidth()I

    move-result v5

    const/4 v14, 0x1

    invoke-direct {v0, v3, v14, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1500
    new-instance v37, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v38

    const v3, 0x7f1101bc

    invoke-virtual {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getString(I)Ljava/lang/String;

    move-result-object v39

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getSmoothness()I

    move-result v41

    const/16 v42, 0x2

    const/16 v40, 0x1

    invoke-direct/range {v37 .. v42}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v3, v37

    .line 1501
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v6, v6, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->drawingPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/DrawingPanel;->getSmoothness()I

    move-result v6

    const/4 v13, 0x0

    const/16 v14, 0x64

    invoke-direct {v4, v5, v13, v14, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1503
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$64;

    invoke-direct {v5, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$64;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1513
    new-instance v37, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v38

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f110164

    invoke-virtual {v5, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v39

    const/16 v41, 0x0

    const/16 v42, 0x3

    invoke-direct/range {v37 .. v42}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v5, v37

    .line 1514
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    const/16 v13, 0x19

    const/4 v14, 0x0

    invoke-direct {v6, v7, v14, v13, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1515
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v15, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v15}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-direct {v7, v15, v14, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1516
    new-instance v15, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v15, v11, v14, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1518
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$65;

    invoke-direct {v11, v1, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$65;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;)V

    invoke-virtual {v7, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->setOnCheckedChange(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1527
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$66;

    invoke-direct {v11, v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$66;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;)V

    invoke-virtual {v15, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->setOnCheckedChange(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1537
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$67;

    invoke-direct {v12, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$67;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    const/4 v13, 0x0

    invoke-direct {v11, v14, v13, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1543
    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v13, 0x7f1100ef

    invoke-virtual {v12, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v7, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->setToggleLabel(Ljava/lang/String;)V

    .line 1544
    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v13, 0x7f1100ee

    invoke-virtual {v12, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v15, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->setToggleLabel(Ljava/lang/String;)V

    .line 1545
    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v13, 0x7f1100f0

    invoke-virtual {v12, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v11, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->setToggleLabel(Ljava/lang/String;)V

    .line 1546
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$68;

    invoke-direct {v12, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$68;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1555
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$69;

    invoke-direct {v12, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$69;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v6, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1565
    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v12, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1566
    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1567
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1568
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1569
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1570
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1571
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1572
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1573
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1574
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1575
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$70;

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$70;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->positiveAction:Ljava/lang/Runnable;

    goto :goto_1171

    :cond_116f
    move/from16 v9, p1

    :cond_1171
    :goto_1171
    const/16 v0, 0x21

    if-ne v9, v0, :cond_11bc

    .line 1605
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getType()I

    move-result v0

    .line 1606
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrColor()I

    move-result v14

    .line 1607
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->getCurrGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v15

    .line 1609
    sget v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    if-eq v0, v2, :cond_119a

    sget v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-ne v0, v2, :cond_1196

    goto :goto_119a

    :cond_1196
    sget v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    move v13, v2

    goto :goto_119b

    :cond_119a
    :goto_119a
    move v13, v0

    .line 1610
    :goto_119b
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    const/4 v12, 0x1

    invoke-direct/range {v10 .. v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 1611
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$71;

    invoke-direct {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$71;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v10, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 1623
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1624
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$72;

    invoke-direct {v2, v1, v0, v14, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$72;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto :goto_11e5

    :cond_11bc
    const/16 v0, 0x2b

    if-ne v9, v0, :cond_11e5

    .line 1632
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->usedImage:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->copy()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;

    move-result-object v0

    const/4 v14, 0x1

    .line 1633
    iput-boolean v14, v0, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;->shouldUnloadBitmap:Z

    .line 1634
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;-><init>(Landroid/content/Context;)V

    .line 1635
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1636
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$73;

    invoke-direct {v3, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$73;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/CurrImage;)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 1644
    invoke-virtual {v1, v2, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->DoBgImagesJob(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;I)V

    .line 1647
    :cond_11e5
    :goto_11e5
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    if-eqz v0, :cond_288a

    const/16 v0, 0x15

    if-eq v9, v0, :cond_11f3

    const/16 v0, 0x16

    if-ne v9, v0, :cond_1286

    .line 1649
    :cond_11f3
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeType()I

    move-result v0

    sget v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_STICKER:I

    if-ne v0, v2, :cond_1286

    .line 1650
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;-><init>(Landroid/content/Context;)V

    .line 1651
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1652
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f0d0088

    invoke-static {v3, v4, v2}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    .line 1653
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getImageSource()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v3

    const v4, 0x7f0a0220

    .line 1654
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Linfo/hoang8f/android/segmented/SegmentedGroup;

    .line 1656
    sget-boolean v5, Lcom/imaginstudio/imagetools/pixellab/appDefault;->isPremium:Z

    if-eqz v5, :cond_1244

    const v5, 0x7f0a01d5

    .line 1657
    invoke-virtual {v4, v5}, Linfo/hoang8f/android/segmented/SegmentedGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/RadioButton;

    const/4 v14, 0x1

    invoke-virtual {v5, v14}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_1245

    :cond_1244
    const/4 v14, 0x1

    .line 1660
    :goto_1245
    invoke-virtual {v4, v14, v8}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setLayerType(ILandroid/graphics/Paint;)V

    .line 1662
    const-string v5, "#e91e63"

    invoke-static {v5}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v5

    const/4 v6, -0x1

    invoke-virtual {v4, v5, v6}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setTintColor(II)V

    .line 1663
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v5, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1664
    iput v14, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 1666
    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1667
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1668
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$74;

    invoke-direct {v2, v1, v9, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$74;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 1679
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$75;

    invoke-direct {v2, v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$75;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;I)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->positiveAction:Ljava/lang/Runnable;

    .line 1687
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$76;

    invoke-direct {v2, v1, v4, v0, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$76;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Linfo/hoang8f/android/segmented/SegmentedGroup;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;I)V

    invoke-virtual {v4, v2}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 1700
    sget-boolean v2, Lcom/imaginstudio/imagetools/pixellab/appDefault;->isPremium:Z

    if-eqz v2, :cond_1280

    const/4 v2, 0x4

    goto :goto_1281

    :cond_1280
    const/4 v2, 0x1

    :goto_1281
    invoke-virtual {v1, v0, v9, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->DoStickersJob(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;II)V

    goto/16 :goto_288a

    :cond_1286
    const/16 v0, 0x26

    if-ne v9, v0, :cond_136f

    .line 1704
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->width_f:F

    .line 1705
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    iget v7, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->height_f:F

    .line 1706
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v0

    int-to-float v0, v0

    div-float v0, v6, v0

    const/high16 v2, 0x42c80000    # 100.0f

    mul-float/2addr v0, v2

    float-to-int v0, v0

    const/4 v14, 0x1

    invoke-static {v14, v0}, Ljava/lang/Math;->max(II)I

    move-result v41

    .line 1707
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v0

    int-to-float v0, v0

    div-float v0, v7, v0

    mul-float/2addr v0, v2

    float-to-int v0, v0

    invoke-static {v14, v0}, Ljava/lang/Math;->max(II)I

    move-result v46

    .line 1708
    new-instance v47, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v48

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v2, 0x7f11016c

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v49

    const/16 v51, 0x0

    const/16 v52, 0x3

    const/16 v50, 0x0

    invoke-direct/range {v47 .. v52}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v0, v47

    .line 1709
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v38

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v4, 0x7f11017e

    invoke-virtual {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v39

    const/16 v40, 0x1

    const/16 v42, 0x2

    move-object/from16 v37, v3

    invoke-direct/range {v37 .. v42}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v2, v41

    .line 1710
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v43

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v10, 0x7f110167

    invoke-virtual {v4, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v44

    const/16 v45, 0x1

    const/16 v47, 0x2

    move-object/from16 v42, v5

    invoke-direct/range {v42 .. v47}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v4, v46

    .line 1711
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    const/4 v14, 0x1

    invoke-direct {v10, v11, v14, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1712
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    const/16 v15, 0x64

    invoke-direct {v11, v12, v14, v15, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1713
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v2, v12, v14, v15, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1714
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1715
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1716
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1717
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1718
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1719
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1720
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$77;

    move-object v4, v2

    move-object v2, v10

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$77;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v10, v4

    invoke-virtual {v11, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1739
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$78;

    move-object v1, v5

    move-object v5, v3

    move-object v3, v1

    move-object/from16 v1, p0

    move-object v4, v11

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$78;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v10, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1758
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$79;

    invoke-direct {v0, v1, v6, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$79;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;FF)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto/16 :goto_288a

    :cond_136f
    const/16 v0, 0x24

    if-ne v9, v0, :cond_14e5

    .line 1767
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v0

    .line 1768
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v2

    .line 1770
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;-><init>(Landroid/content/Context;)V

    .line 1772
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v4, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1773
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x32

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v6

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1774
    new-instance v6, Landroid/widget/ImageButton;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1775
    new-instance v7, Landroid/widget/ImageButton;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v7, v10}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1776
    new-instance v10, Landroid/widget/ImageButton;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v10, v11}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1777
    new-instance v11, Landroid/widget/ImageButton;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1778
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    const v13, 0x7f08022d

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v6, v12}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1779
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1780
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1781
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1783
    sget v12, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v6, v12}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1784
    sget v12, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v7, v12}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1785
    sget v12, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v10, v12}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1786
    sget v12, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v11, v12}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1788
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    const v13, 0x7f08014a

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v6, v12}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1789
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    const v13, 0x7f080159

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v7, v12}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1790
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    const v13, 0x7f080170

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v10, v12}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1791
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v12

    const v13, 0x7f080132

    invoke-virtual {v12, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v12

    invoke-virtual {v11, v12}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1792
    new-instance v37, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v38

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v13, 0x7f11016d

    invoke-virtual {v12, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v39

    const/4 v12, 0x3

    invoke-virtual {v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v41

    const/16 v42, 0x5

    const/16 v40, 0x1

    invoke-direct/range {v37 .. v42}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v13, v37

    .line 1793
    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v15, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v15}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    const/16 v8, 0xa

    invoke-virtual {v1, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v9

    invoke-virtual {v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v8

    const/4 v12, 0x1

    invoke-direct {v14, v15, v12, v9, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1794
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$80;

    invoke-direct {v8, v1, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$80;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v14, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 1803
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$81;

    invoke-direct {v8, v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$81;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v6, v8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1809
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$82;

    invoke-direct {v8, v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$82;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v7, v8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1815
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$83;

    invoke-direct {v8, v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$83;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v10, v8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1821
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$84;

    invoke-direct {v8, v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$84;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v11, v8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v12, 0x5

    .line 1828
    invoke-virtual {v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1829
    invoke-virtual {v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v8

    iput v8, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/16 v8, 0x11

    .line 1830
    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/4 v9, 0x7

    .line 1831
    invoke-virtual {v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v8

    iput v8, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1832
    invoke-virtual {v3, v6, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1833
    invoke-virtual {v3, v7, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1834
    invoke-virtual {v3, v10, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1835
    invoke-virtual {v3, v11, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1836
    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1837
    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 1838
    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1839
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$85;

    invoke-direct {v3, v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$85;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;FF)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    :goto_14e1
    move/from16 v8, p1

    goto/16 :goto_288b

    :cond_14e5
    const/16 v0, 0x25

    move/from16 v8, p1

    if-ne v8, v0, :cond_168c

    .line 1849
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getX()F

    move-result v0

    .line 1850
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getY()F

    move-result v2

    .line 1852
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;-><init>(Landroid/content/Context;)V

    .line 1853
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;-><init>(Landroid/content/Context;)V

    .line 1854
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v5, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1855
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x32

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v7

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v9

    invoke-direct {v6, v7, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 1856
    new-instance v7, Landroid/widget/ImageButton;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v7, v9}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1857
    new-instance v9, Landroid/widget/ImageButton;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v9, v11}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1858
    new-instance v11, Landroid/widget/ImageButton;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v11, v12}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1859
    new-instance v12, Landroid/widget/ImageButton;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1860
    new-instance v13, Landroid/widget/ImageButton;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v13, v14}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1861
    new-instance v14, Landroid/widget/ImageButton;

    iget-object v15, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v15}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-direct {v14, v15}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 1862
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    const v10, 0x7f08022d

    invoke-virtual {v15, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v15

    invoke-virtual {v7, v15}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1863
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v15

    invoke-virtual {v11, v15}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1864
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v15

    invoke-virtual {v12, v15}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1865
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v15

    invoke-virtual {v14, v15}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1866
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v15

    invoke-virtual {v9, v15}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1867
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    invoke-virtual {v15, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v15

    invoke-virtual {v13, v15}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1868
    sget v15, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v7, v15}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1869
    sget v15, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v11, v15}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1870
    sget v15, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v12, v15}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1871
    sget v15, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v14, v15}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1872
    sget v15, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v9, v15}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1873
    sget v15, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v13, v15}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 1875
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v15

    const v10, 0x7f080099

    invoke-virtual {v15, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1876
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v15, 0x7f08009b

    invoke-virtual {v10, v15}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v11, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1877
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v15, 0x7f08009c

    invoke-virtual {v10, v15}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v12, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1878
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v15, 0x7f080095

    invoke-virtual {v10, v15}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v14, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1879
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v15, 0x7f080097

    invoke-virtual {v10, v15}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1880
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v15, 0x7f08009d

    invoke-virtual {v10, v15}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v13, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 1882
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$86;

    invoke-direct {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$86;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v7, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1888
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$87;

    invoke-direct {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$87;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1894
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$88;

    invoke-direct {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$88;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v11, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1900
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$89;

    invoke-direct {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$89;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v12, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1906
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$90;

    invoke-direct {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$90;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v13, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1912
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$91;

    invoke-direct {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$91;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v14, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v10, 0x5

    .line 1919
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v15

    iput v15, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 1920
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v15

    iput v15, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/16 v15, 0x11

    .line 1921
    iput v15, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/4 v10, 0x7

    .line 1922
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v15

    iput v15, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 1923
    invoke-virtual {v3, v7, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1924
    invoke-virtual {v3, v9, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1925
    invoke-virtual {v3, v11, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1926
    invoke-virtual {v4, v12, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1927
    invoke-virtual {v4, v13, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1928
    invoke-virtual {v4, v14, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 1930
    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1931
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1932
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$92;

    invoke-direct {v3, v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$92;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;FF)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto/16 :goto_288b

    :cond_168c
    const/4 v10, 0x7

    const/16 v0, 0x3d

    if-ne v8, v0, :cond_184a

    .line 1942
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isEmbossEnabled()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 1943
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossLightAngle()I

    move-result v3

    .line 1944
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossIntensity()I

    move-result v4

    .line 1945
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v5

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossAmbient()I

    move-result v5

    .line 1946
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v6

    invoke-virtual {v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossHardness()I

    move-result v6

    .line 1947
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v7

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossBevel()I

    move-result v7

    .line 1949
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v9, v11}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 1950
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v0, :cond_16d7

    const/4 v11, 0x0

    goto :goto_16d9

    :cond_16d7
    const/16 v11, 0x8

    :goto_16d9
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v14, 0x1

    .line 1951
    invoke-virtual {v9, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 1953
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$93;

    invoke-direct {v13, v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$93;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v11, v12, v0, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 1967
    new-instance v38, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v39

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f11016b

    invoke-virtual {v0, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v40

    const/16 v41, 0x1

    const/16 v43, 0x1

    move/from16 v42, v3

    invoke-direct/range {v38 .. v43}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v0, v38

    .line 1968
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$94;

    invoke-direct {v14, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$94;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-direct {v12, v13, v3, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/controls/widgets/SeekArc$OnSeekArcChangeListener;)V

    .line 1991
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getScroller()Landroid/widget/ScrollView;

    move-result-object v13

    invoke-virtual {v12, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;->ignoreInterceptTouchFor(Landroid/widget/ScrollView;)V

    .line 1993
    new-instance v38, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v39

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v14, 0x7f110168

    invoke-virtual {v13, v14}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v40

    const/16 v43, 0x3

    move/from16 v42, v4

    invoke-direct/range {v38 .. v43}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v13, v38

    .line 1994
    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v15, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v15}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    move-object/from16 v44, v2

    const/4 v2, 0x0

    const/16 v10, 0x64

    invoke-direct {v14, v15, v2, v10, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1995
    new-instance v38, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v39

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v10, 0x7f110161

    invoke-virtual {v2, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v40

    move/from16 v42, v5

    invoke-direct/range {v38 .. v43}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v2, v38

    .line 1996
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v15, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v15}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    move/from16 v45, v3

    move/from16 v46, v4

    const/16 v3, 0x64

    const/4 v4, 0x0

    invoke-direct {v10, v15, v4, v3, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1997
    new-instance v38, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v39

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v4, 0x7f110179

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v40

    move/from16 v42, v6

    invoke-direct/range {v38 .. v43}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v3, v38

    .line 1998
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v15, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v15}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    move/from16 v47, v5

    move/from16 v42, v7

    const/16 v5, 0x64

    const/4 v7, 0x0

    invoke-direct {v4, v15, v7, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 1999
    new-instance v38, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v39

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v7, 0x7f110163

    invoke-virtual {v5, v7}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v40

    invoke-direct/range {v38 .. v43}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v5, v38

    move/from16 v7, v42

    .line 2000
    new-instance v15, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move/from16 v42, v6

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    move-object/from16 v38, v11

    const/16 v8, 0x64

    const/4 v11, 0x1

    invoke-direct {v15, v6, v11, v8, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2002
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$95;

    invoke-direct {v6, v1, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$95;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v14, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2016
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$96;

    invoke-direct {v6, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$96;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v10, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2031
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$97;

    invoke-direct {v6, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$97;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v4, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2046
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$98;

    invoke-direct {v6, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$98;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v15, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2060
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2061
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2062
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v11, 0x7f110042

    invoke-virtual {v8, v11}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-direct {v0, v6, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2063
    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2064
    invoke-virtual {v9, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2065
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2066
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2067
    invoke-virtual {v9, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2068
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2069
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2070
    invoke-virtual {v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2073
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v2, v38

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2074
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v0, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2076
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2077
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;

    move/from16 v6, v42

    move-object/from16 v2, v44

    move/from16 v3, v45

    move/from16 v4, v46

    move/from16 v5, v47

    const/16 v26, 0x46

    invoke-direct/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$99;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Ljava/lang/Boolean;IIIII)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto/16 :goto_14e1

    :cond_184a
    const/4 v13, -0x2

    const/16 v26, 0x46

    const/16 v0, 0x3f

    move/from16 v8, p1

    if-ne v8, v0, :cond_1dcd

    const/16 v0, 0x78

    .line 2091
    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v4

    .line 2092
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v0

    int-to-double v2, v0

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v0

    int-to-double v5, v0

    const-wide/high16 v9, 0x4000000000000000L    # 2.0

    invoke-static {v5, v6, v9, v10}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    add-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    const-wide v5, 0x3fe3333340000000L    # 0.6000000238418579

    mul-double/2addr v2, v5

    double-to-int v3, v2

    .line 2094
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isThreeDEnabled()Z

    move-result v6

    .line 2095
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDViewType()I

    move-result v7

    .line 2096
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepth()I

    move-result v9

    .line 2097
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthFillType()I

    move-result v2

    .line 2098
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthColorFill()I

    move-result v42

    .line 2099
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v43

    .line 2100
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isThreeDDepthColorAutomatic()Z

    move-result v10

    .line 2101
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDDepthDarken()I

    move-result v48

    .line 2102
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isThreeDStokeInclude()Z

    move-result v11

    .line 2103
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getTextRotationX()I

    move-result v53

    .line 2104
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getTextRotationY()I

    move-result v58

    .line 2105
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    .line 2106
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v5

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDObliqueAngle()I

    move-result v5

    .line 2107
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v12

    invoke-virtual {v12}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isThreeDLightingEnabled()Z

    move-result v12

    .line 2108
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v14

    invoke-virtual {v14}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getEmbossLightAngle()I

    move-result v14

    .line 2109
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v15

    invoke-virtual {v15}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDLightingIntensity()I

    move-result v15

    .line 2110
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v24

    invoke-virtual/range {v24 .. v24}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDLightingShadow()I

    move-result v24

    .line 2111
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v38

    invoke-virtual/range {v38 .. v38}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getThreeDLightingSpecularHardness()I

    move-result v65

    .line 2113
    new-instance v13, Landroid/widget/LinearLayout;

    move/from16 v63, v0

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v13, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v6, :cond_191e

    const/4 v0, 0x0

    goto :goto_1920

    :cond_191e
    const/16 v0, 0x8

    .line 2114
    :goto_1920
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v0, 0x1

    .line 2115
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2117
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    move/from16 v66, v3

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    move/from16 v67, v4

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$100;

    invoke-direct {v4, v1, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$100;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v0, v3, v6, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 2126
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2127
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    move-object/from16 v68, v0

    const v0, 0x7f0d008f

    invoke-static {v4, v0, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v0, 0x7f0a0220

    .line 2128
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Linfo/hoang8f/android/segmented/SegmentedGroup;

    move-object/from16 v37, v3

    const/4 v3, 0x1

    const/4 v4, 0x0

    .line 2130
    invoke-virtual {v0, v3, v4}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setLayerType(ILandroid/graphics/Paint;)V

    .line 2132
    const-string v3, "#e91e63"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    move/from16 v69, v6

    const/4 v6, -0x1

    invoke-virtual {v0, v3, v6}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setTintColor(II)V

    const v3, 0x7f0a01ce

    .line 2133
    invoke-virtual {v0, v3}, Linfo/hoang8f/android/segmented/SegmentedGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/RadioButton;

    const v4, 0x7f0a01bf

    .line 2134
    invoke-virtual {v0, v4}, Linfo/hoang8f/android/segmented/SegmentedGroup;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/RadioButton;

    .line 2136
    new-instance v70, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v71

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move/from16 v76, v5

    const v5, 0x7f1100eb

    invoke-virtual {v6, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v72

    const/4 v5, 0x3

    if-ne v2, v5, :cond_199b

    move/from16 v6, v66

    goto :goto_199d

    :cond_199b
    move/from16 v6, v67

    :goto_199d
    invoke-virtual {v1, v9, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->toPercent(II)I

    move-result v74

    const/16 v75, 0x3

    const/16 v73, 0x1

    invoke-direct/range {v70 .. v75}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 2137
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    if-ne v2, v5, :cond_19b5

    move/from16 v5, v66

    goto :goto_19b7

    :cond_19b5
    move/from16 v5, v67

    :goto_19b7
    invoke-virtual {v1, v9, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->toPercent(II)I

    move-result v5

    move/from16 v41, v2

    move/from16 v71, v9

    const/16 v2, 0x64

    const/4 v9, 0x1

    invoke-direct {v6, v8, v9, v2, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2138
    new-instance v77, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v78

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f1100ec

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v79

    const/16 v81, 0x0

    const/16 v82, 0x3

    const/16 v80, 0x0

    invoke-direct/range {v77 .. v82}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v8, v77

    .line 2139
    new-instance v38, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v39

    const/16 v40, 0x1

    invoke-direct/range {v38 .. v43}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    move-object/from16 v2, v38

    move-object/from16 v9, v43

    .line 2140
    invoke-virtual {v2, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setIsAutomatic(Z)V

    const/4 v5, 0x1

    .line 2141
    invoke-virtual {v2, v5, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setShowAutomatic(ZZ)V

    .line 2142
    new-instance v44, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v45

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v2, 0x7f1100e4

    invoke-virtual {v5, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v46

    const/16 v47, 0x1

    const/16 v49, 0x2

    invoke-direct/range {v44 .. v49}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v2, v48

    .line 2143
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    move/from16 v39, v10

    move/from16 v40, v14

    const/16 v10, 0x64

    const/4 v14, 0x0

    invoke-direct {v5, v9, v14, v10, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2144
    new-instance v45, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v46

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v10, 0x7f11010e

    invoke-virtual {v9, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v47

    const/16 v49, 0x0

    const/16 v50, 0x3

    const/16 v48, 0x0

    invoke-direct/range {v45 .. v50}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v9, v45

    .line 2145
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    move/from16 v48, v2

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$101;

    invoke-direct {v2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$101;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-direct {v10, v14, v11, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 2155
    new-instance v49, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v50

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v14, 0x7f1101de

    invoke-virtual {v2, v14}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v51

    const/16 v52, 0x1

    const/16 v54, 0x1

    invoke-direct/range {v49 .. v54}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v45, v11

    move-object/from16 v2, v49

    move/from16 v14, v53

    .line 2156
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move-object/from16 v46, v5

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    move/from16 v47, v15

    const/16 v15, -0x50

    move-object/from16 v49, v10

    const/16 v10, 0x50

    invoke-direct {v11, v5, v15, v10, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2157
    new-instance v54, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v55

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v10, 0x7f1101e0

    invoke-virtual {v5, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v56

    const/16 v57, 0x1

    const/16 v59, 0x1

    invoke-direct/range {v54 .. v59}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v15, v54

    move/from16 v10, v58

    .line 2158
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    move-object/from16 v50, v9

    const/16 v9, -0x50

    const/16 v8, 0x50

    invoke-direct {v5, v14, v9, v8, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2159
    new-instance v59, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v60

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v9, 0x7f1101e2

    invoke-virtual {v8, v9}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v61

    const/16 v62, 0x1

    const/16 v64, 0x1

    invoke-direct/range {v59 .. v64}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v9, v59

    move/from16 v8, v63

    .line 2160
    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    move-object/from16 v16, v9

    move-object/from16 v51, v13

    const/16 v9, 0xb4

    const/16 v13, -0xb4

    invoke-direct {v14, v10, v13, v9, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2162
    new-instance v59, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v60

    const-string v61, "oblique angle"

    move/from16 v63, v76

    invoke-direct/range {v59 .. v64}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v9, v59

    move/from16 v10, v63

    .line 2163
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;

    move/from16 v54, v8

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    move-object/from16 v55, v14

    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$102;

    invoke-direct {v14, v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$102;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-direct {v13, v8, v10, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/controls/widgets/SeekArc$OnSeekArcChangeListener;)V

    .line 2181
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getScroller()Landroid/widget/ScrollView;

    move-result-object v8

    invoke-virtual {v13, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;->ignoreInterceptTouchFor(Landroid/widget/ScrollView;)V

    .line 2184
    new-instance v8, Landroid/widget/LinearLayout;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v8, v14}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2185
    new-instance v14, Landroid/widget/LinearLayout;

    move/from16 v76, v10

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v14, v10}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v10, 0x1

    .line 2186
    invoke-virtual {v8, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2187
    invoke-virtual {v14, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2189
    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2190
    invoke-virtual {v8, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2191
    invoke-virtual {v8, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2192
    invoke-virtual {v8, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2193
    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2194
    invoke-virtual {v14, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2197
    new-instance v9, Landroid/widget/LinearLayout;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v9, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2198
    invoke-virtual {v9, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2199
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    move-object/from16 v56, v2

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$103;

    invoke-direct {v2, v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$103;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v10, v13, v12, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 2208
    new-instance v59, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v60

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v13, 0x7f11016b

    invoke-virtual {v2, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v61

    move/from16 v63, v40

    invoke-direct/range {v59 .. v64}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v40, v5

    move-object/from16 v2, v59

    move/from16 v13, v63

    .line 2209
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;

    move/from16 v57, v12

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    move-object/from16 v72, v10

    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$104;

    invoke-direct {v10, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$104;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-direct {v5, v12, v13, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/controls/widgets/SeekArc$OnSeekArcChangeListener;)V

    .line 2232
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getScroller()Landroid/widget/ScrollView;

    move-result-object v10

    invoke-virtual {v5, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;->ignoreInterceptTouchFor(Landroid/widget/ScrollView;)V

    .line 2235
    new-instance v59, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v60

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f110168

    invoke-virtual {v10, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v61

    const/16 v64, 0x3

    move/from16 v63, v47

    invoke-direct/range {v59 .. v64}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v47, v13

    move-object/from16 v12, v59

    move/from16 v10, v63

    .line 2236
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move-object/from16 v73, v15

    iget-object v15, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v15}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    move-object/from16 v75, v6

    move-object/from16 v74, v11

    const/4 v6, 0x0

    const/16 v11, 0x64

    invoke-direct {v13, v15, v6, v11, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2237
    new-instance v59, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v60

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v11, 0x7f1101b0

    invoke-virtual {v6, v11}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v61

    move/from16 v63, v24

    invoke-direct/range {v59 .. v64}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v11, v59

    move/from16 v6, v63

    .line 2238
    new-instance v15, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move/from16 v24, v10

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    move-object/from16 v78, v0

    move-object/from16 v79, v4

    const/16 v0, 0x64

    const/4 v4, 0x0

    invoke-direct {v15, v10, v4, v0, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2239
    new-instance v59, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v60

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v4, 0x7f110179

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v61

    move/from16 v63, v65

    invoke-direct/range {v59 .. v64}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v0, v59

    move/from16 v10, v63

    .line 2240
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move/from16 v63, v6

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    move-object/from16 v20, v14

    const/16 v1, 0x64

    const/4 v14, 0x0

    invoke-direct {v4, v6, v14, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2242
    invoke-virtual {v9, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2243
    invoke-virtual {v9, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2244
    invoke-virtual {v9, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2245
    invoke-virtual {v9, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2246
    invoke-virtual {v9, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2247
    invoke-virtual {v9, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2248
    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2249
    invoke-virtual {v9, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v6, 0x1

    if-ne v7, v6, :cond_1c4e

    .line 2252
    invoke-virtual {v3, v6}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 2253
    invoke-virtual {v8, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    move-object/from16 v2, v20

    const/16 v3, 0x8

    .line 2254
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v5, 0x3

    goto :goto_1c60

    :cond_1c4e
    move-object/from16 v2, v20

    const/16 v3, 0x8

    const/4 v5, 0x3

    if-ne v7, v5, :cond_1c60

    move-object/from16 v1, v79

    .line 2258
    invoke-virtual {v1, v6}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 2259
    invoke-virtual {v8, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2260
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2262
    :cond_1c60
    :goto_1c60
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$105;

    move-object/from16 v3, p0

    invoke-direct {v1, v3, v8, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$105;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    move-object/from16 v5, v78

    invoke-virtual {v5, v1}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    move-object/from16 v59, v0

    .line 2280
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$106;

    move-object/from16 v83, v2

    move-object v1, v3

    move-object/from16 v84, v4

    move/from16 v19, v7

    move-object/from16 v31, v8

    move-object/from16 v23, v9

    move/from16 v22, v10

    move-object/from16 v7, v38

    move-object/from16 v8, v40

    move/from16 v2, v41

    move-object/from16 v10, v44

    move-object/from16 v6, v46

    move-object/from16 v9, v56

    move-object/from16 v14, v59

    move/from16 v3, v66

    move/from16 v4, v67

    move-object/from16 v5, v70

    const/16 v38, 0x0

    const/16 v40, 0x3

    const/16 v41, 0x8

    const/16 v44, 0x64

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$106;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;IIILcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v3, v0

    move-object/from16 v0, v75

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2292
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$107;

    invoke-direct {v3, v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$107;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;)V

    invoke-virtual {v7, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 2298
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$108;

    invoke-direct {v3, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$108;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v6, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2311
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$109;

    invoke-direct {v3, v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$109;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object/from16 v4, v74

    invoke-virtual {v4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2320
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$110;

    move-object/from16 v4, v73

    invoke-direct {v3, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$110;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v8, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2329
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$111;

    move-object/from16 v9, v16

    invoke-direct {v3, v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$111;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object/from16 v4, v55

    invoke-virtual {v4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2338
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$112;

    invoke-direct {v3, v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$112;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v13, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2347
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$113;

    invoke-direct {v3, v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$113;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v15, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2356
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$114;

    invoke-direct {v3, v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$114;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object/from16 v8, v84

    invoke-virtual {v8, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2365
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v8, 0x7f1101d8

    invoke-virtual {v3, v8}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v13

    const/4 v15, 0x0

    const/16 v16, 0x3

    const/4 v14, 0x0

    invoke-direct/range {v11 .. v16}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v3, v51

    invoke-virtual {v3, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v8, v37

    .line 2366
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2367
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v13, 0x7f1100ea

    invoke-virtual {v12, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    invoke-direct {v8, v11, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2368
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2369
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v8, v77

    .line 2370
    invoke-virtual {v3, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2371
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2372
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2373
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2374
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getStrokeEnabled()Z

    move-result v0

    if-eqz v0, :cond_1d4d

    move-object/from16 v0, v50

    .line 2375
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, v49

    .line 2376
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2378
    :cond_1d4d
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v7, 0x7f11019b

    invoke-virtual {v6, v7}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v0, v5, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, v31

    .line 2379
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, v83

    .line 2380
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2381
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2382
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2384
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v6, 0x7f1101bb

    invoke-virtual {v5, v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, v72

    .line 2385
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, v23

    .line 2386
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2388
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v4, v68

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2389
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2390
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;

    move v7, v2

    move/from16 v3, v19

    move/from16 v15, v22

    move/from16 v13, v24

    move/from16 v10, v39

    move/from16 v8, v42

    move-object/from16 v9, v43

    move/from16 v6, v45

    move/from16 v12, v47

    move/from16 v5, v48

    move/from16 v17, v53

    move/from16 v19, v54

    move/from16 v11, v57

    move/from16 v18, v58

    move/from16 v14, v63

    move/from16 v2, v69

    move/from16 v4, v71

    move/from16 v16, v76

    invoke-direct/range {v0 .. v19}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$115;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZIIIZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;ZZIIIIIIII)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto/16 :goto_14e1

    :cond_1dcd
    const/16 v0, 0x2e

    move/from16 v8, p1

    if-ne v8, v0, :cond_1e6a

    .line 2407
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getTextRotationX()I

    move-result v6

    .line 2408
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getTextRotationY()I

    move-result v13

    .line 2409
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v9, 0xb4

    const/16 v15, -0xb4

    invoke-direct {v0, v2, v15, v9, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2410
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f11017f

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v7, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 2411
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4, v15, v9, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    move/from16 v17, v9

    .line 2412
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f110180

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x1

    const/4 v14, 0x1

    move/from16 v7, v17

    invoke-direct/range {v9 .. v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 2413
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$116;

    invoke-direct {v4, v1, v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$116;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2422
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$117;

    invoke-direct {v4, v1, v0, v3, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$117;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2431
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$118;

    invoke-direct {v4, v1, v6, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$118;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;II)V

    iput-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 2437
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    const/4 v14, 0x0

    invoke-virtual {v4, v14}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 2438
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$119;

    invoke-direct {v5, v1, v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$119;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2445
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2446
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2447
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2448
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_288b

    :cond_1e6a
    const/16 v7, 0xb4

    const/16 v13, 0x19

    const/4 v14, 0x0

    const/16 v15, -0xb4

    if-ne v8, v13, :cond_1ed6

    .line 2451
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->angle:I

    .line 2452
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3, v15, v7, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2453
    new-instance v16, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v17

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v4, 0x7f11015f

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v18

    const/16 v19, 0x1

    const/16 v21, 0x1

    move/from16 v20, v0

    invoke-direct/range {v16 .. v21}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v3, v16

    .line 2455
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v4

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda11;

    invoke-direct {v5, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda11;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setRotationListener(Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;)V

    .line 2457
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$120;

    invoke-direct {v4, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$120;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v2, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2464
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$121;

    invoke-direct {v4, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$121;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;I)V

    iput-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 2471
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    invoke-virtual {v0, v14}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 2472
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$122;

    invoke-direct {v4, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$122;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v0, v4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2478
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2479
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_288b

    :cond_1ed6
    const/16 v0, 0x3b

    if-ne v8, v0, :cond_1f8a

    .line 2482
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getStrokeEnabled()Z

    move-result v0

    .line 2483
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getStrokeColor()I

    move-result v20

    .line 2484
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getStrokeRadius()I

    move-result v25

    .line 2486
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v0, :cond_1f01

    move v3, v14

    goto :goto_1f03

    :cond_1f01
    const/16 v3, 0x8

    .line 2487
    :goto_1f03
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v10, 0x1

    .line 2488
    invoke-virtual {v2, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2489
    new-instance v16, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v17

    sget v19, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const/16 v21, 0x0

    const/16 v18, 0x0

    invoke-direct/range {v16 .. v21}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    move-object/from16 v4, v16

    move/from16 v3, v20

    .line 2491
    new-instance v21, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v22

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v6, 0x7f11017b

    invoke-virtual {v5, v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v23

    const/16 v24, 0x1

    const/16 v26, 0x3

    invoke-direct/range {v21 .. v26}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v6, v21

    move/from16 v5, v25

    .line 2492
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    const/16 v12, 0x1e

    invoke-direct {v9, v11, v10, v12, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2494
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$123;

    invoke-direct {v13, v1, v2, v9, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$123;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;)V

    invoke-direct {v11, v12, v0, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 2502
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$124;

    invoke-direct {v12, v1, v11, v4, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$124;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v9, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2514
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$125;

    invoke-direct {v12, v1, v11, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$125;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v4, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 2521
    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2522
    invoke-virtual {v2, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2523
    invoke-virtual {v2, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2526
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2527
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v4, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2529
    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2530
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$126;

    invoke-direct {v2, v1, v0, v5, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$126;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZII)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto/16 :goto_288b

    :cond_1f8a
    const/4 v10, 0x1

    const/4 v13, -0x2

    const/16 v0, 0x5b

    if-ne v8, v0, :cond_20cf

    .line 2537
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getHue()I

    move-result v2

    .line 2538
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getSaturation()I

    move-result v4

    .line 2539
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getBrightness()I

    move-result v3

    .line 2540
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getContrast()I

    move-result v5

    .line 2541
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v0, v6, v15, v7, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2542
    new-instance v16, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v17

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v9, 0x7f1100f6

    invoke-virtual {v6, v9}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v18

    const/16 v19, 0x1

    const/16 v21, 0x3

    move/from16 v20, v2

    invoke-direct/range {v16 .. v21}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v2, v16

    move/from16 v9, v20

    .line 2543
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    const/16 v12, -0x64

    const/16 v15, 0x64

    invoke-direct {v6, v11, v12, v15, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2544
    new-instance v16, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v17

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f1100f7

    invoke-virtual {v11, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v18

    move/from16 v20, v4

    invoke-direct/range {v16 .. v21}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v12, v16

    move/from16 v11, v20

    .line 2545
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    const/16 v13, -0x64

    invoke-direct {v4, v7, v13, v15, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2546
    new-instance v16, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v17

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v13, 0x7f1100f4

    invoke-virtual {v7, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v18

    move/from16 v20, v3

    invoke-direct/range {v16 .. v21}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object v3, v6

    move-object/from16 v13, v16

    move/from16 v7, v20

    .line 2547
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v6, v10, v14, v15, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2548
    new-instance v16, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v17

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v15, 0x7f1100f5

    invoke-virtual {v10, v15}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v18

    move/from16 v20, v5

    invoke-direct/range {v16 .. v21}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object v5, v4

    move-object v4, v3

    move-object v3, v0

    .line 2549
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda12;

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda12;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    move-object v10, v2

    invoke-virtual {v3, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2553
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda13;

    move-object/from16 v1, p0

    move-object v2, v12

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda13;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v4, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2557
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda14;

    move-object v2, v13

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda14;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v5, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2561
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;

    move-object/from16 v2, v16

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda15;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    move-object v1, v0

    move-object v15, v4

    move-object/from16 v16, v5

    move-object v0, v6

    move-object v6, v3

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    move-object v5, v0

    .line 2565
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda16;

    move v1, v9

    move-object v9, v2

    move v2, v1

    move-object/from16 v1, p0

    move v3, v7

    move v4, v11

    move-object v7, v5

    move/from16 v5, v20

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda16;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;IIII)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 2568
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    invoke-virtual {v0, v14}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 2569
    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$127;

    move-object v2, v6

    move-object v5, v7

    move-object v3, v15

    move-object/from16 v4, v16

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$127;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    move-object v6, v5

    move-object v5, v4

    move-object v4, v3

    move-object v3, v2

    invoke-virtual {v11, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2578
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2579
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2580
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2581
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2582
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2583
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2584
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2585
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_288b

    :cond_20cf
    const/16 v0, 0x39

    if-ne v8, v0, :cond_2157

    .line 2588
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShapeOpacity()I

    move-result v6

    .line 2589
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isShapeOpacityShadowInclude()Z

    move-result v0

    .line 2590
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f1100cc

    invoke-virtual {v4, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v7, 0x2

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 2591
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const/16 v15, 0x64

    invoke-direct {v3, v4, v14, v15, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2592
    new-instance v16, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v17

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f11015e

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v18

    const/16 v20, 0x0

    const/16 v21, 0x3

    const/16 v19, 0x0

    invoke-direct/range {v16 .. v21}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v4, v16

    .line 2593
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$128;

    invoke-direct {v9, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$128;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-direct {v5, v7, v0, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 2599
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda17;

    invoke-direct {v7, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda17;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v3, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2603
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2604
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2605
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2606
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2607
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$129;

    invoke-direct {v2, v1, v6, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$129;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;IZ)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto/16 :goto_288b

    :cond_2157
    const v12, 0x7f1100cc

    const/16 v0, -0x53

    if-ne v8, v0, :cond_2287

    .line 2617
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isBezierMaskEnabled()Z

    move-result v0

    .line 2618
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isBezierMaskIn()Z

    move-result v2

    .line 2620
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v5, v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    const/4 v10, 0x1

    invoke-direct {v3, v4, v5, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;Z)V

    .line 2621
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->restoreOptions()V

    .line 2622
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v5

    const/4 v9, 0x0

    invoke-virtual {v4, v9, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->initiateMaskMode(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    .line 2624
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$130;

    invoke-direct {v5, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$130;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;)V

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;)V

    .line 2641
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2642
    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f0d004d

    invoke-static {v5, v6, v4}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v5, 0x7f0a021f

    .line 2643
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Linfo/hoang8f/android/segmented/SegmentedGroup;

    const v6, 0x7f0a01cc

    .line 2644
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/RadioButton;

    const v7, 0x7f0a0182

    .line 2645
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/RadioButton;

    const/4 v10, 0x1

    .line 2647
    invoke-virtual {v5, v10, v9}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setLayerType(ILandroid/graphics/Paint;)V

    .line 2648
    const-string v11, "#e91e63"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    const/4 v13, -0x1

    invoke-virtual {v5, v11, v13}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setTintColor(II)V

    .line 2650
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$131;

    invoke-direct {v11, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$131;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v5, v11}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    if-eqz v2, :cond_21eb

    .line 2656
    invoke-virtual {v7, v10}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_21ee

    .line 2657
    :cond_21eb
    invoke-virtual {v6, v10}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 2659
    :goto_21ee
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2660
    invoke-virtual {v5, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    if-eqz v0, :cond_2200

    move v6, v14

    goto :goto_2202

    :cond_2200
    const/16 v6, 0x8

    .line 2661
    :goto_2202
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 2663
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$132;

    invoke-direct {v10, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$132;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v6, v7, v0, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 2671
    new-instance v15, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v16

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v10, 0x7f11013b

    invoke-virtual {v7, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v17

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v18, 0x0

    invoke-direct/range {v15 .. v20}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    invoke-virtual {v5, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2672
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2673
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v86, 0x1

    invoke-static/range {v86 .. v86}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v7

    invoke-direct {v4, v13, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0xf

    .line 2674
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/4 v10, 0x5

    .line 2675
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2676
    new-instance v7, Landroid/view/View;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    invoke-direct {v7, v11}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 2677
    const-string v11, "#d0d0d0"

    invoke-static {v11}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v11

    invoke-virtual {v7, v11}, Landroid/view/View;->setBackgroundColor(I)V

    .line 2678
    invoke-virtual {v5, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2679
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2680
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2681
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2683
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$133;

    invoke-direct {v3, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$133;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->positiveAction:Ljava/lang/Runnable;

    .line 2692
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$134;

    invoke-direct {v3, v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$134;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZZ)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto/16 :goto_288b

    :cond_2287
    const/4 v9, 0x0

    const/4 v10, 0x5

    const/4 v13, -0x1

    const/16 v0, 0x55

    if-ne v8, v0, :cond_22d8

    .line 2702
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getTextureScale()I

    move-result v20

    .line 2703
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isTextureMaintainAspect()Z

    move-result v19

    .line 2704
    new-instance v15, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v16

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getTextureSrc()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v18

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$135;

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$135;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    const/16 v17, 0x1

    move-object/from16 v21, v0

    invoke-direct/range {v15 .. v21}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;-><init>(Landroid/content/Context;ZLcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZILcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V

    .line 2715
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$136;

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$136;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v15, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->setNewTextureOnClick(Landroid/view/View$OnClickListener;)V

    .line 2721
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$137;

    invoke-direct {v0, v1, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$137;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;)V

    invoke-virtual {v15, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->setDeleteTextureOnClick(Landroid/view/View$OnClickListener;)V

    .line 2728
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAbility:Landroid/widget/ImageButton;

    const/16 v11, 0x8

    invoke-virtual {v0, v11}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 2729
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto/16 :goto_288b

    :cond_22d8
    const/16 v11, 0x8

    const/16 v0, 0x34

    if-ne v8, v0, :cond_2512

    .line 2733
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRemoveColorsTolerances(Z)Ljava/util/ArrayList;

    move-result-object v15

    .line 2734
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0, v14}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRemoveColorsTolerances(Z)Ljava/util/ArrayList;

    move-result-object v6

    .line 2736
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isRemoveColorEnabled()Z

    move-result v7

    .line 2737
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getRemoveColorBlur()I

    move-result v20

    .line 2739
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    invoke-virtual {v0}, Landroid/app/Activity;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v0

    const v2, 0x7f0d0073

    invoke-virtual {v0, v2, v9}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Landroid/widget/LinearLayout;

    .line 2740
    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v0, 0x7f0a00e6

    .line 2741
    invoke-virtual {v5, v0}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    const v2, 0x7f0a00e5

    .line 2742
    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/ImageButton;

    .line 2743
    sget v3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 2744
    sget v3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 2746
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2747
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v4, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v7, :cond_234e

    move v9, v14

    goto :goto_234f

    :cond_234e
    move v9, v11

    .line 2749
    :goto_234f
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v9, 0x1

    .line 2750
    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2751
    invoke-virtual {v4, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move-object v9, v4

    .line 2752
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$138;

    invoke-direct {v13, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$138;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v4, v12, v7, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 2760
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x23

    invoke-virtual {v1, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v13

    const/16 v11, 0x23

    invoke-virtual {v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    invoke-direct {v12, v13, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2761
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 2762
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2763
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2764
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/16 v11, 0x11

    .line 2765
    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 2767
    new-instance v12, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v13, 0x32

    invoke-virtual {v1, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v14

    invoke-virtual {v1, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    invoke-direct {v12, v14, v11}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2768
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    .line 2769
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2770
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 2771
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/16 v11, 0x11

    .line 2772
    iput v11, v12, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 2774
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    const/4 v14, 0x0

    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v14, v16

    check-cast v14, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    iget v14, v14, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->c:I

    invoke-direct {v11, v12, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;-><init>(Landroid/content/Context;I)V

    .line 2776
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$139;

    invoke-direct {v12, v1, v3, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$139;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Landroid/widget/LinearLayout;)V

    invoke-virtual {v2, v12}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object v2, v0

    .line 2785
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$140;

    move-object/from16 v88, v9

    move-object v9, v2

    move-object v2, v11

    move-object/from16 v11, v88

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$140;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;Landroid/widget/LinearLayout;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Landroid/widget/LinearLayout;)V

    invoke-virtual {v9, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 2795
    new-instance v42, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v43

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v9, 0x7f11017c

    invoke-virtual {v0, v9}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v44

    const/4 v14, 0x0

    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->t:I

    const/16 v9, 0xa

    div-int/lit8 v46, v0, 0xa

    const/16 v47, 0x3

    const/16 v45, 0x1

    invoke-direct/range {v42 .. v47}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object v0, v4

    move-object/from16 v12, v42

    move-object v4, v2

    .line 2796
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move/from16 v85, v9

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-virtual {v6, v14}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    move-object/from16 v13, v16

    check-cast v13, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;

    iget v13, v13, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent$ColorTolerance;->t:I

    div-int/lit8 v13, v13, 0xa

    invoke-static {v13}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/uniformScale;->removeColorToleranceInverse(I)I

    move-result v13

    const/16 v10, 0x64

    invoke-direct {v2, v9, v14, v10, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2797
    new-instance v16, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v17

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v10, 0x7f110178

    invoke-virtual {v9, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v18

    const/16 v19, 0x1

    const/16 v21, 0x3

    invoke-direct/range {v16 .. v21}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v10, v16

    move/from16 v9, v20

    .line 2798
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    move-object/from16 v16, v15

    const/16 v8, 0x14

    const/4 v15, 0x0

    invoke-direct {v13, v14, v15, v8, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    move v14, v7

    move-object v7, v5

    move-object v5, v3

    move-object v3, v6

    move-object v6, v0

    .line 2800
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;

    move/from16 v20, v15

    const/16 v15, 0xb4

    invoke-direct/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$141;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Ljava/util/ArrayList;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;Landroid/widget/LinearLayout;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Landroid/widget/LinearLayout;)V

    move-object/from16 v88, v7

    move-object v7, v0

    move-object v0, v5

    move-object/from16 v5, v88

    move-object/from16 v88, v6

    move-object v6, v2

    move-object v2, v4

    move-object/from16 v4, v88

    invoke-virtual {v2, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;->setListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools$OnRemoveColorToolsAction;)V

    .line 2857
    invoke-static/range {v20 .. v20}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v7

    invoke-virtual {v6, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->toggleBubble(Ljava/lang/Boolean;)V

    .line 2858
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$142;

    invoke-direct {v7, v1, v12, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$142;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/removeColorTools;Ljava/util/ArrayList;)V

    invoke-virtual {v6, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2870
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$143;

    invoke-direct {v3, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$143;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v13, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2879
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v7, -0x2

    invoke-direct {v3, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 2880
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {v8, v7, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v7, 0x4

    .line 2881
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v7

    invoke-direct {v1, v8, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->setLParamMarginHor(Landroid/widget/LinearLayout$LayoutParams;I)V

    const/16 v7, 0x8

    .line 2882
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v15

    invoke-direct {v1, v8, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->setLParamMarginVer(Landroid/widget/LinearLayout$LayoutParams;I)V

    .line 2883
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v15

    invoke-direct {v1, v3, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->setLParamMarginHor(Landroid/widget/LinearLayout$LayoutParams;I)V

    const/4 v7, 0x3

    .line 2884
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v15

    invoke-direct {v1, v3, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->setLParamMarginVer(Landroid/widget/LinearLayout$LayoutParams;I)V

    .line 2885
    new-instance v15, Landroid/widget/LinearLayout;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v15, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 2886
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    move/from16 v20, v9

    const v9, 0x7f08010c

    invoke-static {v7, v9}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v7

    invoke-virtual {v15, v7}, Landroid/widget/LinearLayout;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 2887
    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2888
    invoke-virtual {v11, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2889
    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2890
    invoke-virtual {v15, v11, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2891
    invoke-virtual {v0, v15, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2892
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2893
    invoke-virtual {v0, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2894
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2895
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2896
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2899
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$144;

    move-object/from16 v2, v16

    move/from16 v9, v20

    invoke-direct {v0, v1, v14, v9, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$144;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZILjava/util/ArrayList;)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    move/from16 v8, p1

    goto/16 :goto_288d

    :cond_2512
    const/16 v85, 0xa

    const/16 v0, 0x23

    move/from16 v8, p1

    if-ne v8, v0, :cond_259d

    .line 2907
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->isColorOverlayEnabled()Z

    move-result v2

    .line 2908
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getColorOverlayColor()I

    move-result v4

    .line 2909
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getColorOverlayFillType()I

    move-result v3

    .line 2910
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getColorOverlayGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v14

    .line 2911
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v0, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v2, :cond_2549

    const/4 v5, 0x0

    goto :goto_254b

    :cond_2549
    const/16 v5, 0x8

    .line 2912
    :goto_254b
    invoke-virtual {v0, v5}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v10, 0x1

    .line 2913
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2915
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    const/4 v11, 0x1

    move v12, v3

    move v13, v4

    invoke-direct/range {v9 .. v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 2917
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$145;

    invoke-direct {v7, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$145;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v5, v6, v2, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 2925
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$146;

    invoke-direct {v6, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$146;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v9, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 2933
    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2934
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v6, -0x1

    const/4 v13, -0x2

    invoke-direct {v5, v6, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v10, 0x7

    .line 2935
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v6

    iput v6, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 2936
    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v0, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 2937
    invoke-virtual {v0, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 2938
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$147;

    move-object v5, v14

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$147;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto/16 :goto_288d

    :cond_259d
    const/4 v10, 0x7

    const/16 v0, 0x1b

    if-ne v8, v0, :cond_270f

    .line 2946
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShadowEnabled()Z

    move-result v7

    .line 2947
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShadowColor()I

    move-result v15

    .line 2948
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShadow_radius()I

    move-result v46

    .line 2949
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShadow_dx()I

    move-result v4

    .line 2950
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getShadow_dy()I

    move-result v5

    .line 2952
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v7, :cond_25d9

    const/4 v3, 0x0

    goto :goto_25db

    :cond_25d9
    const/16 v3, 0x8

    .line 2953
    :goto_25db
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v14, 0x1

    .line 2954
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 2955
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    sget v14, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const/16 v16, 0x0

    const/4 v13, 0x0

    move-object v11, v6

    invoke-direct/range {v11 .. v16}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 2957
    new-instance v42, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v43

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f110164

    invoke-virtual {v0, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v44

    const/16 v45, 0x1

    const/16 v47, 0x3

    invoke-direct/range {v42 .. v47}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v9, v46

    .line 2958
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/16 v13, 0x19

    const/4 v14, 0x0

    invoke-direct {v3, v0, v14, v13, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2959
    new-instance v53, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v54

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v11, 0x7f11016f

    invoke-virtual {v0, v11}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v55

    const/16 v56, 0x1

    const/16 v58, 0x3

    move/from16 v57, v4

    invoke-direct/range {v53 .. v58}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v13, v53

    move/from16 v11, v57

    .line 2960
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/16 v14, 0x46

    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v10

    neg-int v10, v10

    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v12

    invoke-direct {v4, v0, v10, v12, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2961
    new-instance v53, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v54

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v10, 0x7f110170

    invoke-virtual {v0, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v55

    move/from16 v57, v5

    invoke-direct/range {v53 .. v58}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v10, v57

    .line 2962
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v12

    neg-int v12, v12

    move-object/from16 v16, v2

    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v2

    invoke-direct {v5, v0, v12, v2, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 2964
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    move-object v2, v0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$148;

    move-object v14, v2

    move-object/from16 v2, v16

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$148;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;)V

    move-object v1, v0

    move-object v0, v5

    move-object v5, v6

    invoke-direct {v12, v14, v7, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    move-object v1, v3

    move-object v3, v4

    move-object v4, v0

    .line 2973
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$149;

    move-object v14, v1

    move-object v2, v12

    move-object/from16 v12, v16

    move-object/from16 v6, v42

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$149;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v1, v0

    move-object v0, v4

    move-object v4, v3

    invoke-virtual {v14, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    move-object v4, v0

    .line 2983
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$150;

    move-object v1, v14

    move-object v14, v3

    move-object v3, v1

    move-object/from16 v1, p0

    move-object v6, v13

    move-object/from16 v13, v42

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$150;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v14, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 2994
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$151;

    move/from16 v16, v7

    move-object v7, v4

    move-object v4, v14

    move-object v14, v6

    move-object/from16 v6, v53

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$151;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v6, v5

    invoke-virtual {v7, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 3007
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$152;

    move-object v5, v7

    move-object/from16 v7, v53

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$152;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    move-object/from16 v88, v5

    move-object v5, v0

    move-object/from16 v0, v88

    invoke-virtual {v6, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 3013
    invoke-virtual {v12, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3014
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3015
    invoke-virtual {v12, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3016
    invoke-virtual {v12, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3017
    invoke-virtual {v12, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3018
    invoke-virtual {v12, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3019
    invoke-virtual {v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3021
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3022
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v0, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3024
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v12, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3025
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;

    move v3, v9

    move v5, v10

    move v4, v11

    move v6, v15

    move/from16 v2, v16

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$153;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZIIII)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto/16 :goto_288d

    :cond_270f
    const/16 v0, 0x3e

    if-ne v8, v0, :cond_288d

    .line 3034
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getInnerShadowEnabled()Z

    move-result v7

    .line 3035
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getInnerShadowColor()I

    move-result v6

    .line 3036
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getInnerShadow_radius()I

    move-result v3

    .line 3037
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getInnerShadow_dx()I

    move-result v4

    .line 3038
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->getInnerShadow_dy()I

    move-result v5

    .line 3040
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-direct {v2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v7, :cond_274a

    const/4 v0, 0x0

    goto :goto_274c

    :cond_274a
    const/16 v0, 0x8

    .line 3041
    :goto_274c
    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v14, 0x1

    .line 3042
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3043
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    sget v12, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const/4 v14, 0x0

    const/4 v11, 0x0

    move v13, v6

    invoke-direct/range {v9 .. v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    move-object v6, v9

    move v15, v13

    .line 3045
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f110164

    invoke-virtual {v0, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x1

    const/4 v14, 0x3

    move v13, v3

    invoke-direct/range {v9 .. v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v16, v9

    move v0, v13

    .line 3046
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    const/16 v13, 0x19

    const/4 v14, 0x0

    invoke-direct {v3, v9, v14, v13, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 3047
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f11016f

    invoke-virtual {v11, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/4 v12, 0x1

    const/4 v14, 0x3

    move v13, v4

    invoke-direct/range {v9 .. v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v18, v9

    .line 3048
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    const/16 v14, 0x46

    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    neg-int v11, v11

    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v12

    invoke-direct {v9, v10, v11, v12, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    move-object v10, v9

    .line 3049
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v13, 0x7f110170

    invoke-virtual {v12, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    move-object v13, v10

    move-object v10, v11

    move-object v11, v12

    const/4 v12, 0x1

    const/4 v14, 0x3

    move-object/from16 v88, v13

    move v13, v5

    move-object/from16 v5, v88

    invoke-direct/range {v9 .. v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object v10, v5

    .line 3050
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v11, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v11}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    const/16 v14, 0x46

    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v12

    neg-int v12, v12

    move/from16 v19, v0

    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v0

    invoke-direct {v5, v11, v12, v0, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 3052
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$154;

    move-object/from16 v88, v10

    move v10, v4

    move-object/from16 v4, v88

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$154;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;)V

    move-object v1, v0

    move-object v14, v2

    move-object v0, v5

    move-object v5, v6

    invoke-direct {v11, v12, v7, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    move-object v1, v3

    move-object v3, v4

    move-object v4, v0

    .line 3061
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$155;

    move-object v2, v11

    move-object/from16 v6, v16

    move-object v11, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$155;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v1, v0

    move-object v0, v4

    move-object v12, v6

    move-object v4, v3

    invoke-virtual {v11, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    move-object v4, v0

    .line 3071
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$156;

    move-object v1, v11

    move-object v11, v3

    move-object v3, v1

    move-object/from16 v1, p0

    move-object/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$156;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v11, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 3082
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$157;

    move-object v1, v11

    move-object v11, v4

    move-object v4, v1

    move-object/from16 v1, p0

    move-object v6, v9

    move-object/from16 v9, v18

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$157;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v1, v0

    move-object v0, v6

    move-object v6, v5

    invoke-virtual {v11, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    move-object v1, v0

    .line 3095
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$158;

    move-object v5, v11

    move-object v11, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$158;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    move-object/from16 v88, v5

    move-object v5, v0

    move-object/from16 v0, v88

    invoke-virtual {v6, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 3101
    invoke-virtual {v14, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3102
    invoke-virtual {v14, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3103
    invoke-virtual {v14, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3104
    invoke-virtual {v14, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3105
    invoke-virtual {v14, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3106
    invoke-virtual {v14, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3107
    invoke-virtual {v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3109
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3110
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3112
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v14, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3113
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$159;

    move v2, v7

    move v4, v10

    move v5, v13

    move v6, v15

    move/from16 v3, v19

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$159;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZIIII)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    goto :goto_288d

    :cond_288a
    :goto_288a
    move v8, v9

    :goto_288b
    const/16 v85, 0xa

    .line 3122
    :cond_288d
    :goto_288d
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    if-eqz v0, :cond_45fe

    const/4 v7, 0x5

    if-ne v8, v7, :cond_28f7

    .line 3124
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    iget v6, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    .line 3125
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v3, -0xb4

    const/16 v4, 0xb4

    invoke-direct {v0, v2, v3, v4, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 3126
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda18;

    invoke-direct {v3, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda18;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setRotationListener(Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleRotate;)V

    .line 3127
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f11015f

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v7, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 3128
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$160;

    invoke-direct {v3, v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$160;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 3137
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$161;

    invoke-direct {v3, v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$161;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;I)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 3144
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 3145
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$162;

    invoke-direct {v4, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$162;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3151
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3152
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_28f7
    const/16 v0, 0x24

    if-ne v8, v0, :cond_2a6f

    .line 3157
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v0

    .line 3158
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v2

    .line 3160
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;-><init>(Landroid/content/Context;)V

    .line 3162
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v4, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3163
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x32

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v6

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3164
    new-instance v6, Landroid/widget/ImageButton;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3165
    new-instance v7, Landroid/widget/ImageButton;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3166
    new-instance v8, Landroid/widget/ImageButton;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3167
    new-instance v9, Landroid/widget/ImageButton;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3168
    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    const v11, 0x7f08022d

    invoke-static {v10, v11}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3169
    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10, v11}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3170
    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10, v11}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3171
    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-static {v10, v11}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3172
    sget v10, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v6, v10}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3173
    sget v10, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v7, v10}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3174
    sget v10, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v8, v10}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3175
    sget v10, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3177
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f08014a

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v6, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3178
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f080159

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v7, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3179
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f080170

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v8, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3180
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v10

    const v11, 0x7f080132

    invoke-virtual {v10, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v10

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3181
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v13, 0x7f11016d

    invoke-virtual {v10, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v13

    const/4 v10, 0x3

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v15

    const/16 v16, 0x5

    const/4 v14, 0x1

    invoke-direct/range {v11 .. v16}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 3182
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    move/from16 v14, v85

    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v14

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v10

    const/4 v15, 0x1

    invoke-direct {v12, v13, v15, v14, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 3183
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$163;

    invoke-direct {v10, v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$163;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v12, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 3192
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$164;

    invoke-direct {v10, v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$164;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v6, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3198
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$165;

    invoke-direct {v10, v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$165;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v7, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3204
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$166;

    invoke-direct {v10, v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$166;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v8, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3210
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$167;

    invoke-direct {v10, v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$167;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v9, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v10, 0x5

    .line 3217
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v13

    iput v13, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 3218
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/16 v15, 0x11

    .line 3219
    iput v15, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/4 v10, 0x7

    .line 3220
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v10

    iput v10, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3221
    invoke-virtual {v3, v6, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3222
    invoke-virtual {v3, v7, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3223
    invoke-virtual {v3, v8, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3224
    invoke-virtual {v3, v9, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3225
    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3226
    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3227
    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3228
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$168;

    invoke-direct {v3, v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$168;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;FF)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_2a6f
    const v11, 0x7f08022d

    const/16 v0, 0x25

    if-ne v8, v0, :cond_2c13

    .line 3239
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v0

    .line 3240
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v2

    .line 3242
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;-><init>(Landroid/content/Context;)V

    .line 3243
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;-><init>(Landroid/content/Context;)V

    .line 3244
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v5, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3245
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x32

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v7

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3246
    new-instance v7, Landroid/widget/ImageButton;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3247
    new-instance v8, Landroid/widget/ImageButton;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3248
    new-instance v9, Landroid/widget/ImageButton;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3249
    new-instance v10, Landroid/widget/ImageButton;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v10, v12}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3250
    new-instance v12, Landroid/widget/ImageButton;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3251
    new-instance v13, Landroid/widget/ImageButton;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v13, v14}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3252
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-virtual {v14, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v7, v14}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3253
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-virtual {v14, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v9, v14}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3254
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-virtual {v14, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v10, v14}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3255
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-virtual {v14, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v13, v14}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3256
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-virtual {v14, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v14

    invoke-virtual {v8, v14}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3257
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v14

    invoke-virtual {v14, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v12, v11}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3258
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v7, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3259
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v9, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3260
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v10, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3261
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v13, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3262
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v8, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3263
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v12, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3265
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v14, 0x7f080099

    invoke-virtual {v11, v14}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v7, v11}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3266
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v14, 0x7f08009b

    invoke-virtual {v11, v14}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3267
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v14, 0x7f08009c

    invoke-virtual {v11, v14}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3268
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v14, 0x7f080095

    invoke-virtual {v11, v14}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v13, v11}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3269
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v14, 0x7f080097

    invoke-virtual {v11, v14}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3270
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v14, 0x7f08009d

    invoke-virtual {v11, v14}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v12, v11}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3272
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$169;

    invoke-direct {v11, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$169;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v7, v11}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3278
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$170;

    invoke-direct {v11, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$170;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v8, v11}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3284
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$171;

    invoke-direct {v11, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$171;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v9, v11}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3290
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$172;

    invoke-direct {v11, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$172;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v10, v11}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3296
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$173;

    invoke-direct {v11, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$173;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v12, v11}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3302
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$174;

    invoke-direct {v11, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$174;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v13, v11}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/4 v11, 0x5

    .line 3309
    invoke-virtual {v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v14

    iput v14, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 3310
    invoke-virtual {v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    iput v11, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/16 v15, 0x11

    .line 3311
    iput v15, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/4 v11, 0x7

    .line 3312
    invoke-virtual {v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    iput v11, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3313
    invoke-virtual {v3, v7, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3314
    invoke-virtual {v3, v8, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3315
    invoke-virtual {v3, v9, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3316
    invoke-virtual {v4, v10, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3317
    invoke-virtual {v4, v12, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3318
    invoke-virtual {v4, v13, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3320
    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3321
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3322
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$175;

    invoke-direct {v3, v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$175;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;FF)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_2c13
    const/16 v0, 0x9

    if-ne v8, v0, :cond_2d21

    .line 3332
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextJustify()Z

    move-result v0

    .line 3333
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextAlign()I

    move-result v2

    .line 3334
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;-><init>(Landroid/content/Context;)V

    .line 3335
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v4, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3336
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x32

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v6

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v7

    invoke-direct {v5, v6, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3337
    new-instance v6, Landroid/widget/ImageButton;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v6, v7}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3338
    new-instance v7, Landroid/widget/ImageButton;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3339
    new-instance v8, Landroid/widget/ImageButton;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3340
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3341
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3342
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    invoke-virtual {v9, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3343
    sget v9, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v6, v9}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3344
    sget v9, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v7, v9}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3345
    sget v9, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v8, v9}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3346
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f08012c

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v6, v9}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3347
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f08012d

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v8, v9}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3348
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v9

    const v10, 0x7f08012b

    invoke-virtual {v9, v10}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3349
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$176;

    invoke-direct {v11, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$176;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-direct {v9, v10, v0, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    const v10, 0x7f110138

    .line 3355
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->setToggleLabel(Ljava/lang/String;)V

    .line 3356
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$177;

    invoke-direct {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$177;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v6, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3362
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$178;

    invoke-direct {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$178;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v7, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3368
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$179;

    invoke-direct {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$179;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v8, v10}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const/16 v14, 0xa

    .line 3374
    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 3375
    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v10

    iput v10, v5, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/16 v15, 0x11

    .line 3376
    iput v15, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 3377
    invoke-virtual {v3, v6, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3378
    invoke-virtual {v3, v7, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3379
    invoke-virtual {v3, v8, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3380
    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3381
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3382
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$180;

    invoke-direct {v3, v1, v2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$180;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;IZ)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_2d21
    const/4 v0, 0x6

    if-ne v8, v0, :cond_2dbf

    .line 3393
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextSize()F

    move-result v0

    float-to-int v6, v0

    .line 3395
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    sget v3, Lcom/imaginstudio/imagetools/pixellab/appDefault;->minTextSizePx:I

    sget v4, Lcom/imaginstudio/imagetools/pixellab/appDefault;->maxTextSizePx:I

    invoke-static {v4, v6}, Ljava/lang/Math;->max(II)I

    move-result v4

    invoke-direct {v0, v2, v3, v4, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 3396
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f1100d8

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v7, 0x3

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 3397
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v3

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda19;

    invoke-direct {v4, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda19;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setResizeListener(Lcom/imaginstudio/imagetools/pixellab/AbstractComponent$OnHandleResize;)V

    .line 3398
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$181;

    invoke-direct {v3, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$181;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 3408
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3409
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3410
    new-instance v0, Landroid/widget/ImageButton;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3411
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3412
    sget v2, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3413
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f080144

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3414
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x32

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v2

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v3

    invoke-direct {v0, v2, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v7, 0x5

    .line 3415
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v2

    iput v2, v0, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    const/16 v15, 0x11

    .line 3416
    iput v15, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 3417
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$182;

    invoke-direct {v0, v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$182;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;I)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_2dbf
    const/16 v0, 0x56

    if-ne v8, v0, :cond_2e61

    .line 3426
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getInPaddingLeft()I

    move-result v0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pxToDp(I)F

    move-result v0

    float-to-int v3, v0

    .line 3427
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getInPaddingRight()I

    move-result v0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->pxToDp(I)F

    move-result v0

    float-to-int v8, v0

    .line 3429
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f110172

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v7, 0x3

    move v6, v3

    move-object v3, v0

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object v10, v2

    move v3, v6

    .line 3430
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/16 v4, -0x14

    const/16 v14, 0x64

    invoke-direct {v2, v0, v4, v14, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 3431
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v6, 0x7f110173

    invoke-virtual {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x1

    const/4 v9, 0x3

    invoke-direct/range {v4 .. v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object v6, v4

    move v5, v8

    .line 3432
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/16 v7, -0x14

    const/16 v14, 0x64

    invoke-direct {v4, v0, v7, v14, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 3435
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$183;

    invoke-direct {v0, v1, v10, v2, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$183;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 3444
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$184;

    invoke-direct {v0, v1, v6, v2, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$184;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v4, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 3454
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$185;

    invoke-direct {v0, v1, v4, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$185;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->setResetAbility(Landroid/view/View$OnClickListener;)V

    .line 3461
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$186;

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$186;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;ILcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;I)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 3468
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3469
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3470
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3471
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_2e61
    const/16 v0, 0x31

    if-ne v8, v0, :cond_2eab

    .line 3475
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextureScale()I

    move-result v7

    .line 3476
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isTextureMaintainAspect()Z

    move-result v6

    .line 3477
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextureSrc()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    move-result-object v5

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$187;

    invoke-direct {v8, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$187;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    const/4 v4, 0x1

    invoke-direct/range {v2 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;-><init>(Landroid/content/Context;ZLcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZILcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector$textureSelectorInterface;)V

    .line 3488
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$188;

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$188;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->setNewTextureOnClick(Landroid/view/View$OnClickListener;)V

    .line 3494
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$189;

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$189;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;)V

    invoke-virtual {v2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textureSelector;->setDeleteTextureOnClick(Landroid/view/View$OnClickListener;)V

    .line 3501
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAbility:Landroid/widget/ImageButton;

    const/16 v3, 0x8

    invoke-virtual {v0, v3}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 3502
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_2eab
    const/16 v10, 0x32

    if-ne v8, v10, :cond_2f2e

    .line 3505
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextOpacity()I

    move-result v6

    .line 3506
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isTextOpacityShadowInclude()Z

    move-result v0

    .line 3507
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f1100cc

    invoke-virtual {v4, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v7, 0x2

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 3508
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const/4 v13, 0x0

    const/16 v14, 0x64

    invoke-direct {v3, v4, v13, v14, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 3509
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f11015e

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v9

    const/4 v11, 0x0

    const/4 v12, 0x3

    const/4 v10, 0x0

    invoke-direct/range {v7 .. v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 3510
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$190;

    invoke-direct {v8, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$190;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-direct {v4, v5, v0, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3516
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$191;

    invoke-direct {v5, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$191;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v3, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 3525
    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3526
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3527
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3528
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3529
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$192;

    invoke-direct {v2, v1, v6, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$192;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;IZ)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_2f2e
    const/4 v0, 0x4

    if-ne v8, v0, :cond_2fc7

    .line 3538
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getFill_type()I

    move-result v5

    .line 3539
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getColors()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v0

    .line 3540
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;->getLastAttr()Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;

    move-result-object v2

    if-eqz v2, :cond_2f4c

    .line 3543
    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/controls/functions/interval;->getColor()I

    move-result v2

    goto :goto_2f4f

    :cond_2f4c
    const v2, -0x777778

    :goto_2f4f
    move v6, v2

    .line 3545
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v7

    .line 3547
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/4 v4, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 3549
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v8, 0x7f1101af

    invoke-virtual {v6, v8}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v6

    invoke-direct {v3, v4, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 3551
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v4, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v10, 0x5

    .line 3552
    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v6

    iput v6, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    const/4 v14, 0x1

    .line 3553
    iput v14, v4, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 3555
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v6, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;-><init>(Landroid/content/Context;)V

    .line 3557
    invoke-virtual {v6, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setShowBackground(Z)V

    .line 3559
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getScroller()Landroid/widget/ScrollView;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setParentTouchInterceptor(Landroid/widget/ScrollView;)V

    .line 3561
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v8

    invoke-virtual {v8}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->returnText()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateText(Ljava/lang/String;)V

    .line 3563
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$193;

    invoke-direct {v8, v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$193;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    invoke-virtual {v2, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 3574
    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v8, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3575
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3576
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3577
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$194;

    invoke-direct {v2, v1, v5, v0, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$194;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ILcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_2fc7
    const/4 v10, 0x7

    if-ne v8, v10, :cond_3234

    .line 3589
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBackground_enabled()Z

    move-result v9

    .line 3590
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBackground_usedType()I

    move-result v3

    .line 3591
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBackground_color()I

    move-result v4

    .line 3592
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBackground_usedGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v5

    .line 3593
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBackground_addHorizontalL()F

    move-result v10

    .line 3594
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBackground_addHorizontalR()F

    move-result v11

    .line 3595
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBackground_addVerticalT()F

    move-result v12

    .line 3596
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBackground_addVerticalB()F

    move-result v13

    .line 3597
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBackground_border_radius()I

    move-result v18

    .line 3598
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v9, :cond_3021

    const/4 v2, 0x0

    goto :goto_3023

    :cond_3021
    const/16 v2, 0x8

    .line 3599
    :goto_3023
    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v14, 0x1

    .line 3600
    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 3602
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    move-object v7, v5

    move v5, v3

    move-object v3, v6

    move v6, v4

    const/4 v4, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    move-object v3, v2

    move/from16 v20, v5

    move/from16 v21, v6

    move-object/from16 v22, v7

    .line 3604
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v2

    int-to-float v2, v2

    const/high16 v4, 0x3f000000    # 0.5f

    mul-float/2addr v2, v4

    float-to-double v4, v2

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v2, v4

    .line 3605
    sget-object v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v4

    int-to-float v4, v4

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v4, v5

    float-to-double v4, v4

    invoke-static {v4, v5}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v4

    double-to-int v4, v4

    .line 3606
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v5

    iget v5, v5, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v5, v5

    const/high16 v6, 0x3f400000    # 0.75f

    mul-float/2addr v5, v6

    float-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v5

    double-to-int v5, v5

    .line 3607
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v6

    iget v6, v6, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v6, v6

    const/high16 v7, 0x3f400000    # 0.75f

    mul-float/2addr v6, v7

    float-to-double v6, v6

    invoke-static {v6, v7}, Ljava/lang/Math;->ceil(D)D

    move-result-wide v6

    double-to-int v6, v6

    .line 3609
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v26

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v14, 0x7f110172

    invoke-virtual {v7, v14}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v27

    float-to-int v7, v10

    const/16 v30, 0x3

    const/16 v28, 0x1

    move/from16 v29, v7

    move-object/from16 v25, v8

    invoke-direct/range {v25 .. v30}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 3610
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    neg-int v5, v5

    invoke-direct {v8, v14, v5, v2, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 3611
    new-instance v26, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v27

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v14, 0x7f110173

    invoke-virtual {v7, v14}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v28

    float-to-int v7, v11

    const/16 v31, 0x3

    const/16 v29, 0x1

    move/from16 v30, v7

    invoke-direct/range {v26 .. v31}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 3612
    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v15, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v15}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-direct {v14, v15, v5, v2, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 3613
    new-instance v27, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v28

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f110174

    invoke-virtual {v2, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v29

    float-to-int v2, v12

    const/16 v32, 0x3

    const/16 v30, 0x1

    move/from16 v31, v2

    invoke-direct/range {v27 .. v32}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 3614
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    neg-int v6, v6

    invoke-direct {v5, v7, v6, v4, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 3615
    new-instance v34, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v35

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v7, 0x7f110171

    invoke-virtual {v2, v7}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v36

    float-to-int v2, v13

    const/16 v39, 0x3

    const/16 v37, 0x1

    move/from16 v38, v2

    invoke-direct/range {v34 .. v39}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 3616
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v15, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v15}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    invoke-direct {v7, v15, v6, v4, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    move-object v4, v14

    .line 3617
    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v15

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v6, 0x7f110176

    invoke-virtual {v2, v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v16

    const/16 v17, 0x1

    const/16 v19, 0x3

    invoke-direct/range {v14 .. v19}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object v6, v5

    move-object v15, v14

    move/from16 v14, v18

    move-object v5, v4

    move-object v4, v8

    .line 3618
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    move-object/from16 p1, v0

    const/16 v0, 0x32

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v0

    move-object/from16 v16, v3

    const/4 v3, 0x0

    invoke-direct {v8, v2, v3, v0, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 3620
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    move-object v3, v0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$195;

    move/from16 v17, v10

    move-object v10, v2

    move-object/from16 v2, p1

    move/from16 p1, v11

    move-object v11, v3

    move-object/from16 v3, v16

    invoke-direct/range {v0 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$195;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-direct {v10, v11, v9, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3635
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$196;

    move-object v1, v10

    move-object v10, v2

    move-object v2, v1

    move-object/from16 v1, p0

    move-object v11, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object/from16 v8, v25

    invoke-direct/range {v0 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$196;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v8, v7

    move-object v7, v6

    move-object v6, v5

    move-object v5, v4

    invoke-virtual {v11, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 3651
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$197;

    move/from16 v16, v9

    move-object v4, v11

    move-object/from16 v11, v25

    move-object v9, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v8

    move-object/from16 v8, v26

    invoke-direct/range {v0 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$197;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v8, v7

    move-object v7, v6

    move-object v6, v5

    invoke-virtual {v9, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 3668
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$198;

    move-object v5, v9

    move/from16 v18, v12

    move-object/from16 v9, v26

    move-object v12, v6

    move-object v6, v7

    move-object v7, v8

    move-object/from16 v8, v27

    invoke-direct/range {v0 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$198;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v8, v7

    move-object v7, v6

    invoke-virtual {v12, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 3685
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$199;

    move-object v6, v12

    move/from16 v19, v13

    move-object/from16 v12, v27

    move-object v13, v7

    move-object v7, v8

    move-object/from16 v8, v34

    invoke-direct/range {v0 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$199;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v13, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 3702
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$200;

    move-object v8, v15

    move-object v15, v7

    move-object v7, v13

    move-object/from16 v13, v34

    invoke-direct/range {v0 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$200;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v1, v0

    move-object v0, v8

    move-object v8, v3

    invoke-virtual {v15, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    move-object v1, v0

    .line 3719
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$201;

    move-object v3, v4

    move-object v4, v5

    move-object v5, v6

    move-object v6, v7

    move-object v7, v15

    move-object v15, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$201;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    move-object/from16 v88, v3

    move-object v3, v0

    move-object v0, v7

    move-object v7, v6

    move-object v6, v5

    move-object v5, v4

    move-object/from16 v4, v88

    invoke-virtual {v8, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 3733
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3734
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3735
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3736
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3737
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3738
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3739
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3740
    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3741
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3742
    invoke-virtual {v10, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3743
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3744
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3745
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v0, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3747
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3748
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$202;

    move/from16 v7, p1

    move v10, v14

    move/from16 v2, v16

    move/from16 v6, v17

    move/from16 v8, v18

    move/from16 v9, v19

    move/from16 v3, v20

    move/from16 v4, v21

    move-object/from16 v5, v22

    invoke-direct/range {v0 .. v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$202;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;FFFFI)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_3234
    const/16 v0, 0x12

    if-ne v8, v0, :cond_33f6

    .line 3762
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getBolds()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v0

    .line 3763
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getItalics()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v2

    .line 3764
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getUnders()Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;

    move-result-object v3

    .line 3766
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;-><init>(Landroid/content/Context;)V

    .line 3767
    new-instance v5, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v5, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3768
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x32

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v7

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v8

    invoke-direct {v6, v7, v8}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3769
    new-instance v7, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, 0x1

    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v8

    const/16 v9, 0x28

    invoke-virtual {v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v9

    invoke-direct {v7, v8, v9}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3770
    iput v14, v6, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 3771
    new-instance v8, Landroid/widget/ImageButton;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v8, v9}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3772
    new-instance v9, Landroid/widget/ImageButton;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    invoke-direct {v9, v10}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3773
    new-instance v10, Landroid/widget/ImageButton;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v10, v12}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3774
    new-instance v12, Landroid/widget/ImageButton;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v12, v13}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 3775
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v8, v13}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3776
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v9, v13}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3777
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v13

    invoke-virtual {v10, v13}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3778
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v13

    invoke-virtual {v13, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v12, v11}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3779
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v8, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3780
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v9, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3781
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v10, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3782
    sget v11, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v12, v11}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 3783
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v13, 0x7f080249

    invoke-virtual {v11, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v8, v11}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3784
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v13, 0x7f08024d

    invoke-virtual {v11, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v9, v11}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3785
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v13, 0x7f080251

    invoke-virtual {v11, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3786
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v11

    const v13, 0x7f08024b

    invoke-virtual {v11, v13}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v11

    invoke-virtual {v12, v11}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 3787
    new-instance v11, Landroid/view/View;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v11, v13}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3788
    const-string v13, "#FFD8D8D8"

    invoke-static {v13}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v13

    invoke-virtual {v11, v13}, Landroid/view/View;->setBackgroundColor(I)V

    .line 3790
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    iget-object v15, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move-object/from16 p1, v0

    const v0, 0x7f1101af

    invoke-virtual {v15, v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {v13, v14, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 3792
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v14, -0x2

    invoke-direct {v0, v14, v14}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v14, 0x5

    .line 3793
    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v15

    iput v15, v0, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    const/4 v14, 0x1

    .line 3794
    iput v14, v0, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 3795
    new-instance v15, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    invoke-direct {v15, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;-><init>(Landroid/content/Context;)V

    const/4 v14, 0x1

    .line 3797
    invoke-virtual {v15, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setShowBackground(Z)V

    .line 3799
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getScroller()Landroid/widget/ScrollView;

    move-result-object v14

    invoke-virtual {v15, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setParentTouchInterceptor(Landroid/widget/ScrollView;)V

    .line 3801
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v14

    invoke-virtual {v14}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->returnText()Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v15, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->updateText(Ljava/lang/String;)V

    .line 3803
    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$203;

    invoke-direct {v14, v1, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$203;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    invoke-virtual {v8, v14}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3809
    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$204;

    invoke-direct {v14, v1, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$204;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    invoke-virtual {v9, v14}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3815
    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$205;

    invoke-direct {v14, v1, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$205;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    invoke-virtual {v10, v14}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 3821
    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$206;

    invoke-direct {v14, v1, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$206;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    invoke-virtual {v12, v14}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    move-object/from16 v16, v2

    const/4 v14, 0x5

    .line 3828
    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v2

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 3829
    invoke-virtual {v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v2

    iput v2, v6, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/4 v2, 0x3

    .line 3830
    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v14

    iput v14, v7, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    .line 3831
    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v2

    iput v2, v7, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/16 v2, 0x10

    .line 3832
    iput v2, v7, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/16 v2, 0x11

    .line 3834
    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    const/4 v2, 0x7

    .line 3835
    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v2

    iput v2, v5, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3837
    invoke-virtual {v4, v8, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3838
    invoke-virtual {v4, v9, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3839
    invoke-virtual {v4, v10, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3840
    invoke-virtual {v4, v11, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3841
    invoke-virtual {v4, v12, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/scrollableLinearLayout;->add(Landroid/view/View;Landroid/widget/LinearLayout$LayoutParams;)V

    .line 3843
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v4, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3844
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3845
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v15, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3848
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$207;

    move-object/from16 v2, p1

    move-object/from16 v4, v16

    invoke-direct {v0, v1, v2, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$207;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;Lcom/imaginstudio/imagetools/pixellab/controls/functions/spansIntervals;)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_33f6
    const/16 v9, 0x28

    const/16 v0, -0x10

    if-ne v8, v0, :cond_3523

    .line 3859
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isBezierMaskEnabled()Z

    move-result v0

    .line 3860
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isBezierMaskIn()Z

    move-result v2

    .line 3862
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v5, v5, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    const/4 v14, 0x1

    invoke-direct {v3, v4, v5, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools$OnBezierToolsAction;Z)V

    .line 3863
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->restoreOptions()V

    .line 3864
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v5

    const/4 v9, 0x0

    invoke-virtual {v4, v5, v9}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->initiateMaskMode(Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;)V

    .line 3865
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bezierPanel:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$208;

    invoke-direct {v5, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$208;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/BezierTools;)V

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel;->setListener(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BezierPanel$OnBezierPanelAction;)V

    .line 3882
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3883
    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const v6, 0x7f0d004d

    invoke-static {v5, v6, v4}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v5, 0x7f0a021f

    .line 3884
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Linfo/hoang8f/android/segmented/SegmentedGroup;

    const v6, 0x7f0a01cc

    .line 3885
    invoke-virtual {v4, v6}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v6

    check-cast v6, Landroid/widget/RadioButton;

    const v7, 0x7f0a0182

    .line 3886
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/RadioButton;

    const/4 v9, 0x0

    const/4 v14, 0x1

    .line 3888
    invoke-virtual {v5, v14, v9}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setLayerType(ILandroid/graphics/Paint;)V

    .line 3889
    const-string v8, "#e91e63"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    const/4 v13, -0x1

    invoke-virtual {v5, v8, v13}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setTintColor(II)V

    .line 3891
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$209;

    invoke-direct {v8, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$209;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v5, v8}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    if-eqz v2, :cond_348a

    .line 3897
    invoke-virtual {v7, v14}, Landroid/widget/RadioButton;->setChecked(Z)V

    goto :goto_348d

    .line 3898
    :cond_348a
    invoke-virtual {v6, v14}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 3900
    :goto_348d
    new-instance v5, Landroid/widget/LinearLayout;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    invoke-direct {v5, v6}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3901
    invoke-virtual {v5, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    if-eqz v0, :cond_349f

    const/4 v6, 0x0

    goto :goto_34a1

    :cond_349f
    const/16 v6, 0x8

    .line 3902
    :goto_34a1
    invoke-virtual {v5, v6}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 3904
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$210;

    invoke-direct {v8, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$210;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v6, v7, v0, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 3912
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v8, 0x7f11013b

    invoke-virtual {v7, v8}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    invoke-virtual {v5, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3913
    invoke-virtual {v5, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3914
    new-instance v4, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v86, 0x1

    invoke-static/range {v86 .. v86}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result v7

    const/4 v13, -0x1

    invoke-direct {v4, v13, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/16 v7, 0xf

    .line 3915
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    const/4 v7, 0x5

    .line 3916
    invoke-virtual {v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v7

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iput v7, v4, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 3917
    new-instance v7, Landroid/view/View;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 3918
    const-string v8, "#d0d0d0"

    invoke-static {v8}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v8

    invoke-virtual {v7, v8}, Landroid/view/View;->setBackgroundColor(I)V

    .line 3919
    invoke-virtual {v5, v7, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3920
    invoke-virtual {v5, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3921
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3922
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3924
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$211;

    invoke-direct {v3, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$211;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->positiveAction:Ljava/lang/Runnable;

    .line 3933
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$212;

    invoke-direct {v3, v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$212;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZZ)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_3523
    const/16 v14, 0xa

    if-ne v8, v14, :cond_35ec

    .line 3943
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getLetterSpacing()I

    move-result v6

    .line 3944
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v3, -0x1e

    const/16 v15, 0x64

    invoke-direct {v0, v2, v3, v15, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 3945
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f1100d9

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v7, 0x3

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 3946
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isSpaceWords()Z

    move-result v3

    .line 3948
    new-instance v4, Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v4, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 3949
    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const v7, 0x7f0d0086

    invoke-static {v5, v7, v4}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v5, 0x7f0a0221

    .line 3950
    invoke-virtual {v4, v5}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Linfo/hoang8f/android/segmented/SegmentedGroup;

    const v7, 0x7f0a02fc

    .line 3951
    invoke-virtual {v4, v7}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Landroid/widget/RadioButton;

    const/4 v10, 0x1

    if-eqz v3, :cond_358b

    .line 3954
    invoke-virtual {v7, v10}, Landroid/widget/RadioButton;->setChecked(Z)V

    :cond_358b
    const/4 v9, 0x0

    .line 3957
    invoke-virtual {v5, v10, v9}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setLayerType(ILandroid/graphics/Paint;)V

    .line 3958
    const-string v3, "#e91e63"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    const/4 v13, -0x1

    invoke-virtual {v5, v3, v13}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setTintColor(II)V

    .line 3960
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$213;

    invoke-direct {v3, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$213;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v5, v3}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    .line 3971
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v3

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getCurve()I

    move-result v3

    if-eqz v3, :cond_35ad

    move v12, v14

    goto :goto_35ae

    :cond_35ad
    const/4 v12, 0x1

    :goto_35ae
    invoke-virtual {v0, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setStep(I)V

    const/4 v14, 0x1

    .line 3972
    invoke-virtual {v0, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyButtonAsStopTrack(Z)V

    .line 3973
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$214;

    invoke-direct {v3, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$214;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 3985
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 3986
    iput v14, v3, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 3987
    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v5, v4, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 3989
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3990
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 3991
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$215;

    invoke-direct {v3, v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$215;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;I)V

    iput-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 3997
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    const/4 v6, 0x0

    invoke-virtual {v3, v6}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 3998
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$216;

    invoke-direct {v4, v1, v0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$216;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v3, v4}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_35ec
    const/16 v6, 0x14

    if-ne v8, v6, :cond_364e

    .line 4007
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getLineSpacing()I

    move-result v6

    .line 4008
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v10, 0x32

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v3

    neg-int v3, v3

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v4

    invoke-direct {v0, v2, v3, v4, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4009
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f1100c9

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v7, 0x3

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 4010
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$217;

    invoke-direct {v3, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$217;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4017
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4018
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4019
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$218;

    invoke-direct {v2, v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$218;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;I)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 4025
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    const/4 v6, 0x0

    invoke-virtual {v2, v6}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 4026
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$219;

    invoke-direct {v3, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$219;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v2, v3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_364e
    const/16 v0, 0x13

    if-ne v8, v0, :cond_36c0

    .line 4033
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getCurve()I

    move-result v0

    .line 4034
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f110162

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/16 v9, 0xb4

    invoke-virtual {v1, v0, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->toPercent(II)I

    move-result v6

    const/4 v7, 0x2

    const/4 v5, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 4035
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-virtual {v1, v0, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->toPercent(II)I

    move-result v5

    const/16 v32, 0x5

    div-int/lit8 v5, v5, 0x5

    const/16 v6, -0x14

    const/16 v12, 0x14

    invoke-direct {v3, v4, v6, v12, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    const/16 v20, 0x0

    .line 4036
    invoke-static/range {v20 .. v20}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->toggleBubble(Ljava/lang/Boolean;)V

    .line 4038
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$220;

    invoke-direct {v4, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$220;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4045
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4046
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4047
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$221;

    invoke-direct {v2, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$221;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;I)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 4053
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    const/4 v6, 0x0

    invoke-virtual {v0, v6}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 4054
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$222;

    invoke-direct {v2, v1, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$222;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v0, v2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void

    :cond_36c0
    const/16 v0, 0x40

    if-ne v8, v0, :cond_37ea

    .line 4061
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isShadow_3d_enabled()Z

    move-result v2

    .line 4062
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getShadow_3d_color()I

    move-result v3

    .line 4063
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getShadow_3d_transparency()I

    move-result v14

    .line 4064
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getShadow_3d_radius()I

    move-result v19

    .line 4065
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getShadow_3d_expand()I

    move-result v29

    .line 4067
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v0, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v2, :cond_36fb

    const/4 v4, 0x0

    goto :goto_36fd

    :cond_36fb
    const/16 v4, 0x8

    .line 4068
    :goto_36fd
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v10, 0x1

    .line 4069
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v7, v3

    .line 4070
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    sget v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const/4 v8, 0x0

    const/4 v5, 0x0

    invoke-direct/range {v3 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 4072
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v11

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f1100cc

    invoke-virtual {v4, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x1

    const/4 v15, 0x2

    invoke-direct/range {v10 .. v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 4073
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    const/4 v6, 0x0

    const/16 v15, 0x64

    invoke-direct {v4, v5, v6, v15, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4074
    new-instance v15, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v16

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f110164

    invoke-virtual {v5, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v17

    const/16 v18, 0x1

    const/16 v20, 0x3

    invoke-direct/range {v15 .. v20}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v5, v19

    .line 4075
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    const/4 v11, 0x0

    const/16 v13, 0x19

    invoke-direct {v6, v8, v11, v13, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4076
    new-instance v25, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v26

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v11, 0x7f1100c8

    invoke-virtual {v8, v11}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v27

    const/16 v28, 0x1

    const/16 v30, 0x3

    invoke-direct/range {v25 .. v30}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v11, v25

    move/from16 v8, v29

    .line 4077
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    const/4 v5, 0x0

    invoke-direct {v12, v13, v5, v9, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4079
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$223;

    invoke-direct {v13, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$223;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v5, v9, v2, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4087
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$224;

    invoke-direct {v9, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$224;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v4, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4094
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$225;

    invoke-direct {v9, v1, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$225;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v6, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4102
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$226;

    invoke-direct {v9, v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$226;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v12, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4111
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$227;

    invoke-direct {v9, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$227;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v3, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 4117
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4118
    invoke-virtual {v0, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4119
    invoke-virtual {v0, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4120
    invoke-virtual {v0, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4121
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4122
    invoke-virtual {v0, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4123
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4125
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4126
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4128
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4129
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$228;

    move v3, v7

    move v6, v8

    move v4, v14

    move/from16 v5, v19

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$228;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZIIII)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_37ea
    const/16 v0, 0xc

    if-ne v8, v0, :cond_39f5

    .line 4142
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getOuterShadowEnabled()Z

    move-result v7

    .line 4143
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getOuterShadowColor()I

    move-result v12

    .line 4144
    invoke-direct {v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->alphaPercentFromColor(I)I

    move-result v17

    .line 4145
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getOuter_shadow_radius()F

    move-result v0

    float-to-int v4, v0

    .line 4146
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getOuter_shadow_dx()I

    move-result v5

    .line 4147
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getOuter_shadow_dy()I

    move-result v6

    .line 4148
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getOuterGlowEnabled()Z

    move-result v0

    .line 4150
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v7, :cond_3832

    const/4 v3, 0x0

    goto :goto_3834

    :cond_3832
    const/16 v3, 0x8

    .line 4151
    :goto_3834
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v14, 0x1

    .line 4152
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4153
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    sget v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const/4 v13, 0x0

    const/4 v10, 0x0

    invoke-direct/range {v8 .. v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 4155
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v9, 0x7f1100cc

    invoke-virtual {v3, v9}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v15

    const/16 v16, 0x1

    const/16 v18, 0x2

    invoke-direct/range {v13 .. v18}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v3, v17

    .line 4156
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    const/16 v14, 0x64

    const/4 v15, 0x0

    invoke-direct {v9, v10, v15, v14, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4158
    new-instance v18, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v19

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v10, 0x7f110164

    invoke-virtual {v3, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v20

    const/16 v21, 0x1

    const/16 v23, 0x3

    move/from16 v22, v4

    invoke-direct/range {v18 .. v23}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v11, v18

    move/from16 v10, v22

    .line 4159
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    const/16 v14, 0x32

    const/4 v15, 0x0

    invoke-direct {v4, v3, v15, v14, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4160
    new-instance v16, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v17

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v14, 0x7f110183

    invoke-virtual {v3, v14}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v18

    const/16 v20, 0x0

    const/16 v21, 0x3

    const/16 v19, 0x0

    invoke-direct/range {v16 .. v21}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v14, v16

    .line 4161
    new-instance v18, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v19

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v15, 0x7f11016f

    invoke-virtual {v3, v15}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v20

    const/16 v21, 0x1

    move/from16 v22, v5

    invoke-direct/range {v18 .. v23}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v16, v18

    move/from16 v15, v22

    .line 4162
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    move-object/from16 p1, v2

    move-object/from16 v17, v4

    const/16 v2, 0x46

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v4

    neg-int v4, v4

    move/from16 v22, v6

    invoke-virtual {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v6

    invoke-direct {v5, v3, v4, v6, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4163
    new-instance v18, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v19

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v3, 0x7f110170

    invoke-virtual {v2, v3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v20

    invoke-direct/range {v18 .. v23}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v2, v22

    .line 4164
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    move-object/from16 v19, v5

    const/16 v4, 0x46

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v5

    neg-int v5, v5

    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v4

    invoke-direct {v6, v3, v5, v4, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4166
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const/4 v5, 0x0

    invoke-direct {v3, v4, v0, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4167
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    move/from16 v20, v0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$229;

    move/from16 v22, v10

    move-object v10, v4

    move-object/from16 v4, v17

    move/from16 v17, v22

    move/from16 v22, v2

    move-object/from16 v2, p1

    move-object/from16 p1, v11

    move-object v11, v5

    move-object/from16 v5, v19

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$229;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    move-object v1, v0

    move-object v0, v6

    move-object v6, v2

    invoke-direct {v10, v11, v7, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    move-object v5, v0

    .line 4174
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$230;

    move-object/from16 v1, p0

    move-object v2, v10

    move-object v10, v3

    move-object v3, v4

    move-object/from16 v4, v19

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$230;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    move-object v11, v3

    move-object v3, v0

    move-object v0, v5

    move-object v5, v4

    invoke-virtual {v10, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;->setOnCheckedChange(Landroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4180
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$231;

    invoke-direct {v3, v1, v13, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$231;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;)V

    invoke-virtual {v9, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    move-object/from16 v19, v5

    move-object v5, v0

    .line 4192
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$232;

    move-object v3, v10

    move-object/from16 v4, v19

    move-object v10, v6

    move-object/from16 v6, p1

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$232;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v1, v0

    move-object v0, v5

    move-object v5, v4

    invoke-virtual {v11, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    move-object/from16 v19, v5

    move-object v5, v0

    .line 4202
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$233;

    move-object/from16 v1, p0

    move/from16 p1, v7

    move-object v4, v11

    move-object/from16 v7, v19

    move-object v11, v6

    move-object/from16 v6, v16

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$233;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v7, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4213
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$234;

    move v1, v12

    move-object v12, v5

    move-object v5, v7

    move-object/from16 v7, v16

    move/from16 v16, v1

    move-object/from16 v1, p0

    move-object/from16 v6, v18

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$234;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v12, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4226
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$235;

    invoke-direct {v0, v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$235;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v8, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 4234
    invoke-virtual {v10, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4235
    invoke-virtual {v10, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4236
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4237
    invoke-virtual {v10, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4238
    invoke-virtual {v10, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4239
    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4240
    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4241
    invoke-virtual {v10, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4242
    invoke-virtual {v10, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4243
    invoke-virtual {v10, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4244
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4246
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4247
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v0, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4249
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4250
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$236;

    move/from16 v2, p1

    move v5, v15

    move/from16 v7, v16

    move/from16 v4, v17

    move/from16 v3, v20

    move/from16 v6, v22

    invoke-direct/range {v0 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$236;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZZIIII)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_39f5
    const/16 v0, 0x30

    if-ne v8, v0, :cond_3f78

    const/16 v0, 0x78

    .line 4259
    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v4

    .line 4260
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerHeight()I

    move-result v0

    int-to-double v2, v0

    const-wide/high16 v5, 0x4000000000000000L    # 2.0

    invoke-static {v2, v3, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v2

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->helperClass:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/displayInfo;->getContainerWidth()I

    move-result v0

    int-to-double v5, v0

    const-wide/high16 v7, 0x4000000000000000L    # 2.0

    invoke-static {v5, v6, v7, v8}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v5

    add-double/2addr v2, v5

    invoke-static {v2, v3}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v2

    const-wide v5, 0x3fe3333340000000L    # 0.6000000238418579

    mul-double/2addr v2, v5

    double-to-int v3, v2

    .line 4262
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isThreeDEnabled()Z

    move-result v6

    .line 4263
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDViewType()I

    move-result v7

    .line 4264
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepth()I

    move-result v8

    .line 4265
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthFillType()I

    move-result v2

    .line 4266
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthColorFill()I

    move-result v13

    .line 4267
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthGradientFill()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v14

    .line 4268
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isThreeDDepthColorAutomatic()Z

    move-result v15

    .line 4269
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDDepthDarken()I

    move-result v5

    .line 4270
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isThreeDStokeInclude()Z

    move-result v0

    .line 4271
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v9

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextRotationX()I

    move-result v16

    .line 4272
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v9

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextRotationY()I

    move-result v18

    .line 4273
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v9

    iget v9, v9, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->angle:I

    .line 4274
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v10

    invoke-virtual {v10}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDObliqueAngle()I

    move-result v19

    .line 4275
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v10

    invoke-virtual {v10}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isThreeDLightingEnabled()Z

    move-result v11

    .line 4276
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v10

    invoke-virtual {v10}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossLightAngle()I

    move-result v20

    .line 4277
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v10

    invoke-virtual {v10}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDLightingIntensity()I

    move-result v21

    .line 4278
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v10

    invoke-virtual {v10}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDLightingShadow()I

    move-result v30

    .line 4279
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v10

    invoke-virtual {v10}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getThreeDLightingSpecularHardness()I

    move-result v32

    .line 4281
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v10, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v6, :cond_3ac2

    const/4 v12, 0x0

    goto :goto_3ac4

    :cond_3ac2
    const/16 v12, 0x8

    .line 4282
    :goto_3ac4
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v12, 0x1

    .line 4283
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4285
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    move/from16 v33, v3

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    move/from16 p1, v4

    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$237;

    invoke-direct {v4, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$237;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v12, v3, v6, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4294
    new-instance v3, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4295
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    move/from16 v28, v5

    const v5, 0x7f0d008f

    invoke-static {v4, v5, v3}, Landroid/view/View;->inflate(Landroid/content/Context;ILandroid/view/ViewGroup;)Landroid/view/View;

    const v4, 0x7f0a0220

    .line 4296
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Linfo/hoang8f/android/segmented/SegmentedGroup;

    move-object/from16 v34, v3

    const/4 v3, 0x1

    const/4 v5, 0x0

    .line 4297
    invoke-virtual {v4, v3, v5}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setLayerType(ILandroid/graphics/Paint;)V

    .line 4299
    const-string v3, "#e91e63"

    invoke-static {v3}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v3

    const/4 v5, -0x1

    invoke-virtual {v4, v3, v5}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setTintColor(II)V

    const v3, 0x7f0a01ce

    .line 4300
    invoke-virtual {v4, v3}, Linfo/hoang8f/android/segmented/SegmentedGroup;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/RadioButton;

    const v5, 0x7f0a01bf

    .line 4301
    invoke-virtual {v4, v5}, Linfo/hoang8f/android/segmented/SegmentedGroup;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Landroid/widget/RadioButton;

    .line 4303
    new-instance v35, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    move/from16 v23, v6

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v36

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    move/from16 v24, v9

    const v9, 0x7f1100eb

    invoke-virtual {v6, v9}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v37

    const/4 v6, 0x3

    if-ne v2, v6, :cond_3b3f

    move/from16 v9, v33

    goto :goto_3b41

    :cond_3b3f
    move/from16 v9, p1

    :goto_3b41
    invoke-virtual {v1, v8, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->toPercent(II)I

    move-result v39

    const/16 v40, 0x3

    const/16 v38, 0x1

    invoke-direct/range {v35 .. v40}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 4304
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move-object/from16 v25, v10

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    if-ne v2, v6, :cond_3b5b

    move/from16 v6, v33

    goto :goto_3b5d

    :cond_3b5b
    move/from16 v6, p1

    :goto_3b5d
    invoke-virtual {v1, v8, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->toPercent(II)I

    move-result v6

    move/from16 v26, v2

    move/from16 v36, v8

    const/16 v2, 0x64

    const/4 v8, 0x1

    invoke-direct {v9, v10, v8, v2, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4305
    new-instance v42, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v43

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v6, 0x7f1100ec

    invoke-virtual {v2, v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v44

    const/16 v46, 0x0

    const/16 v47, 0x3

    const/16 v45, 0x0

    invoke-direct/range {v42 .. v47}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object v2, v9

    move-object/from16 v6, v42

    .line 4306
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    move v8, v11

    const/4 v11, 0x1

    move-object/from16 v87, v12

    move-object/from16 v37, v25

    move/from16 v12, v26

    move-object v6, v2

    move/from16 v2, v24

    invoke-direct/range {v9 .. v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 4307
    invoke-virtual {v9, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setIsAutomatic(Z)V

    const/4 v10, 0x1

    .line 4308
    invoke-virtual {v9, v10, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setShowAutomatic(ZZ)V

    .line 4309
    new-instance v24, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v25

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v11, 0x7f1100e4

    invoke-virtual {v10, v11}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v26

    const/16 v27, 0x1

    const/16 v29, 0x2

    invoke-direct/range {v24 .. v29}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v38, v12

    move-object/from16 v11, v24

    move/from16 v10, v28

    .line 4310
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move/from16 v39, v2

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    move/from16 v40, v13

    move-object/from16 v43, v14

    const/16 v13, 0x64

    const/4 v14, 0x0

    invoke-direct {v12, v2, v14, v13, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4311
    new-instance v24, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v25

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v13, 0x7f11010e

    invoke-virtual {v2, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v26

    const/16 v28, 0x0

    const/16 v29, 0x3

    const/16 v27, 0x0

    invoke-direct/range {v24 .. v29}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v13, v24

    .line 4312
    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    move/from16 v44, v10

    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$238;

    invoke-direct {v10, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$238;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-direct {v14, v2, v0, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4322
    new-instance v24, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v25

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v10, 0x7f1101de

    invoke-virtual {v2, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v26

    const/16 v27, 0x1

    const/16 v29, 0x1

    move/from16 v28, v16

    invoke-direct/range {v24 .. v29}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v16, v15

    move-object/from16 v2, v24

    move/from16 v10, v28

    .line 4323
    new-instance v15, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move/from16 v45, v0

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    move-object/from16 v46, v14

    const/16 v14, -0x50

    move-object/from16 v47, v13

    const/16 v13, 0x50

    invoke-direct {v15, v0, v14, v13, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4324
    new-instance v24, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v25

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v13, 0x7f1101e0

    invoke-virtual {v0, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v26

    move/from16 v28, v18

    invoke-direct/range {v24 .. v29}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v14, v24

    move/from16 v13, v28

    .line 4325
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move/from16 v18, v10

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    move-object/from16 v48, v12

    const/16 v12, -0x50

    move-object/from16 v49, v11

    const/16 v11, 0x50

    invoke-direct {v0, v10, v12, v11, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4326
    new-instance v24, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v25

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v11, 0x7f1101e2

    invoke-virtual {v10, v11}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v26

    move/from16 v28, v39

    invoke-direct/range {v24 .. v29}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v11, v24

    move/from16 v10, v28

    .line 4327
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move/from16 v39, v13

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    move-object/from16 v17, v9

    move-object/from16 v50, v11

    const/16 v9, 0xb4

    const/16 v11, -0xb4

    invoke-direct {v12, v13, v11, v9, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4329
    new-instance v24, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v25

    const-string v26, "oblique angle"

    move/from16 v28, v19

    invoke-direct/range {v24 .. v29}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v11, v24

    move/from16 v9, v28

    .line 4330
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;

    move/from16 v19, v10

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    move-object/from16 v51, v12

    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$239;

    invoke-direct {v12, v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$239;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-direct {v13, v10, v9, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/controls/widgets/SeekArc$OnSeekArcChangeListener;)V

    .line 4348
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getScroller()Landroid/widget/ScrollView;

    move-result-object v10

    invoke-virtual {v13, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;->ignoreInterceptTouchFor(Landroid/widget/ScrollView;)V

    .line 4351
    new-instance v10, Landroid/widget/LinearLayout;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    invoke-direct {v10, v12}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4352
    new-instance v12, Landroid/widget/LinearLayout;

    move/from16 v52, v9

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    invoke-direct {v12, v9}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    const/4 v9, 0x1

    .line 4353
    invoke-virtual {v10, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4354
    invoke-virtual {v12, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4356
    invoke-virtual {v10, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4357
    invoke-virtual {v10, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4358
    invoke-virtual {v10, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4359
    invoke-virtual {v10, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4360
    invoke-virtual {v12, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4361
    invoke-virtual {v12, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4363
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    invoke-direct {v11, v13}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4364
    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4365
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v13, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v13}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v13

    move-object/from16 v53, v0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$240;

    invoke-direct {v0, v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$240;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v9, v13, v8, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4374
    new-instance v24, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v25

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v13, 0x7f11016b

    invoke-virtual {v0, v13}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v26

    move/from16 v28, v20

    invoke-direct/range {v24 .. v29}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v20, v2

    move-object/from16 v0, v24

    move/from16 v13, v28

    .line 4375
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;

    move/from16 v54, v8

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    move-object/from16 v55, v9

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$241;

    invoke-direct {v9, v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$241;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-direct {v2, v8, v13, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/controls/widgets/SeekArc$OnSeekArcChangeListener;)V

    .line 4398
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getScroller()Landroid/widget/ScrollView;

    move-result-object v8

    invoke-virtual {v2, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;->ignoreInterceptTouchFor(Landroid/widget/ScrollView;)V

    .line 4401
    new-instance v24, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v25

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v9, 0x7f110168

    invoke-virtual {v8, v9}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v26

    const/16 v29, 0x3

    move/from16 v28, v21

    invoke-direct/range {v24 .. v29}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v21, v13

    move-object/from16 v9, v24

    move/from16 v8, v28

    .line 4402
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move-object/from16 v56, v14

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    move-object/from16 v58, v6

    move-object/from16 v57, v15

    const/4 v6, 0x0

    const/16 v15, 0x64

    invoke-direct {v13, v14, v6, v15, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4403
    new-instance v24, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v25

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v14, 0x7f1101b0

    invoke-virtual {v6, v14}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v26

    move/from16 v28, v30

    invoke-direct/range {v24 .. v29}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v6, v24

    move/from16 v14, v28

    .line 4404
    new-instance v15, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move/from16 v30, v8

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    move-object/from16 v59, v4

    move-object/from16 v60, v5

    const/16 v4, 0x64

    const/4 v5, 0x0

    invoke-direct {v15, v8, v5, v4, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4405
    new-instance v24, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v25

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f110179

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v26

    move/from16 v28, v32

    invoke-direct/range {v24 .. v29}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v4, v24

    move/from16 v8, v28

    .line 4406
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    move/from16 v28, v14

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    move-object/from16 v24, v12

    const/16 v1, 0x64

    const/4 v12, 0x0

    invoke-direct {v5, v14, v12, v1, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4408
    invoke-virtual {v11, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4409
    invoke-virtual {v11, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4410
    invoke-virtual {v11, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4411
    invoke-virtual {v11, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4412
    invoke-virtual {v11, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4413
    invoke-virtual {v11, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4414
    invoke-virtual {v11, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4415
    invoke-virtual {v11, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    const/4 v14, 0x1

    if-ne v7, v14, :cond_3e03

    .line 4418
    invoke-virtual {v3, v14}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 4419
    invoke-virtual {v10, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    move-object/from16 v0, v24

    const/16 v3, 0x8

    .line 4420
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    goto :goto_3e15

    :cond_3e03
    move-object/from16 v0, v24

    const/4 v2, 0x3

    const/16 v3, 0x8

    if-ne v7, v2, :cond_3e15

    move-object/from16 v1, v60

    .line 4424
    invoke-virtual {v1, v14}, Landroid/widget/RadioButton;->setChecked(Z)V

    .line 4425
    invoke-virtual {v10, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 4426
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 4428
    :cond_3e15
    :goto_3e15
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$242;

    move-object/from16 v3, p0

    invoke-direct {v1, v3, v10, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$242;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;Landroid/widget/LinearLayout;)V

    move-object/from16 v2, v59

    invoke-virtual {v2, v1}, Linfo/hoang8f/android/segmented/SegmentedGroup;->setOnCheckedChangeListener(Landroid/widget/RadioGroup$OnCheckedChangeListener;)V

    move-object/from16 v24, v0

    .line 4446
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$243;

    move-object v1, v3

    move-object/from16 v22, v11

    move-object/from16 v14, v20

    move/from16 v3, v33

    move-object/from16 v12, v34

    move/from16 v2, v38

    move-object v11, v4

    move/from16 v20, v8

    move/from16 v4, p1

    move-object v8, v5

    move/from16 p1, v7

    move-object/from16 v5, v35

    move-object/from16 v7, v53

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$243;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;IIILcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v3, v0

    move-object/from16 v0, v58

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4458
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$244;

    move-object/from16 v4, v17

    invoke-direct {v3, v1, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$244;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;)V

    invoke-virtual {v4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 4464
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$245;

    move/from16 v26, v2

    move-object/from16 v2, v49

    invoke-direct {v3, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$245;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object/from16 v17, v10

    move-object/from16 v10, v48

    invoke-virtual {v10, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4476
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$246;

    invoke-direct {v3, v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$246;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object/from16 v14, v57

    invoke-virtual {v14, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4485
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$247;

    move-object/from16 v14, v56

    invoke-direct {v3, v1, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$247;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v7, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4494
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$248;

    move-object/from16 v7, v50

    invoke-direct {v3, v1, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$248;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object/from16 v14, v51

    invoke-virtual {v14, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4503
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$249;

    invoke-direct {v3, v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$249;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v13, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4512
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$250;

    invoke-direct {v3, v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$250;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v15, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4521
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$251;

    invoke-direct {v3, v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$251;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v8, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4530
    new-instance v56, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v57

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v6, 0x7f1101d8

    invoke-virtual {v3, v6}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v58

    const/16 v60, 0x0

    const/16 v61, 0x3

    const/16 v59, 0x0

    invoke-direct/range {v56 .. v61}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v3, v37

    move-object/from16 v6, v56

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4531
    invoke-virtual {v3, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4532
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v11, 0x7f1100ea

    invoke-virtual {v9, v11}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v6, v8, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4533
    invoke-virtual {v3, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4534
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v6, v42

    .line 4535
    invoke-virtual {v3, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4536
    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4537
    invoke-virtual {v3, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4538
    invoke-virtual {v3, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4539
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeEnabled()Z

    move-result v0

    if-eqz v0, :cond_3efa

    move-object/from16 v13, v47

    .line 4540
    invoke-virtual {v3, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, v46

    .line 4541
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4543
    :cond_3efa
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f11019b

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v2, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, v17

    .line 4544
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, v24

    .line 4545
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4546
    invoke-virtual {v3, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4547
    invoke-virtual {v3, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4549
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f1101bb

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v2, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, v55

    .line 4550
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    move-object/from16 v0, v22

    .line 4551
    invoke-virtual {v3, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4553
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v2, v87

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4554
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4555
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$252;

    move/from16 v3, p1

    move/from16 v10, v16

    move/from16 v17, v18

    move/from16 v15, v20

    move/from16 v12, v21

    move/from16 v2, v23

    move/from16 v7, v26

    move/from16 v14, v28

    move/from16 v13, v30

    move/from16 v4, v36

    move/from16 v18, v39

    move/from16 v8, v40

    move-object/from16 v9, v43

    move/from16 v5, v44

    move/from16 v6, v45

    move/from16 v16, v52

    move/from16 v11, v54

    invoke-direct/range {v0 .. v19}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$252;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZIIIZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;ZZIIIIIIII)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_3f78
    const/16 v3, 0x8

    const/16 v0, 0x5c

    if-ne v8, v0, :cond_40b6

    .line 4572
    new-instance v3, Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint1:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-direct {v3, v0, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4573
    new-instance v4, Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint2:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-direct {v4, v0, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4574
    new-instance v5, Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint3:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-direct {v5, v0, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4575
    new-instance v6, Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v0, v0, Landroid/graphics/PointF;->x:F

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint4:Landroid/graphics/PointF;

    iget v2, v2, Landroid/graphics/PointF;->y:F

    invoke-direct {v6, v0, v2}, Landroid/graphics/PointF;-><init>(FF)V

    .line 4576
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isPerspectiveEnabled()Z

    move-result v2

    .line 4577
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v7

    invoke-virtual {v0, v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;->setComponentReference(Lcom/imaginstudio/imagetools/pixellab/AbstractComponent;)V

    .line 4578
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    const/4 v14, 0x0

    invoke-virtual {v0, v14}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;->setVisibility(I)V

    .line 4579
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda1;

    invoke-direct {v7, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$$ExternalSyntheticLambda1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v0, v7}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;->setPerspectiveToolInterface(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool$PerspectiveToolInterface;)V

    .line 4580
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v7

    invoke-virtual {v7}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v7

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v8

    invoke-virtual {v8}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v8

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v9

    invoke-virtual {v9}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getX()F

    move-result v9

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v10

    iget v10, v10, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textWidth:I

    int-to-float v10, v10

    add-float/2addr v9, v10

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v10

    invoke-virtual {v10}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getY()F

    move-result v10

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v12

    iget v12, v12, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->textHeight:I

    int-to-float v12, v12

    add-float/2addr v10, v12

    invoke-direct {v0, v7, v8, v9, v10}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 4582
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v12, v7, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->perspectiveTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v7

    iget-object v13, v7, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint1:Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v7

    iget-object v14, v7, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint2:Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v7

    iget-object v15, v7, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint3:Landroid/graphics/PointF;

    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v7

    iget-object v7, v7, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->perspectivePoint4:Landroid/graphics/PointF;

    move-object/from16 v17, v0

    move-object/from16 v16, v7

    invoke-virtual/range {v12 .. v17}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/PerspectiveTool;->setHandles(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/RectF;)V

    .line 4584
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$253;

    invoke-direct {v8, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$253;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-direct {v0, v7, v2, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4591
    new-instance v7, Landroid/widget/ImageButton;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v7, v8}, Landroid/widget/ImageButton;-><init>(Landroid/content/Context;)V

    .line 4592
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    invoke-virtual {v8, v11}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/ImageButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 4593
    sget v8, Lcom/imaginstudio/imagetools/pixellab/appDefault;->blueHighlightColor:I

    invoke-virtual {v7, v8}, Landroid/widget/ImageButton;->setColorFilter(I)V

    .line 4594
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    const v9, 0x7f080135

    invoke-virtual {v8, v9}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object v8

    invoke-virtual {v7, v8}, Landroid/widget/ImageButton;->setImageDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 4595
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$254;

    invoke-direct {v8, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$254;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    invoke-virtual {v7, v8}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4602
    new-instance v8, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v10, 0x32

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v9

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v10

    invoke-direct {v8, v9, v10}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    const/4 v14, 0x1

    .line 4603
    iput v14, v8, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    .line 4604
    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v9, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4605
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4606
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$255;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZLandroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_40b6
    const/16 v0, 0x2f

    if-ne v8, v0, :cond_42b4

    .line 4616
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isEmbossEnabled()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    .line 4617
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossLightAngle()I

    move-result v9

    .line 4618
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossIntensity()I

    move-result v14

    .line 4619
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossAmbient()I

    move-result v19

    .line 4620
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossHardness()I

    move-result v29

    .line 4621
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getEmbossBevel()I

    move-result v36

    .line 4622
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v4

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->isEmbossIncludeStroke()Z

    move-result v4

    .line 4625
    new-instance v11, Landroid/widget/LinearLayout;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-direct {v11, v5}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    .line 4626
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-eqz v0, :cond_4107

    const/4 v3, 0x0

    :cond_4107
    invoke-virtual {v11, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v10, 0x1

    .line 4627
    invoke-virtual {v11, v10}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4629
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$256;

    invoke-direct {v6, v1, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$256;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;)V

    invoke-direct {v3, v5, v0, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4643
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v7, 0x7f11016b

    invoke-virtual {v0, v7}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x1

    const/4 v10, 0x1

    invoke-direct/range {v5 .. v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 4644
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$257;

    invoke-direct {v7, v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$257;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-direct {v0, v6, v9, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/controls/widgets/SeekArc$OnSeekArcChangeListener;)V

    .line 4667
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getScroller()Landroid/widget/ScrollView;

    move-result-object v6

    invoke-virtual {v0, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/seekArc_ui;->ignoreInterceptTouchFor(Landroid/widget/ScrollView;)V

    .line 4669
    new-instance v10, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v6}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v6

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v8, 0x7f110168

    invoke-virtual {v7, v8}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v12

    const/4 v13, 0x1

    const/4 v15, 0x3

    move-object/from16 v88, v11

    move-object v11, v6

    move-object/from16 v6, v88

    invoke-direct/range {v10 .. v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 4670
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    const/4 v13, 0x0

    const/16 v15, 0x64

    invoke-direct {v7, v8, v13, v15, v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4671
    new-instance v15, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v16

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v11, 0x7f110161

    invoke-virtual {v8, v11}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v17

    const/16 v18, 0x1

    const/16 v20, 0x3

    invoke-direct/range {v15 .. v20}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move/from16 v8, v19

    .line 4672
    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v12, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v12}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    move-object/from16 p1, v2

    const/4 v2, 0x0

    const/16 v13, 0x64

    invoke-direct {v11, v12, v2, v13, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4673
    new-instance v25, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v26

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f110179

    invoke-virtual {v2, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v27

    const/16 v28, 0x1

    const/16 v30, 0x3

    invoke-direct/range {v25 .. v30}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v12, v25

    move/from16 v2, v29

    .line 4674
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    move/from16 v16, v9

    move/from16 v17, v14

    const/16 v9, 0x64

    const/4 v14, 0x0

    invoke-direct {v13, v8, v14, v9, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4675
    new-instance v32, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v33

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v9, 0x7f110163

    invoke-virtual {v8, v9}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v34

    const/16 v35, 0x1

    const/16 v37, 0x3

    invoke-direct/range {v32 .. v37}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v9, v32

    move/from16 v8, v36

    .line 4676
    new-instance v14, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    move-object/from16 v18, v3

    move/from16 v20, v4

    const/16 v3, 0x64

    const/4 v4, 0x1

    invoke-direct {v14, v2, v4, v3, v8}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4678
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$258;

    invoke-direct {v2, v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$258;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v7, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4692
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$259;

    invoke-direct {v2, v1, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$259;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v11, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4707
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$260;

    invoke-direct {v2, v1, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$260;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v13, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4722
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$261;

    invoke-direct {v2, v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$261;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v14, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4736
    invoke-virtual {v6, v5}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4737
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4738
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v4, 0x7f110042

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/section_title;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4739
    invoke-virtual {v6, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4740
    invoke-virtual {v6, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4741
    invoke-virtual {v6, v15}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4742
    invoke-virtual {v6, v11}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4743
    invoke-virtual {v6, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4744
    invoke-virtual {v6, v13}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4745
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4746
    invoke-virtual {v6, v14}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4748
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeEnabled()Z

    move-result v0

    if-eqz v0, :cond_428c

    .line 4749
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v2, 0x7f110133

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v11

    const/4 v13, 0x0

    const/4 v14, 0x3

    const/4 v12, 0x0

    invoke-direct/range {v9 .. v14}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 4750
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$262;

    invoke-direct {v3, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$262;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    move/from16 v4, v20

    invoke-direct {v0, v2, v4, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4756
    invoke-virtual {v6, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4757
    invoke-virtual {v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    goto :goto_428e

    :cond_428c
    move/from16 v4, v20

    .line 4760
    :goto_428e
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    move-object/from16 v2, v18

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4761
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v0, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4763
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v6, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4764
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$263;

    move-object/from16 v2, p1

    move v7, v8

    move/from16 v3, v16

    move/from16 v5, v19

    move/from16 v6, v29

    move v8, v4

    move/from16 v4, v17

    invoke-direct/range {v0 .. v8}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$263;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Ljava/lang/Boolean;IIIIIZ)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_42b4
    const/16 v0, 0xd

    if-ne v8, v0, :cond_441b

    .line 4779
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getInnerEnabled()Z

    move-result v7

    .line 4780
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getInnerColor()I

    move-result v6

    .line 4781
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getInnerRadius()I

    move-result v0

    .line 4782
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getInnerDx()I

    move-result v4

    .line 4783
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    invoke-virtual {v2}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getInnerDy()I

    move-result v5

    .line 4785
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    invoke-direct {v2, v8}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v7, :cond_42ee

    const/4 v3, 0x0

    .line 4786
    :cond_42ee
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v14, 0x1

    .line 4787
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4788
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    sget v11, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    const/4 v13, 0x0

    const/4 v10, 0x0

    move v12, v6

    invoke-direct/range {v8 .. v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    move-object v6, v8

    move v14, v12

    .line 4790
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v12, 0x7f110164

    invoke-virtual {v3, v12}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    const/4 v13, 0x3

    move v12, v0

    invoke-direct/range {v8 .. v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v16, v8

    move v15, v12

    .line 4791
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const/4 v9, 0x0

    const/16 v13, 0x19

    invoke-direct {v3, v0, v9, v13, v15}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4792
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v10, 0x7f11016f

    invoke-virtual {v0, v10}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v13, 0x3

    move v12, v4

    invoke-direct/range {v8 .. v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    move-object/from16 v17, v8

    move v0, v12

    .line 4793
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    const/16 v9, 0x46

    invoke-virtual {v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v10

    neg-int v10, v10

    invoke-virtual {v1, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    invoke-direct {v4, v8, v10, v11, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4794
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v11, 0x7f110170

    invoke-virtual {v10, v11}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v10

    const/4 v11, 0x1

    move v12, v5

    invoke-direct/range {v8 .. v13}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 4795
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    const/16 v10, 0x46

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v11

    neg-int v11, v11

    invoke-virtual {v1, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v10

    invoke-direct {v5, v9, v11, v10, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4797
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v10, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v10}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v10

    move v11, v0

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$264;

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$264;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;)V

    move-object v1, v0

    move-object v13, v2

    move-object v0, v5

    move-object v5, v6

    invoke-direct {v9, v10, v7, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    move-object v1, v3

    move-object v3, v4

    move-object v4, v0

    .line 4806
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$265;

    move-object v2, v9

    move-object/from16 v6, v16

    move-object v9, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$265;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v1, v0

    move-object v0, v4

    move-object v10, v6

    move-object v4, v3

    invoke-virtual {v9, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    move-object v4, v0

    .line 4816
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$266;

    move-object v1, v9

    move-object v9, v3

    move-object v3, v1

    move-object/from16 v1, p0

    move-object/from16 v6, v17

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$266;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v9, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4827
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$267;

    move-object v1, v9

    move-object v9, v4

    move-object v4, v1

    move-object/from16 v1, p0

    move-object v6, v8

    move-object/from16 v8, v17

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$267;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    move-object v1, v0

    move-object v0, v6

    move-object v6, v5

    invoke-virtual {v9, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    move-object v1, v0

    .line 4840
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$268;

    move-object v5, v9

    move-object v9, v1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$268;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    move-object/from16 v88, v5

    move-object v5, v0

    move-object/from16 v0, v88

    invoke-virtual {v6, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 4846
    invoke-virtual {v13, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4847
    invoke-virtual {v13, v10}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4848
    invoke-virtual {v13, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4849
    invoke-virtual {v13, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4850
    invoke-virtual {v13, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4851
    invoke-virtual {v13, v9}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4852
    invoke-virtual {v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4854
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4855
    new-instance v0, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v0, v3, v3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4857
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v13, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4858
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$269;

    move v2, v7

    move v4, v11

    move v5, v12

    move v6, v14

    move v3, v15

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$269;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZIIII)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_441b
    const/16 v0, 0xb

    if-ne v8, v0, :cond_44db

    .line 4866
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeEnabled()Z

    move-result v2

    .line 4867
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeColor()I

    move-result v5

    .line 4868
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeRadius()I

    move-result v10

    .line 4869
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeFillType()I

    move-result v4

    .line 4870
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getStrokeGradient()Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;

    move-result-object v6

    .line 4872
    new-instance v0, Landroid/widget/LinearLayout;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    invoke-direct {v0, v7}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v2, :cond_4455

    const/4 v3, 0x0

    .line 4873
    :cond_4455
    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v14, 0x1

    .line 4874
    invoke-virtual {v0, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    move v7, v4

    .line 4875
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    move-object v9, v6

    const/4 v6, 0x1

    move v8, v5

    move-object v5, v3

    invoke-direct/range {v4 .. v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;-><init>(Landroid/content/Context;ZIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    move-object v12, v4

    move v4, v7

    move v5, v8

    move-object v3, v9

    .line 4877
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v7}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v7

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v9, 0x7f11017b

    invoke-virtual {v8, v9}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v8

    const/4 v9, 0x1

    const/4 v11, 0x3

    invoke-direct/range {v6 .. v11}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 4878
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v8, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v8}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    const/16 v13, 0x19

    invoke-virtual {v1, v13}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v9

    const/4 v14, 0x0

    invoke-direct {v7, v8, v14, v9, v10}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4880
    new-instance v8, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v9, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v9}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v9

    new-instance v11, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$270;

    invoke-direct {v11, v1, v0, v7, v12}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$270;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;)V

    invoke-direct {v8, v9, v2, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4888
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$271;

    invoke-direct {v9, v1, v8, v12, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$271;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v7, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4900
    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$272;

    invoke-direct {v9, v1, v8, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$272;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v12, v9}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->setOnColorChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector$onColorChangeListener;)V

    .line 4907
    invoke-virtual {v0, v12}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4908
    invoke-virtual {v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4909
    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4912
    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v6, v8}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4913
    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v6, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4915
    iget-object v7, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v7, v0, v6}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 4916
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$273;

    move-object v6, v3

    move v3, v10

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$273;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZIIILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    iput-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    return-void

    :cond_44db
    const/16 v0, 0xf

    if-ne v8, v0, :cond_4575

    .line 4923
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextRotationX()I

    move-result v6

    .line 4924
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextRotationY()I

    move-result v11

    .line 4925
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    const/16 v3, -0xb4

    const/16 v9, 0xb4

    invoke-direct {v0, v2, v3, v9, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4926
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f11017f

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x1

    const/4 v7, 0x1

    invoke-direct/range {v2 .. v7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 4927
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const/16 v9, 0xb4

    const/16 v15, -0xb4

    invoke-direct {v3, v4, v15, v9, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4928
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v5, 0x7f110180

    invoke-virtual {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    const/4 v12, 0x1

    invoke-direct/range {v7 .. v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 4929
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$274;

    invoke-direct {v4, v1, v0, v3, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$274;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v0, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4938
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$275;

    invoke-direct {v4, v1, v0, v3, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$275;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4947
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$276;

    invoke-direct {v4, v1, v6, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$276;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;II)V

    iput-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    .line 4953
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    const/4 v6, 0x0

    invoke-virtual {v4, v6}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 4954
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$277;

    invoke-direct {v5, v1, v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$277;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-virtual {v4, v5}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 4961
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4962
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v2, v0}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4963
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4964
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v0, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    return-void

    :cond_4575
    const/4 v6, 0x0

    const/16 v15, 0x11

    if-ne v8, v15, :cond_45fe

    .line 4966
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflectionEnabled:Z

    .line 4967
    invoke-direct {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v2

    iget v11, v2, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reflection_dy:I

    .line 4970
    new-instance v2, Landroid/widget/LinearLayout;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v2, v4}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;)V

    if-eqz v0, :cond_4594

    move v3, v6

    .line 4971
    :cond_4594
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v14, 0x1

    .line 4972
    invoke-virtual {v2, v14}, Landroid/widget/LinearLayout;->setOrientation(I)V

    .line 4974
    new-instance v7, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v8

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    const v4, 0x7f11016e

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->getString(I)Ljava/lang/String;

    move-result-object v9

    const/4 v10, 0x1

    const/4 v12, 0x3

    invoke-direct/range {v7 .. v12}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;-><init>(Landroid/content/Context;Ljava/lang/String;ZII)V

    .line 4975
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;

    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v4}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v4

    const/16 v5, 0x1e

    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v5

    neg-int v5, v5

    const/16 v6, 0x1e

    invoke-virtual {v1, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v6

    invoke-direct {v3, v4, v5, v6, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;-><init>(Landroid/content/Context;III)V

    .line 4977
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v5}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v5

    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$278;

    invoke-direct {v6, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$278;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/widget/LinearLayout;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V

    invoke-direct {v4, v5, v0, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;-><init>(Landroid/content/Context;ZLandroid/widget/CompoundButton$OnCheckedChangeListener;)V

    .line 4985
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$279;

    invoke-direct {v5, v1, v4, v7}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$279;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_toggle;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;)V

    invoke-virtual {v3, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setNotifyValueChange(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V

    .line 4993
    invoke-virtual {v2, v7}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4994
    invoke-virtual {v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4996
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v3, v4}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;)V

    .line 4997
    new-instance v3, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v13, -0x2

    invoke-direct {v3, v13, v13}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    .line 4999
    iget-object v4, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    invoke-virtual {v4, v2, v3}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 5000
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$280;

    invoke-direct {v2, v1, v0, v11}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$280;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ZI)V

    iput-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAction:Ljava/lang/Runnable;

    :cond_45fe
    return-void
.end method

.method private alphaPercentFromColor(I)I
    .registers 3

    .line 5030
    invoke-static {p1}, Landroid/graphics/Color;->alpha(I)I

    move-result p1

    const/16 v0, 0xff

    invoke-virtual {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->toPercent(II)I

    move-result p1

    return p1
.end method

.method private createDummyShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    .registers 8

    .line 5056
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    sget v2, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->SHAPE_TYPE_STICKER:I

    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;

    invoke-direct {v3}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;-><init>()V

    const/high16 v5, 0x40000000    # 2.0f

    const-string v6, "dummyS"

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;FFLjava/lang/String;)V

    return-object v0
.end method

.method private createDummyText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;
    .registers 5

    .line 5059
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/high16 v2, -0x1000000

    const-string v3, "dummyT"

    invoke-direct {v0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;-><init>(Landroid/content/Context;ILjava/lang/String;)V

    return-object v0
.end method

.method private getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;
    .registers 2

    .line 5049
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    if-eqz v0, :cond_11

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    if-eqz v0, :cond_11

    .line 5050
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    return-object v0

    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method private getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;
    .registers 2

    .line 5042
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    if-eqz v0, :cond_11

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    if-eqz v0, :cond_11

    .line 5043
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/textContainer;->getCurrentText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    return-object v0

    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method private getTextContainer()Lcom/imaginstudio/imagetools/pixellab/textContainer;
    .registers 2

    .line 5063
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->textContain:Lcom/imaginstudio/imagetools/pixellab/textContainer;

    return-object v0
.end method

.method static synthetic lambda$addControlsForMessage$10(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;I)V
    .registers 2

    .line 2455
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    return-void
.end method

.method static synthetic lambda$addControlsForMessage$17(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;I)V
    .registers 2

    .line 3126
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    return-void
.end method

.method public static newInstance(ILcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;Ljava/util/ArrayList;)Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;)",
            "Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;"
        }
    .end annotation

    .line 362
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;-><init>()V

    .line 363
    new-instance v1, Landroid/os/Bundle;

    const/4 v2, 0x2

    invoke-direct {v1, v2}, Landroid/os/Bundle;-><init>(I)V

    .line 364
    const-string v2, "editFor"

    invoke-virtual {v1, v2, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 365
    const-string p0, "type"

    invoke-virtual {v1, p0, p1}, Landroid/os/Bundle;->putSerializable(Ljava/lang/String;Ljava/io/Serializable;)V

    .line 366
    const-string p0, "references"

    invoke-virtual {v1, p0, p2}, Landroid/os/Bundle;->putStringArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 367
    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method

.method private setLParamMargin(Landroid/widget/LinearLayout$LayoutParams;I)V
    .registers 3

    .line 5018
    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->setLParamMarginHor(Landroid/widget/LinearLayout$LayoutParams;I)V

    .line 5019
    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->setLParamMarginVer(Landroid/widget/LinearLayout$LayoutParams;I)V

    return-void
.end method

.method private setLParamMarginHor(Landroid/widget/LinearLayout$LayoutParams;I)V
    .registers 3

    .line 5022
    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    .line 5023
    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    return-void
.end method

.method private setLParamMarginVer(Landroid/widget/LinearLayout$LayoutParams;I)V
    .registers 3

    .line 5026
    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    .line 5027
    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    return-void
.end method


# virtual methods
.method public DoBgImagesJob(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;I)V
    .registers 4

    .line 232
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    .line 234
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$2;

    invoke-direct {v0, p0, p2, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;Landroid/content/res/AssetManager;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;)V

    invoke-static {v0}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    return-void
.end method

.method public DoStickersJob(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;II)V
    .registers 11

    .line 111
    iput p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->currentStickersJob:I

    .line 112
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;->removeAll()V

    .line 113
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;->startLoading()V

    const/4 p2, 0x1

    .line 114
    const-string v0, "stickers"

    if-ne p3, p2, :cond_f

    :cond_d
    :goto_d
    move-object v5, v0

    goto :goto_1f

    :cond_f
    const/4 p2, 0x2

    if-ne p3, p2, :cond_15

    const-string v0, "emojis"

    goto :goto_d

    :cond_15
    sget-boolean p2, Lcom/imaginstudio/imagetools/pixellab/appDefault;->isPremium:Z

    if-eqz p2, :cond_d

    const/4 p2, 0x4

    if-ne p3, p2, :cond_d

    const-string v0, "pro_stickers"

    goto :goto_d

    .line 115
    :goto_1f
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {p2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v4

    .line 117
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;

    move-object v2, p0

    move-object v6, p1

    move v3, p3

    invoke-direct/range {v1 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ILandroid/content/res/AssetManager;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;)V

    invoke-static {v1}, Lcom/arasthel/asyncjob/AsyncJob;->doInBackground(Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;)V

    return-void
.end method

.method colorToPercent(I)I
    .registers 2

    mul-int/lit8 p1, p1, 0x64

    .line 5073
    div-int/lit16 p1, p1, 0xff

    return p1
.end method

.method public doCancelAction()V
    .registers 2

    .line 465
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAbility:Landroid/widget/ImageButton;

    invoke-virtual {v0}, Landroid/widget/ImageButton;->performClick()Z

    return-void
.end method

.method dpToPixels(I)I
    .registers 4

    .line 5068
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    int-to-float p1, p1

    .line 5069
    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    const/4 v1, 0x1

    invoke-static {v1, p1, v0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p1

    float-to-int p1, p1

    return p1
.end method

.method public getScroller()Landroid/widget/ScrollView;
    .registers 3

    .line 5014
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    const v1, 0x7f0a0208

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ScrollView;

    return-object v0
.end method

.method synthetic lambda$addControlsForMessage$0$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    .line 777
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->bg_layout:Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;

    invoke-virtual {p2, p3}, Lcom/imaginstudio/imagetools/pixellab/Image/BackgroundImageHolder;->setHue(I)V

    .line 778
    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$1$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;)V
    .registers 7

    .line 1333
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-virtual {v0, p3, v2, v1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setShape(Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;ZZ)V

    .line 1334
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;->rect:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/BoundedShape$ShapeLabel;

    if-ne p3, v0, :cond_f

    move p3, v2

    goto :goto_11

    :cond_f
    const/16 p3, 0x8

    :goto_11
    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setVisibility(I)V

    .line 1335
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->getVisibility()I

    move-result p1

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setVisibility(I)V

    .line 1336
    invoke-virtual {p2, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$11$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 9

    .line 2550
    invoke-virtual {p1, p7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 2551
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p1

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p2

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p3

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p4

    invoke-virtual {p5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p5

    invoke-virtual {p1, p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setEffects(IIII)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$12$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 9

    .line 2554
    invoke-virtual {p1, p7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 2555
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p1

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p2

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p3

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p4

    invoke-virtual {p5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p5

    invoke-virtual {p1, p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setEffects(IIII)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$13$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 9

    .line 2558
    invoke-virtual {p1, p7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 2559
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p1

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p2

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p3

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p4

    invoke-virtual {p5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p5

    invoke-virtual {p1, p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setEffects(IIII)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$14$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 9

    .line 2562
    invoke-virtual {p1, p7}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 2563
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p1

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p2

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p3

    invoke-virtual {p4}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p4

    invoke-virtual {p5}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->getBarValue()I

    move-result p5

    invoke-virtual {p1, p2, p3, p4, p5}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setEffects(IIII)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$15$com-imaginstudio-imagetools-pixellab-controls-optionExpand(IIII)V
    .registers 6

    .line 2566
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setEffects(IIII)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$16$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    .line 2600
    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 2601
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p1

    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->setShapeOpacity(I)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$18$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;)V
    .registers 3

    .line 3397
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->getTextSize()F

    move-result v0

    float-to-int v0, v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/slider_ui;->setBarValue(I)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$19$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V
    .registers 6

    .line 4579
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v0

    invoke-virtual {v0, p1, p2, p3, p4}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->setPerspectivePoints(Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;Landroid/graphics/PointF;)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$2$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    .line 1339
    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 1340
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setBorderRadius(I)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$3$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    .line 1343
    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 1344
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setOpacity(I)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$4$com-imaginstudio-imagetools-pixellab-controls-optionExpand(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 5

    .line 1347
    sget v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    if-ne p1, v0, :cond_c

    .line 1348
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setFillColor(I)V

    goto :goto_17

    .line 1349
    :cond_c
    sget p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-ne p1, p2, :cond_17

    .line 1350
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setFillGradient(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 1352
    :cond_17
    :goto_17
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground()V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$5$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    .line 1355
    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 1356
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setStroke_width(I)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$6$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    .line 1359
    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 1360
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setStroke_alpha(I)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$7$com-imaginstudio-imagetools-pixellab-controls-optionExpand(IILcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V
    .registers 5

    .line 1363
    sget v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_COLOR:I

    if-ne p1, v0, :cond_c

    .line 1364
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setStroke_colorFill(I)V

    goto :goto_17

    .line 1365
    :cond_c
    sget p2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/unifiedColor_selector;->TYPE_GRADIENT:I

    if-ne p1, p2, :cond_17

    .line 1366
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setStroke_gradientFill(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;)V

    .line 1368
    :cond_17
    :goto_17
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->updateBackground()V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$8$com-imaginstudio-imagetools-pixellab-controls-optionExpand(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V
    .registers 5

    .line 1371
    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/option_label;->setValue(I)V

    .line 1372
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setStroke_blur(I)V

    return-void
.end method

.method synthetic lambda$addControlsForMessage$9$com-imaginstudio-imagetools-pixellab-controls-optionExpand(I)V
    .registers 4

    .line 1374
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->shapesCreatorTool:Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;

    const/4 v1, 0x2

    if-ne p1, v1, :cond_a

    sget-object p1, Landroid/graphics/Paint$Cap;->SQUARE:Landroid/graphics/Paint$Cap;

    goto :goto_12

    :cond_a
    const/4 v1, 0x1

    if-ne p1, v1, :cond_10

    sget-object p1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    goto :goto_12

    :cond_10
    sget-object p1, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    :goto_12
    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapesCreator;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method

.method public onAttach(Landroid/content/Context;)V
    .registers 6

    .line 5092
    instance-of v0, p1, Landroid/app/Activity;

    const/4 v1, 0x0

    if-eqz v0, :cond_9

    move-object v0, p1

    check-cast v0, Landroid/app/Activity;

    goto :goto_a

    :cond_9
    move-object v0, v1

    :goto_a
    if-eqz v0, :cond_1d

    .line 5094
    const-class v2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    .line 5095
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    .line 5094
    invoke-virtual {v2, v3}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v2

    if-eqz v2, :cond_1b

    .line 5095
    move-object v1, v0

    check-cast v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    :cond_1b
    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    .line 5097
    :cond_1d
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onAttach(Landroid/content/Context;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 6

    const p3, 0x7f0d0042

    const/4 v0, 0x0

    .line 378
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    const/16 p1, 0x3c

    .line 380
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->newShapeSize:I

    .line 382
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    const p2, 0x7f0a0105

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->controlsLayout:Landroid/widget/LinearLayout;

    .line 383
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    const p2, 0x7f0a01c7

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAbility:Landroid/widget/ImageButton;

    .line 384
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    const p2, 0x7f0a01c9

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    .line 386
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    const p2, 0x7f0a01c8

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageButton;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->doneAbility:Landroid/widget/ImageButton;

    .line 388
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getArguments()Landroid/os/Bundle;

    move-result-object p1

    const-string p2, "editFor"

    invoke-virtual {p1, p2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    .line 389
    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$3;

    invoke-direct {p2, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;I)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelButtonListener:Landroid/view/View$OnClickListener;

    .line 422
    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$4;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->doneButtonListener:Landroid/view/View$OnClickListener;

    .line 432
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->doneAbility:Landroid/widget/ImageButton;

    invoke-virtual {p3, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 433
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelAbility:Landroid/widget/ImageButton;

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelButtonListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 435
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "type"

    invoke-virtual {p2, p3}, Landroid/os/Bundle;->getSerializable(Ljava/lang/String;)Ljava/io/Serializable;

    move-result-object p2

    check-cast p2, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    .line 436
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getArguments()Landroid/os/Bundle;

    move-result-object p3

    const-string v0, "references"

    invoke-virtual {p3, v0}, Landroid/os/Bundle;->getStringArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p3

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->references:Ljava/util/ArrayList;

    if-gez p1, :cond_8c

    const/16 p3, -0x10

    if-eq p1, p3, :cond_8c

    const/16 p3, -0x53

    if-ne p1, p3, :cond_e8

    .line 439
    :cond_8c
    sget-object p3, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->shape:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p2, p3, :cond_ad

    .line 441
    :try_start_90
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object p3

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object p3

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedShape()Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;

    move-result-object v1

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/ShapeObject/ShapeComponent;->reference:Ljava/lang/String;

    invoke-virtual {p2, p3, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V
    :try_end_a7
    .catch Ljava/lang/Exception; {:try_start_90 .. :try_end_a7} :catch_a8

    goto :goto_e8

    :catch_a8
    move-exception p2

    .line 443
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_e8

    .line 445
    :cond_ad
    sget-object p3, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->text:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p2, p3, :cond_ce

    .line 447
    :try_start_b1
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->history:Lcom/imaginstudio/imagetools/pixellab/undo/History;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object p3

    invoke-virtual {p3}, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->saveToBundle()Landroid/os/Bundle;

    move-result-object p3

    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getSelectedText()Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;

    move-result-object v1

    iget-object v1, v1, Lcom/imaginstudio/imagetools/pixellab/TextObject/TextComponent;->reference:Ljava/lang/String;

    invoke-virtual {p2, p3, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/undo/History;->addAction(Landroid/os/Bundle;Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;Ljava/lang/String;)V
    :try_end_c8
    .catch Ljava/lang/Exception; {:try_start_b1 .. :try_end_c8} :catch_c9

    goto :goto_e8

    :catch_c9
    move-exception p2

    .line 449
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    goto :goto_e8

    .line 451
    :cond_ce
    sget-object p3, Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;->multiple:Lcom/imaginstudio/imagetools/pixellab/undo/History$ComponentType;

    if-ne p2, p3, :cond_e8

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->references:Ljava/util/ArrayList;

    if-eqz p2, :cond_e8

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_e8

    .line 453
    :try_start_dc
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->callback:Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->references:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->saveStatesForReferences(Ljava/util/ArrayList;)V
    :try_end_e3
    .catch Ljava/lang/Exception; {:try_start_dc .. :try_end_e3} :catch_e4

    goto :goto_e8

    :catch_e4
    move-exception p2

    .line 455
    invoke-virtual {p2}, Ljava/lang/Exception;->printStackTrace()V

    .line 460
    :cond_e8
    :goto_e8
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->addControlsForMessage(I)V

    .line 462
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    return-object p1
.end method

.method public onDestroyView()V
    .registers 2

    .line 5080
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    const/4 v0, 0x1

    .line 5081
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelled:Z

    .line 5082
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity;

    if-eqz v0, :cond_11

    .line 5084
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/MainActivity;->doneEditing()V

    :cond_11
    const/4 v0, 0x0

    .line 5086
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    return-void
.end method

.method public onDetach()V
    .registers 1

    .line 5103
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDetach()V

    return-void
.end method

.method percentToColor(I)I
    .registers 2

    mul-int/lit16 p1, p1, 0xff

    .line 5076
    div-int/lit8 p1, p1, 0x64

    return p1
.end method

.method setResetAbility(Landroid/view/View$OnClickListener;)V
    .registers 4

    .line 5106
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 5107
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->resetAbility:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method public toNum(II)I
    .registers 3

    int-to-float p1, p1

    int-to-float p2, p2

    mul-float/2addr p1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    div-float/2addr p1, p2

    float-to-int p1, p1

    return p1
.end method

.method public toPercent(II)I
    .registers 3

    int-to-float p1, p1

    int-to-float p2, p2

    div-float/2addr p1, p2

    const/high16 p2, 0x42c80000    # 100.0f

    mul-float/2addr p1, p2

    float-to-int p1, p1

    return p1
.end method
