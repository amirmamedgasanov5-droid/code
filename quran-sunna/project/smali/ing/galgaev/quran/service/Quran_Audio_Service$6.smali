.class Ling/galgaev/quran/service/Quran_Audio_Service$6;
.super Ljava/lang/Object;
.source "Quran_Audio_Service.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/Quran_Audio_Service;->niceReadQuranMPend()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 2048
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    const-string v0, "myLogs"

    const-string v1, "MP_TURN_OFF"

    .line 2050
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2051
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    const/16 v1, 0x1f4

    const/16 v2, 0x65

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcast(II)V

    .line 2052
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service$6;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->killPlayer()V

    return-void
.end method
