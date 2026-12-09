.class Ling/galgaev/quran/download/QuranPageDownloadFragment$2;
.super Ljava/lang/Object;
.source "QuranPageDownloadFragment.java"

# interfaces
.implements Landroid/content/ServiceConnection;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/download/QuranPageDownloadFragment;->onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/download/QuranPageDownloadFragment;)V
    .locals 0

    .line 126
    iput-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onServiceConnected(Landroid/content/ComponentName;Landroid/os/IBinder;)V
    .locals 0

    const-string p1, "myLogs"

    const-string p2, "PNG_Paper_Service onServiceConnected"

    .line 128
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 129
    iget-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    const/4 p2, 0x1

    iput-boolean p2, p1, Ling/galgaev/quran/download/QuranPageDownloadFragment;->bound:Z

    return-void
.end method

.method public onServiceDisconnected(Landroid/content/ComponentName;)V
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "PNG_Paper_Service onServiceDisconnected"

    .line 133
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 134
    iget-object p1, p0, Ling/galgaev/quran/download/QuranPageDownloadFragment$2;->this$0:Ling/galgaev/quran/download/QuranPageDownloadFragment;

    const/4 v0, 0x0

    iput-boolean v0, p1, Ling/galgaev/quran/download/QuranPageDownloadFragment;->bound:Z

    return-void
.end method
