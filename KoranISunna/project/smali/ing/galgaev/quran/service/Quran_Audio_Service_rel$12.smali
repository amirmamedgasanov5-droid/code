.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$12;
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

    .line 1954
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$12;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "MediaPlayer onCompletionQuran"

    .line 1957
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1958
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$12;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$1800(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z

    .line 1959
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$12;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$2300(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    return-void
.end method
