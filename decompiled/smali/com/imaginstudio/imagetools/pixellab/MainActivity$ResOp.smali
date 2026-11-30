.class final enum Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;
.super Ljava/lang/Enum;
.source "MainActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/MainActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "ResOp"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

.field public static final enum fixAbsolute:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

.field public static final enum persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;


# direct methods
.method private static synthetic $values()[Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;
    .registers 3

    const/4 v0, 0x2

    .line 3309
    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->fixAbsolute:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 3310
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    const-string v1, "persist"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->persist:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    const-string v1, "fixAbsolute"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->fixAbsolute:Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    .line 3309
    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->$values()[Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    move-result-object v0

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3309
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;
    .registers 2

    .line 3309
    const-class v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;
    .registers 1

    .line 3309
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/MainActivity$ResOp;

    return-object v0
.end method
