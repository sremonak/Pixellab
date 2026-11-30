.class public Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview$defaultDirections;
.super Ljava/lang/Object;
.source "gradientTool_Preview.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/gradientTool_Preview;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "defaultDirections"
.end annotation


# static fields
.field public static final LIN_1:I = 0x1

.field public static final LIN_2:I = 0x2

.field public static final LIN_3:I = 0x3

.field public static final RAD_1:I = 0x4

.field public static final RAD_2:I = 0x5

.field public static final RAD_3:I = 0x6


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 200
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static modifyGradientWith(Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;I)V
    .registers 9

    const/4 v0, 0x2

    const/4 v1, 0x1

    const/16 v2, 0x64

    const/4 v3, 0x4

    const/4 v4, 0x3

    const/16 v5, 0x32

    const/4 v6, 0x0

    packed-switch p1, :pswitch_data_5e

    .line 237
    new-array p1, v3, [I

    aput v6, p1, v6

    aput v5, p1, v1

    aput v2, p1, v0

    aput v5, p1, v4

    goto :goto_58

    .line 233
    :pswitch_17
    new-array p1, v3, [I

    aput v6, p1, v6

    aput v5, p1, v1

    aput v2, p1, v0

    aput v5, p1, v4

    goto :goto_59

    .line 229
    :pswitch_22
    new-array p1, v3, [I

    aput v5, p1, v6

    aput v6, p1, v1

    aput v5, p1, v0

    aput v2, p1, v4

    goto :goto_59

    .line 225
    :pswitch_2d
    new-array p1, v3, [I

    aput v5, p1, v6

    aput v5, p1, v1

    aput v2, p1, v0

    aput v2, p1, v4

    goto :goto_59

    .line 221
    :pswitch_38
    new-array p1, v3, [I

    aput v6, p1, v6

    aput v6, p1, v1

    aput v2, p1, v0

    aput v2, p1, v4

    goto :goto_58

    .line 217
    :pswitch_43
    new-array p1, v3, [I

    aput v5, p1, v6

    aput v6, p1, v1

    aput v5, p1, v0

    aput v2, p1, v4

    goto :goto_58

    .line 213
    :pswitch_4e
    new-array p1, v3, [I

    aput v6, p1, v6

    aput v5, p1, v1

    aput v2, p1, v0

    aput v5, p1, v4

    :goto_58
    move v3, v4

    .line 240
    :goto_59
    invoke-virtual {p0, v3, p1}, Lcom/imaginstudio/imagetools/pixellab/GradientMaker$GradientFill;->setV2Direction(I[I)V

    return-void

    nop

    :pswitch_data_5e
    .packed-switch 0x1
        :pswitch_4e
        :pswitch_43
        :pswitch_38
        :pswitch_2d
        :pswitch_22
        :pswitch_17
    .end packed-switch
.end method
