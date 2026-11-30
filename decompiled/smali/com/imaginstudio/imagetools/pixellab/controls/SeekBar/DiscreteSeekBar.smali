.class public Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;
.super Landroid/view/View;
.source "DiscreteSeekBar.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$DefaultNumericTransformer;,
        Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;,
        Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;,
        Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;
    }
.end annotation


# static fields
.field private static final DEFAULT_FORMATTER:Ljava/lang/String; = "%d"

.field private static final FOCUSED_STATE:I = 0x101009c

.field private static final INDICATOR_DELAY_FOR_TAPS:I = 0x96

.field private static final PRESSED_STATE:I = 0x10100a7

.field private static final PROGRESS_ANIMATION_DURATION:I = 0xfa

.field private static final isLollipopOrGreater:Z


# instance fields
.field private bubbleEnabled:Z

.field private mAddedTouchBounds:I

.field private mAllowTrackClick:Z

.field private mAnimationPosition:F

.field private mAnimationTarget:I

.field private mDownX:F

.field private mDragOffset:I

.field private mFloaterListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

.field private mFormatBuilder:Ljava/lang/StringBuilder;

.field mFormatter:Ljava/util/Formatter;

.field private mIndicator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

.field private mIndicatorFormatter:Ljava/lang/String;

.field private mInvalidateRect:Landroid/graphics/Rect;

.field private mIsDragging:Z

.field private mKeyProgressIncrement:I

.field private mMax:I

.field private mMin:I

.field private mMirrorForRtl:Z

.field private mNumericTransformer:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;

.field private mPositionAnimator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat;

.field private mPublicChangeListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;

.field private mRipple:Landroid/graphics/drawable/Drawable;

.field private mScrubber:Landroid/graphics/drawable/Drawable;

.field private mScrubberHeight:I

.field private mShowIndicatorRunnable:Ljava/lang/Runnable;

.field private mTempRect:Landroid/graphics/Rect;

.field private mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

.field private mTouchSlop:F

.field private mTrack:Landroid/graphics/drawable/Drawable;

.field private mTrackHeight:I

.field private mValue:I

