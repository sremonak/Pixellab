.class Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;
.super Ljava/lang/Object;
.source "FileChooserDialog.java"

# interfaces
.implements Ljava/io/FileFilter;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->loadItems(Ljava/lang/String;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)V
    .registers 2

    .line 164
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public accept(Ljava/io/File;)Z
    .registers 8

    .line 167
    invoke-virtual {p1}, Ljava/io/File;->canRead()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_5c

    .line 169
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileFormats:[Ljava/lang/String;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)[Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    if-eqz v0, :cond_49

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileFormats:[Ljava/lang/String;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)[Ljava/lang/String;

    move-result-object v0

    array-length v0, v0

    if-lez v0, :cond_49

    invoke-virtual {p1}, Ljava/io/File;->isFile()Z

    move-result v0

    if-eqz v0, :cond_49

    .line 170
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileFormats:[Ljava/lang/String;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)[Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_48

    .line 171
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object p1

    .line 172
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-le v0, v2, :cond_47

    .line 173
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;->this$0:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    # getter for: Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileFormats:[Ljava/lang/String;
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    move v4, v1

    :goto_39
    if-ge v4, v3, :cond_47

    aget-object v5, v0, v4

    .line 174
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_44

    return v2

    :cond_44
    add-int/lit8 v4, v4, 0x1

    goto :goto_39

    :cond_47
    return v1

    :cond_48
    return v2

    .line 183
    :cond_49
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_5c

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    const-string v0, "."

    invoke-virtual {p1, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_5c

    return v2

    :cond_5c
    return v1
.end method
