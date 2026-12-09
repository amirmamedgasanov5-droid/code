.class public Ling/galgaev/quran/service/PNG_Paper_Service;
.super Landroid/app/Service;
.source "PNG_Paper_Service.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/service/PNG_Paper_Service$Potok;
    }
.end annotation


# static fields
.field public static final BROADCAST_ACTION:Ljava/lang/String; = "ing.galgaev.quran.service.PNG_Paper_Service"

.field public static final D0:Ljava/lang/String; = "0"

.field public static final D00:Ljava/lang/String; = "00"

.field public static final DEFAULT_MUSHAF:I = 0x1

.field public static final HD_MUSHAF:I = 0x4

.field public static final IN_DIR:Ljava/lang/String; = "/"

.field public static final MUSHAF_EXTRA:Ljava/lang/String; = "mushaf"

.field public static final PAGE:Ljava/lang/String; = "page"

.field public static final PNG:Ljava/lang/String; = ".png"

.field public static final QALOON_MUSHAF:I = 0x3

.field public static final RED_MUSHAF:I = 0x5

.field public static final TAJVID_MUSHAF:I = 0x2

.field public static final TAJVID_MUSHAF_WARSH:I = 0x6


# instance fields
.field INET_URL_PNG:Ljava/lang/String;

.field final LOG_TAG:Ljava/lang/String;

.field final POTOKI_KOLICHESTVO:I

.field private downloadFinish:I

.field es:Ljava/util/concurrent/ExecutorService;

.field private fileChecker:Ling/galgaev/quran/download/MyFileChecker;

.field private isCancelExecutor:Z

.field private mushaf_ver:I

.field startId:I

.field vaiFolder:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const-string v0, "http://quran.ksu.edu.sa/ayat/images.ayt"

    .line 36
    iput-object v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->INET_URL_PNG:Ljava/lang/String;

    const-string v0, "myLogs"

    .line 38
    iput-object v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x3

    .line 43
    iput v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->POTOKI_KOLICHESTVO:I

    const/4 v0, 0x0

    .line 44
    iput-boolean v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->isCancelExecutor:Z

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/service/PNG_Paper_Service;)Z
    .locals 0

    .line 30
    invoke-direct {p0}, Ling/galgaev/quran/service/PNG_Paper_Service;->estInternet()Z

    move-result p0

    return p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/service/PNG_Paper_Service;)Z
    .locals 0

    .line 30
    iget-boolean p0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->isCancelExecutor:Z

    return p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/service/PNG_Paper_Service;)Ling/galgaev/quran/download/MyFileChecker;
    .locals 0

    .line 30
    iget-object p0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    return-object p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/service/PNG_Paper_Service;)I
    .locals 0

    .line 30
    iget p0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->mushaf_ver:I

    return p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/service/PNG_Paper_Service;)V
    .locals 0

    .line 30
    invoke-direct {p0}, Ling/galgaev/quran/service/PNG_Paper_Service;->oneFileReady()V

    return-void
.end method

.method private estInternet()Z
    .locals 2

    .line 234
    invoke-virtual {p0}, Ling/galgaev/quran/service/PNG_Paper_Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    .line 235
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 237
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 240
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    .line 243
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/PNG_Paper_Service;->cancelPotoki()V

    const/4 v0, 0x0

    return v0
.end method

