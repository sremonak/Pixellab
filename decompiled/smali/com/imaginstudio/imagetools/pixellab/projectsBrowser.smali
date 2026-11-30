.class public Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;
.super Landroidx/appcompat/app/AlertDialog;
.source "projectsBrowser.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;,
        Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;,
        Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;,
        Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;,
        Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;
    }
.end annotation


# static fields
.field static final SORT_DATE_ASC:I = 0x1

.field static final SORT_DATE_DESC:I = 0x0

.field static final SORT_NAME_ASC:I = 0x3

.field static final SORT_NAME_DESC:I = 0x2


# instance fields
.field adapter:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

.field currentSort:I

.field private fileChooserDialog:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

.field holder:Landroid/widget/ListView;

.field private final pickPLP:Z

.field projectEvent:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;

.field v:Landroid/view/View;


# direct methods
.method public constructor <init>(Landroid/content/Context;ZLandroidx/fragment/app/FragmentManager;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;)V
    .registers 5

    .line 54
    invoke-direct {p0, p1}, Landroidx/appcompat/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    .line 74
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->currentSort:I

    .line 55
    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->projectEvent:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;

    .line 56
    iput-boolean p2, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->pickPLP:Z

    return-void
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V
    .registers 1

    .line 38
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->showPLPPicker()V

    return-void
.end method

.method static synthetic access$200(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Ljava/io/File;Z)V
    .registers 3

    .line 38
    invoke-direct {p0, p1, p2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->openPLP(Ljava/io/File;Z)V

    return-void
.end method

.method private getDirLists(Ljava/io/File;)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/List<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation

    .line 59
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 60
    invoke-virtual {p1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_1d

    .line 62
    array-length v1, p1

    const/4 v2, 0x0

    :goto_d
    if-ge v2, v1, :cond_1d

    aget-object v3, p1, v2

    .line 63
    invoke-virtual {v3}, Ljava/io/File;->isDirectory()Z

    move-result v4

    if-eqz v4, :cond_1a

    .line 64
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1a
    add-int/lit8 v2, v2, 0x1

    goto :goto_d

    :cond_1d
    return-object v0
.end method

.method private openPLP(Ljava/io/File;Z)V
    .registers 6

    .line 236
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->fileChooserDialog:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 237
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->fileChooserDialog:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->dismiss()V

    .line 239
    :cond_f
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    .line 240
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/presets"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 241
    invoke-static {p1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->getFileNameNoExtension(Ljava/io/File;)Ljava/lang/String;

    move-result-object v1

    .line 239
    invoke-static {v0, v1}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->returnAvailableFile(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v0

    .line 242
    invoke-static {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->unzipFile(Ljava/io/File;Ljava/io/File;)Z

    .line 243
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->projectEvent:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;->loadProject(Ljava/lang/String;)V

    if-nez p2, :cond_50

    .line 244
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->projectEvent:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;

    invoke-virtual {v0}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$projectPickEvent;->removeProject(Ljava/lang/String;)V

    .line 245
    :cond_50
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->dismiss()V

    return-void
.end method

.method private showPLPPicker()V
    .registers 11

    .line 204
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v1

    sget-object v2, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->FILE_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v3

    const v4, 0x7f11015c

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Landroid/os/Environment;->DIRECTORY_DOWNLOADS:Ljava/lang/String;

    invoke-static {v4}, Landroid/os/Environment;->getExternalStoragePublicDirectory(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v5

    const-string v4, "plp"

    filled-new-array {v4}, [Ljava/lang/String;

    move-result-object v6

    new-instance v9, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;

    invoke-direct {v9, p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$5;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V

    const/4 v4, 0x0

    const v7, 0x7f0801c8

    const v8, 0x7f08019b

    invoke-direct/range {v0 .. v9}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;-><init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;IILcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->fileChooserDialog:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    .line 233
    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->show()V

    return-void
.end method

.method private updateUserPresets(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;)V
    .registers 6

    .line 185
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->clear()V

    .line 186
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsoluteFile()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "/pixelLab/presets"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getDirLists(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 187
    new-instance v1, Ljava/io/File;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getFilesDir()Ljava/io/File;

    move-result-object v3

    invoke-virtual {v3}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "/presets"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-direct {p0, v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getDirLists(Ljava/io/File;)Ljava/util/List;

    move-result-object v1

    .line 190
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_5f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/io/File;

    .line 191
    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4f

    .line 195
    :cond_5f
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_63
    :goto_63
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_98

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/io/File;

    .line 196
    invoke-virtual {v1}, Ljava/io/File;->isDirectory()Z

    move-result v2

    if-eqz v2, :cond_63

    new-instance v2, Ljava/io/File;

    const-string v3, "deleted"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_63

    new-instance v2, Ljava/io/File;

    const-string v3, "data.plab"

    invoke-direct {v2, v1, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_63

    .line 197
    new-instance v2, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;

    invoke-direct {v2, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectItem;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Ljava/io/File;)V

    invoke-virtual {p1, v2}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->add(Ljava/lang/Object;)V

    goto :goto_63

    .line 200
    :cond_98
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectsCompare;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$1;)V

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;->sort(Ljava/util/Comparator;)V

    return-void
.end method


# virtual methods
.method public dismiss()V
    .registers 2

    .line 77
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->fileChooserDialog:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->isShowing()Z

    move-result v0

    if-eqz v0, :cond_f

    .line 78
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->fileChooserDialog:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->dismiss()V

    .line 80
    :cond_f
    invoke-super {p0}, Landroidx/appcompat/app/AlertDialog;->dismiss()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 85
    invoke-super {p0, p1}, Landroidx/appcompat/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    .line 86
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, -0x1

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setLayout(II)V

    .line 87
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getWindow()Landroid/view/Window;

    move-result-object p1

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 88
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 91
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0d0078

    const/4 v2, 0x0

    invoke-virtual {p1, v0, v2}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->v:Landroid/view/View;

    .line 92
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->setContentView(Landroid/view/View;)V

    .line 93
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->v:Landroid/view/View;

    const v0, 0x7f0a0008

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->holder:Landroid/widget/ListView;

    .line 94
    invoke-virtual {p1, v2}, Landroid/widget/ListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 95
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->holder:Landroid/widget/ListView;

    invoke-virtual {p1, v1}, Landroid/widget/ListView;->setDividerHeight(I)V

    .line 96
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->v:Landroid/view/View;

    const v0, 0x7f0a01bc

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 102
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->v:Landroid/view/View;

    const v0, 0x7f0a01be

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 122
    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->v:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;

    invoke-direct {v1, p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V

    invoke-direct {p1, p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectAdapterListener;)V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->adapter:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    .line 157
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->updateUserPresets(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;)V

    .line 158
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->holder:Landroid/widget/ListView;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->adapter:Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$ProjectListAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    .line 160
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->v:Landroid/view/View;

    const v0, 0x7f0a01bd

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$4;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser$4;-><init>(Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 166
    iget-boolean p1, p0, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->pickPLP:Z

    if-eqz p1, :cond_a6

    .line 168
    :try_start_9e
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/projectsBrowser;->showPLPPicker()V
    :try_end_a1
    .catch Ljava/lang/Exception; {:try_start_9e .. :try_end_a1} :catch_a2

    return-void

    :catch_a2
    move-exception p1

    .line 170
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :cond_a6
    return-void
.end method
