.class public Ling/galgaev/quran/service/BonusPlayerService;
.super Landroid/app/Service;
.source "BonusPlayerService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/service/BonusPlayerService$MyBinder;
    }
.end annotation


# static fields
.field static final CHANEL_ID:Ljava/lang/String; = "Play_Bonus_Chanel"

.field public static final DOWNLOAD_FINISH_STATUS:I = 0xcd

.field public static final DOWNLOAD_IN_PROCESS_STATUS:I = 0xc9

.field public static final DOWNLOAD_START_STATUS:I = 0xc8

.field public static final MAX_TIME_STATUS:I = 0x65

.field private static final NOTIFY_ID:I = 0x65

.field public static final NOW_PLAY_TIME_STATUS:I = 0x66

.field public static final PLAYER_ACTION:Ljava/lang/String; = "PLAYER_DO"

.field public static final PLAYER_KILL_STATUS:I = 0xc7

.field public static final PLAYER_REPEAT_OFF_STATUS:I = 0x96

.field public static final PLAYER_REPEAT_ON_STATUS:I = 0x97

.field public static final PLAY_OFF_STATUS:I = 0xbe

.field public static final PLAY_ON_STATUS:I = 0x64


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field private final PAUSE:I

.field private final PLAY:I

.field private final STOP:I

.field binder:Ling/galgaev/quran/service/BonusPlayerService$MyBinder;

.field private fileName:Ljava/lang/String;

.field inetURL:Ljava/lang/String;

.field localPath:Ljava/lang/String;

.field mNotificationManager:Landroid/app/NotificationManager;

.field private mPlayerState:I

.field number:I

.field private player:Ling/galgaev/quran/service/BonusPlayerHelper;

.field posData:[I

.field summary:Ljava/lang/String;

.field title:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 34
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const-string v0, "myLogs"

    .line 21
    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->LOG_TAG:Ljava/lang/String;

    .line 22
    new-instance v0, Ling/galgaev/quran/service/BonusPlayerService$MyBinder;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/BonusPlayerService$MyBinder;-><init>(Ling/galgaev/quran/service/BonusPlayerService;)V

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->binder:Ling/galgaev/quran/service/BonusPlayerService$MyBinder;

    const/4 v0, 0x0

    .line 25
    iput v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->mPlayerState:I

    .line 26
    iput v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->STOP:I

    const/4 v0, 0x1

    .line 27
    iput v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->PLAY:I

    const/4 v0, 0x2

    .line 28
    iput v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->PAUSE:I

    return-void
.end method


# virtual methods
.method public audioPosStartChange()V
    .locals 1

    .line 179
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->player:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/service/BonusPlayerHelper;->audioPosStartChange()V

    return-void
.end method

.method public killServiceBonusPlayer()V
    .locals 1

    .line 243
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->player:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/service/BonusPlayerHelper;->changeStatePlayer()V

    .line 244
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->player:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/service/BonusPlayerHelper;->killBonusMediaPlayer()V

    .line 245
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v0}, Landroid/app/NotificationManager;->cancelAll()V

    .line 246
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerService;->stopSelf()V

    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "BonusPlayerService onBind()"

    .line 75
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 81
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerService;->binder:Ling/galgaev/quran/service/BonusPlayerService$MyBinder;

    return-object p1
.end method

.method public onCreate()V
    .locals 2

    .line 38
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    const-string v0, "myLogs"

    const-string v1, "BonusPlayerService onCreate()"

    .line 39
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "notification"

    .line 40
    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/BonusPlayerService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->mNotificationManager:Landroid/app/NotificationManager;

    .line 42
    new-instance v0, Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/BonusPlayerHelper;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->player:Ling/galgaev/quran/service/BonusPlayerHelper;

    .line 43
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerService;->sendNotif()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 105
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    .line 106
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->player:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/service/BonusPlayerHelper;->killBonusMediaPlayer()V

    const-string v0, "myLogs"

    const-string v1, "BonusPlayerService onDestroy()"

    .line 107
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 108
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerService;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    const/4 v1, 0x0

    iput-object v1, v0, Ling/galgaev/quran/MyApp;->playerSD_Others:Ling/galgaev/quran/service/BonusPlayerService;

    return-void
.end method

