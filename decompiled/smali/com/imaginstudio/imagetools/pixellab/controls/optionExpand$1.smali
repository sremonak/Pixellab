.class Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;
.super Ljava/lang/Object;
.source "optionExpand.java"

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->DoStickersJob(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;II)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

.field final synthetic val$assetManager:Landroid/content/res/AssetManager;

.field final synthetic val$pathSuffix:Ljava/lang/String;

.field final synthetic val$presetsHolder:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;

.field final synthetic val$stickerType:I


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;ILandroid/content/res/AssetManager;Ljava/lang/String;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 117
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iput p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$stickerType:I

    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$assetManager:Landroid/content/res/AssetManager;

    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$pathSuffix:Ljava/lang/String;

    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$presetsHolder:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/presets_holder;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBackground()V
    .registers 18

    move-object/from16 v1, p0

    const/4 v7, 0x0

    .line 122
    new-array v2, v7, [Ljava/lang/String;

    .line 124
    :try_start_5
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelled:Z

    if-nez v0, :cond_31

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    if-eqz v0, :cond_31

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_31

    iget v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$stickerType:I

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->currentStickersJob:I

    if-ne v0, v3, :cond_31

    .line 125
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$assetManager:Landroid/content/res/AssetManager;

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$pathSuffix:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_2b
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_2b} :catch_2d

    move-object v2, v0

    goto :goto_31

    :catch_2d
    move-exception v0

    .line 128
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :cond_31
    :goto_31
    move-object v8, v2

    .line 130
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelled:Z

    if-nez v0, :cond_1da

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    if-eqz v0, :cond_1da

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1da

    iget v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$stickerType:I

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->currentStickersJob:I

    if-ne v0, v2, :cond_1da

    .line 131
    array-length v9, v8

    move v10, v7

    :goto_52
    if-ge v10, v9, :cond_1da

    aget-object v0, v8, v10

    .line 132
    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-boolean v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelled:Z

    if-nez v2, :cond_1d6

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    if-eqz v2, :cond_1d6

    iget-object v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v2, v2, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    if-eqz v2, :cond_1d6

    iget v2, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$stickerType:I

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget v3, v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->currentStickersJob:I

    if-ne v2, v3, :cond_1d6

    .line 133
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$pathSuffix:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 134
    new-array v2, v7, [Ljava/lang/String;

    .line 136
    :try_start_8c
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelled:Z

    if-nez v0, :cond_b6

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    if-eqz v0, :cond_b6

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_b6

    iget v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$stickerType:I

    iget-object v5, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget v5, v5, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->currentStickersJob:I

    if-ne v0, v5, :cond_b6

    .line 137
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$assetManager:Landroid/content/res/AssetManager;

    invoke-virtual {v0, v4}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0
    :try_end_b0
    .catch Ljava/io/IOException; {:try_start_8c .. :try_end_b0} :catch_b2

    move-object v2, v0

    goto :goto_b6

    :catch_b2
    move-exception v0

    .line 140
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 144
    :cond_b6
    :goto_b6
    array-length v0, v2

    const-string v5, ""

    move v6, v7

    move v11, v6

    :goto_bb
    const/4 v12, 0x1

    if-ge v6, v0, :cond_fe

    aget-object v13, v2, v6

    .line 145
    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-boolean v14, v14, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelled:Z

    if-nez v14, :cond_fb

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v14, v14, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    if-eqz v14, :cond_fb

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v14, v14, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    if-eqz v14, :cond_fb

    iget v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$stickerType:I

    iget-object v15, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget v15, v15, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->currentStickersJob:I

    if-ne v14, v15, :cond_fb

    if-nez v11, :cond_fb

    .line 146
    const-string v14, "thumb"

    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_fb

    .line 148
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move v11, v12

    :cond_fb
    add-int/lit8 v6, v6, 0x1

    goto :goto_bb

    :cond_fe
    if-nez v11, :cond_144

    .line 153
    array-length v0, v2

    move v6, v7

    :goto_102
    if-ge v6, v0, :cond_144

    aget-object v13, v2, v6

    .line 154
    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-boolean v14, v14, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelled:Z

    if-nez v14, :cond_141

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v14, v14, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    if-eqz v14, :cond_141

    iget-object v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v14, v14, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v14

    if-eqz v14, :cond_141

    iget v14, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$stickerType:I

    iget-object v15, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget v15, v15, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->currentStickersJob:I

    if-ne v14, v15, :cond_141

    if-nez v11, :cond_141

    .line 155
    const-string v14, "1"

    invoke-virtual {v13, v14}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_141

    .line 157
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    move v11, v12

    :cond_141
    add-int/lit8 v6, v6, 0x1

    goto :goto_102

    :cond_144
    if-eqz v11, :cond_1d6

    .line 163
    invoke-virtual {v5}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_1d6

    .line 164
    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelled:Z

    if-nez v0, :cond_1d6

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    if-eqz v0, :cond_1d6

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_1d6

    .line 165
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v12

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    const/16 v3, 0x37

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v13

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v14

    iget-object v0, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->dpToPixels(I)I

    move-result v15

    const/16 v16, 0x1

    move-object v11, v2

    invoke-direct/range {v11 .. v16}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;-><init>(Landroid/content/Context;IIIZ)V

    .line 166
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$1;

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)V

    invoke-static {v0}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    const/4 v0, 0x0

    .line 177
    :try_start_190
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-boolean v3, v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->cancelled:Z

    if-nez v3, :cond_1c1

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    if-eqz v3, :cond_1c1

    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->v:Landroid/view/View;

    invoke-virtual {v3}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_1c1

    iget v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$stickerType:I

    iget-object v6, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;

    iget v6, v6, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand;->currentStickersJob:I

    if-ne v3, v6, :cond_1c1

    .line 178
    iget-object v3, v1, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;->val$assetManager:Landroid/content/res/AssetManager;

    invoke-virtual {v3, v5}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v3

    invoke-static {v3}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1b8
    .catch Ljava/io/IOException; {:try_start_190 .. :try_end_1b8} :catch_1b9

    goto :goto_1c1

    .line 181
    :catch_1b9
    new-instance v3, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$2;

    invoke-direct {v3, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;)V

    invoke-static {v3}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    :cond_1c1
    :goto_1c1
    move-object v3, v0

    if-eqz v3, :cond_1d6

    .line 191
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    int-to-float v5, v0

    .line 192
    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    int-to-float v6, v0

    .line 195
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;

    invoke-direct/range {v0 .. v6}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;Lcom/imaginstudio/imagetools/pixellab/controls/widgets/preset_ui;Landroid/graphics/Bitmap;Ljava/lang/String;FF)V

    invoke-static {v0}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    :cond_1d6
    add-int/lit8 v10, v10, 0x1

    goto/16 :goto_52

    .line 217
    :cond_1da
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$4;

    invoke-direct {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/optionExpand$1;)V

    invoke-static {v0}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V

    return-void
.end method
