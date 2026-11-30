.class public Lcom/imaginstudio/imagetools/pixellab/ContactDialog;
.super Landroid/app/AlertDialog;
.source "ContactDialog.java"


# instance fields
.field private editArea:Landroid/widget/EditText;

.field info:Ljava/lang/String;

.field type:Landroid/widget/Spinner;

.field v:Landroid/view/View;


# direct methods
.method protected constructor <init>(Landroid/content/Context;Ljava/lang/String;)V
    .registers 6

    .line 28
    invoke-direct {p0, p1}, Landroid/app/AlertDialog;-><init>(Landroid/content/Context;)V

    .line 29
    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->info:Ljava/lang/String;

    .line 30
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getLayoutInflater()Landroid/view/LayoutInflater;

    move-result-object p1

    const p2, 0x7f0d0035

    const/4 v0, 0x0

    .line 31
    invoke-virtual {p1, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    .line 32
    invoke-virtual {p0, p1}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->setView(Landroid/view/View;)V

    const p2, 0x7f0a0100

    .line 33
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$1;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a00fe

    .line 44
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    new-instance v0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$2;

    invoke-direct {v0, p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$2;-><init>(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)V

    invoke-virtual {p2, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p2, 0x7f0a0101

    .line 50
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Spinner;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->type:Landroid/widget/Spinner;

    .line 51
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p2

    const v0, 0x7f110112

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    .line 52
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    const v1, 0x7f110115

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    .line 53
    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f110117

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    filled-new-array {p2, v0, v1}, [Ljava/lang/String;

    move-result-object p2

    .line 54
    new-instance v0, Landroid/widget/ArrayAdapter;

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x1090008

    invoke-direct {v0, v1, v2, p2}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    .line 56
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->type:Landroid/widget/Spinner;

    invoke-virtual {p2, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    const p2, 0x7f0a00ff

    .line 57
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    const/16 p2, 0xf

    .line 58
    invoke-virtual {p1, p2, p2, p2, p2}, Landroid/widget/EditText;->setPadding(IIII)V

    .line 59
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    new-instance p2, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$3;

    invoke-direct {p2, p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog$3;-><init>(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)V

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    .line 67
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Landroid/widget/EditText;->setFocusable(Z)V

    .line 68
    iget-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {p1}, Landroid/widget/EditText;->requestFocus()Z

    .line 70
    :try_start_98
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    const-string p2, "input_method"

    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/view/inputmethod/InputMethodManager;

    .line 71
    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    const/4 v0, 0x2

    invoke-virtual {p1, p2, v0}, Landroid/view/inputmethod/InputMethodManager;->showSoftInput(Landroid/view/View;I)Z
    :try_end_aa
    .catch Ljava/lang/Exception; {:try_start_98 .. :try_end_aa} :catch_aa

    :catch_aa
    return-void
.end method

.method static synthetic access$000(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)Ljava/lang/String;
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getMessage()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$100(Lcom/imaginstudio/imagetools/pixellab/ContactDialog;)V
    .registers 1

    .line 23
    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->sendMessage()V

    return-void
.end method

.method private composeEmail([Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    .line 114
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SENDTO"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    .line 115
    const-string v1, "mailto:"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    .line 116
    const-string v1, "android.intent.extra.EMAIL"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 117
    const-string p1, "android.intent.extra.SUBJECT"

    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 118
    new-instance p1, Ljava/lang/StringBuilder;

    const-string p2, "Feedback ("

    invoke-direct {p1, p2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getType()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ") : \n-"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getMessage()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\n\n\n\nDevice info (don\'t remove) : "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->info:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "android.intent.extra.TEXT"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 119
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/content/Intent;->resolveActivity(Landroid/content/pm/PackageManager;)Landroid/content/ComponentName;

    move-result-object p1

    if-eqz p1, :cond_5d

    .line 120
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void

    .line 123
    :cond_5d
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object p2

    const v0, 0x7f110149

    invoke-virtual {p2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method private getMessage()Ljava/lang/String;
    .registers 2

    .line 89
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    if-eqz v0, :cond_13

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->editArea:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_13
    const-string v0, ""

    return-object v0
.end method

.method private sendMessage()V
    .registers 4

    .line 108
    :try_start_0
    const-string v0, "imaginstudio.apps@gmail.com"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v1, "Feedback For PixelLab 1.9"

    invoke-direct {p0, v0, v1}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->composeEmail([Ljava/lang/String;Ljava/lang/String;)V
    :try_end_b
    .catchall {:try_start_0 .. :try_end_b} :catchall_c

    return-void

    .line 110
    :catchall_c
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x7f1100f8

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method


# virtual methods
.method getType()Ljava/lang/String;
    .registers 3

    .line 93
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->type:Landroid/widget/Spinner;

    invoke-virtual {v0}, Landroid/widget/Spinner;->getSelectedItemPosition()I

    move-result v0

    if-eqz v0, :cond_17

    const/4 v1, 0x1

    if-eq v0, v1, :cond_14

    const/4 v1, 0x2

    if-eq v0, v1, :cond_11

    .line 104
    const-string v0, "message"

    return-object v0

    .line 101
    :cond_11
    const-string v0, "question"

    return-object v0

    .line 98
    :cond_14
    const-string v0, "idea"

    return-object v0

    .line 95
    :cond_17
    const-string v0, "bug"

    return-object v0
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .registers 3

    .line 82
    invoke-super {p0, p1}, Landroid/app/AlertDialog;->onCreate(Landroid/os/Bundle;)V

    .line 83
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/4 v0, 0x4

    invoke-virtual {p1, v0}, Landroid/view/Window;->setSoftInputMode(I)V

    .line 84
    invoke-virtual {p0}, Lcom/imaginstudio/imagetools/pixellab/ContactDialog;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    return-void
.end method
