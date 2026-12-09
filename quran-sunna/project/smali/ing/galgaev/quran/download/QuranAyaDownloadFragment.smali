.class public Ling/galgaev/quran/download/QuranAyaDownloadFragment;
.super Landroidx/fragment/app/Fragment;
.source "QuranAyaDownloadFragment.java"


# static fields
.field public static final PARAM_RESULT:Ljava/lang/String; = "result"


# instance fields
.field public final BROADCAST_ACTION:Ljava/lang/String;

.field final LOG_TAG:Ljava/lang/String;

.field final TASK1_CODE:I

.field final TASK2_CODE:I

.field bound:Z

.field br:Landroid/content/BroadcastReceiver;

.field btQuranLoad:Landroid/widget/Button;

.field dowload_ClickListener:Landroid/view/View$OnClickListener;

.field intent:Landroid/content/Intent;

.field progBarDownload:Landroid/widget/ProgressBar;

.field progBarUnzip:Landroid/widget/ProgressBar;

.field sConn:Landroid/content/ServiceConnection;

.field tvStatus:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 28
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x1

    .line 34
    iput v0, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->TASK1_CODE:I

    const/4 v0, 0x2

    .line 35
    iput v0, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->TASK2_CODE:I

    const-string v0, "myLogs"

    .line 39
    iput-object v0, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 41
    iput-boolean v0, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->bound:Z

    const-string v0, "ing.galgaev.quran.service.pngService_Broadcast"

    .line 44
    iput-object v0, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->BROADCAST_ACTION:Ljava/lang/String;

    .line 170
    new-instance v0, Ling/galgaev/quran/download/QuranAyaDownloadFragment$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/download/QuranAyaDownloadFragment$3;-><init>(Ling/galgaev/quran/download/QuranAyaDownloadFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->dowload_ClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 52
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const/4 p3, 0x0

    const v0, 0x7f0c00c1

    .line 59
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090364

    .line 61
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->tvStatus:Landroid/widget/TextView;

    const p2, 0x7f090214

    .line 63
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->progBarDownload:Landroid/widget/ProgressBar;

    const p2, 0x7f090216

    .line 64
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->progBarUnzip:Landroid/widget/ProgressBar;

    const p2, 0x7f090062

    .line 66
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    .line 67
    iget-object p2, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    iget-object v0, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->dowload_ClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 68
    iget-object p2, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setEnabled(Z)V

    .line 71
    new-instance p2, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;

    invoke-direct {p2, p0}, Ling/galgaev/quran/download/QuranAyaDownloadFragment$1;-><init>(Ling/galgaev/quran/download/QuranAyaDownloadFragment;)V

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->br:Landroid/content/BroadcastReceiver;

    .line 142
    new-instance p2, Landroid/content/IntentFilter;

    const-string v0, "ing.galgaev.quran.service.pngService_Broadcast"

    invoke-direct {p2, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 144
    invoke-virtual {p0}, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1, p2}, Landroidx/fragment/app/FragmentActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 146
    new-instance p2, Ling/galgaev/quran/download/QuranAyaDownloadFragment$2;

    invoke-direct {p2, p0}, Ling/galgaev/quran/download/QuranAyaDownloadFragment$2;-><init>(Ling/galgaev/quran/download/QuranAyaDownloadFragment;)V

    iput-object p2, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->sConn:Landroid/content/ServiceConnection;

    .line 163
    new-instance p2, Landroid/content/Intent;

    invoke-virtual {p0}, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/service/PNG_Aya_Broadcast_Service;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 164
    invoke-virtual {p0}, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->sConn:Landroid/content/ServiceConnection;

    invoke-virtual {v0, p2, v1, p3}, Landroidx/fragment/app/FragmentActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 182
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 185
    invoke-virtual {p0}, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->sConn:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 190
    invoke-virtual {p0}, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/download/QuranAyaDownloadFragment;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public onPause()V
    .locals 0

    .line 197
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 203
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    return-void
.end method

.method public onStart()V
    .locals 0

    .line 209
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 215
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    return-void
.end method
