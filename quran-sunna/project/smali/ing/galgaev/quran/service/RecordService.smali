.class public Ling/galgaev/quran/service/RecordService;
.super Landroid/app/Service;
.source "RecordService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/service/RecordService$RecordBinder;
    }
.end annotation


# static fields
.field static final CHANEL_ID:Ljava/lang/String; = "101"

.field public static final NOTIFICATION_RECORD_ID:I = 0x22b8

.field public static final STOP_RECORD:I = 0x18a92


# instance fields
.field public final RECORD_NEW_STATE:Ljava/lang/String;

.field private dpi:I

.field private height:I

.field private intentBroadcast:Landroid/content/Intent;

.field private mediaProjection:Landroid/media/projection/MediaProjection;

.field private mediaRecorder:Landroid/media/MediaRecorder;

.field rootDir:Ljava/lang/String;

.field private running:Z

.field private virtualDisplay:Landroid/hardware/display/VirtualDisplay;

.field private width:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    const/16 v0, 0x2d0

    .line 37
    iput v0, p0, Ling/galgaev/quran/service/RecordService;->width:I

    const/16 v0, 0x438

    .line 38
    iput v0, p0, Ling/galgaev/quran/service/RecordService;->height:I

    const-string v0, "RECORD_STATE"

    .line 41
    iput-object v0, p0, Ling/galgaev/quran/service/RecordService;->RECORD_NEW_STATE:Ljava/lang/String;

    const-string v0, "vaiQuran"

    .line 213
    iput-object v0, p0, Ling/galgaev/quran/service/RecordService;->rootDir:Ljava/lang/String;

    return-void
.end method

.method public static cancelNotification(Landroid/content/Context;I)V
    .locals 1

    const-string v0, "notification"

    .line 277
    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/NotificationManager;

    .line 278
    invoke-virtual {p0, p1}, Landroid/app/NotificationManager;->cancel(I)V

    return-void
.end method

.method private createVirtualDisplay()V
    .locals 11

    .line 188
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 189
    iget-object v2, p0, Ling/galgaev/quran/service/RecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    iget v4, p0, Ling/galgaev/quran/service/RecordService;->width:I

    iget v5, p0, Ling/galgaev/quran/service/RecordService;->height:I

    iget v6, p0, Ling/galgaev/quran/service/RecordService;->dpi:I

    const/16 v7, 0x10

    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    .line 191
    invoke-virtual {v0}, Landroid/media/MediaRecorder;->getSurface()Landroid/view/Surface;

    move-result-object v8

    const/4 v9, 0x0

    const/4 v10, 0x0

    const-string v3, "MainScreen"

    .line 189
    invoke-virtual/range {v2 .. v10}, Landroid/media/projection/MediaProjection;->createVirtualDisplay(Ljava/lang/String;IIIILandroid/view/Surface;Landroid/hardware/display/VirtualDisplay$Callback;Landroid/os/Handler;)Landroid/hardware/display/VirtualDisplay;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/RecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    :cond_0
    return-void
.end method

.method private initRecorder()V
    .locals 5

    .line 195
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioSource(I)V

    .line 196
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    const/4 v2, 0x2

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setVideoSource(I)V

    .line 197
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setOutputFormat(I)V

    .line 199
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ling/galgaev/quran/service/RecordService;->getsaveDirectory()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "sharevideo.mp4"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3}, Landroid/media/MediaRecorder;->setOutputFile(Ljava/lang/String;)V

    .line 201
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    iget v3, p0, Ling/galgaev/quran/service/RecordService;->width:I

    iget v4, p0, Ling/galgaev/quran/service/RecordService;->height:I

    invoke-virtual {v0, v3, v4}, Landroid/media/MediaRecorder;->setVideoSize(II)V

    .line 202
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, v2}, Landroid/media/MediaRecorder;->setVideoEncoder(I)V

    .line 203
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setAudioEncoder(I)V

    .line 204
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    const/high16 v1, 0x500000

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setVideoEncodingBitRate(I)V

    .line 205
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    const/16 v1, 0x1e

    invoke-virtual {v0, v1}, Landroid/media/MediaRecorder;->setVideoFrameRate(I)V

    .line 207
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->prepare()V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 209
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    :goto_0
    return-void
.end method


# virtual methods
.method public getAudioIntent(I)Landroid/content/Intent;
    .locals 2

    .line 270
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/service/RecordService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "RECORD_STATE"

    .line 271
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-object v0
.end method

