.class Ling/galgaev/quran/service/Quran_Audio_Service$2;
.super Ljava/lang/Object;
.source "Quran_Audio_Service.java"

# interfaces
.implements Landroid/media/MediaPlayer$OnCompletionListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/service/Quran_Audio_Service;->bismillah()Z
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

    .line 775
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$2;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onCompletion(Landroid/media/MediaPlayer;)V
    .locals 0

    .line 780
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$2;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseNowPlayMP()V

    .line 782
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service$2;->this$0:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-static {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->access$200(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    return-void
.end method
