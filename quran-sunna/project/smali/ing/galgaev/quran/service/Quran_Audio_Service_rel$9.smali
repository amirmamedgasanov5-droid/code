.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$9;
.super Ljava/lang/Object;
.source "Quran_Audio_Service_rel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel;->niceReadQuranMPend()Z
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;


# direct methods
.method constructor <init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V
    .locals 0

    .line 1912
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$9;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "MP_TURN_OFF"

    .line 1914
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1915
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$9;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    const/16 v1, 0x1f4

    const-wide/16 v2, 0x65

    invoke-virtual {v0, v1, v2, v3}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vSendBroadcast(IJ)V

    .line 1916
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$9;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->killPlayer()V

    return-void
.end method
