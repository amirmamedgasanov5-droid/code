.class Ling/galgaev/quran/activity/VaiMessage$TextReadTask;
.super Landroid/os/AsyncTask;
.source "VaiMessage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/VaiMessage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "TextReadTask"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/os/AsyncTask<",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        "Ljava/lang/Void;",
        ">;"
    }
.end annotation


# instance fields
.field firstLine:Z

.field mesVersion:Ljava/lang/String;

.field textResult:Ljava/lang/String;

.field final synthetic this$0:Ling/galgaev/quran/activity/VaiMessage;


# direct methods
.method private constructor <init>(Ling/galgaev/quran/activity/VaiMessage;)V
    .locals 2

    .line 282
    iput-object p1, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->this$0:Ling/galgaev/quran/activity/VaiMessage;

    invoke-direct {p0}, Landroid/os/AsyncTask;-><init>()V

    const/4 p1, 0x1

    .line 285
    iput-boolean p1, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->firstLine:Z

    .line 286
    iget-object p1, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->this$0:Ling/galgaev/quran/activity/VaiMessage;

    iget-object p1, p1, Ling/galgaev/quran/activity/VaiMessage;->sPref:Landroid/content/SharedPreferences;

    const-string v0, "ver"

    const-string v1, "0.0"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->mesVersion:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method protected bridge synthetic doInBackground([Ljava/lang/Object;)Ljava/lang/Object;
    .locals 0

    .line 282
    check-cast p1, [Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->doInBackground([Ljava/lang/Void;)Ljava/lang/Void;

    move-result-object p1

    return-object p1
.end method

.method protected varargs doInBackground([Ljava/lang/Void;)Ljava/lang/Void;
    .locals 6

    const/4 p1, 0x0

    .line 292
    :try_start_0
    new-instance v0, Ljava/net/URL;

    const-string v1, "https://drive.google.com/uc?export=download&confirm=no_antivirus&id=0BztKybeqP5F-dklCaGpEYmdQNnM"

    invoke-direct {v0, v1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    .line 294
    new-instance v1, Ljava/io/BufferedReader;

    new-instance v2, Ljava/io/InputStreamReader;

    .line 295
    invoke-virtual {v0}, Ljava/net/URL;->openStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v2, v0}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v1, v2}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V

    const-string v0, ""

    .line 299
    :goto_0
    invoke-virtual {v1}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_2

    .line 301
    iget-boolean v3, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->firstLine:Z
    :try_end_0
    .catch Ljava/net/MalformedURLException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v4, "myLogs"

    if-eqz v3, :cond_1

    .line 306
    :try_start_1
    iget-object v3, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->mesVersion:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 308
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0412\u0435\u0440\u0441\u0438\u0438 \u0421\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f \u043e\u0434\u0438\u043d\u0430\u043a\u043e\u0432\u044b\u0435 - "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->mesVersion:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    return-object p1

    :cond_0
    const-string v3, "\u0412\u0435\u0440\u0441\u0438\u0438 \u0421\u043e\u043e\u0431\u0449\u0435\u043d\u0438\u044f \u0420\u0430\u0437\u043d\u044b\u0435"

    .line 322
    invoke-static {v4, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 323
    iget-object v3, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->this$0:Ling/galgaev/quran/activity/VaiMessage;

    iget-object v3, v3, Ling/galgaev/quran/activity/VaiMessage;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    const-string v4, "ver"

    .line 324
    invoke-interface {v3, v4, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 325
    invoke-interface {v3}, Landroid/content/SharedPreferences$Editor;->apply()V

    const/4 v2, 0x0

    .line 328
    iput-boolean v2, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->firstLine:Z

    goto :goto_0

    .line 334
    :cond_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 335
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "stringText*** "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/String;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 337
    :cond_2
    invoke-virtual {v1}, Ljava/io/BufferedReader;->close()V

    .line 339
    iput-object v0, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->textResult:Ljava/lang/String;
    :try_end_1
    .catch Ljava/net/MalformedURLException; {:try_start_1 .. :try_end_1} :catch_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 346
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_1

    :catch_1
    move-exception v0

    .line 342
    invoke-virtual {v0}, Ljava/net/MalformedURLException;->printStackTrace()V

    :goto_1
    return-object p1
.end method

.method protected bridge synthetic onPostExecute(Ljava/lang/Object;)V
    .locals 0

    .line 282
    check-cast p1, Ljava/lang/Void;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->onPostExecute(Ljava/lang/Void;)V

    return-void
.end method

.method protected onPostExecute(Ljava/lang/Void;)V
    .locals 2

    .line 356
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "onPostExecute - - - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->textResult:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 359
    iget-object v0, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->textResult:Ljava/lang/String;

    if-eqz v0, :cond_0

    const-string v1, "google"

    invoke-virtual {v0, v1}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    .line 360
    iget-object v0, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->this$0:Ling/galgaev/quran/activity/VaiMessage;

    iget-object v0, v0, Ling/galgaev/quran/activity/VaiMessage;->poslanie:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/activity/VaiMessage$TextReadTask;->textResult:Ljava/lang/String;

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 362
    :cond_0
    invoke-super {p0, p1}, Landroid/os/AsyncTask;->onPostExecute(Ljava/lang/Object;)V

    return-void
.end method
