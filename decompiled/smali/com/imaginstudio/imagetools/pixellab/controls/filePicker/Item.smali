.class Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;
.super Ljava/io/File;
.source "Item.java"

# interfaces
.implements Ljava/lang/Comparable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/io/File;",
        "Ljava/lang/Comparable<",
        "Ljava/io/File;",
        ">;"
    }
.end annotation


# instance fields
.field private checkable:Z

.field private icon:Landroid/graphics/drawable/Drawable;


# direct methods
.method constructor <init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Z)V
    .registers 4

    .line 12
    invoke-direct {p0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 13
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->icon:Landroid/graphics/drawable/Drawable;

    .line 14
    iput-boolean p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->checkable:Z

    return-void
.end method


# virtual methods
.method public compareTo(Ljava/io/File;)I
    .registers 3

    .line 26
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_e

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_e

    const/4 p1, -0x1

    return p1

    .line 29
    :cond_e
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->isFile()Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result p1

    if-eqz p1, :cond_1c

    const/4 p1, 0x1

    return p1

    :cond_1c
    const/4 p1, 0x0

    return p1
.end method

.method public bridge synthetic compareTo(Ljava/lang/Object;)I
    .registers 2

    .line 8
    check-cast p1, Ljava/io/File;

    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->compareTo(Ljava/io/File;)I

    move-result p1

    return p1
.end method

.method public getIcon()Landroid/graphics/drawable/Drawable;
    .registers 2

    .line 18
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->icon:Landroid/graphics/drawable/Drawable;

    return-object v0
.end method

.method public isCheckable()Z
    .registers 2

    .line 36
    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->checkable:Z

    return v0
.end method