.field private notifyButtonAsStopTrack:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x1

    .line 130
    sput-boolean v0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isLollipopOrGreater:Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    const/4 v0, 0x0

    .line 174
    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const v0, 0x7f1200c6

    .line 178
    invoke-direct {p0, p1, p2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 14

    .line 182
    invoke-direct {p0, p1, p2, p3}, Landroid/view/View;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 v0, 0x1

    .line 150
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mKeyProgressIncrement:I

    const/4 v1, 0x0

    .line 151
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMirrorForRtl:Z

    .line 152
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAllowTrackClick:Z

    .line 162
    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->bubbleEnabled:Z

    .line 164
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mInvalidateRect:Landroid/graphics/Rect;

    .line 165
    new-instance v2, Landroid/graphics/Rect;

    invoke-direct {v2}, Landroid/graphics/Rect;-><init>()V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mTempRect:Landroid/graphics/Rect;

    .line 902
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$2;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mShowIndicatorRunnable:Ljava/lang/Runnable;

    .line 927
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$3;

    invoke-direct {v2, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V

    iput-object v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mFloaterListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

    .line 183
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setFocusable(Z)V

    .line 184
    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setWillNotDraw(Z)V

    .line 186
    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result v2

    int-to-float v2, v2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mTouchSlop:F

    .line 187
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->density:F

    const/high16 v3, 0x3f800000    # 1.0f

    mul-float/2addr v3, v2

    float-to-int v3, v3

    .line 188
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mTrackHeight:I

    const/high16 v3, 0x40800000    # 4.0f

    mul-float/2addr v3, v2

    float-to-int v3, v3

    .line 189
    iput v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mScrubberHeight:I

    const/high16 v3, 0x41400000    # 12.0f

    mul-float/2addr v3, v2

    float-to-int v3, v3

    const/high16 v4, 0x42000000    # 32.0f

    mul-float/2addr v2, v4

    float-to-int v2, v2

    sub-int/2addr v2, v3

    .line 194
    div-int/lit8 v2, v2, 0x2

    iput v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    .line 197
    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/R$styleable;->DiscreteSeekBar:[I

    const v4, 0x7f04009a

    invoke-virtual {p1, p2, v2, v4, p3}, Landroid/content/Context;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v2

    const/16 v4, 0x8

    .line 203
    iget-boolean v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMirrorForRtl:Z

    invoke-virtual {v2, v4, v5}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMirrorForRtl:Z

    .line 204
    iget-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAllowTrackClick:Z

    invoke-virtual {v2, v1, v4}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result v4

    iput-boolean v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAllowTrackClick:Z

    .line 209
    new-instance v4, Landroid/util/TypedValue;

    invoke-direct {v4}, Landroid/util/TypedValue;-><init>()V

    const/4 v5, 0x6

    .line 211
    invoke-virtual {v2, v5, v4}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    move-result v6

    const/4 v7, 0x5

    const/16 v8, 0x64

    if-eqz v6, :cond_94

    .line 212
    iget v6, v4, Landroid/util/TypedValue;->type:I

    if-ne v6, v7, :cond_90

    .line 213
    invoke-virtual {v2, v5, v8}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v8

    goto :goto_94

    .line 215
    :cond_90
    invoke-virtual {v2, v5, v8}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v8

    :cond_94
    :goto_94
    const/4 v5, 0x7

    .line 218
    invoke-virtual {v2, v5, v4}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    move-result v6

    if-eqz v6, :cond_a9

    .line 219
    iget v6, v4, Landroid/util/TypedValue;->type:I

    if-ne v6, v7, :cond_a4

    .line 220
    invoke-virtual {v2, v5, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v5

    goto :goto_aa

    .line 222
    :cond_a4
    invoke-virtual {v2, v5, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v5

    goto :goto_aa

    :cond_a9
    move v5, v1

    :goto_aa
    const/16 v6, 0xc

    .line 225
    invoke-virtual {v2, v6, v4}, Landroid/content/res/TypedArray;->getValue(ILandroid/util/TypedValue;)Z

    move-result v9

    if-eqz v9, :cond_c0

    .line 226
    iget v4, v4, Landroid/util/TypedValue;->type:I

    if-ne v4, v7, :cond_bb

    .line 227
    invoke-virtual {v2, v6, v1}, Landroid/content/res/TypedArray;->getDimensionPixelSize(II)I

    move-result v4

    goto :goto_c1

    .line 229
    :cond_bb
    invoke-virtual {v2, v6, v1}, Landroid/content/res/TypedArray;->getInteger(II)I

    move-result v4

    goto :goto_c1

    :cond_c0
    move v4, v1

    .line 233
    :goto_c1
    iput v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    add-int/lit8 v6, v5, 0x1

    .line 234
    invoke-static {v6, v8}, Ljava/lang/Math;->max(II)I

    move-result v6

    iput v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    .line 235
    invoke-static {v8, v4}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-static {v5, v4}, Ljava/lang/Math;->max(II)I

    move-result v4

    iput v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mValue:I

    .line 236
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateKeyboardRange()V

    const/4 v4, 0x4

    .line 238
    invoke-virtual {v2, v4}, Landroid/content/res/TypedArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicatorFormatter:Ljava/lang/String;

    const/16 v4, 0xb

    .line 240
    invoke-virtual {v2, v4}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v4

    const/16 v5, 0x9

    .line 241
    invoke-virtual {v2, v5}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v5

    const/16 v6, 0xa

    .line 242
    invoke-virtual {v2, v6}, Landroid/content/res/TypedArray;->getColorStateList(I)Landroid/content/res/ColorStateList;

    move-result-object v6

    .line 243
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isInEditMode()Z

    move-result v7

    if-eqz v7, :cond_10b

    if-nez v6, :cond_10b

    .line 245
    new-instance v6, Landroid/content/res/ColorStateList;

    new-array v8, v1, [I

    new-array v9, v0, [[I

    aput-object v8, v9, v1

    const v8, -0xbbbbbc

    filled-new-array {v8}, [I

    move-result-object v8

    invoke-direct {v6, v9, v8}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    :cond_10b
    if-eqz v7, :cond_121

    if-nez v4, :cond_121

    .line 248
    new-instance v4, Landroid/content/res/ColorStateList;

    new-array v8, v1, [I

    new-array v9, v0, [[I

    aput-object v8, v9, v1

    const v8, -0x777778

    filled-new-array {v8}, [I

    move-result-object v8

    invoke-direct {v4, v9, v8}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    :cond_121
    if-eqz v7, :cond_137

    if-nez v5, :cond_137

    .line 251
    new-instance v5, Landroid/content/res/ColorStateList;

    new-array v8, v1, [I

    new-array v9, v0, [[I

    aput-object v8, v9, v1

    const v8, -0xff6978

    filled-new-array {v8}, [I

    move-result-object v8

    invoke-direct {v5, v9, v8}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    .line 253
    :cond_137
    invoke-static {v6}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/SeekBarCompat;->getRipple(Landroid/content/res/ColorStateList;)Landroid/graphics/drawable/Drawable;

    move-result-object v6

    iput-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mRipple:Landroid/graphics/drawable/Drawable;

    .line 254
    sget-boolean v8, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isLollipopOrGreater:Z

    if-eqz v8, :cond_145

    .line 255
    invoke-static {p0, v6}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/SeekBarCompat;->setBackground(Landroid/view/View;Landroid/graphics/drawable/Drawable;)V

    goto :goto_148

    .line 257
    :cond_145
    invoke-virtual {v6, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 261
    :goto_148
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/TrackRectDrawable;

    invoke-direct {v6, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/TrackRectDrawable;-><init>(Landroid/content/res/ColorStateList;)V

    .line 262
    iput-object v6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mTrack:Landroid/graphics/drawable/Drawable;

    .line 263
    invoke-virtual {v6, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 265
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/TrackRectDrawable;

    invoke-direct {v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/TrackRectDrawable;-><init>(Landroid/content/res/ColorStateList;)V

    .line 266
    iput-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mScrubber:Landroid/graphics/drawable/Drawable;

    .line 267
    invoke-virtual {v4, p0}, Landroid/graphics/drawable/Drawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 269
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-direct {v4, v5, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;-><init>(Landroid/content/res/ColorStateList;I)V

    .line 270
    iput-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    .line 271
    invoke-virtual {v4, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->setCallback(Landroid/graphics/drawable/Drawable$Callback;)V

    .line 272
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->getIntrinsicWidth()I

    move-result v4

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {v5}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->getIntrinsicHeight()I

    move-result v5

    invoke-virtual {v3, v1, v1, v4, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->setBounds(IIII)V

    if-nez v7, :cond_189

    .line 276
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    invoke-direct {p0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->convertValueToMessage(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, p1, p2, p3, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;ILjava/lang/String;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    .line 277
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mFloaterListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;

    invoke-virtual {v1, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->setListener(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/MarkerDrawable$MarkerAnimationListener;)V

    :cond_189
    const/4 p1, 0x3

    .line 280
    invoke-virtual {v2, p1, v0}, Landroid/content/res/TypedArray;->getBoolean(IZ)Z

    move-result p1

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setBubbleEnabled(Z)V

    .line 282
    invoke-virtual {v2}, Landroid/content/res/TypedArray;->recycle()V

    .line 284
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$DefaultNumericTransformer;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$DefaultNumericTransformer;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$1;)V

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setNumericTransformer(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;)V

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V
    .registers 1

    .line 52
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->showFloater()V

    return-void
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;
    .registers 1

    .line 52
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    return-object p0
.end method

.method private attemptClaimDrag()V
    .registers 3

    .line 896
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_a

    const/4 v1, 0x1

    .line 898
    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_a
    return-void
.end method

.method private convertValueToMessage(I)Ljava/lang/String;
    .registers 7

    .line 625
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicatorFormatter:Ljava/lang/String;

    if-eqz v0, :cond_5

    goto :goto_7

    :cond_5
    const-string v0, "%d"

    .line 634
    :goto_7
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mFormatter:Ljava/util/Formatter;

    const/4 v2, 0x0

    if-eqz v1, :cond_21

    invoke-virtual {v1}, Ljava/util/Formatter;->locale()Ljava/util/Locale;

    move-result-object v1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/Locale;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b

    goto :goto_21

    .line 643
    :cond_1b
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mFormatBuilder:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->setLength(I)V

    goto :goto_4c

    .line 635
    :cond_21
    :goto_21
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    add-int/2addr v1, v3

    .line 636
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mFormatBuilder:Ljava/lang/StringBuilder;

    if-nez v3, :cond_3c

    .line 637
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    iput-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mFormatBuilder:Ljava/lang/StringBuilder;

    goto :goto_3f

    .line 639
    :cond_3c
    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->ensureCapacity(I)V

    .line 641
    :goto_3f
    new-instance v1, Ljava/util/Formatter;

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mFormatBuilder:Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-direct {v1, v3, v4}, Ljava/util/Formatter;-><init>(Ljava/lang/Appendable;Ljava/util/Locale;)V

    iput-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mFormatter:Ljava/util/Formatter;

    .line 645
    :goto_4c
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mFormatter:Ljava/util/Formatter;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object p1, v3, v2

    invoke-virtual {v1, v0, v3}, Ljava/util/Formatter;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/util/Formatter;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/Formatter;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getAnimatedProgress()I
    .registers 2

    .line 745
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isAnimationRunning()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getAnimationTarget()I

    move-result v0

    return v0

    :cond_b
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mValue:I

    return v0
.end method

.method private getAnimationTarget()I
    .registers 2

    .line 780
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAnimationTarget:I

    return v0
.end method

.method private hideFloater()V
    .registers 2

    .line 920
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mShowIndicatorRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 921
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_14

    .line 922
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->dismiss()V

    const/4 v0, 0x0

    .line 923
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->notifyBubble(Z)V

    :cond_14
    return-void
.end method

.method private isDragging()Z
    .registers 2

    .line 710
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIsDragging:Z

    return v0
.end method

.method private isInScrollingContainer()Z
    .registers 2

    .line 678
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/SeekBarCompat;->isInScrollingContainer(Landroid/view/ViewParent;)Z

    move-result v0

    return v0
.end method

.method private notifyBubble(Z)V
    .registers 2

    if-eqz p1, :cond_6

    .line 479
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->onShowBubble()V

    return-void

    .line 481
    :cond_6
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->onHideBubble()V

    return-void
.end method

.method private notifyProgress(IZ)V
    .registers 4

    .line 471
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mPublicChangeListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;

    if-eqz v0, :cond_7

    .line 472
    invoke-interface {v0, p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;->onProgressChanged(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;IZ)V

    .line 474
    :cond_7
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->onValueChanged(I)V

    return-void
.end method

.method private setHotspot(FF)V
    .registers 4

    .line 887
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mRipple:Landroid/graphics/drawable/Drawable;

    invoke-static {v0, p1, p2}, Landroidx/core/graphics/drawable/DrawableCompat;->setHotspot(Landroid/graphics/drawable/Drawable;FF)V

    return-void
.end method

.method private setProgress(IZ)V
    .registers 5

    .line 417
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    invoke-static {v1, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-static {v0, p1}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 418
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isAnimationRunning()Z

    move-result v0

    if-eqz v0, :cond_17

    .line 419
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mPositionAnimator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat;->cancel()V

    .line 422
    :cond_17
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mValue:I

    if-eq v0, p1, :cond_26

    .line 423
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mValue:I

    .line 424
    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->notifyProgress(IZ)V

    .line 425
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateProgressMessage(I)V

    .line 426
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateThumbPosFromCurrentProgress()V

    :cond_26
    return-void
.end method

.method private showFloater()V
    .registers 3

    .line 910
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isBubbleEnabled()Z

    move-result v0

    if-eqz v0, :cond_20

    .line 911
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_20

    .line 912
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->animateToPressed()V

    .line 913
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v1

    invoke-virtual {v0, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->showIndicator(Landroid/view/View;Landroid/graphics/Rect;)V

    const/4 v0, 0x1

    .line 914
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->notifyBubble(Z)V

    :cond_20
    return-void
.end method

.method private startDragging(Landroid/view/MotionEvent;Z)Z
    .registers 6

    .line 682
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mTempRect:Landroid/graphics/Rect;

    .line 683
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->copyBounds(Landroid/graphics/Rect;)V

    .line 685
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    neg-int v2, v1

    neg-int v1, v1

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Rect;->inset(II)V

    .line 686
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v1

    float-to-int v1, v1

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    float-to-int v2, v2

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Rect;->contains(II)Z

    move-result v1

    iput-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIsDragging:Z

    const/4 v2, 0x1

    if-nez v1, :cond_43

    .line 687
    iget-boolean v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAllowTrackClick:Z

    if-eqz v1, :cond_43

    if-nez p2, :cond_43

    .line 690
    iput-boolean v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIsDragging:Z

    .line 691
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result p2

    div-int/lit8 p2, p2, 0x2

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    sub-int/2addr p2, v1

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mDragOffset:I

    .line 692
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateDragging(Landroid/view/MotionEvent;)V

    .line 694
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {p2, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->copyBounds(Landroid/graphics/Rect;)V

    .line 695
    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    neg-int v1, p2

    neg-int p2, p2

    invoke-virtual {v0, v1, p2}, Landroid/graphics/Rect;->inset(II)V

    .line 697
    :cond_43
    iget-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIsDragging:Z

    if-eqz p2, :cond_6e

    .line 698
    invoke-virtual {p0, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setPressed(Z)V

    .line 699
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->attemptClaimDrag()V

    .line 700
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-direct {p0, p2, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setHotspot(FF)V

    .line 701
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget p2, v0, Landroid/graphics/Rect;->left:I

    int-to-float p2, p2

    sub-float/2addr p1, p2

    iget p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    int-to-float p2, p2

    sub-float/2addr p1, p2

    float-to-int p1, p1

    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mDragOffset:I

    .line 702
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mPublicChangeListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;

    if-eqz p1, :cond_6e

    .line 703
    invoke-interface {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;->onStartTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V

    .line 706
    :cond_6e
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIsDragging:Z

    return p1
.end method

.method private stopDragging()V
    .registers 2

    .line 714
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mPublicChangeListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;

    if-eqz v0, :cond_7

    .line 715
    invoke-interface {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;->onStopTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V

    :cond_7
    const/4 v0, 0x0

    .line 717
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIsDragging:Z

    .line 718
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setPressed(Z)V

    return-void
.end method

.method private updateDragging(Landroid/view/MotionEvent;)V
    .registers 7

    .line 795
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setHotspot(FF)V

    .line 796
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    float-to-int p1, p1

    .line 797
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 798
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 799
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    .line 800
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mDragOffset:I

    sub-int/2addr p1, v2

    add-int/2addr p1, v0

    .line 801
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getPaddingLeft()I

    move-result v2

    add-int/2addr v2, v0

    add-int/2addr v2, v1

    .line 802
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getPaddingRight()I

    move-result v4

    add-int/2addr v4, v0

    add-int/2addr v4, v1

    sub-int/2addr v3, v4

    if-ge p1, v2, :cond_37

    move p1, v2

    goto :goto_3a

    :cond_37
    if-le p1, v3, :cond_3a

    move p1, v3

    :cond_3a
    :goto_3a
    sub-int/2addr v3, v2

    sub-int/2addr p1, v2

    int-to-float p1, p1

    int-to-float v0, v3

    div-float/2addr p1, v0

    .line 811
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_49

    const/high16 v0, 0x3f800000    # 1.0f

    sub-float p1, v0, p1

    .line 814
    :cond_49
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr p1, v0

    int-to-float v0, v1

    add-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v0, 0x1

    .line 815
    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setProgress(IZ)V

    return-void
.end method

.method private updateFromDrawableState()V
    .registers 9

    .line 590
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getDrawableState()[I

    move-result-object v0

    .line 593
    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    move v4, v3

    :goto_8
    if-ge v2, v1, :cond_1d

    aget v5, v0, v2

    const v6, 0x101009c

    const/4 v7, 0x1

    if-ne v5, v6, :cond_14

    move v3, v7

    goto :goto_1a

    :cond_14
    const v6, 0x10100a7

    if-ne v5, v6, :cond_1a

    move v4, v7

    :cond_1a
    :goto_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    .line 600
    :cond_1d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_34

    if-nez v3, :cond_27

    if-eqz v4, :cond_34

    .line 603
    :cond_27
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mShowIndicatorRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 604
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mShowIndicatorRunnable:Ljava/lang/Runnable;

    const-wide/16 v2, 0x96

    invoke-virtual {p0, v1, v2, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_37

    .line 606
    :cond_34
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->hideFloater()V

    .line 608
    :goto_37
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->setState([I)Z

    .line 609
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mTrack:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 610
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mScrubber:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    .line 611
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mRipple:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v1, v0}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    return-void
.end method

.method private updateKeyboardRange()V
    .registers 4

    .line 516
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    sub-int/2addr v0, v1

    .line 517
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mKeyProgressIncrement:I

    if-eqz v1, :cond_11

    div-int v1, v0, v1

    const/16 v2, 0x14

    if-le v1, v2, :cond_10

    goto :goto_11

    :cond_10
    return-void

    :cond_11
    :goto_11
    int-to-float v0, v0

    const/high16 v1, 0x41a00000    # 20.0f

    div-float/2addr v0, v1

    .line 520
    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mKeyProgressIncrement:I

    return-void
.end method

.method private updateProgressFromAnimation(F)V
    .registers 7

    .line 819
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 820
    invoke-virtual {v0}, Landroid/graphics/Rect;->width()I

    move-result v0

    div-int/lit8 v0, v0, 0x2

    .line 821
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    .line 822
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getPaddingLeft()I

    move-result v2

    add-int/2addr v2, v0

    add-int/2addr v2, v1

    .line 823
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getPaddingRight()I

    move-result v4

    add-int/2addr v4, v0

    add-int/2addr v4, v1

    sub-int/2addr v3, v4

    sub-int/2addr v3, v2

    .line 825
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    sub-int/2addr v0, v1

    int-to-float v0, v0

    mul-float/2addr v0, p1

    int-to-float v1, v1

    add-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    .line 828
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getProgress()I

    move-result v1

    if-eq v0, v1, :cond_3c

    .line 829
    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mValue:I

    const/4 v1, 0x1

    .line 830
    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->notifyProgress(IZ)V

    .line 831
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateProgressMessage(I)V

    :cond_3c
    int-to-float v0, v3

    mul-float/2addr p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    .line 834
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateThumbPos(I)V

    return-void
.end method

.method private updateProgressMessage(I)V
    .registers 4

    .line 615
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_29

    .line 616
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mNumericTransformer:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;->useStringTransform()Z

    move-result v0

    if-eqz v0, :cond_1a

    .line 617
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mNumericTransformer:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;

    invoke-virtual {v1, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;->transformToString(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->setValue(Ljava/lang/CharSequence;)V

    return-void

    .line 619
    :cond_1a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mNumericTransformer:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;

    invoke-virtual {v1, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;->transform(I)I

    move-result p1

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->convertValueToMessage(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->setValue(Ljava/lang/CharSequence;)V

    :cond_29
    return-void
.end method

.method private updateThumbPos(I)V
    .registers 8

    .line 853
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->getIntrinsicWidth()I

    move-result v0

    .line 854
    div-int/lit8 v1, v0, 0x2

    .line 856
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isRtl()Z

    move-result v2

    if-eqz v2, :cond_1e

    .line 857
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getWidth()I

    move-result v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getPaddingRight()I

    move-result v3

    sub-int/2addr v2, v3

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    sub-int/2addr v2, v3

    sub-int p1, v2, p1

    sub-int/2addr p1, v0

    goto :goto_26

    .line 860
    :cond_1e
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getPaddingLeft()I

    move-result v2

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    add-int/2addr v2, v3

    add-int/2addr p1, v2

    .line 863
    :goto_26
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mInvalidateRect:Landroid/graphics/Rect;

    invoke-virtual {v3, v4}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->copyBounds(Landroid/graphics/Rect;)V

    .line 864
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mInvalidateRect:Landroid/graphics/Rect;

    iget v4, v4, Landroid/graphics/Rect;->top:I

    add-int/2addr v0, p1

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mInvalidateRect:Landroid/graphics/Rect;

    iget v5, v5, Landroid/graphics/Rect;->bottom:I

    invoke-virtual {v3, p1, v4, v0, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->setBounds(IIII)V

    .line 865
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isRtl()Z

    move-result v0

    if-eqz v0, :cond_54

    .line 866
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mScrubber:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    sub-int/2addr v2, v1

    iput v2, v0, Landroid/graphics/Rect;->right:I

    .line 867
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mScrubber:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    add-int/2addr p1, v1

    iput p1, v0, Landroid/graphics/Rect;->left:I

    goto :goto_66

    .line 869
    :cond_54
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mScrubber:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    add-int/2addr v2, v1

    iput v2, v0, Landroid/graphics/Rect;->left:I

    .line 870
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mScrubber:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0}, Landroid/graphics/drawable/Drawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    add-int/2addr p1, v1

    iput p1, v0, Landroid/graphics/Rect;->right:I

    .line 872
    :goto_66
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mTempRect:Landroid/graphics/Rect;

    .line 873
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->copyBounds(Landroid/graphics/Rect;)V

    .line 874
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_7c

    .line 875
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    invoke-virtual {p1}, Landroid/graphics/Rect;->centerX()I

    move-result v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->move(I)V

    .line 878
    :cond_7c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mInvalidateRect:Landroid/graphics/Rect;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    neg-int v2, v1

    neg-int v1, v1

    invoke-virtual {v0, v2, v1}, Landroid/graphics/Rect;->inset(II)V

    .line 879
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    neg-int v1, v0

    neg-int v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/graphics/Rect;->inset(II)V

    .line 880
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mInvalidateRect:Landroid/graphics/Rect;

    invoke-virtual {v0, p1}, Landroid/graphics/Rect;->union(Landroid/graphics/Rect;)V

    .line 881
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mRipple:Landroid/graphics/drawable/Drawable;

    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget v2, p1, Landroid/graphics/Rect;->top:I

    iget v3, p1, Landroid/graphics/Rect;->right:I

    iget p1, p1, Landroid/graphics/Rect;->bottom:I

    invoke-static {v0, v1, v2, v3, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/SeekBarCompat;->setHotspotBounds(Landroid/graphics/drawable/Drawable;IIII)V

    .line 882
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mInvalidateRect:Landroid/graphics/Rect;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->invalidate(Landroid/graphics/Rect;)V

    return-void
.end method

.method private updateThumbPosFromCurrentProgress()V
    .registers 7

    .line 838
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->getIntrinsicWidth()I

    move-result v0

    .line 839
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    .line 840
    div-int/lit8 v0, v0, 0x2

    .line 841
    iget v2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mValue:I

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    sub-int/2addr v2, v3

    int-to-float v2, v2

    iget v4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    sub-int/2addr v4, v3

    int-to-float v3, v4

    div-float/2addr v2, v3

    .line 844
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getPaddingLeft()I

    move-result v3

    add-int/2addr v3, v0

    add-int/2addr v3, v1

    .line 845
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getWidth()I

    move-result v4

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getPaddingRight()I

    move-result v5

    add-int/2addr v5, v0

    add-int/2addr v5, v1

    sub-int/2addr v4, v5

    sub-int/2addr v4, v3

    int-to-float v0, v4

    mul-float/2addr v2, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr v2, v0

    float-to-int v0, v2

    .line 849
    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateThumbPos(I)V

    return-void
.end method


# virtual methods
.method animateSetProgress(I)V
    .registers 4

    .line 754
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isAnimationRunning()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getAnimationPosition()F

    move-result v0

    goto :goto_10

    :cond_b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getProgress()I

    move-result v0

    int-to-float v0, v0

    .line 756
    :goto_10
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    if-ge p1, v1, :cond_16

    :goto_14
    move p1, v1

    goto :goto_1b

    .line 758
    :cond_16
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    if-le p1, v1, :cond_1b

    goto :goto_14

    .line 763
    :cond_1b
    :goto_1b
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mPositionAnimator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat;

    if-eqz v1, :cond_22

    .line 764
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat;->cancel()V

    .line 767
    :cond_22
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAnimationTarget:I

    int-to-float p1, p1

    .line 768
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$1;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V

    invoke-static {v0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat;->create(FFLcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat$AnimationFrameUpdateListener;)Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mPositionAnimator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat;

    const/16 v0, 0xfa

    .line 775
    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat;->setDuration(I)V

    .line 776
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mPositionAnimator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat;->start()V

    return-void
.end method

.method protected drawableStateChanged()V
    .registers 1

    .line 585
    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    .line 586
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateFromDrawableState()V

    return-void
.end method

.method getAnimationPosition()F
    .registers 2

    .line 790
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAnimationPosition:F

    return v0
.end method

.method public getMax()I
    .registers 2

    .line 363
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    return v0
.end method

.method public getMin()I
    .registers 2

    .line 391
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    return v0
.end method

.method public getNumericTransformer()Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;
    .registers 2

    .line 334
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mNumericTransformer:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;

    return-object v0
.end method

.method public getProgress()I
    .registers 2

    .line 436
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mValue:I

    return v0
.end method

.method isAnimationRunning()Z
    .registers 2

    .line 750
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mPositionAnimator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/compat/AnimatorCompat;->isRunning()Z

    move-result v0

    if-eqz v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public isBubbleEnabled()Z
    .registers 2

    .line 289
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->bubbleEnabled:Z

    return v0
.end method

.method public isRtl()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method protected onDetachedFromWindow()V
    .registers 2

    .line 942
    invoke-super {p0}, Landroid/view/View;->onDetachedFromWindow()V

    .line 943
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mShowIndicatorRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 944
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isInEditMode()Z

    move-result v0

    if-nez v0, :cond_13

    .line 945
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->dismissComplete()V

    :cond_13
    return-void
.end method

.method protected declared-synchronized onDraw(Landroid/graphics/Canvas;)V
    .registers 3

    monitor-enter p0

    .line 574
    :try_start_1
    sget-boolean v0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isLollipopOrGreater:Z

    if-nez v0, :cond_a

    .line 575
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mRipple:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 577
    :cond_a
    invoke-super {p0, p1}, Landroid/view/View;->onDraw(Landroid/graphics/Canvas;)V

    .line 578
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mTrack:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 579
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mScrubber:Landroid/graphics/drawable/Drawable;

    invoke-virtual {v0, p1}, Landroid/graphics/drawable/Drawable;->draw(Landroid/graphics/Canvas;)V

    .line 580
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->draw(Landroid/graphics/Canvas;)V
    :try_end_1c
    .catchall {:try_start_1 .. :try_end_1c} :catchall_1e

    .line 581
    monitor-exit p0

    return-void

    :catchall_1e
    move-exception p1

    :try_start_1f
    monitor-exit p0
    :try_end_20
    .catchall {:try_start_1f .. :try_end_20} :catchall_1e

    throw p1
.end method

.method protected onHideBubble()V
    .registers 1

    return-void
.end method

.method public onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 5

    .line 725
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_2b

    .line 726
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getAnimatedProgress()I

    move-result v0

    const/16 v1, 0x15

    if-eq p1, v1, :cond_1f

    const/16 v1, 0x16

    if-eq p1, v1, :cond_13

    goto :goto_2b

    .line 735
    :cond_13
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    if-lt v0, p1, :cond_18

    goto :goto_31

    .line 736
    :cond_18
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mKeyProgressIncrement:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->animateSetProgress(I)V

    goto :goto_31

    .line 730
    :cond_1f
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    if-gt v0, p1, :cond_24

    goto :goto_31

    .line 731
    :cond_24
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mKeyProgressIncrement:I

    sub-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->animateSetProgress(I)V

    goto :goto_31

    .line 741
    :cond_2b
    :goto_2b
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    if-eqz p1, :cond_33

    :goto_31
    const/4 p1, 0x1

    return p1

    :cond_33
    const/4 p1, 0x0

    return p1
.end method

.method protected onLayout(ZIIII)V
    .registers 6

    .line 535
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    move p2, p1

    move-object p1, p0

    if-eqz p2, :cond_1a

    .line 537
    iget-object p2, p1, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mShowIndicatorRunnable:Ljava/lang/Runnable;

    invoke-virtual {p0, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->removeCallbacks(Ljava/lang/Runnable;)Z

    .line 538
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isInEditMode()Z

    move-result p2

    if-nez p2, :cond_17

    .line 539
    iget-object p2, p1, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->dismissComplete()V

    .line 541
    :cond_17
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateFromDrawableState()V

    :cond_1a
    return-void
.end method

.method protected onMeasure(II)V
    .registers 4

    .line 527
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    .line 528
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->getIntrinsicHeight()I

    move-result p2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getPaddingTop()I

    move-result v0

    add-int/2addr p2, v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getPaddingBottom()I

    move-result v0

    add-int/2addr p2, v0

    .line 529
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    mul-int/lit8 v0, v0, 0x2

    add-int/2addr p2, v0

    .line 530
    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setMeasuredDimension(II)V

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Parcelable;)V
    .registers 4

    if-eqz p1, :cond_2f

    .line 965
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;

    invoke-virtual {v0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f

    goto :goto_2f

    .line 970
    :cond_f
    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;

    .line 971
    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;->min:I
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;->access$500(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setMin(I)V

    .line 972
    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;->max:I
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;->access$400(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setMax(I)V

    .line 973
    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;->progress:I
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;->access$300(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;)I

    move-result v0

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setProgress(IZ)V

    .line 974
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;->getSuperState()Landroid/os/Parcelable;

    move-result-object p1

    invoke-super {p0, p1}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void

    .line 966
    :cond_2f
    :goto_2f
    invoke-super {p0, p1}, Landroid/view/View;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method protected onSaveInstanceState()Landroid/os/Parcelable;
    .registers 3

    .line 955
    invoke-super {p0}, Landroid/view/View;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    .line 956
    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;

    invoke-direct {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;-><init>(Landroid/os/Parcelable;)V

    .line 957
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getProgress()I

    move-result v0

    # setter for: Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;->progress:I
    invoke-static {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;->access$302(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;I)I

    .line 958
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    # setter for: Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;->max:I
    invoke-static {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;->access$402(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;I)I

    .line 959
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    # setter for: Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;->min:I
    invoke-static {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;->access$502(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$CustomState;I)I

    return-object v1
.end method

.method protected onShowBubble()V
    .registers 1

    return-void
.end method

.method protected onSizeChanged(IIII)V
    .registers 11

    .line 552
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->onSizeChanged(IIII)V

    .line 553
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->getIntrinsicWidth()I

    move-result p1

    .line 554
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-virtual {p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->getIntrinsicHeight()I

    move-result p2

    .line 555
    iget p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAddedTouchBounds:I

    .line 556
    div-int/lit8 p4, p1, 0x2

    .line 557
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getPaddingLeft()I

    move-result v0

    add-int/2addr v0, p3

    .line 558
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getPaddingRight()I

    move-result v1

    .line 559
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getHeight()I

    move-result v2

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getPaddingBottom()I

    move-result v3

    sub-int/2addr v2, v3

    sub-int/2addr v2, p3

    .line 560
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    sub-int p2, v2, p2

    add-int/2addr p1, v0

    invoke-virtual {v3, v0, p2, p1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->setBounds(IIII)V

    .line 561
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mTrackHeight:I

    const/4 p2, 0x2

    div-int/2addr p1, p2

    const/4 v3, 0x1

    invoke-static {p1, v3}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 562
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mTrack:Landroid/graphics/drawable/Drawable;

    add-int/2addr v0, p4

    sub-int/2addr v2, p4

    sub-int v4, v2, p1

    .line 563
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->getWidth()I

    move-result v5

    sub-int/2addr v5, p4

    sub-int/2addr v5, v1

    sub-int/2addr v5, p3

    add-int/2addr p1, v2

    .line 562
    invoke-virtual {v3, v0, v4, v5, p1}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 564
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mScrubberHeight:I

    div-int/2addr p1, p2

    invoke-static {p1, p2}, Ljava/lang/Math;->max(II)I

    move-result p1

    .line 565
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mScrubber:Landroid/graphics/drawable/Drawable;

    sub-int p3, v2, p1

    add-int/2addr v2, p1

    invoke-virtual {p2, v0, p3, v0, v2}, Landroid/graphics/drawable/Drawable;->setBounds(IIII)V

    .line 569
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateThumbPosFromCurrentProgress()V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    .line 650
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    .line 653
    :cond_8
    invoke-static {p1}, Landroidx/core/view/MotionEventCompat;->getActionMasked(Landroid/view/MotionEvent;)I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_3b

    if-eq v0, v2, :cond_37

    const/4 v3, 0x2

    if-eq v0, v3, :cond_18

    const/4 p1, 0x3

    if-eq v0, p1, :cond_37

    goto :goto_48

    .line 660
    :cond_18
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isDragging()Z

    move-result v0

    if-eqz v0, :cond_22

    .line 661
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateDragging(Landroid/view/MotionEvent;)V

    goto :goto_48

    .line 663
    :cond_22
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    .line 664
    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mDownX:F

    sub-float/2addr v0, v3

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mTouchSlop:F

    cmpl-float v0, v0, v3

    if-lez v0, :cond_48

    .line 665
    invoke-direct {p0, p1, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->startDragging(Landroid/view/MotionEvent;Z)Z

    goto :goto_48

    .line 671
    :cond_37
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->stopDragging()V

    goto :goto_48

    .line 656
    :cond_3b
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mDownX:F

    .line 657
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isInScrollingContainer()Z

    move-result v0

    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->startDragging(Landroid/view/MotionEvent;Z)Z

    :cond_48
    :goto_48
    return v2
.end method

.method protected onValueChanged(I)V
    .registers 2

    return-void
.end method

.method public scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V
    .registers 5

    .line 547
    invoke-super {p0, p1, p2, p3, p4}, Landroid/view/View;->scheduleDrawable(Landroid/graphics/drawable/Drawable;Ljava/lang/Runnable;J)V

    return-void
.end method

.method setAnimationPosition(F)V
    .registers 4

    .line 784
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mAnimationPosition:F

    .line 785
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    int-to-float v1, v0

    sub-float/2addr p1, v1

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    sub-int/2addr v1, v0

    int-to-float v0, v1

    div-float/2addr p1, v0

    .line 786
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateProgressFromAnimation(F)V

    return-void
.end method

.method public setBubbleEnabled(Z)V
    .registers 2

    .line 293
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->bubbleEnabled:Z

    return-void
.end method

.method public setIndicatorFormatter(Ljava/lang/String;)V
    .registers 2

    .line 304
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicatorFormatter:Ljava/lang/String;

    .line 305
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mValue:I

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateProgressMessage(I)V

    return-void
.end method

.method public setMax(I)V
    .registers 4

    .line 351
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    .line 352
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    if-ge p1, v0, :cond_b

    add-int/lit8 p1, p1, -0x1

    .line 353
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setMin(I)V

    .line 355
    :cond_b
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateKeyboardRange()V

    .line 357
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mValue:I

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    if-lt p1, v0, :cond_1a

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    if-le p1, v1, :cond_19

    goto :goto_1a

    :cond_19
    return-void

    .line 358
    :cond_1a
    :goto_1a
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setProgress(I)V

    return-void
.end method

.method public setMin(I)V
    .registers 4

    .line 379
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    .line 380
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    if-le p1, v0, :cond_b

    add-int/lit8 p1, p1, 0x1

    .line 381
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setMax(I)V

    .line 383
    :cond_b
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateKeyboardRange()V

    .line 385
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mValue:I

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMin:I

    if-lt p1, v0, :cond_1a

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    if-le p1, v1, :cond_19

    goto :goto_1a

    :cond_19
    return-void

    .line 386
    :cond_1a
    :goto_1a
    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setProgress(I)V

    return-void
.end method

.method public setNotifyButtonAsStopTrack(Z)V
    .registers 2

    .line 413
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->notifyButtonAsStopTrack:Z

    return-void
.end method

.method public setNumericTransformer(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;)V
    .registers 4

    if-eqz p1, :cond_3

    goto :goto_9

    .line 315
    :cond_3
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$DefaultNumericTransformer;

    const/4 v0, 0x0

    invoke-direct {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$DefaultNumericTransformer;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$1;)V

    :goto_9
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mNumericTransformer:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;

    .line 317
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->isInEditMode()Z

    move-result p1

    if-nez p1, :cond_38

    .line 318
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mNumericTransformer:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;

    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;->useStringTransform()Z

    move-result p1

    if-eqz p1, :cond_27

    .line 319
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mNumericTransformer:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;->transformToString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->updateSizes(Ljava/lang/String;)V

    goto :goto_38

    .line 321
    :cond_27
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mNumericTransformer:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mMax:I

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$NumericTransformer;->transform(I)I

    move-result v0

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->convertValueToMessage(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->updateSizes(Ljava/lang/String;)V

    .line 324
    :cond_38
    :goto_38
    iget p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mValue:I

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->updateProgressMessage(I)V

    return-void
.end method

.method public setOnProgressChangeListener(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;)V
    .registers 2

    .line 447
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mPublicChangeListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;

    return-void
.end method

.method public setProgress(I)V
    .registers 3

    const/4 v0, 0x0

    .line 403
    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setProgress(IZ)V

    return-void
.end method

.method public setProgressAsIfTheUserHadDoneSo(I)V
    .registers 3

    const/4 v0, 0x1

    .line 406
    invoke-direct {p0, p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->setProgress(IZ)V

    .line 407
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->notifyButtonAsStopTrack:Z

    if-eqz p1, :cond_f

    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mPublicChangeListener:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;

    if-eqz p1, :cond_f

    .line 408
    invoke-interface {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar$OnProgressChangeListener;->onStopTrackingTouch(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;)V

    :cond_f
    return-void
.end method

.method public setScrubberColor(I)V
    .registers 4

    .line 467
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mScrubber:Landroid/graphics/drawable/Drawable;

    sget-object v1, Landroid/graphics/PorterDuff$Mode;->SRC_ATOP:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v0, p1, v1}, Landroid/graphics/drawable/Drawable;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    return-void
.end method

.method public setThumbColor(II)V
    .registers 5

    .line 457
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    invoke-static {p1}, Landroid/content/res/ColorStateList;->valueOf(I)Landroid/content/res/ColorStateList;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->setColorStateList(Landroid/content/res/ColorStateList;)V

    .line 458
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mIndicator:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;

    invoke-virtual {v0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/PopupIndicator;->setColors(II)V

    return-void
.end method

.method protected verifyDrawable(Landroid/graphics/drawable/Drawable;)Z
    .registers 3

    .line 892
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mThumb:Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;

    if-eq p1, v0, :cond_19

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mTrack:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_19

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mScrubber:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_19

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/DiscreteSeekBar;->mRipple:Landroid/graphics/drawable/Drawable;

    if-eq p1, v0, :cond_19

    invoke-super {p0, p1}, Landroid/view/View;->verifyDrawable(Landroid/graphics/drawable/Drawable;)Z

    move-result p1

    if-eqz p1, :cond_17

    goto :goto_19

    :cond_17
    const/4 p1, 0x0

    return p1

    :cond_19
    :goto_19
    const/4 p1, 0x1

    return p1
.end method