.method public onRebind(Landroid/content/Intent;)V
    .locals 1

    .line 85
    invoke-super {p0, p1}, Landroid/app/Service;->onRebind(Landroid/content/Intent;)V

    const-string p1, "myLogs"

    const-string v0, "BonusPlayerService onRebind()"

    .line 87
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 2

    .line 54
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BonusPlayerService onStartCommand() startId "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p1, :cond_0

    .line 56
    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/BonusPlayerService;->playNow(Landroid/content/Intent;)V

    .line 59
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerService;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    if-eqz v0, :cond_1

    const-string v0, "MAIN playerSD_Quran!=null"

    .line 60
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 61
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerService;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->killPlayer()V

    .line 64
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerService;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iput-object p0, v0, Ling/galgaev/quran/MyApp;->playerSD_Others:Ling/galgaev/quran/service/BonusPlayerService;

    .line 67
    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    move-result p1

    return p1
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "BonusPlayerService onUnbind()"

    .line 95
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public playNow(Landroid/content/Intent;)V
    .locals 4

    const-string v0, "PLAYER_DO"

    .line 202
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const-string p1, "play"

    .line 205
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v2, "myLogs"

    if-eqz p1, :cond_1

    .line 206
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerService;->posData:[I

    if-nez p1, :cond_0

    const-string p1, "\u043f\u0443\u0441\u0442\u043e\u0439 \u043c\u0430\u0441\u0441\u0438\u0432"

    .line 207
    invoke-static {v2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_0
    const-string p1, "\u043f\u043e\u043b\u0443\u0447\u0438\u043b \u041a\u041e\u041c\u041c\u0410\u041d\u0414\u0423 next"

    .line 211
    invoke-static {v2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 212
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerService;->player:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-virtual {p1}, Ling/galgaev/quran/service/BonusPlayerHelper;->changeStatePlayer()V

    .line 214
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerService;->player:Ling/galgaev/quran/service/BonusPlayerHelper;

    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->posData:[I

    aget v0, v0, v1

    iget-object v1, p0, Ling/galgaev/quran/service/BonusPlayerService;->localPath:Ljava/lang/String;

    iget-object v2, p0, Ling/galgaev/quran/service/BonusPlayerService;->fileName:Ljava/lang/String;

    iget-object v3, p0, Ling/galgaev/quran/service/BonusPlayerService;->inetURL:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2, v3}, Ling/galgaev/quran/service/BonusPlayerHelper;->playAudioFile(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 216
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerService;->sendNotif()V

    goto :goto_0

    :cond_1
    const-string p1, "stop"

    .line 219
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_2

    const-string p1, "\u043f\u043e\u043b\u0443\u0447\u0438\u043b \u041a\u041e\u041c\u041c\u0410\u041d\u0414\u0423 stop"

    .line 220
    invoke-static {v2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 221
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerService;->killServiceBonusPlayer()V

    goto :goto_0

    :cond_2
    const-string p1, "repeat"

    .line 222
    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4

    const-string p1, "\u043f\u043e\u043b\u0443\u0447\u0438\u043b \u041a\u041e\u041c\u041c\u0410\u041d\u0414\u0423 repeat"

    .line 223
    invoke-static {v2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 224
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerService;->player:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-virtual {p1}, Ling/galgaev/quran/service/BonusPlayerHelper;->changeModePlayer()V

    goto :goto_0

    :cond_3
    const-string v0, "posData"

    .line 229
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getIntArrayExtra(Ljava/lang/String;)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->posData:[I

    const-string v0, "localPath"

    .line 230
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->localPath:Ljava/lang/String;

    const-string v0, "fileName"

    .line 231
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->fileName:Ljava/lang/String;

    const-string v0, "inetURL"

    .line 232
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->inetURL:Ljava/lang/String;

    const-string v0, "title"

    .line 233
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->title:Ljava/lang/String;

    const-string v0, "summary"

    .line 234
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/service/BonusPlayerService;->summary:Ljava/lang/String;

    .line 235
    iget-object p1, p0, Ling/galgaev/quran/service/BonusPlayerService;->player:Ling/galgaev/quran/service/BonusPlayerHelper;

    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->posData:[I

    aget v0, v0, v1

    iget-object v1, p0, Ling/galgaev/quran/service/BonusPlayerService;->localPath:Ljava/lang/String;

    iget-object v2, p0, Ling/galgaev/quran/service/BonusPlayerService;->fileName:Ljava/lang/String;

    iget-object v3, p0, Ling/galgaev/quran/service/BonusPlayerService;->inetURL:Ljava/lang/String;

    invoke-virtual {p1, v0, v1, v2, v3}, Ling/galgaev/quran/service/BonusPlayerHelper;->playAudioFile(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 236
    invoke-virtual {p0}, Ling/galgaev/quran/service/BonusPlayerService;->sendNotif()V

    :cond_4
    :goto_0
    return-void
.end method

.method public refreshPlayerData()V
    .locals 1

    .line 187
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->player:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/service/BonusPlayerHelper;->sendMaksimumSeekBarValue()V

    .line 188
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->player:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-virtual {v0}, Ling/galgaev/quran/service/BonusPlayerHelper;->sendStatePlayer()V

    return-void
.end method

.method public sendNotif()V
    .locals 10

    .line 118
    const-class v0, Ling/galgaev/quran/service/BonusPlayerService;

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v2, "Play_Bonus_Chanel"

    const/4 v3, 0x1

    const/16 v4, 0x1a

    if-lt v1, v4, :cond_0

    .line 120
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v4, "\u041a\u043e\u0440\u0430\u043d,\u041a\u0440\u0435\u043f\u043e\u0441\u0442\u044c,\u0425\u0430\u0434\u0438\u0441"

    invoke-direct {v1, v2, v4, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v4, 0x0

    .line 121
    invoke-virtual {v1, v4}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 123
    iget-object v4, p0, Ling/galgaev/quran/service/BonusPlayerService;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v4, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 127
    :cond_0
    new-instance v1, Landroidx/core/app/NotificationCompat$Builder;

    invoke-direct {v1, p0, v2}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const v2, 0x7f0801f9

    .line 128
    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/service/BonusPlayerService;->title:Ljava/lang/String;

    .line 129
    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/service/BonusPlayerService;->summary:Ljava/lang/String;

    .line 130
    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 131
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 149
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "PLAYER_DO"

    const-string v5, "play"

    .line 150
    invoke-virtual {v2, v4, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v5, 0x8000000

    .line 151
    invoke-static {p0, v3, v2, v5}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v2

    .line 155
    iget-object v6, p0, Ling/galgaev/quran/service/BonusPlayerService;->player:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-virtual {v6}, Ling/galgaev/quran/service/BonusPlayerHelper;->getPlayerState()I

    move-result v6

    const/4 v7, 0x2

    if-ne v6, v3, :cond_1

    .line 156
    new-instance v3, Landroidx/core/app/NotificationCompat$Action$Builder;

    const v6, 0x1080023

    const-string v8, "\u041f\u0430\u0443\u0437\u0430"

    invoke-direct {v3, v6, v8, v2}, Landroidx/core/app/NotificationCompat$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v3}, Landroidx/core/app/NotificationCompat$Action$Builder;->build()Landroidx/core/app/NotificationCompat$Action;

    move-result-object v2

    .line 157
    iput v7, p0, Ling/galgaev/quran/service/BonusPlayerService;->mPlayerState:I

    goto :goto_0

    .line 159
    :cond_1
    new-instance v6, Landroidx/core/app/NotificationCompat$Action$Builder;

    const v8, 0x7f080154

    const-string v9, "\u0412\u043e\u0441\u043f\u0440\u043e\u0438\u0437\u0432\u0435\u0441\u0442\u0438"

    invoke-direct {v6, v8, v9, v2}, Landroidx/core/app/NotificationCompat$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v6}, Landroidx/core/app/NotificationCompat$Action$Builder;->build()Landroidx/core/app/NotificationCompat$Action;

    move-result-object v2

    .line 160
    iput v3, p0, Ling/galgaev/quran/service/BonusPlayerService;->mPlayerState:I

    .line 163
    :goto_0
    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->addAction(Landroidx/core/app/NotificationCompat$Action;)Landroidx/core/app/NotificationCompat$Builder;

    .line 165
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v0, "stop"

    .line 166
    invoke-virtual {v2, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 167
    invoke-static {p0, v7, v2, v5}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 168
    new-instance v2, Landroidx/core/app/NotificationCompat$Action$Builder;

    const v3, 0x7f080172

    const-string v4, "\u0421\u0442\u043e\u043f"

    invoke-direct {v2, v3, v4, v0}, Landroidx/core/app/NotificationCompat$Action$Builder;-><init>(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {v2}, Landroidx/core/app/NotificationCompat$Action$Builder;->build()Landroidx/core/app/NotificationCompat$Action;

    move-result-object v0

    .line 169
    invoke-virtual {v1, v0}, Landroidx/core/app/NotificationCompat$Builder;->addAction(Landroidx/core/app/NotificationCompat$Action;)Landroidx/core/app/NotificationCompat$Builder;

    .line 174
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->mNotificationManager:Landroid/app/NotificationManager;

    const/16 v2, 0x65

    invoke-virtual {v1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method public setNewAudioPos(I)V
    .locals 1

    .line 183
    iget-object v0, p0, Ling/galgaev/quran/service/BonusPlayerService;->player:Ling/galgaev/quran/service/BonusPlayerHelper;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/service/BonusPlayerHelper;->setNewAudioPos(I)V

    return-void
.end method