.method public getsaveDirectory()Ljava/lang/String;
    .locals 1

    .line 215
    invoke-static {p0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/RecordService;->rootDir:Ljava/lang/String;

    .line 216
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->rootDir:Ljava/lang/String;

    return-object v0
.end method

.method public isRunning()Z
    .locals 1

    .line 106
    iget-boolean v0, p0, Ling/galgaev/quran/service/RecordService;->running:Z

    return v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    .line 48
    new-instance p1, Ling/galgaev/quran/service/RecordService$RecordBinder;

    invoke-direct {p1, p0}, Ling/galgaev/quran/service/RecordService$RecordBinder;-><init>(Ling/galgaev/quran/service/RecordService;)V

    return-object p1
.end method

.method public onCreate()V
    .locals 3

    .line 84
    invoke-super {p0}, Landroid/app/Service;->onCreate()V

    .line 86
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ing.galgaev.quran.service.Quran_Audio_Service_BROADCAST"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/service/RecordService;->intentBroadcast:Landroid/content/Intent;

    .line 88
    iget-boolean v0, p0, Ling/galgaev/quran/service/RecordService;->running:Z

    if-nez v0, :cond_0

    .line 89
    new-instance v0, Landroid/os/HandlerThread;

    const/16 v1, 0xa

    const-string v2, "service_thread"

    invoke-direct {v0, v2, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;I)V

    .line 90
    invoke-virtual {v0}, Landroid/os/HandlerThread;->start()V

    const/4 v0, 0x0

    .line 91
    iput-boolean v0, p0, Ling/galgaev/quran/service/RecordService;->running:Z

    .line 92
    new-instance v0, Landroid/media/MediaRecorder;

    invoke-direct {v0}, Landroid/media/MediaRecorder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    :cond_0
    return-void
.end method

.method public onDestroy()V
    .locals 0

    .line 98
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onRebind(Landroid/content/Intent;)V
    .locals 1

    .line 59
    invoke-super {p0, p1}, Landroid/app/Service;->onRebind(Landroid/content/Intent;)V

    const-string p1, "myLogs"

    const-string v0, "\u221f\u221f RecordService onRebind"

    .line 60
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 0

    .line 69
    iget-boolean p2, p0, Ling/galgaev/quran/service/RecordService;->running:Z

    if-eqz p2, :cond_0

    const-string p2, "\u221f\u221f Record \u0418\u0414\u0415\u0422"

    goto :goto_0

    :cond_0
    const-string p2, "\u221f\u221f Record \u0421\u0422\u041e\u041f"

    :goto_0
    const-string p3, "myLogs"

    invoke-static {p3, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, -0x1

    if-eqz p1, :cond_1

    const-string p3, "RECORD_STATE"

    .line 72
    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    goto :goto_1

    :cond_1
    const/4 p1, -0x1

    :goto_1
    const p3, 0x18a92

    if-ne p1, p3, :cond_2

    .line 75
    invoke-virtual {p0}, Ling/galgaev/quran/service/RecordService;->stopRecord()V

    .line 76
    invoke-virtual {p0, p3, p2}, Ling/galgaev/quran/service/RecordService;->vSendBroadcast(II)V

    :cond_2
    const/4 p1, 0x1

    return p1
.end method

.method public setConfig(III)V
    .locals 0

    .line 110
    iput p1, p0, Ling/galgaev/quran/service/RecordService;->width:I

    .line 111
    iput p2, p0, Ling/galgaev/quran/service/RecordService;->height:I

    .line 112
    iput p3, p0, Ling/galgaev/quran/service/RecordService;->dpi:I

    return-void
.end method

.method public setMediaProject(Landroid/media/projection/MediaProjection;)V
    .locals 0

    .line 102
    iput-object p1, p0, Ling/galgaev/quran/service/RecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    return-void
.end method

.method public shareVideo(Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    aput-object p2, v0, v1

    .line 156
    new-instance p2, Ling/galgaev/quran/service/RecordService$1;

    invoke-direct {p2, p0, p1}, Ling/galgaev/quran/service/RecordService$1;-><init>(Ling/galgaev/quran/service/RecordService;Ljava/lang/String;)V

    const/4 p1, 0x0

    invoke-static {p0, v0, p1, p2}, Landroid/media/MediaScannerConnection;->scanFile(Landroid/content/Context;[Ljava/lang/String;[Ljava/lang/String;Landroid/media/MediaScannerConnection$OnScanCompletedListener;)V

    return-void
.end method

.method public showNotification(ILjava/lang/String;Ljava/lang/String;)V
    .locals 5

    .line 253
    invoke-virtual {p0}, Ling/galgaev/quran/service/RecordService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    .line 254
    invoke-virtual {p0}, Ling/galgaev/quran/service/RecordService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const v2, 0x18a92

    invoke-virtual {p0, v2}, Ling/galgaev/quran/service/RecordService;->getAudioIntent(I)Landroid/content/Intent;

    move-result-object v2

    const/4 v3, 0x0

    const/high16 v4, 0x8000000

    invoke-static {v1, v3, v2, v4}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v1

    .line 256
    new-instance v2, Landroidx/core/app/NotificationCompat$Builder;

    const-string v3, "101"

    invoke-direct {v2, v0, v3}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 257
    invoke-virtual {v2, p2}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p2

    .line 258
    invoke-virtual {p2, p3}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p2

    const/4 p3, 0x1

    invoke-virtual {p2, p3}, Landroidx/core/app/NotificationCompat$Builder;->setAutoCancel(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p2

    const p3, 0x7f0801f9

    .line 259
    invoke-virtual {p2, p3}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p2

    .line 260
    invoke-virtual {p2, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object p2

    const-string p3, "notification"

    .line 263
    invoke-virtual {v0, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/app/NotificationManager;

    .line 264
    invoke-virtual {p3, p1, p2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method public startRecord()V
    .locals 3

    .line 116
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    if-eqz v0, :cond_0

    iget-boolean v0, p0, Ling/galgaev/quran/service/RecordService;->running:Z

    if-nez v0, :cond_1

    .line 117
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/service/RecordService;->initRecorder()V

    .line 118
    invoke-direct {p0}, Ling/galgaev/quran/service/RecordService;->createVirtualDisplay()V

    .line 119
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->start()V

    const/4 v0, 0x1

    .line 120
    iput-boolean v0, p0, Ling/galgaev/quran/service/RecordService;->running:Z

    const/16 v0, 0x22b8

    const-string v1, "\u0412\u0438\u0434\u0435\u043e\u0437\u0430\u043f\u0438\u0441\u044c"

    const-string v2, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0417\u0430\u043f\u0438\u0441\u044c c \u044d\u043a\u0440\u0430\u043d\u0430"

    .line 121
    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/service/RecordService;->showNotification(ILjava/lang/String;Ljava/lang/String;)V

    :cond_1
    return-void
.end method

.method public stopRecord()V
    .locals 4

    .line 127
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 128
    iget-boolean v0, p0, Ling/galgaev/quran/service/RecordService;->running:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 129
    iput-boolean v0, p0, Ling/galgaev/quran/service/RecordService;->running:Z

    .line 130
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->stop()V

    .line 131
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaRecorder:Landroid/media/MediaRecorder;

    invoke-virtual {v0}, Landroid/media/MediaRecorder;->reset()V

    .line 132
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->virtualDisplay:Landroid/hardware/display/VirtualDisplay;

    invoke-virtual {v0}, Landroid/hardware/display/VirtualDisplay;->release()V

    .line 133
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->mediaProjection:Landroid/media/projection/MediaProjection;

    invoke-virtual {v0}, Landroid/media/projection/MediaProjection;->stop()V

    .line 134
    invoke-virtual {p0}, Ling/galgaev/quran/service/RecordService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/RecordService;->rootDir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "sharevideo.mp4"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v0, v1, v3}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    .line 136
    invoke-virtual {p0}, Ling/galgaev/quran/service/RecordService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const/16 v1, 0x22b8

    invoke-static {v0, v1}, Ling/galgaev/quran/service/RecordService;->cancelNotification(Landroid/content/Context;I)V

    .line 138
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/service/RecordService;->rootDir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u0412\u0438\u0434\u0435\u043e\u044d\u043a\u0440\u0430\u043d"

    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/service/RecordService;->shareVideo(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public vSendBroadcast(II)V
    .locals 2

    .line 244
    iget-object v0, p0, Ling/galgaev/quran/service/RecordService;->intentBroadcast:Landroid/content/Intent;

    if-eqz v0, :cond_0

    const-string v1, "status"

    .line 245
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 246
    iget-object p1, p0, Ling/galgaev/quran/service/RecordService;->intentBroadcast:Landroid/content/Intent;

    const-string v0, "result"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 247
    iget-object p1, p0, Ling/galgaev/quran/service/RecordService;->intentBroadcast:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/RecordService;->sendBroadcast(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
