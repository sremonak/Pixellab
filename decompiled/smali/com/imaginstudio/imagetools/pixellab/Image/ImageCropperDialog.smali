.class public Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;
.super Landroid/app/AlertDialog;
.source "ImageCropperDialog.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;
    }
.end annotation


# instance fields
.field actualImSize:[I

.field actualImSizeCropped:[I

.field private aspectButtonsHolder:Landroid/widget/LinearLayout;

.field private cancelButton:Landroid/widget/ImageButton;

.field private circleButton:Landroid/widget/ImageButton;

.field cropListener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;

.field private dialogLayout:Landroid/view/View;

.field private flipHButton:Landroid/widget/ImageButton;

.field private flipVButton:Landroid/widget/ImageButton;

.field private image:Landroid/graphics/Bitmap;

.field private imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

.field private lParamsAspectButtons:Landroid/widget/LinearLayout$LayoutParams;

.field private lockButton:Landroid/widget/ImageButton;

.field private maximizeButton:Landroid/widget/ImageButton;

.field private okButton:Landroid/widget/ImageButton;

.field private rotateCCWButton:Landroid/widget/ImageButton;

.field private rotateCWButton:Landroid/widget/ImageButton;

.field private sizeIndicator:Landroid/widget/TextView;

.field useNewDims:Landroidx/appcompat/widget/AppCompatCheckBox;

.field zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

.field private zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;Landroid/graphics/RectF;IZZZZZ)V
    .registers 20

    .line 100
    invoke-direct/range {p0 .. p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x2

    .line 52
    new-array v0, p1, [I

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSizeCropped:[I

    const/4 v0, 0x0

    .line 94
    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->cropListener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;

    .line 101
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object v1

    const v2, 0x7f0d004a

    .line 102
    invoke-virtual {v1, v2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    .line 103
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->setView(Landroid/view/View;)V

    .line 105
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const v1, 0x7f0a0110

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    .line 107
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;

    move-object v2, p0

    move-object v3, p2

    move-object v5, p3

    move v6, p4

    move v7, p5

    move/from16 v4, p6

    move/from16 v8, p7

    move/from16 v9, p8

    invoke-direct/range {v1 .. v9}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;ZLandroid/graphics/RectF;IZZZ)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->post(Ljava/lang/Runnable;)Z

    .line 116
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a010f

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->rotateCWButton:Landroid/widget/ImageButton;

    .line 117
    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$4;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 123
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a010e

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->rotateCCWButton:Landroid/widget/ImageButton;

    .line 124
    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$5;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 130
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a010d

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->okButton:Landroid/widget/ImageButton;

    .line 132
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a010c

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockButton:Landroid/widget/ImageButton;

    .line 133
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a0109

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->circleButton:Landroid/widget/ImageButton;

    .line 134
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockButton:Landroid/widget/ImageButton;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$6;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$6;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 141
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->circleButton:Landroid/widget/ImageButton;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$7;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$7;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 149
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->circleButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, p5}, Landroid/widget/ImageButton;->setSelected(Z)V

    .line 150
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a0108

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->cancelButton:Landroid/widget/ImageButton;

    .line 151
    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$8;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$8;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 157
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a0107

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->maximizeButton:Landroid/widget/ImageButton;

    .line 158
    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$9;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$9;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 164
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a010a

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipHButton:Landroid/widget/ImageButton;

    .line 165
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a010b

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ImageButton;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipVButton:Landroid/widget/ImageButton;

    .line 166
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipHButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, v8}, Landroid/widget/ImageButton;->setSelected(Z)V

    .line 167
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipVButton:Landroid/widget/ImageButton;

    invoke-virtual {p2, v9}, Landroid/widget/ImageButton;->setSelected(Z)V

    .line 168
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipHButton:Landroid/widget/ImageButton;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$10;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$10;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 176
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipVButton:Landroid/widget/ImageButton;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$11;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$11;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {p2, p3}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 184
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a00b6

    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/LinearLayout;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->aspectButtonsHolder:Landroid/widget/LinearLayout;

    .line 185
    new-instance p2, Landroid/widget/LinearLayout$LayoutParams;

    const/16 p3, 0x28

    invoke-static {p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result p4

    invoke-static {p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result p3

    invoke-direct {p2, p4, p3}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lParamsAspectButtons:Landroid/widget/LinearLayout$LayoutParams;

    .line 187
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->dpToPxInt(I)I

    move-result p3

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->leftMargin:I

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->topMargin:I

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->bottomMargin:I

    iput p3, p2, Landroid/widget/LinearLayout$LayoutParams;->rightMargin:I

    const/4 p2, 0x1

    .line 188
    invoke-direct {p0, p2, p2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    const/16 p2, 0x10

    const/16 p3, 0x9

    .line 189
    invoke-direct {p0, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    const/4 p4, 0x4

    const/4 v0, 0x3

    .line 190
    invoke-direct {p0, p4, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    .line 191
    invoke-direct {p0, v0, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    .line 192
    invoke-direct {p0, p3, p2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    .line 193
    invoke-direct {p0, v0, p4}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    .line 194
    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    const/4 p1, 0x6

    .line 195
    invoke-direct {p0, p4, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    const/16 p2, 0x8

    .line 196
    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->addAspect(II)V

    .line 197
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a01b5

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->sizeIndicator:Landroid/widget/TextView;

    .line 198
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$$ExternalSyntheticLambda0;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->setListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview$OnCropPreviewAction;)V

    .line 205
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a0113

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    .line 206
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setChild(Landroid/view/View;)V

    .line 207
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->setZoomWidget(Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;)V

    .line 208
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a0112

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    .line 209
    iget-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    invoke-virtual {p3, p1}, Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;->setNotifyOnChange(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;)V

    .line 210
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomButton:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$12;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$12;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {p1, p3}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton;->setZoomListener(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ZoomButton$OnZoomEvent;)V

    .line 220
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    const p3, 0x7f0a0111

    invoke-virtual {p1, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/AppCompatCheckBox;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->useNewDims:Landroidx/appcompat/widget/AppCompatCheckBox;

    if-nez p9, :cond_1bb

    .line 222
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->sizeIndicator:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 223
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->useNewDims:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {p1, p2}, Landroidx/appcompat/widget/AppCompatCheckBox;->setVisibility(I)V

    .line 225
    :cond_1bb
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->okButton:Landroid/widget/ImageButton;

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$$ExternalSyntheticLambda1;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$$ExternalSyntheticLambda1;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)V

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    return-object p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/graphics/Bitmap;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->image:Landroid/graphics/Bitmap;

    return-object p0
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/widget/ImageButton;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$300(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/widget/ImageButton;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->circleButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$400(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/widget/ImageButton;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipHButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$500(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Landroid/widget/ImageButton;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->flipVButton:Landroid/widget/ImageButton;

    return-object p0
.end method

.method static synthetic access$600(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;)Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->zoomWidget:Lcom/imaginstudio/imagetools/pixellab/ZoomWidget;

    return-object p0
.end method

.method private addAspect(II)V
    .registers 5

    .line 240
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1, p1, p2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;-><init>(Landroid/content/Context;IILandroid/view/View$OnClickListener;)V

    .line 241
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f080174

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getDrawable(I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 242
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->aspectButtonsHolder:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lParamsAspectButtons:Landroid/widget/LinearLayout$LayoutParams;

    invoke-virtual {p1, v0, p2}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$new$0$com-imaginstudio-imagetools-pixellab-Image-ImageCropperDialog(FFZ)V
    .registers 8

    .line 199
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSize:[I

    if-eqz v0, :cond_3c

    .line 200
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSizeCropped:[I

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr p1, v2

    aget v3, v0, p3

    int-to-float v3, v3

    mul-float/2addr p1, v3

    float-to-int p1, p1

    const/4 v3, 0x0

    aput p1, v1, v3

    div-float/2addr p2, v2

    const/4 p1, 0x1

    xor-int/2addr p3, p1

    .line 201
    aget p3, v0, p3

    int-to-float p3, p3

    mul-float/2addr p2, p3

    float-to-int p2, p2

    aput p2, v1, p1

    .line 202
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->sizeIndicator:Landroid/widget/TextView;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSizeCropped:[I

    aget v0, v0, v3

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "x"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSizeCropped:[I

    aget p1, v0, p1

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_3c
    return-void
.end method

.method synthetic lambda$new$1$com-imaginstudio-imagetools-pixellab-Image-ImageCropperDialog(Landroid/view/View;)V
    .registers 9

    .line 226
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->cropListener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;

    if-eqz p1, :cond_41

    .line 227
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getCropBounds()Landroid/graphics/RectF;

    move-result-object v1

    if-eqz v1, :cond_41

    .line 229
    invoke-virtual {v1}, Landroid/graphics/RectF;->width()F

    move-result p1

    const/4 v0, 0x0

    cmpl-float p1, p1, v0

    if-lez p1, :cond_41

    invoke-virtual {v1}, Landroid/graphics/RectF;->height()F

    move-result p1

    cmpl-float p1, p1, v0

    if-lez p1, :cond_41

    .line 230
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->cropListener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->getImageRotation()I

    move-result v2

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    iget-boolean v3, p1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->circularCrop:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    iget-boolean v4, p1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipH:Z

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    iget-boolean v5, p1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->flipV:Z

    .line 231
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->useNewDims:Landroidx/appcompat/widget/AppCompatCheckBox;

    invoke-virtual {p1}, Landroidx/appcompat/widget/AppCompatCheckBox;->isChecked()Z

    move-result p1

    if-eqz p1, :cond_3c

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSizeCropped:[I

    goto :goto_3d

    :cond_3c
    const/4 p1, 0x0

    :goto_3d
    move-object v6, p1

    .line 230
    invoke-interface/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;->cropDone(Landroid/graphics/RectF;IZZZ[I)V

    .line 235
    :cond_41
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dismiss()V

    return-void
.end method

.method loadImage(Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;II)V
    .registers 9

    const/4 v0, 0x0

    .line 257
    :try_start_1
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->checkValid()Z

    move-result v1

    if-eqz v1, :cond_9c

    .line 258
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->local_file:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    const/4 v3, 0x1

    if-ne v1, v2, :cond_2f

    .line 259
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromPath(Ljava/lang/String;)[I

    move-result-object v1

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSize:[I

    .line 260
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object p1

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSize:[I

    aget v2, v1, v0

    aget v1, v1, v3

    invoke-static {v2, v1, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result p2

    invoke-static {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getBitmapFromPath(Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->image:Landroid/graphics/Bitmap;

    return-void

    .line 261
    :cond_2f
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getSourceType()Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    move-result-object v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;->assets:Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource$SourceType;

    if-ne v1, v2, :cond_9c

    .line 262
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object v1

    .line 263
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->isAssetFolder()Z

    move-result v2

    if-eqz v2, :cond_67

    .line 264
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v2

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/ImageInfo/ImageSource;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    .line 265
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object p1, p1, v0

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 267
    :cond_67
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {v1, p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getDimensionsFromAssets(Ljava/lang/String;Landroid/content/Context;)[I

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSize:[I

    .line 268
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->actualImSize:[I

    aget v4, v2, v0

    aget v2, v2, v3

    invoke-static {v4, v2, p2, p3}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getInSampleSize(IIII)I

    move-result p2

    invoke-static {p1, v1, p2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->loadBitmapFromAsset(Landroid/content/Context;Ljava/lang/String;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->image:Landroid/graphics/Bitmap;
    :try_end_89
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_89} :catch_8a

    return-void

    .line 273
    :catch_8a
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dialogLayout:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "Error loading image"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 274
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->dismiss()V

    :cond_9c
    return-void
.end method

.method public lockAspect(Z)V
    .registers 4

    .line 76
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    if-eqz v0, :cond_11

    .line 77
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;Z)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->post(Ljava/lang/Runnable;)Z

    .line 83
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockButton:Landroid/widget/ImageButton;

    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setSelected(Z)V

    :cond_11
    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 56
    instance-of v0, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;

    if-eqz v0, :cond_1a

    .line 57
    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;

    .line 58
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    if-eqz v0, :cond_1a

    .line 59
    iget v1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;->aspectX:I

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/aspectButton;->aspectY:I

    invoke-virtual {v0, v1, p1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->setAspectAndLock(II)V

    .line 60
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockButton:Landroid/widget/ImageButton;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->lockAspect:Z

    invoke-virtual {p1, v0}, Landroid/widget/ImageButton;->setSelected(Z)V

    :cond_1a
    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 247
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    .line 248
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    if-eqz p1, :cond_1a

    .line 249
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setLayout(II)V

    .line 250
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    :cond_1a
    return-void
.end method

.method public setAspectAndLock(II)V
    .registers 5

    .line 65
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->imagePreview:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;

    if-eqz v0, :cond_12

    .line 66
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$1;

    invoke-direct {v1, p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;II)V

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropPreview;->post(Ljava/lang/Runnable;)Z

    .line 72
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->lockButton:Landroid/widget/ImageButton;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/ImageButton;->setSelected(Z)V

    :cond_12
    return-void
.end method

.method public setCircularSupported(Z)V
    .registers 3

    .line 88
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->circleButton:Landroid/widget/ImageButton;

    if-eqz p1, :cond_6

    const/4 p1, 0x0

    goto :goto_8

    :cond_6
    const/16 p1, 0x8

    :goto_8
    invoke-virtual {v0, p1}, Landroid/widget/ImageButton;->setVisibility(I)V

    return-void
.end method

.method public setCropListener(Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;)V
    .registers 2

    .line 96
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog;->cropListener:Lcom/imaginstudio/imagetools/pixellab/Image/ImageCropperDialog$OnCropEventListener;

    return-void
.end method
