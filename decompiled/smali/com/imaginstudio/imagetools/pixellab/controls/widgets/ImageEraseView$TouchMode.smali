.class final enum Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;
.super Ljava/lang/Enum;
.source "ImageEraseView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "TouchMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

.field public static final enum drag:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

.field public static final enum none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;


# direct methods
.method private static synthetic $values()[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;
    .registers 3

    const/4 v0, 0x2

    .line 154
    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 154
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    const-string v1, "drag"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    const-string v1, "none"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;->$values()[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    move-result-object v0

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 154
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;
    .registers 2

    .line 154
    const-class v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;
    .registers 1

    .line 154
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/controls/widgets/ImageEraseView$TouchMode;

    return-object v0
.end method
