.class Ling/galgaev/quran/service/Quran_Audio_Service$9;
.super Ljava/lang/Object;
.source "Quran_Audio_Service.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/service/Quran_Audio_Service;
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

    .line 2090
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$9;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "MediaPlayer onCompletionQuran"

    .line 2093
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2094
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$9;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$1700(Ling/galgaev/quran/service/Quran_Audio_Service;)Z

    .line 2095
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$9;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$2100(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    return-void
.end method
