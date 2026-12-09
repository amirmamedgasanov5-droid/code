.class public Ling/galgaev/quran/common/PlayQuran_ListMiX;
.super Ljava/lang/Object;
.source "PlayQuran_ListMiX.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;
    }
.end annotation


# static fields
.field public static final PREF_AUDIO_LISTMiX:Ljava/lang/String; = "audio_nastr"


# instance fields
.field act:Landroid/app/Activity;

.field br:Landroid/content/BroadcastReceiver;

.field btAudioSettings:Landroid/widget/ImageView;

.field btBack:Landroid/widget/ImageView;

.field btNext:Landroid/widget/ImageView;

.field btPlayPause:Landroid/widget/ImageView;

.field btStop:Landroid/widget/ImageView;

.field intentBind:Landroid/content/Intent;

.field isBoundPlayService:Z

.field link_UI:Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;

.field private loading_panel:Landroid/widget/LinearLayout;

.field private myProgressBar:Landroid/widget/ProgressBar;

.field nomerAyaPlayer:I

.field nomerSuriInt:I

.field onPlayerClickListener:Landroid/view/View$OnClickListener;

.field player_panel:Landroid/widget/LinearLayout;

.field private sConn:Landroid/content/ServiceConnection;

.field private tvStatus:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/app/Activity;IILing/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;)V
    .locals 1

    .line 40
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 167
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_ListMiX$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX$1;-><init>(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->onPlayerClickListener:Landroid/view/View$OnClickListener;

    const/4 v0, 0x0

    .line 210
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->isBoundPlayService:Z

    .line 224
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_ListMiX$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX$2;-><init>(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->sConn:Landroid/content/ServiceConnection;

    .line 41
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    .line 42
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->nomerSuriInt:I

    .line 43
    iput p3, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->nomerAyaPlayer:I

    .line 44
    iput-object p4, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->link_UI:Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/common/PlayQuran_ListMiX;I)V
    .locals 0

    .line 25
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->setPlayerNewState(I)V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->broadcast_Connection()V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->playerLayoutInt()V

    return-void
.end method

.method static synthetic access$300(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->state_PLAY()V

    return-void
.end method

.method static synthetic access$400(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->state_PAUSE()V

    return-void
.end method

.method static synthetic access$500(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->hideLoadingMenu()V

    return-void
.end method

.method static synthetic access$600(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V
    .locals 0

    .line 25
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->downloawdingInitUI()V

    return-void
.end method

.method static synthetic access$700(Ling/galgaev/quran/common/PlayQuran_ListMiX;)Landroid/widget/ProgressBar;
    .locals 0

    .line 25
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->myProgressBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method private bottomsPlayer()V
    .locals 2

    .line 64
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const v1, 0x7f0901eb

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->btStop:Landroid/widget/ImageView;

    .line 65
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const v1, 0x7f0901de

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->btNext:Landroid/widget/ImageView;

    .line 66
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const v1, 0x7f0901d4

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->btBack:Landroid/widget/ImageView;

    .line 67
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const v1, 0x7f0901e0

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->btPlayPause:Landroid/widget/ImageView;

    .line 68
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const v1, 0x7f0901e8

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->btAudioSettings:Landroid/widget/ImageView;

    .line 70
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->btAudioSettings:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->onPlayerClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 71
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->btPlayPause:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->onPlayerClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 72
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->btStop:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->onPlayerClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 73
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->btNext:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->onPlayerClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 74
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->btBack:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->onPlayerClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private broadcast_Connection()V
    .locals 3

    .line 256
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX$3;-><init>(Ling/galgaev/quran/common/PlayQuran_ListMiX;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->br:Landroid/content/BroadcastReceiver;

    .line 347
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "ing.galgaev.quran.service.Quran_Audio_Service_BROADCAST"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 349
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private downloawdingInitUI()V
    .locals 2

    .line 358
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->loading_panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 359
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->player_panel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 360
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const v1, 0x7f09019e

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->loading_panel:Landroid/widget/LinearLayout;

    .line 361
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const v1, 0x7f09021e

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->myProgressBar:Landroid/widget/ProgressBar;

    .line 362
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const v1, 0x7f090391

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->tvStatus:Landroid/widget/TextView;

    .line 363
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->loading_panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 364
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->tvStatus:Landroid/widget/TextView;

    const-string v1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442\u0441\u044f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private hideLoadingMenu()V
    .locals 2

    .line 353
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->downloawdingInitUI()V

    .line 354
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->loading_panel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private playerLayoutInt()V
    .locals 2

    .line 202
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->player_panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 203
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const v1, 0x7f0901a0

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->player_panel:Landroid/widget/LinearLayout;

    .line 204
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->bottomsPlayer()V

    .line 207
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->player_panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private setPlayerNewState(I)V
    .locals 3

    .line 108
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const-class v2, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "MP_NEW_STATE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    .line 109
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 110
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 111
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :goto_0
    return-void
.end method

.method private state_PAUSE()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "ListMix state_PAUSE"

    .line 156
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 159
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->player_panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    .line 162
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->btPlayPause:Landroid/widget/ImageView;

    const v1, 0x1080024

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private state_PLAY()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "ListMix state_PLAY"

    .line 142
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->player_panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 149
    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 150
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->btPlayPause:Landroid/widget/ImageView;

    const v1, 0x1080023

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method


# virtual methods
.method public bindServicePlayer()V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "ListMiX Player !!!!!!bindServicePlayer \u041f\u0420\u041e\u0412\u0415\u0420\u041a\u0410"

    .line 215
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 217
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ing.galgaev.quran.service.Quran_Audio_Service"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->intentBind:Landroid/content/Intent;

    .line 219
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const-class v2, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 220
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->sConn:Landroid/content/ServiceConnection;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Landroid/app/Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method public getAudioSuraNum()I
    .locals 1

    .line 55
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->nomerSuriInt:I

    return v0
.end method

.method loadingPanelInit(Ljava/lang/String;)V
    .locals 2

    .line 386
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->loading_panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 387
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const v1, 0x7f09019e

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->loading_panel:Landroid/widget/LinearLayout;

    .line 388
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const v1, 0x7f09021e

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->myProgressBar:Landroid/widget/ProgressBar;

    .line 390
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const v1, 0x7f090391

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->tvStatus:Landroid/widget/TextView;

    .line 393
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->loading_panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 394
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 395
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->myProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method public playAyaNow(I)V
    .locals 3

    .line 94
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const-class v2, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "MP_NEW_STATE"

    const/16 v2, 0x64

    .line 95
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->nomerSuriInt:I

    const-string v2, "posSura"

    .line 96
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "posAya"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "otKogoPrishel"

    const-string v1, "audio_nastr"

    .line 97
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 98
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 99
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 100
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 102
    :goto_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->playerLayoutInt()V

    .line 103
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->bindServicePlayer()V

    return-void
.end method

.method public resumePlayerSD(II)V
    .locals 3

    .line 117
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->nomerSuriInt:I

    .line 118
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->nomerAyaPlayer:I

    .line 126
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->isBoundPlayService:Z

    if-eqz v0, :cond_1

    .line 127
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "LIST MIX resumePlayerSD()--> resumePlayer "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 128
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    const-class v1, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0x14

    const-string v1, "MP_NEW_STATE"

    .line 129
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->nomerSuriInt:I

    const-string v1, "posSura"

    .line 130
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "posAya"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "otKogoPrishel"

    const-string v0, "audio_nastr"

    .line 131
    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 134
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1a

    if-lt p2, v0, :cond_0

    .line 135
    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    invoke-virtual {p2, p1}, Landroid/app/Activity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 136
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    invoke-virtual {p2, p1}, Landroid/app/Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :cond_1
    :goto_0
    return-void
.end method

.method public setNewPos(II)V
    .locals 0

    .line 49
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->nomerSuriInt:I

    .line 50
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->nomerAyaPlayer:I

    return-void
.end method

.method public unBindService()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "ListMiX unBindService()"

    .line 371
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    iget-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->isBoundPlayService:Z

    if-nez v1, :cond_0

    return-void

    :cond_0
    const-string v1, "ListMiX unBindService() \u041f\u0420\u041e\u0428\u0415\u041b \u0411\u0423\u0414\u0415\u0422 \u041e\u0422\u041a\u041b\u042e\u0427\u0410\u0422\u042c"

    .line 375
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->sConn:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 379
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->act:Landroid/app/Activity;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 381
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_ListMiX;->isBoundPlayService:Z

    return-void
.end method
