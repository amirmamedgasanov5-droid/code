.class public Ling/galgaev/quran/service/BonusPlayerHelper;
.super Ljava/lang/Object;
.source "BonusPlayerHelper.java"

# interfaces
.implements Ling/galgaev/quran/intrface/DownloadSteps;


# static fields
.field static final BROADCAST_ACTION:Ljava/lang/String; = "ing.galgaev.quran.common.PlayBonusAudio"

.field static final RESULT:Ljava/lang/String; = "result"

.field static final STATUS:Ljava/lang/String; = "status"


# instance fields
.field private final PAUSE:I

.field private final PLAY:I

.field private final REPEAT_OFF:I

.field private final REPEAT_ON:I

.field private final STOP:I

.field private ctx:Landroid/content/Context;

.field private fileName:Ljava/lang/String;

.field private intent:Landroid/content/Intent;

.field private lastFileInMP:Ljava/lang/String;

.field mFileName:Ljava/lang/String;

.field mHandler:Landroid/os/Handler;

.field mInetURL:Ljava/lang/String;

.field private mPlayerMode:I

.field private mPlayerState:I

.field mPos:I

.field private mediaPlayer:Landroid/media/MediaPlayer;

.field mlocalPath:Ljava/lang/String;

.field private moveSeekBarThread:Ljava/lang/Runnable;

.field private onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field private pathFile_Mp3:Ljava/lang/String;

.field uriFile:Landroid/net/Uri;

.field vaiQuran:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .locals 3

    .line 50
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, ""

    .line 30
    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->lastFileInMP:Ljava/lang/String;

    const/4 v0, 0x1

    .line 33
    iput v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerState:I

    const/4 v1, 0x0

    .line 34
    iput v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->STOP:I

    .line 35
    iput v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->PLAY:I

    const/4 v2, 0x2

    .line 36
    iput v2, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->PAUSE:I

    .line 38
    iput v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerMode:I

    .line 39
    iput v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->REPEAT_OFF:I

    .line 40
    iput v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->REPEAT_ON:I

    .line 241
    new-instance v0, Ling/galgaev/quran/service/BonusPlayerHelper$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/BonusPlayerHelper$2;-><init>(Ling/galgaev/quran/service/BonusPlayerHelper;)V

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 352
    new-instance v0, Ling/galgaev/quran/service/BonusPlayerHelper$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/BonusPlayerHelper$4;-><init>(Ling/galgaev/quran/service/BonusPlayerHelper;)V

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->moveSeekBarThread:Ljava/lang/Runnable;

    .line 51
    iput-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->ctx:Landroid/content/Context;

    .line 52
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mHandler:Landroid/os/Handler;

    .line 54
    invoke-static {p1}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->vaiQuran:Ljava/lang/String;

    .line 57
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ing.galgaev.quran.common.PlayBonusAudio"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->intent:Landroid/content/Intent;

    .line 60
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->intent:Landroid/content/Intent;

    invoke-virtual {p1, v0}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/service/BonusPlayerHelper;)Landroid/content/Context;
    .locals 0

    .line 25
    iget-object p0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/service/BonusPlayerHelper;)I
    .locals 0

    .line 25
    iget p0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerMode:I

    return p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/service/BonusPlayerHelper;)Landroid/media/MediaPlayer;
    .locals 0

    .line 25
    iget-object p0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/service/BonusPlayerHelper;IJ)V
    .locals 0

    .line 25
    invoke-direct {p0, p1, p2, p3}, Ling/galgaev/quran/service/BonusPlayerHelper;->vSendBroadcast(IJ)V

    return-void
.end method

