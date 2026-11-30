.class final enum Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;
.super Ljava/lang/Enum;
.source "cropView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "draggingSides"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

.field public static final enum bottom:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

.field public static final enum left:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

.field public static final enum none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

.field public static final enum right:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

.field public static final enum top:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;


# direct methods
.method private static synthetic $values()[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;
    .registers 3

    const/4 v0, 0x5

    .line 37
    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->top:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->bottom:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->left:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->right:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 37
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const-string v1, "none"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->none:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const-string v1, "top"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->top:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const-string v1, "bottom"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->bottom:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const-string v1, "left"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->left:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    const-string v1, "right"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->right:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->$values()[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    move-result-object v0

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;
    .registers 2

    .line 37
    const-class v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;
    .registers 1

    .line 37
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/controls/widgets/cropView$draggingSides;

    return-object v0
.end method
