.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$11;
.super Ljava/lang/Object;
.source "Quran_Audio_Service_rel.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel;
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

    .line 1936
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$11;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "MediaPlayer onCompletionWithTimerListener"

    .line 1941
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1942
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$11;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1000(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    .line 1945
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$11;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$2200(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1946
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$11;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$300(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    :cond_0
    return-void
.end method
