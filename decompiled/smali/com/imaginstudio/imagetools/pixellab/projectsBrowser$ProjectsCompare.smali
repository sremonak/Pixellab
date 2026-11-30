.class Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;
.super Ljava/lang/Object;
.source "projectsBrowser.java"

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "ProjectsCompare"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;


# direct methods
.method private constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V
    .registers 2

    .line 174
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$1;)V
    .registers 3

    .line 174
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V

    return-void
.end method


# virtual methods
.method public compare(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;)I
    .registers 10

    .line 177
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->currentSort:I

    const/4 v1, -0x1

    const/4 v2, 0x1

    if-eq v0, v2, :cond_2f

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->currentSort:I

    if-nez v0, :cond_f

    goto :goto_2f

    .line 180
    :cond_f
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->currentSort:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_17

    move v1, v2

    :cond_17
    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    iget-object p2, p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-virtual {p2}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    int-to-float p1, p1

    invoke-static {p1}, Ljava/lang/Math;->signum(F)F

    move-result p1

    float-to-int p1, p1

    mul-int/2addr v1, p1

    return v1

    .line 178
    :cond_2f
    :goto_2f
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;->this$0:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;

    iget v0, v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->currentSort:I

    if-ne v0, v2, :cond_37

    move v0, v2

    goto :goto_38

    :cond_37
    move v0, v1

    :goto_38
    iget-object v3, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-virtual {v3}, Ljava/io/File;->lastModified()J

    move-result-wide v3

    iget-object v5, p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-virtual {v5}, Ljava/io/File;->lastModified()J

    move-result-wide v5

    cmp-long v3, v3, v5

    if-lez v3, :cond_4a

    move v1, v2

    goto :goto_5c

    :cond_4a
    iget-object p1, p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide v2

    iget-object p1, p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;->projectDir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->lastModified()J

    move-result-wide p1

    cmp-long p1, v2, p1

    if-gez p1, :cond_5b

    goto :goto_5c

    :cond_5b
    const/4 v1, 0x0

    :goto_5c
    mul-int/2addr v0, v1

    return v0
.end method

.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    .line 174
    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    check-cast p2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    invoke-virtual {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;->compare(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;)I

    move-result p1

    return p1
.end method
