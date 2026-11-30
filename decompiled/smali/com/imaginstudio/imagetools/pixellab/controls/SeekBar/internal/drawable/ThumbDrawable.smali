.class public Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;
.super Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/StateDrawable;
.source "ThumbDrawable.java"

# interfaces
.implements Landroid/graphics/drawable/Animatable;


# static fields
.field public static final DEFAULT_SIZE_DP:I = 0xc


# instance fields
.field private mOpen:Z

.field private mRunning:Z

.field private final mSize:I

.field private opener:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Landroid/content/res/ColorStateList;I)V
    .registers 3

    .line 52
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/StateDrawable;-><init>(Landroid/content/res/ColorStateList;)V

    .line 87
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable$1;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->opener:Ljava/lang/Runnable;

    .line 53
    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->mSize:I

    return-void
.end method

.method static synthetic access$002(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;Z)Z
    .registers 2

    .line 44
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->mOpen:Z

    return p1
.end method

.method static synthetic access$102(Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;Z)Z
    .registers 2

    .line 44
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->mRunning:Z

    return p1
.end method


# virtual methods
.method public animateToNormal()V
    .registers 2

    const/4 v0, 0x0

    .line 81
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->mOpen:Z

    .line 82
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->mRunning:Z

    .line 83
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->opener:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->unscheduleSelf(Ljava/lang/Runnable;)V

    .line 84
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->invalidateSelf()V

    return-void
.end method

.method public animateToPressed()V
    .registers 6

    .line 76
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->opener:Ljava/lang/Runnable;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    const-wide/16 v3, 0x64

    add-long/2addr v1, v3

    invoke-virtual {p0, v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->scheduleSelf(Ljava/lang/Runnable;J)V

    const/4 v0, 0x1

    .line 77
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->mRunning:Z

    return-void
.end method

.method public doDraw(Landroid/graphics/Canvas;Landroid/graphics/Paint;)V
    .registers 6

    .line 68
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->mOpen:Z

    if-nez v0, :cond_1a

    .line 69
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->getBounds()Landroid/graphics/Rect;

    move-result-object v0

    .line 70
    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->mSize:I

    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    .line 71
    invoke-virtual {v0}, Landroid/graphics/Rect;->centerX()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {v0}, Landroid/graphics/Rect;->centerY()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p1, v2, v0, v1, p2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    :cond_1a
    return-void
.end method

.method public getIntrinsicHeight()I
    .registers 2

    .line 63
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->mSize:I

    return v0
.end method

.method public getIntrinsicWidth()I
    .registers 2

    .line 58
    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->mSize:I

    return v0
.end method

.method public isRunning()Z
    .registers 2

    .line 108
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->mRunning:Z

    return v0
.end method

.method public start()V
    .registers 1

    return-void
.end method

.method public stop()V
    .registers 1

    .line 103
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/SeekBar/internal/drawable/ThumbDrawable;->animateToNormal()V

    return-void
.end method
