.class Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;
.super Landroid/widget/ArrayAdapter;
.source "fontListAdapter.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSectionListAdapter;
.implements Landroid/widget/Filterable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;,
        Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Lcom/imaginstudio/imagetools/pixellab/font/fontItem;",
        ">;",
        "Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView$PinnedSectionListAdapter;",
        "Landroid/widget/Filterable;"
    }
.end annotation


# instance fields
.field private adapter_section:I

.field changeListener:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;

.field hasActualItems:Z

.field private mAdapterCallback:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;


# direct methods
.method public constructor <init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;)V
    .registers 5

    .line 61
    invoke-direct {p0, p1, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    const/4 p1, 0x0

    .line 48
    iput-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    .line 62
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->mAdapterCallback:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;

    .line 63
    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->changeListener:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V
    .registers 2

    .line 43
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->removeSection(Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;)I
    .registers 1

    .line 43
    iget p0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->adapter_section:I

    return p0
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;)Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;
    .registers 1

    .line 43
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->mAdapterCallback:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;

    return-object p0
.end method

.method static getDirsImportFonts(Landroid/content/Context;)Ljava/util/ArrayList;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 193
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    .line 194
    const-string v1, "userFontDirs"

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    .line 195
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "mylog getDirsImportFonts dirsImport "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "Test"

    invoke-static {v4, v3}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 196
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-nez v3, :cond_2c

    .line 197
    invoke-static {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->putDefaultCustomFontDirs(Landroid/content/Context;)V

    .line 198
    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p0

    return-object p0

    :cond_2c
    return-object v2
.end method

.method static putDefaultCustomFontDirs(Landroid/content/Context;)V
    .registers 4

    .line 185
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    .line 186
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 187
    sget-object v2, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v2}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 188
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object p0

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p0, "/fonts"

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 189
    const-string p0, "userFontDirs"

    const/4 v2, 0x1

    invoke-virtual {v0, p0, v1, v2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->putList(Ljava/lang/String;Ljava/util/ArrayList;Z)V

    return-void
.end method

.method private removeSection(Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V
    .registers 6

    .line 168
    new-instance v0, Landroid/app/AlertDialog$Builder;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 169
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    const v3, 0x7f1100ae

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->category_name:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const v1, 0x7f1100ac

    .line 170
    invoke-virtual {v0, v1}, Landroid/app/AlertDialog$Builder;->setTitle(I)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    const/high16 v1, 0x1040000

    const/4 v2, 0x0

    .line 171
    invoke-virtual {v0, v1, v2}, Landroid/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;

    invoke-direct {v1, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V

    const p1, 0x1040013

    invoke-virtual {v0, p1, v1}, Landroid/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroid/app/AlertDialog$Builder;

    move-result-object p1

    .line 181
    invoke-virtual {p1}, Landroid/app/AlertDialog$Builder;->show()Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public clear()V
    .registers 2

    .line 53
    invoke-super {p0}, Landroid/widget/ArrayAdapter;->clear()V

    const/4 v0, 0x0

    .line 54
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    return-void
.end method

.method generateContentFor(I)V
    .registers 32

    move-object/from16 v1, p0

    move/from16 v0, p1

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v3, :cond_91

    .line 205
    iput v3, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->adapter_section:I

    .line 206
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getDirsImportFonts(Landroid/content/Context;)Ljava/util/ArrayList;

    move-result-object v0

    .line 207
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2b4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Ljava/lang/String;

    .line 208
    new-instance v4, Ljava/io/File;

    invoke-direct {v4, v7}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 209
    invoke-virtual {v4}, Ljava/io/File;->exists()Z

    move-result v5

    if-nez v5, :cond_31

    invoke-virtual {v4}, Ljava/io/File;->mkdirs()Z

    .line 210
    :cond_31
    invoke-virtual {v4}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v4

    .line 215
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/4 v9, 0x0

    const/4 v10, 0x1

    const/4 v6, 0x1

    const/4 v8, 0x0

    invoke-direct/range {v5 .. v10}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 216
    iput v2, v5, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    .line 217
    iput v2, v5, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    if-eqz v4, :cond_16

    .line 220
    array-length v6, v4

    move v7, v2

    move v9, v7

    move v8, v3

    :goto_48
    if-ge v7, v6, :cond_16

    aget-object v10, v4, v7

    .line 221
    invoke-static {v10}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v11

    .line 222
    invoke-static {v10}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileNameNoExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v15

    .line 224
    invoke-virtual {v15}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_8e

    invoke-virtual {v11}, Ljava/lang/String;->length()I

    move-result v12

    if-lez v12, :cond_8e

    const-string v12, "ttf"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_70

    const-string v12, "otf"

    invoke-virtual {v11, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_8e

    .line 225
    :cond_70
    new-instance v12, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    invoke-virtual {v10}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v16

    const/16 v17, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    invoke-direct/range {v12 .. v17}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 226
    iput v2, v12, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    .line 227
    iput v8, v12, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    add-int/lit8 v8, v8, 0x1

    if-nez v9, :cond_89

    .line 230
    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    move v9, v3

    .line 233
    :cond_89
    invoke-virtual {v1, v12}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    .line 234
    iput-boolean v3, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    :cond_8e
    add-int/lit8 v7, v7, 0x1

    goto :goto_48

    .line 241
    :cond_91
    const-string v6, "{u}-"

    const-string v8, "{t}-"

    const-string v9, "{a}-"

    const-string v10, "{"

    const-string v11, "."

    const-string v12, "/"

    if-nez v0, :cond_19d

    .line 242
    iput v2, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->adapter_section:I

    .line 243
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    .line 245
    :try_start_a9
    const-string v13, "fonts/list"

    invoke-virtual {v0, v13}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v13

    .line 247
    new-instance v14, Ljava/io/BufferedReader;

    new-instance v15, Ljava/io/InputStreamReader;

    invoke-direct {v15, v13}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v14, v15}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    const/4 v13, 0x0

    .line 249
    :goto_ba
    invoke-virtual {v14}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v15

    if-eqz v15, :cond_c7

    .line 250
    const-string v13, ";"

    invoke-virtual {v15, v13}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v13

    goto :goto_ba

    .line 252
    :cond_c7
    invoke-virtual {v14}, Ljava/io/BufferedReader;->close()V

    if-eqz v13, :cond_2b4

    .line 257
    array-length v14, v13

    move v3, v2

    move v4, v3

    move v15, v4

    :goto_d0
    if-ge v15, v14, :cond_2b4

    aget-object v5, v13, v15

    .line 258
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "fonts/"

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 259
    invoke-virtual {v0, v2}, Landroid/content/res/AssetManager;->list(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v7

    .line 260
    new-instance v18, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v19, 0x1

    const/16 v21, 0x0

    move-object/from16 v20, v5

    invoke-direct/range {v18 .. v23}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    move-object/from16 v5, v18

    add-int/lit8 v18, v3, 0x1

    .line 261
    iput v3, v5, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    .line 262
    iput v4, v5, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    .line 263
    invoke-virtual {v1, v5}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    .line 264
    array-length v3, v7

    move-object/from16 p1, v0

    move/from16 v5, v18

    const/4 v0, 0x0

    :goto_109
    if-ge v0, v3, :cond_18d

    move/from16 v18, v0

    aget-object v0, v7, v18

    move/from16 v19, v3

    .line 265
    invoke-virtual {v0, v11}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v3

    move-object/from16 v20, v7

    const/4 v7, 0x0

    invoke-virtual {v0, v7, v3}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v3

    .line 266
    invoke-virtual {v3, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_157

    .line 267
    invoke-virtual {v3, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_134

    .line 268
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v3

    const v7, 0x7f1101a3

    invoke-virtual {v3, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_157

    .line 270
    :cond_134
    invoke-virtual {v3, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_146

    .line 271
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v3

    const v7, 0x7f1101a4

    invoke-virtual {v3, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_157

    .line 273
    :cond_146
    invoke-virtual {v3, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_157

    .line 274
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v3

    const v7, 0x7f1101a5

    invoke-virtual {v3, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    :cond_157
    :goto_157
    move-object/from16 v27, v3

    .line 277
    new-instance v24, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v28

    const/16 v29, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    invoke-direct/range {v24 .. v29}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    move-object/from16 v0, v24

    .line 278
    iput v4, v0, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    add-int/lit8 v3, v5, 0x1

    .line 279
    iput v5, v0, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    .line 280
    invoke-virtual {v1, v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 281
    iput-boolean v0, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z
    :try_end_184
    .catch Ljava/io/IOException; {:try_start_a9 .. :try_end_184} :catch_197

    add-int/lit8 v0, v18, 0x1

    move v5, v3

    move/from16 v3, v19

    move-object/from16 v7, v20

    goto/16 :goto_109

    :cond_18d
    add-int/lit8 v4, v4, 0x1

    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p1

    move v3, v5

    const/4 v2, 0x0

    goto/16 :goto_d0

    :catch_197
    move-exception v0

    .line 287
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto/16 :goto_2b4

    :cond_19d
    const/4 v2, 0x2

    if-ne v0, v2, :cond_2b4

    .line 294
    iput v2, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->adapter_section:I

    .line 297
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/TinyDB;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;-><init>(Landroid/content/Context;)V

    .line 298
    const-string v2, "last_fonts"

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v2

    .line 299
    const-string v3, "last_userFonts"

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/TinyDB;->getList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    .line 300
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_256

    .line 301
    invoke-virtual {v2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v7, 0x0

    :goto_1c2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_254

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 302
    invoke-virtual {v3, v12}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v4

    const/16 v16, 0x1

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v3, v11}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    .line 303
    invoke-virtual {v4, v10}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_22a

    .line 304
    invoke-virtual {v4, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_1fe

    .line 305
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v4

    const v5, 0x7f1101a3

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v21, v4

    const v13, 0x7f1101a4

    :goto_1fa
    const v14, 0x7f1101a5

    goto :goto_235

    :cond_1fe
    const v5, 0x7f1101a3

    .line 307
    invoke-virtual {v4, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v13

    if-eqz v13, :cond_215

    .line 308
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v4

    const v13, 0x7f1101a4

    invoke-virtual {v4, v13}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    move-object/from16 v21, v4

    goto :goto_1fa

    :cond_215
    const v13, 0x7f1101a4

    .line 310
    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v14

    if-eqz v14, :cond_230

    .line 311
    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v4

    const v14, 0x7f1101a5

    invoke-virtual {v4, v14}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    goto :goto_233

    :cond_22a
    const v5, 0x7f1101a3

    const v13, 0x7f1101a4

    :cond_230
    const v14, 0x7f1101a5

    :goto_233
    move-object/from16 v21, v4

    .line 315
    :goto_235
    new-instance v18, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/16 v20, 0x0

    const/16 v23, 0x0

    const/16 v19, 0x0

    move-object/from16 v22, v3

    invoke-direct/range {v18 .. v23}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    move-object/from16 v3, v18

    const/4 v4, 0x0

    .line 316
    iput v4, v3, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    add-int/lit8 v15, v7, 0x1

    .line 317
    iput v7, v3, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    .line 318
    invoke-virtual {v1, v3}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    const/4 v3, 0x1

    .line 319
    iput-boolean v3, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    move v7, v15

    goto/16 :goto_1c2

    :cond_254
    move v2, v7

    goto :goto_258

    :cond_256
    const/4 v4, 0x0

    move v2, v4

    .line 325
    :goto_258
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_27e

    .line 326
    new-instance v4, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    invoke-virtual {v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v3

    const v5, 0x7f1101ce

    invoke-virtual {v3, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v5, 0x1

    const/4 v7, 0x0

    invoke-direct/range {v4 .. v9}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    add-int/lit8 v3, v2, 0x1

    .line 327
    iput v2, v4, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    const/4 v5, 0x1

    .line 328
    iput v5, v4, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    .line 329
    invoke-virtual {v1, v4}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    move v2, v3

    goto :goto_27f

    :cond_27e
    const/4 v5, 0x1

    .line 331
    :goto_27f
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_283
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2b4

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 332
    invoke-virtual {v3, v12}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v4

    add-int/2addr v4, v5

    invoke-virtual {v3, v11}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v6

    invoke-virtual {v3, v4, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v16

    .line 333
    new-instance v13, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/4 v15, 0x0

    const/16 v18, 0x0

    const/4 v14, 0x0

    move-object/from16 v17, v3

    invoke-direct/range {v13 .. v18}, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;-><init>(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    .line 334
    iput v5, v13, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->sectionPosition:I

    add-int/lit8 v3, v2, 0x1

    .line 335
    iput v2, v13, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->listPosition:I

    .line 336
    invoke-virtual {v1, v13}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->add(Ljava/lang/Object;)V

    .line 337
    iput-boolean v5, v1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    move v2, v3

    goto :goto_283

    :cond_2b4
    :goto_2b4
    return-void
.end method

.method public getItemViewType(I)I
    .registers 2

    .line 345
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    iget p1, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->type:I

    return p1
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 7

    .line 69
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-nez p2, :cond_31

    .line 71
    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->type:I

    if-ne v2, v0, :cond_1e

    .line 72
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v2, 0x7f0d003d

    invoke-virtual {p2, v2, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    goto :goto_31

    .line 74
    :cond_1e
    iget v2, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->type:I

    if-nez v2, :cond_31

    .line 75
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v2, 0x7f0d003c

    invoke-virtual {p2, v2, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    .line 78
    :cond_31
    :goto_31
    iget p3, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->type:I

    if-ne p3, v0, :cond_60

    const p3, 0x7f0a021a

    .line 79
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 80
    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->category_name:Ljava/lang/String;

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const p3, 0x7f0a0121

    .line 81
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    .line 83
    iget-boolean v0, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->deletable:Z

    if-eqz v0, :cond_5a

    .line 84
    invoke-virtual {p3, v1}, Landroid/view/View;->setVisibility(I)V

    .line 85
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$1;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V

    invoke-virtual {p3, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-object p2

    :cond_5a
    const/16 p1, 0x8

    .line 92
    invoke-virtual {p3, p1}, Landroid/view/View;->setVisibility(I)V

    return-object p2

    .line 96
    :cond_60
    iget p3, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->type:I

    if-nez p3, :cond_b0

    const p3, 0x7f0a0297

    .line 97
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 98
    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setSingleLine(Z)V

    .line 99
    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->font_name:Ljava/lang/String;

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 101
    :try_start_75
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    iget-object v2, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->font_path:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_86
    .catch Ljava/lang/Exception; {:try_start_75 .. :try_end_86} :catch_87

    goto :goto_90

    .line 105
    :catch_87
    :try_start_87
    iget-object v0, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->font_path:Ljava/lang/String;

    invoke-static {v0}, Landroid/graphics/Typeface;->createFromFile(Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V
    :try_end_90
    .catch Ljava/lang/Exception; {:try_start_87 .. :try_end_90} :catch_90

    .line 111
    :catch_90
    :goto_90
    iget-boolean p3, p1, Lcom/imaginstudio/imagetools/pixellab/font/fontItem;->deletable:Z

    if-eqz p3, :cond_a8

    const p3, 0x7f0a0122

    .line 112
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ImageButton;

    .line 113
    invoke-virtual {p3, v1}, Landroid/widget/ImageButton;->setVisibility(I)V

    .line 114
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;

    invoke-direct {v0, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V

    invoke-virtual {p3, v0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 142
    :cond_a8
    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;

    invoke-direct {p3, p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;Lcom/imaginstudio/imagetools/pixellab/font/fontItem;)V

    invoke-virtual {p2, p3}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_b0
    return-object p2
.end method

.method public getViewTypeCount()I
    .registers 2

    const/4 v0, 0x2

    return v0
.end method

.method public isItemViewTypePinned(I)Z
    .registers 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_4

    return v0

    :cond_4
    const/4 p1, 0x0

    return p1
.end method

.method protected onSectionAdded(Lcom/imaginstudio/imagetools/pixellab/font/fontItem;I)V
    .registers 3

    return-void
.end method

.method protected prepareSections(I)V
    .registers 2

    return-void
.end method
