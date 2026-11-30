.class public Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;
.super Landroidx/appcompat/app/AlertDialog;
.source "FileChooserDialog.java"

# interfaces
.implements Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;,
        Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;
    }
.end annotation


# instance fields
.field private btnPrevDir:Landroid/widget/ImageButton;

.field btnSelectDir:Landroid/widget/Button;

.field checkedItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/io/File;",
            ">;"
        }
    .end annotation
.end field

.field private chooserListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;

.field private chooserType:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

.field private currentDirPath:Ljava/lang/String;

.field private directoryIconId:I

.field private doneText:Ljava/lang/String;

.field private drawableDir:Landroid/graphics/drawable/Drawable;

.field private drawableFile:Landroid/graphics/drawable/Drawable;

.field private fileFormats:[Ljava/lang/String;

.field private fileIconId:I

.field private initDir:Ljava/lang/String;

.field private itemsAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;

.field private rvItems:Landroidx/recyclerview/widget/RecyclerView;

.field private title:Ljava/lang/String;

.field private tvCurrentDir:Landroid/widget/TextView;

.field private tvSelectedCount:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;[Ljava/lang/String;IILcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;)V
    .registers 10

    .line 66
    invoke-direct {p0, p1}, Landroidx/appcompat/app/AlertDialog;-><init>(Landroid/content/Context;)V

    const p1, 0x7f08019a

    .line 48
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileIconId:I

    const p1, 0x7f08019b

    .line 50
    iput p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->directoryIconId:I

    .line 125
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    .line 67
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->chooserType:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    .line 68
    iput-object p3, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->title:Ljava/lang/String;

    .line 69
    iput-object p6, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileFormats:[Ljava/lang/String;

    .line 70
    iput p7, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileIconId:I

    .line 71
    iput p8, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->directoryIconId:I

    .line 72
    iput-object p5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->initDir:Ljava/lang/String;

    .line 73
    iput-object p4, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->doneText:Ljava/lang/String;

    .line 74
    iput-object p9, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->chooserListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;

    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)[Ljava/lang/String;
    .registers 1

    .line 32
    iget-object p0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileFormats:[Ljava/lang/String;

    return-object p0
.end method

.method private findViews(Landroid/view/View;)V
    .registers 3

    const v0, 0x7f0a018e

    .line 207
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->rvItems:Landroidx/recyclerview/widget/RecyclerView;

    const v0, 0x7f0a01e1

    .line 208
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageButton;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->btnPrevDir:Landroid/widget/ImageButton;

    const v0, 0x7f0a022a

    .line 209
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->btnSelectDir:Landroid/widget/Button;

    const v0, 0x7f0a0114

    .line 210
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvCurrentDir:Landroid/widget/TextView;

    const v0, 0x7f0a022d

    .line 211
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvSelectedCount:Landroid/widget/TextView;

    return-void
.end method

.method private loadItems(Ljava/lang/String;)V
    .registers 12

    .line 159
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->currentDirPath:Ljava/lang/String;

    .line 161
    const-string v0, "/"

    invoke-virtual {p1, v0}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    .line 162
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvCurrentDir:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 164
    new-instance v0, Ljava/io/File;

    invoke-direct {v0, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    new-instance p1, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;

    invoke-direct {p1, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)V

    invoke-virtual {v0, p1}, Ljava/io/File;->listFiles(Ljava/io/FileFilter;)[Ljava/io/File;

    move-result-object p1

    .line 189
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    if-nez p1, :cond_28

    return-void

    .line 193
    :cond_28
    array-length v2, p1

    const/4 v3, 0x0

    move v4, v3

    :goto_2b
    if-ge v4, v2, :cond_58

    aget-object v5, p1, v4

    .line 194
    new-instance v6, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;

    invoke-virtual {v5}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v5}, Ljava/io/File;->isFile()Z

    move-result v8

    if-eqz v8, :cond_3e

    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->drawableFile:Landroid/graphics/drawable/Drawable;

    goto :goto_40

    :cond_3e
    iget-object v8, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->drawableDir:Landroid/graphics/drawable/Drawable;

    :goto_40
    invoke-virtual {v5}, Ljava/io/File;->isDirectory()Z

    move-result v5

    if-nez v5, :cond_4e

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->chooserType:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    sget-object v9, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->FILES_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    if-ne v5, v9, :cond_4e

    move v5, v1

    goto :goto_4f

    :cond_4e
    move v5, v3

    :goto_4f
    invoke-direct {v6, v7, v8, v5}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;-><init>(Ljava/lang/String;Landroid/graphics/drawable/Drawable;Z)V

    invoke-interface {v0, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_2b

    .line 196
    :cond_58
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    .line 197
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->itemsAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;

    invoke-virtual {p1, v0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;->setItems(Ljava/util/List;)V

    return-void
.end method

.method private setListeners()V
    .registers 2

    .line 202
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->btnPrevDir:Landroid/widget/ImageButton;

    invoke-virtual {v0, p0}, Landroid/widget/ImageButton;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 203
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->btnSelectDir:Landroid/widget/Button;

    invoke-virtual {v0, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 4

    .line 145
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f0a01e1

    if-ne p1, v0, :cond_1a

    .line 147
    new-instance p1, Ljava/io/File;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->currentDirPath:Ljava/lang/String;

    invoke-direct {p1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1}, Ljava/io/File;->getParent()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_2b

    .line 149
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->loadItems(Ljava/lang/String;)V

    return-void

    :cond_1a
    const v0, 0x7f0a022a

    if-ne p1, v0, :cond_2b

    .line 152
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->chooserListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->currentDirPath:Ljava/lang/String;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    invoke-interface {p1, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;->onSelectFiles(Ljava/lang/String;Ljava/util/ArrayList;)V

    .line 153
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->dismiss()V

    :cond_2b
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .registers 5

    .line 80
    invoke-super {p0, p1}, Landroidx/appcompat/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 82
    :try_start_4
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->requestWindowFeature(I)Z
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_7} :catch_7

    .line 85
    :catch_7
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0d0039

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 86
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->setContentView(Landroid/view/View;)V

    .line 87
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->findViews(Landroid/view/View;)V

    .line 88
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->setListeners()V

    .line 90
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->title:Ljava/lang/String;

    if-eqz v0, :cond_40

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_40

    const v0, 0x7f0a0147

    .line 91
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 92
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->title:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 95
    :cond_40
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->doneText:Ljava/lang/String;

    if-eqz v0, :cond_4a

    .line 96
    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->btnSelectDir:Landroid/widget/Button;

    invoke-virtual {v1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_51

    .line 98
    :cond_4a
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->btnSelectDir:Landroid/widget/Button;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 101
    :goto_51
    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;

    invoke-direct {v0, p0, p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;-><init>(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemHolder$OnItemClickListener;Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;)V

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->itemsAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;

    .line 102
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->rvItems:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 103
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->rvItems:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->itemsAdapter:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/ItemsAdapter;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 105
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    iget v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->directoryIconId:I

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object v0

    iput-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->drawableDir:Landroid/graphics/drawable/Drawable;

    .line 106
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    iget v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->fileIconId:I

    invoke-static {p1, v0}, Landroidx/core/content/ContextCompat;->getDrawable(Landroid/content/Context;I)Landroid/graphics/drawable/Drawable;

    move-result-object p1

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->drawableFile:Landroid/graphics/drawable/Drawable;

    .line 108
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->initDir:Ljava/lang/String;

    if-eqz p1, :cond_8a

    goto :goto_92

    :cond_8a
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object p1

    invoke-virtual {p1}, Ljava/io/File;->getPath()Ljava/lang/String;

    move-result-object p1

    :goto_92
    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->loadItems(Ljava/lang/String;)V

    return-void
.end method

.method public onItemCheck(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V
    .registers 4

    .line 131
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 132
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvSelectedCount:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 133
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvSelectedCount:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onItemClick(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V
    .registers 4

    .line 116
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->isDirectory()Z

    move-result v0

    if-eqz v0, :cond_e

    .line 117
    invoke-virtual {p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;->getPath()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->loadItems(Ljava/lang/String;)V

    return-void

    .line 118
    :cond_e
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->chooserType:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    sget-object v1, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;->FILE_CHOOSER:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserType;

    if-ne v0, v1, :cond_20

    .line 119
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->chooserListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;

    if-eqz v0, :cond_20

    .line 120
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->dismiss()V

    .line 121
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->chooserListener:Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;

    invoke-interface {v0, p1}, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog$ChooserListener;->onFileSelected(Ljava/io/File;)V

    :cond_20
    return-void
.end method

.method public onItemUnCheck(Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/Item;)V
    .registers 4

    .line 138
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    .line 139
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvSelectedCount:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    .line 140
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->tvSelectedCount:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, ""

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public shouldCheckItem(Ljava/io/File;)Z
    .registers 3

    .line 127
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/controls/filePicker/FileChooserDialog;->checkedItems:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