.method public static makeFileName(I)Ljava/lang/String;
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0x9

    if-le p0, v2, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x63

    if-gt p0, v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    and-int/2addr v0, v3

    if-eqz v0, :cond_2

    .line 166
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "0"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_2
    if-gt p0, v2, :cond_3

    .line 168
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "00"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_3
    if-le p0, v4, :cond_4

    .line 170
    invoke-static {p0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p0

    goto :goto_2

    :cond_4
    const/4 p0, 0x0

    .line 173
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "/page"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".png"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static final makeUrlDownload(II)Ljava/lang/String;
    .locals 2

    .line 178
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041a\u0430\u0447\u0430\u0442\u044c http://android.quran.com/data/width_1260"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ling/galgaev/quran/service/PNG_Paper_Service;->makeFileName(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    .line 185
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "http://quran.ksu.edu.sa/tajweed_png/"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ".png"

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    const/4 v0, 0x6

    if-ne p0, v0, :cond_1

    .line 188
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "https://www.quran.ink/images/quran_pages/warsh"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ling/galgaev/quran/service/PNG_Paper_Service;->makeFileName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    .line 193
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "http://android.quran.com/data/qaloon/width_1260"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ling/galgaev/quran/service/PNG_Paper_Service;->makeFileName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2
    const/4 v0, 0x4

    if-ne p0, v0, :cond_3

    .line 196
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "https://www.quran.ink/images/quran_pages/hd"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ling/galgaev/quran/service/PNG_Paper_Service;->makeFileName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3
    const/4 v0, 0x5

    if-ne p0, v0, :cond_4

    .line 199
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "https://www.quran.ink/images/quran_pages/other"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ling/galgaev/quran/service/PNG_Paper_Service;->makeFileName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 202
    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "https://www.quran.ink/png/main"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p1}, Ling/galgaev/quran/service/PNG_Paper_Service;->makeFileName(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private oneFileReady()V
    .locals 3

    .line 472
    iget v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->downloadFinish:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->downloadFinish:I

    .line 474
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ing.galgaev.quran.service.PNG_Paper_Service"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "status"

    const/16 v2, 0x1bc

    .line 475
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 476
    iget v1, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->downloadFinish:I

    const-string v2, "result"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 477
    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/PNG_Paper_Service;->sendBroadcast(Landroid/content/Intent;)V

    .line 480
    iget v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->downloadFinish:I

    const/16 v1, 0x25b

    if-le v0, v1, :cond_0

    .line 481
    invoke-virtual {p0}, Ling/galgaev/quran/service/PNG_Paper_Service;->stop()V

    :cond_0
    return-void
.end method

.method public static setMushafDirectory(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x2

    if-ne p0, v0, :cond_0

    const-string p0, "/Tajvid"

    return-object p0

    :cond_0
    const/4 v0, 0x6

    if-ne p0, v0, :cond_1

    const-string p0, "/Tajvid_Warsh"

    return-object p0

    :cond_1
    const/4 v0, 0x3

    if-ne p0, v0, :cond_2

    const-string p0, "/Qaloon"

    return-object p0

    :cond_2
    const/4 v0, 0x4

    if-ne p0, v0, :cond_3

    const-string p0, "/HD"

    return-object p0

    :cond_3
    const/4 v0, 0x5

    if-ne p0, v0, :cond_4

    const-string p0, "/Red"

    return-object p0

    :cond_4
    const-string p0, ""

    return-object p0
.end method


# virtual methods
.method cancelPotoki()V
    .locals 2

    const/4 v0, 0x1

    .line 217
    iput-boolean v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->isCancelExecutor:Z

    const-string v0, "myLogs"

    const-string v1, "\u041a\u0440\u0438\u0442\u0438\u0447\u0435\u0441\u043a\u0430\u044f \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u0430 \u043f\u0440\u043e\u0446\u0435\u0441\u0441\u0430 "

    .line 226
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 228
    invoke-virtual {p0}, Ling/galgaev/quran/service/PNG_Paper_Service;->stop()V

    return-void
.end method

.method downloadPNG()V
    .locals 4

    .line 136
    invoke-direct {p0}, Ling/galgaev/quran/service/PNG_Paper_Service;->estInternet()Z

    move-result v0

    const/4 v1, 0x1

    if-nez v0, :cond_0

    const-string v0, "\u041d\u0435\u0442 \u0438\u043d\u0442\u0435\u0440\u043d\u0435\u0442 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f"

    .line 137
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 138
    invoke-virtual {p0}, Ling/galgaev/quran/service/PNG_Paper_Service;->stop()V

    return-void

    .line 142
    :cond_0
    new-instance v0, Landroid/content/Intent;

    const-string v2, "ing.galgaev.quran.service.PNG_Paper_Service"

    invoke-direct {v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v2, "task"

    .line 143
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/16 v2, 0x14d

    const-string v3, "status"

    .line 144
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 145
    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/PNG_Paper_Service;->sendBroadcast(Landroid/content/Intent;)V

    const/4 v0, 0x1

    :goto_0
    const/16 v2, 0x25d

    if-ge v0, v2, :cond_1

    .line 150
    new-instance v2, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/service/PNG_Paper_Service$Potok;-><init>(Ling/galgaev/quran/service/PNG_Paper_Service;I)V

    .line 151
    iget-object v3, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->es:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v3, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430"

    .line 156
    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "MyService onBind"

    .line 115
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 116
    new-instance p1, Landroid/os/Binder;

    invoke-direct {p1}, Landroid/os/Binder;-><init>()V

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 53
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    const/4 v0, 0x3

    .line 54
    invoke-static {v0}, Ljava/util/concurrent/Executors;->newFixedThreadPool(I)Ljava/util/concurrent/ExecutorService;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->es:Ljava/util/concurrent/ExecutorService;

    .line 55
    new-instance v0, Ling/galgaev/quran/download/MyFileChecker;

    invoke-direct {v0, p0}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    const-string v0, "myLogs"

    const-string v1, "onCreate"

    .line 56
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 130
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    const-string v0, "myLogs"

    const-string v1, "MyService onDestroy"

    .line 131
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onRebind(Landroid/content/Intent;)V
    .locals 1

    .line 120
    invoke-super {p0, p1}, Landroid/app/Service;->onRebind(Landroid/content/Intent;)V

    const-string p1, "myLogs"

    const-string v0, "MyService onRebind"

    .line 121
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "onStartCommand"

    .line 60
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    iput p3, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->startId:I

    if-nez p1, :cond_0

    .line 64
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1

    :cond_0
    const-string v0, "stop"

    .line 67
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 68
    invoke-virtual {p0}, Ling/galgaev/quran/service/PNG_Paper_Service;->cancelPotoki()V

    .line 69
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1

    :cond_1
    const/4 v0, 0x1

    const-string v1, "mushaf"

    .line 73
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->mushaf_ver:I

    .line 75
    invoke-static {p0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->vaiFolder:Ljava/lang/String;

    .line 78
    iget-object v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->vaiFolder:Ljava/lang/String;

    if-nez v0, :cond_2

    .line 79
    invoke-virtual {p0}, Ling/galgaev/quran/service/PNG_Paper_Service;->stop()V

    .line 81
    :cond_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->vaiFolder:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "png"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->vaiFolder:Ljava/lang/String;

    .line 82
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->vaiFolder:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->mushaf_ver:I

    invoke-static {v1}, Ling/galgaev/quran/service/PNG_Paper_Service;->setMushafDirectory(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->vaiFolder:Ljava/lang/String;

    .line 84
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->vaiFolder:Ljava/lang/String;

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 85
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_3

    .line 86
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    .line 88
    :cond_3
    invoke-virtual {p0}, Ling/galgaev/quran/service/PNG_Paper_Service;->downloadPNG()V

    .line 91
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "MyService onUnbind"

    .line 125
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    invoke-super {p0, p1}, Landroid/app/Service;->onUnbind(Landroid/content/Intent;)Z

    move-result p1

    return p1
.end method

.method stop()V
    .locals 2

    .line 209
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MyRun#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->startId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " end, stopSelfResult("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->startId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->startId:I

    .line 210
    invoke-virtual {p0, v1}, Ling/galgaev/quran/service/PNG_Paper_Service;->stopSelfResult(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    .line 209
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    iget v0, p0, Ling/galgaev/quran/service/PNG_Paper_Service;->startId:I

    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/PNG_Paper_Service;->stopSelfResult(I)Z

    return-void
.end method
