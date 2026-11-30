.class public Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;
.super Landroidx/fragment/app/Fragment;
.source "fontFragment.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;
.implements Ljava/io/Serializable;


# static fields
.field public static final transient ARG_SECTION_NUMBER:Ljava/lang/String; = "section_number"

.field public static final transient LAST_USED_FONT:Ljava/lang/String; = "last_fonts"

.field public static final transient LAST_USED_USER_FONT:Ljava/lang/String; = "last_userFonts"

.field public static final transient SECTION_FONTS:I = 0x0

.field public static final transient SECTION_RECENT:I = 0x2

.field public static final transient SECTION_USER_FONTS:I = 0x1

.field public static final transient USER_FONT_DIRS:Ljava/lang/String; = "userFontDirs"


# instance fields
.field private transient addFontsButton:Landroid/view/View;

.field private transient changeDirsButton:Landroid/view/View;

.field private transient clearSearch:Landroid/view/View;

.field private transient fontListInvalidated:Z

.field transient listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

.field transient listView:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

.field private transient referenceToText:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

.field transient rootView:Landroid/view/View;

.field private transient searchBar:Landroid/widget/EditText;

.field transient warningFonts:Landroid/widget/TextView;

.field transient warningUserFonts:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .registers 1

    .line 87
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)Landroid/widget/EditText;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->searchBar:Landroid/widget/EditText;

    return-object p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)Landroid/view/View;
    .registers 1

    .line 56
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->clearSearch:Landroid/view/View;

    return-object p0
.end method

