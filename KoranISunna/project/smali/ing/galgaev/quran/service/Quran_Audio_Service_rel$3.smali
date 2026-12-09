.class Ling/galgaev/quran/service/Quran_Audio_Service_rel$3;
.super Ljava/lang/Object;
.source "Quran_Audio_Service_rel.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bismillah()Z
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

    .line 684
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 689
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-virtual {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseNowPlayMP()V

    .line 691
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$3;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->access$300(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    return-void
.end method
