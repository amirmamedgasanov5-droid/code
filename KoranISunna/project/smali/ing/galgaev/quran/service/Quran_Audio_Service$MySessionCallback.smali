.class Ling/galgaev/quran/service/Quran_Audio_Service$MySessionCallback;
.super Landroid/support/v4/media/session/MediaSessionCompat$Callback;
.source "Quran_Audio_Service.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Quran_Audio_Service;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MySessionCallback"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service;


# direct methods
.method private constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 555
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {p0}, Landroid/support/v4/media/session/MediaSessionCompat$Callback;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service;Ling/galgaev/quran/service/Quran_Audio_Service$1;)V
    .locals 0

    .line 555
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service$MySessionCallback;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    return-void
.end method


# virtual methods
.method public onPause()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service \u041c\u0415\u0414\u0418\u0410 \u041a\u041d\u041e\u041f\u041a\u0410 onPause"

    .line 584
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 585
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setMpPlayPause()V

    return-void
.end method

.method public onPlay()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service \u041c\u0415\u0414\u0418\u0410 \u041a\u041d\u041e\u041f\u041a\u0410 onPlay"

    .line 559
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 560
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setMpPlayPause()V

    return-void
.end method

.method public onRewind()V
    .locals 1

    .line 566
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setMpBack()V

    return-void
.end method

.method public onSkipToNext()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service \u041c\u0415\u0414\u0418\u0410 \u041a\u041d\u041e\u041f\u041a\u0410 onSkipToNext"

    .line 572
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 573
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setMpNext()V

    return-void
.end method

.method public onSkipToPrevious()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service \u041c\u0415\u0414\u0418\u0410 \u041a\u041d\u041e\u041f\u041a\u0410 onSkipToPrevious"

    .line 578
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 579
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setMpBack()V

    return-void
.end method

.method public onStop()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service \u041c\u0415\u0414\u0418\u0410 \u041a\u041d\u041e\u041f\u041a\u0410 onStop"

    .line 591
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 592
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$MySessionCallback;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setMpStop()V

    return-void
.end method
