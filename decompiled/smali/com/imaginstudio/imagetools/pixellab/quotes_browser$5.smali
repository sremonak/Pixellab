.class Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;
.super Ljava/lang/Object;
.source "quotes_browser.java"

# interfaces
.implements Lcom/arasthel/asyncjob/AsyncJob$OnBackgroundJob;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->LoadQuotes()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

.field final synthetic val$job:Ljava/lang/String;


# direct methods
.method constructor <init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser;Ljava/lang/String;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 155
    iput-object p1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iput-object p2, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public doOnBackground()V
    .registers 7

    .line 158
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object v0, v0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    iget-object v1, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_e8

    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    if-eqz v0, :cond_e8

    .line 161
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const v1, 0x7f110107

    const/4 v2, 0x0

    .line 164
    :try_start_1e
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e8

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_e8

    .line 166
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    invoke-virtual {v0, v3}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object v0

    .line 167
    new-instance v3, Ljava/io/BufferedReader;

    new-instance v4, Ljava/io/InputStreamReader;

    invoke-direct {v4, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v3, v4}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    .line 168
    new-instance v0, Ljava/lang/StringBuffer;

    invoke-direct {v0}, Ljava/lang/StringBuffer;-><init>()V

    const/16 v4, 0x400

    .line 169
    new-array v4, v4, [C

    .line 171
    :goto_4b
    invoke-virtual {v3, v4}, Ljava/io/BufferedReader;->read([C)I

    move-result v5

    if-lez v5, :cond_55

    .line 172
    invoke-virtual {v0, v4, v2, v5}, Ljava/lang/StringBuffer;->append([CII)Ljava/lang/StringBuffer;
    :try_end_54
    .catch Ljava/io/IOException; {:try_start_1e .. :try_end_54} :catch_d1

    goto :goto_4b

    .line 175
    :cond_55
    :try_start_55
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e8

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_e8

    .line 177
    new-instance v3, Lorg/json/JSONObject;

    invoke-virtual {v0}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 178
    const-string v0, "quotes"

    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->getJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v0

    .line 179
    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object v3, v3, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_e8

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v3}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    if-eqz v3, :cond_e8

    .line 181
    invoke-static {v0}, Lcom/imaginstudio/imagetools/pixellab/commonFuncs;->shuffleJsonArray(Lorg/json/JSONArray;)Lorg/json/JSONArray;

    move v3, v2

    .line 182
    :goto_90
    invoke-virtual {v0}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v3, v4, :cond_e8

    .line 183
    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    iget-object v4, v4, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->currJob:Ljava/lang/String;

    iget-object v5, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->val$job:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_b6

    iget-object v4, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v4}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v4

    if-eqz v4, :cond_b6

    .line 185
    invoke-virtual {v0, v3}, Lorg/json/JSONArray;->getString(I)Ljava/lang/String;

    move-result-object v4

    .line 186
    new-instance v5, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;

    invoke-direct {v5, p0, v4}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5$1;-><init>(Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;Ljava/lang/String;)V

    invoke-static {v5}, Lcom/arasthel/asyncjob/AsyncJob;->doOnMainThread(Lcom/arasthel/asyncjob/AsyncJob$OnMainThreadJob;)V
    :try_end_b6
    .catch Lorg/json/JSONException; {:try_start_55 .. :try_end_b6} :catch_b9
    .catch Ljava/io/IOException; {:try_start_55 .. :try_end_b6} :catch_d1

    :cond_b6
    add-int/lit8 v3, v3, 0x1

    goto :goto_90

    :catch_b9
    move-exception v0

    .line 217
    :try_start_ba
    invoke-virtual {v0}, Lorg/json/JSONException;->printStackTrace()V

    .line 218
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v3, v1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V
    :try_end_d0
    .catch Ljava/io/IOException; {:try_start_ba .. :try_end_d0} :catch_d1

    goto :goto_e8

    :catch_d1
    move-exception v0

    .line 224
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 225
    iget-object v0, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v0}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iget-object v3, p0, Lcom/imaginstudio/imagetools/pixellab/quotes_browser$5;->this$0:Lcom/imaginstudio/imagetools/pixellab/quotes_browser;

    invoke-virtual {v3, v1}, Lcom/imaginstudio/imagetools/pixellab/quotes_browser;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :cond_e8
    :goto_e8
    return-void
.end method
