.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$MySessionCallback;
.super Landroid/support/v4/media/session/MediaSessionCompat$Callback;
.source "Quran_Audio_Service_rel.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MySessionCallback"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;


# direct methods
.method private constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V
    .locals 0

    .line 479
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {p0}, Landroid/support/v4/media/session/MediaSessionCompat$Callback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;Ling/galgaev/quran/service/Quran_Audio_Service_rel$1;)V
    .locals 0

    .line 479
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MySessionCallback;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    return-void
.end method


# virtual methods
.method public onPause()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service \u041c\u0415\u0414\u0418\u0410 \u041a\u041d\u041e\u041f\u041a\u0410 onPause"

    .line 507
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 508
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setMpPlayPause()V

    return-void
.end method

.method public onPlay()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service \u041c\u0415\u0414\u0418\u0410 \u041a\u041d\u041e\u041f\u041a\u0410 onPlay"

    .line 483
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 484
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setMpPlayPause()V

    return-void
.end method

.method public onRewind()V
    .locals 1

    .line 489
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setMpBack()V

    return-void
.end method

.method public onSkipToNext()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service \u041c\u0415\u0414\u0418\u0410 \u041a\u041d\u041e\u041f\u041a\u0410 onSkipToNext"

    .line 495
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 496
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setMpNext()V

    return-void
.end method

.method public onSkipToPrevious()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service \u041c\u0415\u0414\u0418\u0410 \u041a\u041d\u041e\u041f\u041a\u0410 onSkipToPrevious"

    .line 501
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 502
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setMpBack()V

    return-void
.end method

.method public onStop()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service \u041c\u0415\u0414\u0418\u0410 \u041a\u041d\u041e\u041f\u041a\u0410 onStop"

    .line 513
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 514
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setMpStop()V

    return-void
.end method