.method private audioFileExist(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 3

    .line 70
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->vaiQuran:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->pathFile_Mp3:Ljava/lang/String;

    .line 71
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "pathFile_Mp3 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->pathFile_Mp3:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "myLogs"

    invoke-static {v0, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 73
    new-instance p2, Ljava/io/File;

    iget-object v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->pathFile_Mp3:Ljava/lang/String;

    invoke-direct {p2, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 74
    invoke-static {p2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->uriFile:Landroid/net/Uri;

    .line 75
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Uri "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->uriFile:Landroid/net/Uri;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 78
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p2

    if-nez p2, :cond_1

    .line 79
    new-instance p2, Ljava/io/File;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->vaiQuran:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 80
    invoke-virtual {p2}, Ljava/io/File;->exists()Z

    move-result p1

    if-nez p1, :cond_0

    .line 81
    invoke-virtual {p2}, Ljava/io/File;->mkdirs()Z

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private download_File(Ljava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 96
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->ctx:Landroid/content/Context;

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 97
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 100
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "myLogs"

    const-string v2, "\u0417\u0430\u043f\u0443\u0441\u043a\u0430\u044e AsyncTask \u0434\u043b\u044f \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f "

    .line 101
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 102
    new-instance v0, Ling/galgaev/quran/download/DownloadInetFile;

    iget-object v2, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->ctx:Landroid/content/Context;

    const/4 v3, 0x0

    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-direct {v0, v2, p1, v4}, Ling/galgaev/quran/download/DownloadInetFile;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 103
    invoke-virtual {v0, p0}, Ling/galgaev/quran/download/DownloadInetFile;->setDownloadListner(Ling/galgaev/quran/intrface/DownloadSteps;)V

    .line 104
    sget-object p1, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v1, v1, [Ljava/lang/String;

    aput-object p2, v1, v3

    invoke-virtual {v0, p1, v1}, Ling/galgaev/quran/download/DownloadInetFile;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    goto :goto_0

    .line 107
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->ctx:Landroid/content/Context;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0424\u0430\u0439\u043b\u0430 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u043d\u0435\u0442 \u043d\u0430 SD \u0438 \u043d\u0435\u0442 \u0418\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 (\u0441\u043a\u0430\u0447\u0430\u0442\u044c)"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p2, p1, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private showToast(Ljava/lang/String;)V
    .locals 2

    .line 261
    new-instance v0, Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    .line 262
    new-instance v1, Ling/galgaev/quran/service/BonusPlayerHelper$3;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/service/BonusPlayerHelper$3;-><init>(Ling/galgaev/quran/service/BonusPlayerHelper;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private startNewAudioFile()V
    .locals 3

    .line 225
    :try_start_0
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 226
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 227
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->ctx:Landroid/content/Context;

    iget-object v2, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->uriFile:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 228
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 229
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 232
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    .line 235
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerHelper;->statePLAY()V

    .line 237
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    return-void
.end method

.method private vSendBroadcast(IJ)V
    .locals 2

    .line 344
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->intent:Landroid/content/Intent;

    const-string v1, "status"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 345
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->intent:Landroid/content/Intent;

    const-string v0, "result"

    invoke-virtual {p1, v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 346
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->ctx:Landroid/content/Context;

    if-eqz p1, :cond_0

    .line 347
    iget-object p2, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->intent:Landroid/content/Intent;

    invoke-virtual {p1, p2}, Landroid/content/Context;->sendBroadcast(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method


# virtual methods
.method public audioPosStartChange()V
    .locals 2

    .line 367
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 368
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 370
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->moveSeekBarThread:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public changeModePlayer()V
    .locals 5

    .line 329
    iget v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerMode:I

    const-string v1, "myLogs"

    const-wide/16 v2, -0x1

    const/4 v4, 0x1

    if-nez v0, :cond_0

    .line 330
    iput v4, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerMode:I

    const/16 v0, 0x97

    .line 331
    invoke-direct {p0, v0, v2, v3}, Ling/galgaev/quran/service/BonusPlayerHelper;->vSendBroadcast(IJ)V

    const-string v0, "REPEAT_ON  "

    .line 332
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :cond_0
    if-ne v0, v4, :cond_1

    const/4 v0, 0x0

    .line 334
    iput v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerMode:I

    const/16 v0, 0x96

    .line 335
    invoke-direct {p0, v0, v2, v3}, Ling/galgaev/quran/service/BonusPlayerHelper;->vSendBroadcast(IJ)V

    const-string v0, "REPEAT_OFF  "

    .line 336
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    :goto_0
    return-void
.end method

.method public changeStatePlayer()V
    .locals 2

    .line 320
    iget v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerState:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 321
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerHelper;->statePLAY()V

    .line 322
    :cond_0
    iget v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 323
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerHelper;->statePAUSE()V

    :cond_1
    return-void
.end method

.method public getPlayerState()I
    .locals 1

    .line 296
    iget v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerState:I

    return v0
.end method

.method public killBonusMediaPlayer()V
    .locals 4

    .line 271
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    .line 272
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->stop()V

    .line 273
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 274
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    .line 275
    iput-object v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    const/16 v0, 0xc7

    const-wide/16 v2, -0x1

    .line 278
    invoke-direct {p0, v0, v2, v3}, Ling/galgaev/quran/service/BonusPlayerHelper;->vSendBroadcast(IJ)V

    .line 281
    :cond_0
    iput-object v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->ctx:Landroid/content/Context;

    return-void
.end method

.method public onCancelled()V
    .locals 0

    return-void
.end method

.method public onDowloadComplite(Ljava/lang/Integer;)V
    .locals 5

    .line 114
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->ctx:Landroid/content/Context;

    if-eqz v0, :cond_3

    .line 115
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xc8

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v4, 0xce

    if-ne v1, v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    or-int/2addr v0, v2

    if-eqz v0, :cond_2

    const/16 p1, 0xcd

    .line 116
    iget v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPos:I

    int-to-long v0, v0

    invoke-direct {p0, p1, v0, v1}, Ling/galgaev/quran/service/BonusPlayerHelper;->vSendBroadcast(IJ)V

    goto :goto_2

    .line 118
    :cond_2
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    new-instance v1, Ling/galgaev/quran/service/BonusPlayerHelper$1;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/service/BonusPlayerHelper$1;-><init>(Ling/galgaev/quran/service/BonusPlayerHelper;Ljava/lang/Integer;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_3
    :goto_2
    return-void
.end method

.method public varargs onProgress([Ljava/lang/Long;)V
    .locals 2

    const/4 v0, 0x0

    .line 130
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const/16 p1, 0xc9

    invoke-direct {p0, p1, v0, v1}, Ling/galgaev/quran/service/BonusPlayerHelper;->vSendBroadcast(IJ)V

    return-void
.end method

.method public onStart()V
    .locals 3

    const/16 v0, 0xc8

    const-wide/16 v1, -0x1

    .line 136
    invoke-direct {p0, v0, v1, v2}, Ling/galgaev/quran/service/BonusPlayerHelper;->vSendBroadcast(IJ)V

    return-void
.end method

.method public playAudioFile(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 3

    .line 147
    iput p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPos:I

    .line 148
    iput-object p2, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mlocalPath:Ljava/lang/String;

    .line 149
    iput-object p3, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mFileName:Ljava/lang/String;

    .line 150
    iput-object p4, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mInetURL:Ljava/lang/String;

    .line 152
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0412\u041e\u0421\u041f\u0420\u041e\u0418\u0417\u0412\u0415\u0421\u0422\u0418 \u0424\u0430\u0439\u043b "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->pathFile_Mp3:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    invoke-direct {p0, p2, p3}, Ling/galgaev/quran/service/BonusPlayerHelper;->audioFileExist(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_0

    .line 156
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u0424\u0430\u0439\u043b \u043e\u0442\u0441\u0443\u0442\u0441\u0442\u0432\u0443\u0435\u0442 "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->pathFile_Mp3:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 157
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->pathFile_Mp3:Ljava/lang/String;

    invoke-direct {p0, p1, p4}, Ling/galgaev/quran/service/BonusPlayerHelper;->download_File(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p1, "\u041a\u0430\u0447\u0430\u0442\u044c \u043d\u0435 \u0431\u0443\u0434\u0435\u043c, \u0435\u0441\u0442\u044c \u043d\u0430 SD"

    .line 161
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 165
    :try_start_0
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez p1, :cond_1

    const-string p1, "BonusPlayerHelper mediaPlayer == null "

    .line 166
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 169
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez p1, :cond_2

    .line 170
    invoke-direct {p0}, Ling/galgaev/quran/service/BonusPlayerHelper;->startNewAudioFile()V

    goto :goto_1

    .line 178
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->lastFileInMP:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    .line 181
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_3

    .line 182
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->pause()V

    .line 183
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerHelper;->statePAUSE()V

    goto :goto_0

    .line 186
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 187
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerHelper;->statePLAY()V

    .line 192
    :cond_4
    :goto_0
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->lastFileInMP:Ljava/lang/String;

    invoke-virtual {p1, p3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5

    .line 194
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->stop()V

    .line 195
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->reset()V

    .line 196
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V

    .line 199
    invoke-direct {p0}, Ling/galgaev/quran/service/BonusPlayerHelper;->startNewAudioFile()V

    .line 205
    :cond_5
    :goto_1
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerHelper;->sendMaksimumSeekBarValue()V

    .line 206
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mHandler:Landroid/os/Handler;

    iget-object p2, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->moveSeekBarThread:Ljava/lang/Runnable;

    const-wide/16 v1, 0x64

    invoke-virtual {p1, p2, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 209
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u0444\u0430\u0439\u043b -  "

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p2, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 211
    iput-object p3, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->lastFileInMP:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception p1

    .line 218
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_2

    :catch_1
    move-exception p1

    .line 216
    invoke-virtual {p1}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_2

    :catch_2
    move-exception p1

    .line 214
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_2
    return-void
.end method

.method public sendMaksimumSeekBarValue()V
    .locals 4

    .line 301
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    const/16 v1, 0x65

    .line 302
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    int-to-long v2, v0

    invoke-direct {p0, v1, v2, v3}, Ling/galgaev/quran/service/BonusPlayerHelper;->vSendBroadcast(IJ)V

    .line 303
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0414\u043b\u0438\u0442\u0435\u043b\u044c\u043d\u043e\u0442\u044c \u0430\u0443\u0434\u0438\u043e -  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public sendStatePlayer()V
    .locals 3

    .line 309
    iget v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerState:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 310
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerHelper;->statePLAY()V

    .line 311
    :cond_0
    iget v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerState:I

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    .line 312
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerHelper;->statePAUSE()V

    .line 313
    :cond_1
    iget v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerMode:I

    if-ne v0, v1, :cond_2

    const/16 v0, 0x97

    const-wide/16 v1, -0x1

    .line 314
    invoke-direct {p0, v0, v1, v2}, Ling/galgaev/quran/service/BonusPlayerHelper;->vSendBroadcast(IJ)V

    :cond_2
    return-void
.end method

.method public setNewAudioPos(I)V
    .locals 5

    .line 377
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "mPlayerState "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerState:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 380
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    iget v2, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerState:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    or-int/2addr v0, v2

    if-eqz v0, :cond_1

    .line 381
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    const-string v0, "\u041f\u0440\u043e\u0449\u0435\u043b "

    .line 382
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 384
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->moveSeekBarThread:Ljava/lang/Runnable;

    const-wide/16 v3, 0x64

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 385
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerHelper;->statePLAY()V

    .line 388
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_2

    .line 389
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "setNewAudioPos mediaPlayer == null \u041e\u0448\u0438\u0431\u043a\u0430 \u041c\u0435\u043d\u044f\u044e \u043f\u043e\u0437\u0438\u0446\u0438\u044e \u043d\u0430 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2
    return-void
.end method

.method statePAUSE()V
    .locals 3

    const/4 v0, 0x2

    .line 285
    iput v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerState:I

    const/16 v0, 0xbe

    const-wide/16 v1, -0x1

    .line 286
    invoke-direct {p0, v0, v1, v2}, Ling/galgaev/quran/service/BonusPlayerHelper;->vSendBroadcast(IJ)V

    return-void
.end method

.method statePLAY()V
    .locals 3

    const/4 v0, 0x1

    .line 290
    iput v0, p0, Ling/galgaev/quran/service/BonusPlayerHelper;->mPlayerState:I

    const/16 v0, 0x64

    const-wide/16 v1, -0x1

    .line 291
    invoke-direct {p0, v0, v1, v2}, Ling/galgaev/quran/service/BonusPlayerHelper;->vSendBroadcast(IJ)V

    return-void
.end method