.method private copyFontToStorage(Ljava/lang/String;Landroid/net/Uri;)V
    .registers 7

    const-string v0, "Cannot create dir "

    .line 278
    :try_start_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/fonts"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 279
    new-instance v2, Ljava/io/File;

    new-instance v3, Ljava/io/File;

    invoke-direct {v3, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, v1, p1}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 282
    invoke-virtual {v2}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_52

    .line 283
    invoke-virtual {p1}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_52

    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_3c

    goto :goto_52

    .line 284
    :cond_3c
    new-instance p2, Ljava/io/IOException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    .line 288
    :cond_52
    :goto_52
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/content/ContentResolver;->openInputStream(Landroid/net/Uri;)Ljava/io/InputStream;

    move-result-object p1

    .line 289
    new-instance p2, Ljava/io/FileOutputStream;

    invoke-direct {p2, v2}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    const/16 v0, 0x400

    .line 292
    new-array v0, v0, [B

    .line 294
    :goto_67
    invoke-virtual {p1, v0}, Ljava/io/InputStream;->read([B)I

    move-result v1

    if-lez v1, :cond_72

    const/4 v2, 0x0

    .line 295
    invoke-virtual {p2, v0, v2, v1}, Ljava/io/OutputStream;->write([BII)V

    goto :goto_67

    .line 297
    :cond_72
    invoke-virtual {p1}, Ljava/io/InputStream;->close()V

    .line 298
    invoke-virtual {p2}, Ljava/io/OutputStream;->close()V
    :try_end_78
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_78} :catch_79

    return-void

    :catch_79
    move-exception p1

    .line 300
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "mylog copyFontToStorage Exception: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "test"

    invoke-static {p2, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method

.method private copyFontsToStorage(Ljava/util/ArrayList;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;)V"
        }
    .end annotation

    .line 262
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "/fonts"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 263
    invoke-virtual {p1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_52

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 264
    new-instance v2, Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v2, v0, v3}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 266
    :try_start_32
    invoke-static {v1, v2}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->copyDirectory(Ljava/io/File;Ljava/io/File;)V
    :try_end_35
    .catch Ljava/lang/Exception; {:try_start_32 .. :try_end_35} :catch_36

    goto :goto_1d

    :catch_36
    move-exception v1

    .line 268
    invoke-virtual {v1}, Ljava/lang/Exception;->printStackTrace()V

    .line 269
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "mylog copyFontsToStorage Exception: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "test"

    invoke-static {v2, v1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_1d

    .line 272
    :cond_52
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->reloadFonts()V

    return-void
.end method

.method public static hideKeyboardFrom(Landroid/content/Context;Landroid/view/View;)V
    .registers 3

    .line 305
    const-string v0, "input_method"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/inputmethod/InputMethodManager;

    .line 306
    invoke-virtual {p1}, Landroid/view/View;->getWindowToken()Landroid/os/IBinder;

    move-result-object p1

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Landroid/view/inputmethod/InputMethodManager;->hideSoftInputFromWindow(Landroid/os/IBinder;I)Z

    return-void
.end method

.method public static newInstance(ILcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;
    .registers 4

    .line 79
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;

    invoke-direct {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;-><init>()V

    .line 80
    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->setReferenceToText(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V

    .line 81
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 82
    const-string v1, "section_number"

    invoke-virtual {p1, v1, p0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 83
    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->setArguments(Landroid/os/Bundle;)V

    return-object v0
.end method


# virtual methods
.method public getFileName(Landroid/net/Uri;)Ljava/lang/String;
    .registers 9

    .line 243
    const-string v0, "content"

    invoke-virtual {p1}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4d

    .line 244
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    move-object v2, p1

    invoke-virtual/range {v1 .. v6}, Landroid/content/ContentResolver;->query(Landroid/net/Uri;[Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;Ljava/lang/String;)Landroid/database/Cursor;

    move-result-object p1

    if-eqz p1, :cond_47

    .line 245
    :try_start_1f
    invoke-interface {p1}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v0

    if-eqz v0, :cond_47

    .line 246
    const-string v0, "_display_name"

    invoke-interface {p1, v0}, Landroid/database/Cursor;->getColumnIndex(Ljava/lang/String;)I

    move-result v0

    if-ltz v0, :cond_47

    .line 248
    invoke-interface {p1, v0}, Landroid/database/Cursor;->getString(I)Ljava/lang/String;

    move-result-object v0
    :try_end_31
    .catchall {:try_start_1f .. :try_end_31} :catchall_39

    if-eqz v0, :cond_47

    if-eqz p1, :cond_38

    .line 254
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    :cond_38
    return-object v0

    :catchall_39
    move-exception v0

    move-object v1, v0

    if-eqz p1, :cond_46

    .line 244
    :try_start_3d
    invoke-interface {p1}, Landroid/database/Cursor;->close()V
    :try_end_40
    .catchall {:try_start_3d .. :try_end_40} :catchall_41

    goto :goto_46

    :catchall_41
    move-exception v0

    move-object p1, v0

    invoke-virtual {v1, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_46
    :goto_46
    throw v1

    :cond_47
    if-eqz p1, :cond_4e

    .line 254
    invoke-interface {p1}, Landroid/database/Cursor;->close()V

    goto :goto_4e

    :cond_4d
    move-object v2, p1

    .line 256
    :cond_4e
    :goto_4e
    invoke-virtual {v2}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_56

    const/4 p1, 0x0

    return-object p1

    .line 257
    :cond_56
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onActivityResult(IILandroid/content/Intent;)V
    .registers 8

    .line 216
    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "mylog fontFragment onActivityResult requestCode "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "Test"

    invoke-static {v0, p2}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    if-eqz p3, :cond_78

    const/16 p2, 0x1bc

    if-ne p1, p2, :cond_78

    .line 219
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "mylog fontFragment onActivityResult data "

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/util/Log;->d(Ljava/lang/String;Ljava/lang/String;)I

    .line 220
    invoke-virtual {p3}, Landroid/content/Intent;->getClipData()Landroid/content/ClipData;

    move-result-object p1

    .line 222
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p2

    const-string v0, "otf"

    const-string v1, "ttf"

    if-nez p2, :cond_5f

    const/4 p2, 0x0

    .line 223
    :goto_39
    invoke-virtual {p1}, Landroid/content/ClipData;->getItemCount()I

    move-result p3

    if-ge p2, p3, :cond_78

    .line 224
    invoke-virtual {p1, p2}, Landroid/content/ClipData;->getItemAt(I)Landroid/content/ClipData$Item;

    move-result-object p3

    .line 225
    invoke-virtual {p3}, Landroid/content/ClipData$Item;->getUri()Landroid/net/Uri;

    move-result-object p3

    .line 226
    invoke-virtual {p0, p3}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getFileName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_5c

    .line 227
    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_59

    invoke-virtual {v2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_5c

    .line 228
    :cond_59
    invoke-direct {p0, v2, p3}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->copyFontToStorage(Ljava/lang/String;Landroid/net/Uri;)V

    :cond_5c
    add-int/lit8 p2, p2, 0x1

    goto :goto_39

    .line 232
    :cond_5f
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    .line 233
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getFileName(Landroid/net/Uri;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_78

    .line 234
    invoke-virtual {p2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-nez p3, :cond_75

    invoke-virtual {p2, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result p3

    if-eqz p3, :cond_78

    .line 235
    :cond_75
    invoke-direct {p0, p2, p1}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->copyFontToStorage(Ljava/lang/String;Landroid/net/Uri;)V

    :cond_78
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 2

    .line 94
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .registers 5

    .line 106
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;

    const p3, 0x7f0d0041

    const/4 v0, 0x0

    .line 107
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f0a0151

    .line 109
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listView:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    .line 111
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f0a028a

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningUserFonts:Landroid/widget/TextView;

    .line 112
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f0a0289

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningFonts:Landroid/widget/TextView;

    .line 113
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f0a020a

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->searchBar:Landroid/widget/EditText;

    .line 114
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f0a00ec

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->changeDirsButton:Landroid/view/View;

    .line 115
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f0a006a

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->addFontsButton:Landroid/view/View;

    .line 116
    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 146
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->changeDirsButton:Landroid/view/View;

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 172
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f0a00f0

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->clearSearch:Landroid/view/View;

    .line 173
    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V

    invoke-virtual {p1, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 182
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->searchBar:Landroid/widget/EditText;

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$4;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->addTextChangedListener(Landroid/text/TextWatcher;)V

    .line 203
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    const p2, 0x7f0a0118

    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    const-string p3, "section_number"

    invoke-virtual {p2, p3, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    const/4 p3, 0x1

    if-ne p2, p3, :cond_9c

    move p2, v0

    goto :goto_9e

    :cond_9c
    const/16 p2, 0x8

    :goto_9e
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    .line 204
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    new-instance p3, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$5;

    invoke-direct {p3, p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;)V

    invoke-direct {p1, p2, v0, p0, p3}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;-><init>(Landroid/content/Context;ILcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$AdapterCallback;Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter$OnContentChangeListener;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    .line 210
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listView:Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;

    invoke-virtual {p2, p1}, Lcom/imaginstudio/imagetools/pixellab/PinnedSectionListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 211
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->rootView:Landroid/view/View;

    return-object p1
.end method

.method public onFontClicked(Ljava/lang/String;)V
    .registers 3

    .line 365
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->referenceToText:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    invoke-virtual {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;->setFontToSelected(Ljava/lang/String;)V

    return-void
.end method

.method public onPause()V
    .registers 2

    .line 349
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    const/4 v0, 0x1

    .line 350
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->fontListInvalidated:Z

    return-void
.end method

.method public onResume()V
    .registers 3

    .line 354
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 355
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "section_number"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1a

    iget-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->fontListInvalidated:Z

    if-eqz v0, :cond_1a

    .line 356
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->reloadFonts()V

    const/4 v0, 0x0

    .line 357
    iput-boolean v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->fontListInvalidated:Z

    :cond_1a
    return-void
.end method

.method public onSaveInstanceState(Landroid/os/Bundle;)V
    .registers 2

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .registers 3

    .line 310
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 311
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->reloadFonts()V

    return-void
.end method

.method reloadFonts()V
    .registers 5

    .line 315
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->clear()V

    .line 316
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getArguments()Landroid/os/Bundle;

    move-result-object v0

    const-string v1, "section_number"

    invoke-virtual {v0, v1}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    const/16 v1, 0x8

    const/4 v2, 0x0

    if-eqz v0, :cond_48

    const/4 v3, 0x1

    if-eq v0, v3, :cond_21

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1b

    return-void

    .line 343
    :cond_1b
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->generateContentFor(I)V

    return-void

    .line 318
    :cond_21
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {v0, v3}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->generateContentFor(I)V

    .line 320
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3b

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    if-nez v0, :cond_35

    goto :goto_3b

    .line 331
    :cond_35
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningUserFonts:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 321
    :cond_3b
    :goto_3b
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->getDirsImportFonts(Landroid/content/Context;)Ljava/util/ArrayList;

    .line 329
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningUserFonts:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 335
    :cond_48
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {v0, v2}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->generateContentFor(I)V

    .line 336
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_62

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->listAdapter:Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;

    iget-boolean v0, v0, Lcom/imaginstudio/imagetools/pixellab/font/fontListAdapter;->hasActualItems:Z

    if-nez v0, :cond_5c

    goto :goto_62

    .line 339
    :cond_5c
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningFonts:Landroid/widget/TextView;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    return-void

    .line 337
    :cond_62
    :goto_62
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->warningFonts:Landroid/widget/TextView;

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    return-void
.end method

.method public setReferenceToText(Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;)V
    .registers 2

    .line 369
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/font/fontFragment;->referenceToText:Lcom/imaginstudio/imagetools/pixellab/controls/widgets/textSelector;

    return-void
.end method
