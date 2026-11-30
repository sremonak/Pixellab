.class final enum Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;
.super Ljava/lang/Enum;
.source "LayerObject.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401a
    name = "TouchMode"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum click_delete:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum click_edit:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum click_hide:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum click_lock:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum click_select:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

.field public static final enum none:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;


# direct methods
.method private static synthetic $values()[Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;
    .registers 3

    const/16 v0, 0x8

    .line 54
    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_delete:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_hide:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_edit:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_lock:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_select:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const/4 v2, 0x7

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 54
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const-string v1, "none"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->none:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const-string v1, "drag"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->drag:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const-string v1, "click_all"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_all:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const-string v1, "click_delete"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_delete:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const-string v1, "click_hide"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_hide:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const-string v1, "click_edit"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_edit:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const-string v1, "click_lock"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_lock:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    const-string v1, "click_select"

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->click_select:Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->$values()[Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    move-result-object v0

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 54
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;
    .registers 2

    .line 54
    const-class v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;
    .registers 1

    .line 54
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/layers/LayerObject$TouchMode;

    return-object v0
.end method
