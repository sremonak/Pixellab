.class public final enum Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;
.super Ljava/lang/Enum;
.source "HistoryType.java"


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum bg_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum shape_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum shape_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum text_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

.field public static final enum text_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;


# direct methods
.method private static synthetic $values()[Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;
    .registers 3

    const/4 v0, 0x7

    .line 6
    new-array v0, v0, [Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v2, 0x5

    aput-object v1, v0, v2

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->bg_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const/4 v2, 0x6

    aput-object v1, v0, v2

    return-object v0
.end method

.method static constructor <clinit>()V
    .registers 3

    .line 7
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const-string v1, "text_action"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const-string v1, "text_create"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const-string v1, "text_delete"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->text_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    .line 8
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const-string v1, "shape_action"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const-string v1, "shape_create"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_create:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const-string v1, "shape_delete"

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->shape_delete:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    .line 9
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    const-string v1, "bg_action"

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->bg_action:Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    .line 6
    invoke-static {}, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->$values()[Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    move-result-object v0

    sput-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 6
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;
    .registers 2

    .line 6
    const-class v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    return-object p0
.end method

.method public static values()[Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;
    .registers 1

    .line 6
    sget-object v0, Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->$VALUES:[Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    invoke-virtual {v0}, [Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/imaginstudio/imagetools/pixellab/undo/HistoryType;

    return-object v0
.end method
