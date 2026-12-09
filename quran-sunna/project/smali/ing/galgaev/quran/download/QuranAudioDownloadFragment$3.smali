.class Ling/galgaev/quran/download/QuranAudioDownloadFragment$3;
.super Ljava/lang/Object;
.source "QuranAudioDownloadFragment.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/download/QuranAudioDownloadFragment;->mainConnection()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/download/QuranAudioDownloadFragment;)V
    .locals 0

    .line 302
    iput-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    const-string p1, "myLogs"

    const-string p2, "Audio_everyAya_Service onServiceConnected"

    .line 304
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 305
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->bound:Z

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "Audio_everyAya_Service onServiceDisconnected"

    .line 309
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 310
    iget-object p1, p0, Ling/galgaev/quran/download/QuranAudioDownloadFragment$3;->this$0:Ling/galgaev/quran/download/QuranAudioDownloadFragment;

    const/4 v0, 0x0

    iput-boolean v0, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->bound:Z

    .line 311
    iget-object p1, p1, Ling/galgaev/quran/download/QuranAudioDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/widget/Button;->setEnabled(Z)V

    return-void
.end method
