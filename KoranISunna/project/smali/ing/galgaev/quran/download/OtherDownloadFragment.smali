.class public Ling/galgaev/quran/download/OtherDownloadFragment;
.super Landroidx/fragment/app/Fragment;
.source "OtherDownloadFragment.java"


# static fields
.field public static final MAX:Ljava/lang/String; = "maxfiles"

.field public static final PARAM_RESULT:Ljava/lang/String; = "result"


# instance fields
.field BROADCAST_ACTION:Ljava/lang/String;

.field final LOG_TAG:Ljava/lang/String;

.field final TASK1_CODE:I

.field final TASK2_CODE:I

.field bound:Z

.field br:Landroid/content/BroadcastReceiver;

.field btQuranLoad:Landroid/widget/Button;

.field dowload_ClickListener:Landroid/view/View$OnClickListener;

.field intent:Landroid/content/Intent;

.field private isDownloading:Z

.field isUInoSet:Z

.field private maxFiles:I

.field musChoose:Landroid/widget/Spinner;

.field numVersion:I

.field progBarUnzip:Landroid/widget/ProgressBar;

.field sConn:Landroid/content/ServiceConnection;

.field tvStatus:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x1

    .line 34
    iput v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->TASK1_CODE:I

    const/4 v1, 0x2

    .line 35
    iput v1, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->TASK2_CODE:I

    const-string v1, "myLogs"

    .line 41
    iput-object v1, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->LOG_TAG:Ljava/lang/String;

    const/4 v1, 0x0

    .line 43
    iput-boolean v1, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->bound:Z

    const-string v1, "ing.galgaev.quran.service.Other_Audio_Broadcast_Service"

    .line 48
    iput-object v1, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->BROADCAST_ACTION:Ljava/lang/String;

    .line 150
    iput-boolean v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->isUInoSet:Z

    .line 171
    new-instance v0, Ling/galgaev/quran/download/OtherDownloadFragment$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/download/OtherDownloadFragment$3;-><init>(Ling/galgaev/quran/download/OtherDownloadFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->dowload_ClickListener:Landroid/view/View$OnClickListener;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/download/OtherDownloadFragment;)Z
    .locals 0

    .line 27
    iget-boolean p0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->isDownloading:Z

    return p0
.end method

.method static synthetic access$002(Ling/galgaev/quran/download/OtherDownloadFragment;Z)Z
    .locals 0

    .line 27
    iput-boolean p1, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->isDownloading:Z

    return p1
.end method

.method static synthetic access$100(Ling/galgaev/quran/download/OtherDownloadFragment;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ling/galgaev/quran/download/OtherDownloadFragment;->setDownloadingUI()V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/download/OtherDownloadFragment;)V
    .locals 0

    .line 27
    invoke-direct {p0}, Ling/galgaev/quran/download/OtherDownloadFragment;->setDowloadStopUI()V

    return-void
.end method

.method private setDowloadStopUI()V
    .locals 2

    .line 164
    iget-object v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->tvStatus:Landroid/widget/TextView;

    const-string v1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 165
    iget-object v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    const-string v1, "\u0421\u043a\u0430\u0447\u0430\u0442\u044c"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x1

    .line 166
    iput-boolean v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->isUInoSet:Z

    return-void
.end method

.method private setDownloadingUI()V
    .locals 2

    .line 154
    iget-boolean v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->isDownloading:Z

    iget-boolean v1, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->isUInoSet:Z

    and-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 155
    iget-object v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->tvStatus:Landroid/widget/TextView;

    const-string v1, "\u0418\u0434\u0435\u0442 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0410\u0443\u0434\u0438\u043e"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 156
    iget-object v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    const-string v1, "\u041f\u0440\u0435\u0440\u0432\u0430\u0442\u044c"

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const/4 v0, 0x0

    .line 158
    iput-boolean v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->isUInoSet:Z

    :cond_0
    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 56
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const/4 p3, 0x0

    const v0, 0x7f0c0063

    .line 62
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 65
    invoke-virtual {p0}, Ling/galgaev/quran/download/OtherDownloadFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    if-eqz p2, :cond_0

    const/4 v0, -0x1

    const-string v1, "version"

    .line 67
    invoke-virtual {p2, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->numVersion:I

    .line 69
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "OtherDownloadFragment numVersion= "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->numVersion:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "myLogs"

    invoke-static {v0, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const p2, 0x7f090364

    .line 71
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    iput-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->tvStatus:Landroid/widget/TextView;

    const p2, 0x7f090214

    .line 74
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ProgressBar;

    iput-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->progBarUnzip:Landroid/widget/ProgressBar;

    .line 75
    iget-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->progBarUnzip:Landroid/widget/ProgressBar;

    const/16 v0, 0x25c

    invoke-virtual {p2, v0}, Landroid/widget/ProgressBar;->setMax(I)V

    const p2, 0x7f0902d1

    .line 77
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Spinner;

    iput-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->musChoose:Landroid/widget/Spinner;

    .line 78
    iget-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->musChoose:Landroid/widget/Spinner;

    iget v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->numVersion:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    invoke-virtual {p2, v0}, Landroid/widget/Spinner;->setSelection(I)V

    const p2, 0x7f090062

    .line 81
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/Button;

    iput-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    .line 82
    iget-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    iget-object v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->dowload_ClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, v0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 83
    iget-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->btQuranLoad:Landroid/widget/Button;

    invoke-virtual {p2, v1}, Landroid/widget/Button;->setEnabled(Z)V

    .line 86
    new-instance p2, Ling/galgaev/quran/download/OtherDownloadFragment$1;

    invoke-direct {p2, p0}, Ling/galgaev/quran/download/OtherDownloadFragment$1;-><init>(Ling/galgaev/quran/download/OtherDownloadFragment;)V

    iput-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->br:Landroid/content/BroadcastReceiver;

    .line 127
    new-instance p2, Landroid/content/IntentFilter;

    iget-object v0, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->BROADCAST_ACTION:Ljava/lang/String;

    invoke-direct {p2, v0}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 129
    invoke-virtual {p0}, Ling/galgaev/quran/download/OtherDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1, p2}, Landroidx/fragment/app/FragmentActivity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    .line 131
    new-instance p2, Ling/galgaev/quran/download/OtherDownloadFragment$2;

    invoke-direct {p2, p0}, Ling/galgaev/quran/download/OtherDownloadFragment$2;-><init>(Ling/galgaev/quran/download/OtherDownloadFragment;)V

    iput-object p2, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->sConn:Landroid/content/ServiceConnection;

    .line 144
    new-instance p2, Landroid/content/Intent;

    invoke-virtual {p0}, Ling/galgaev/quran/download/OtherDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/service/Other_Audio_Broadcast_Service;

    invoke-direct {p2, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 145
    invoke-virtual {p0}, Ling/galgaev/quran/download/OtherDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->sConn:Landroid/content/ServiceConnection;

    invoke-virtual {v0, p2, v1, p3}, Landroidx/fragment/app/FragmentActivity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 201
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 204
    invoke-virtual {p0}, Ling/galgaev/quran/download/OtherDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->sConn:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 209
    invoke-virtual {p0}, Ling/galgaev/quran/download/OtherDownloadFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/download/OtherDownloadFragment;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentActivity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public onPause()V
    .locals 0

    .line 216
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    return-void
.end method

.method public onResume()V
    .locals 0

    .line 222
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    return-void
.end method

.method public onStart()V
    .locals 0

    .line 229
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    return-void
.end method

.method public onStop()V
    .locals 0

    .line 235
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    return-void
.end method
