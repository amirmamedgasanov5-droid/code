.class public Ling/galgaev/quran/common/PlayQuran_Visual;
.super Ljava/lang/Object;
.source "PlayQuran_Visual.java"


# static fields
.field private static final AUDIO_REQUEST:I = 0x67

.field public static final QURAN_VISUAL_PLAYER_PREF:Ljava/lang/String; = "pref_Quran_VisualPlayer"

.field private static final RECORD_REQUEST:I = 0x65

.field private static final STORAGE_REQUEST:I = 0x66


# instance fields
.field final LOG:Ljava/lang/String;

.field public final MP_STATE_NOTSTARTER:I

.field public final MP_STATE_PAUSING:I

.field public final MP_STATE_PLAYING:I

.field public final MP_STATE_PREPARING:I

.field br:Landroid/content/BroadcastReceiver;

.field btBack:Landroid/widget/ImageView;

.field btNext:Landroid/widget/ImageView;

.field btPlayPause:Landroid/widget/ImageView;

.field btRecord:Landroid/widget/ImageView;

.field btSettings:Landroid/widget/ImageView;

.field btStop:Landroid/widget/ImageView;

.field chtecKorana_adr:Ljava/lang/String;

.field private connectionRec:Landroid/content/ServiceConnection;

.field private ctx:Landroid/content/Context;

.field intentBind:Landroid/content/Intent;

.field isBoundPlayService:Z

.field private isNiceReadRolik:Z

.field private isRootClassDestroyed:Z

.field loading_panel:Landroid/widget/LinearLayout;

.field mContentScrollView:Ling/galgaev/quran/Q_VisualAya$Content;

.field public mediaPlayerState:I

.field myProgressBar:Landroid/widget/ProgressBar;

.field onPlayerPanelClickListener:Landroid/view/View$OnClickListener;

.field playerService:Ling/galgaev/quran/service/Quran_Audio_Service;

.field player_panel:Landroid/widget/LinearLayout;

.field private posAya:I

.field private posSura:I

.field private projectionManager:Landroid/media/projection/MediaProjectionManager;

.field private recordService:Ling/galgaev/quran/service/RecordService;

.field rootClass:Ling/galgaev/quran/Q_VisualAya;

.field sConn:Landroid/content/ServiceConnection;

.field sPref:Landroid/content/SharedPreferences;

.field private stopLastAyaRolik:I

.field tvStatus:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;IIILjava/lang/String;Ling/galgaev/quran/Q_VisualAya$Content;)V
    .locals 4

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "myLogs"

    .line 52
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->LOG:Ljava/lang/String;

    const/4 v1, 0x0

    .line 54
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    .line 55
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->MP_STATE_NOTSTARTER:I

    const/4 v2, 0x1

    .line 56
    iput v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->MP_STATE_PLAYING:I

    const/4 v3, 0x2

    .line 57
    iput v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->MP_STATE_PAUSING:I

    const/4 v3, 0x3

    .line 58
    iput v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->MP_STATE_PREPARING:I

    .line 152
    iput-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->isBoundPlayService:Z

    .line 199
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Visual$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Visual$2;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->connectionRec:Landroid/content/ServiceConnection;

    .line 496
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Visual$4;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Visual$4;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->onPlayerPanelClickListener:Landroid/view/View$OnClickListener;

    .line 107
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    .line 108
    move-object v1, p1

    check-cast v1, Ling/galgaev/quran/Q_VisualAya;

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    const-string v1, "PlayQuran_Visual \u0421\u043e\u0437\u0434\u0430\u043b\u0438 \u0425\u044d\u043b\u043f\u0435\u0440 \u041f\u041b\u0415\u0415\u0415\u0415\u0420 \u0434\u043b\u044f \u041a\u0420\u0410\u0421\u0418\u0412\u041e\u0413\u041e \u0427\u0422\u0415\u041d\u0418\u042f"

    .line 110
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 111
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->posSura:I

    .line 112
    iput p3, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->posAya:I

    .line 113
    iput-object p6, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->mContentScrollView:Ling/galgaev/quran/Q_VisualAya$Content;

    .line 116
    iput-object p5, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->chtecKorana_adr:Ljava/lang/String;

    .line 117
    iput-boolean v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->isNiceReadRolik:Z

    .line 118
    iput p4, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->stopLastAyaRolik:I

    .line 120
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->layouts()V

    .line 121
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->Bottoms_Inint()V

    .line 123
    new-instance p6, Landroid/content/Intent;

    const-class v0, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {p6, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p1, "MP_NEW_STATE"

    const/16 v0, 0x1f4

    .line 124
    invoke-virtual {p6, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string p6, "posSura"

    .line 125
    invoke-virtual {p1, p6, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "posAya"

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "nice_read_aya_end"

    .line 126
    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "nice_read_Chtec"

    .line 127
    invoke-virtual {p1, p2, p5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "otKogoPrishel"

    const-string p3, "pref_Quran_VisualPlayer"

    .line 128
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 129
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->mStartService(Landroid/content/Intent;)V

    .line 132
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->broadcast_Connection()V

    .line 133
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->bindServicePlayer()V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IILing/galgaev/quran/Q_VisualAya$Content;)V
    .locals 3

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "myLogs"

    .line 52
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->LOG:Ljava/lang/String;

    const/4 v1, 0x0

    .line 54
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    .line 55
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->MP_STATE_NOTSTARTER:I

    const/4 v2, 0x1

    .line 56
    iput v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->MP_STATE_PLAYING:I

    const/4 v2, 0x2

    .line 57
    iput v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->MP_STATE_PAUSING:I

    const/4 v2, 0x3

    .line 58
    iput v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->MP_STATE_PREPARING:I

    .line 152
    iput-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->isBoundPlayService:Z

    .line 199
    new-instance v2, Ling/galgaev/quran/common/PlayQuran_Visual$2;

    invoke-direct {v2, p0}, Ling/galgaev/quran/common/PlayQuran_Visual$2;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    iput-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->connectionRec:Landroid/content/ServiceConnection;

    .line 496
    new-instance v2, Ling/galgaev/quran/common/PlayQuran_Visual$4;

    invoke-direct {v2, p0}, Ling/galgaev/quran/common/PlayQuran_Visual$4;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    iput-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->onPlayerPanelClickListener:Landroid/view/View$OnClickListener;

    .line 80
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    .line 81
    move-object v2, p1

    check-cast v2, Ling/galgaev/quran/Q_VisualAya;

    iput-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    const-string v2, "PlayQuran_Visual \u0421\u043e\u0437\u0434\u0430\u043b\u0438 \u0425\u044d\u043b\u043f\u0435\u0440 \u041f\u041b\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0420"

    .line 83
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 84
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->posSura:I

    .line 85
    iput p3, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->posAya:I

    .line 86
    iput-object p4, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->mContentScrollView:Ling/galgaev/quran/Q_VisualAya$Content;

    const-string p2, "pref_Quran_VisualPlayer"

    .line 88
    invoke-virtual {p1, p2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->sPref:Landroid/content/SharedPreferences;

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->layouts()V

    .line 90
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->Bottoms_Inint()V

    .line 92
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->perviiPuskCheck()V

    .line 94
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x15

    if-lt p2, p3, :cond_0

    const-string p2, "media_projection"

    .line 95
    invoke-virtual {p1, p2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/media/projection/MediaProjectionManager;

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->projectionManager:Landroid/media/projection/MediaProjectionManager;

    .line 98
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->broadcast_Connection()V

    .line 99
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->bindServicePlayer()V

    return-void
.end method

.method private Bottoms_Inint()V
    .locals 2

    .line 441
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901e0

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btPlayPause:Landroid/widget/ImageView;

    .line 442
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901eb

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btStop:Landroid/widget/ImageView;

    .line 443
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901de

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btNext:Landroid/widget/ImageView;

    .line 444
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901d4

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btBack:Landroid/widget/ImageView;

    .line 445
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901e6

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btRecord:Landroid/widget/ImageView;

    .line 448
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901e8

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btSettings:Landroid/widget/ImageView;

    .line 449
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f090315

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 450
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->onPlayerPanelClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 453
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btPlayPause:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->onPlayerPanelClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 454
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btStop:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->onPlayerPanelClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 455
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btNext:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->onPlayerPanelClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 456
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btBack:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->onPlayerPanelClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 457
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btSettings:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->onPlayerPanelClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 459
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 460
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btRecord:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->onPlayerPanelClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_0

    .line 462
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btRecord:Landroid/widget/ImageView;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/common/PlayQuran_Visual;)Landroid/content/Context;
    .locals 0

    .line 39
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/common/PlayQuran_Visual;)Ling/galgaev/quran/service/RecordService;
    .locals 0

    .line 39
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->recordService:Ling/galgaev/quran/service/RecordService;

    return-object p0
.end method

.method static synthetic access$1000(Ling/galgaev/quran/common/PlayQuran_Visual;)I
    .locals 0

    .line 39
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->posAya:I

    return p0
.end method

.method static synthetic access$1002(Ling/galgaev/quran/common/PlayQuran_Visual;I)I
    .locals 0

    .line 39
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->posAya:I

    return p1
.end method

.method static synthetic access$102(Ling/galgaev/quran/common/PlayQuran_Visual;Ling/galgaev/quran/service/RecordService;)Ling/galgaev/quran/service/RecordService;
    .locals 0

    .line 39
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->recordService:Ling/galgaev/quran/service/RecordService;

    return-object p1
.end method

.method static synthetic access$1100(Ling/galgaev/quran/common/PlayQuran_Visual;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->rootVisualPositon()V

    return-void
.end method

.method static synthetic access$1200(Ling/galgaev/quran/common/PlayQuran_Visual;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->downloawdingInProcess()V

    return-void
.end method

.method static synthetic access$1300(Ling/galgaev/quran/common/PlayQuran_Visual;)Landroid/media/projection/MediaProjectionManager;
    .locals 0

    .line 39
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->projectionManager:Landroid/media/projection/MediaProjectionManager;

    return-object p0
.end method

.method static synthetic access$1400(Ling/galgaev/quran/common/PlayQuran_Visual;I)V
    .locals 0

    .line 39
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->setPlayerNewState(I)V

    return-void
.end method

.method static synthetic access$1500(Ling/galgaev/quran/common/PlayQuran_Visual;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->broadcast_Connection()V

    return-void
.end method

.method static synthetic access$1600(Ling/galgaev/quran/common/PlayQuran_Visual;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->bindServicePlayer()V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/common/PlayQuran_Visual;)Z
    .locals 0

    .line 39
    iget-boolean p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->isRootClassDestroyed:Z

    return p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/common/PlayQuran_Visual;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->state_PLAY()V

    return-void
.end method

.method static synthetic access$400(Ling/galgaev/quran/common/PlayQuran_Visual;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->state_PAUSE()V

    return-void
.end method

.method static synthetic access$500(Ling/galgaev/quran/common/PlayQuran_Visual;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->state_END()V

    return-void
.end method

.method static synthetic access$602(Ling/galgaev/quran/common/PlayQuran_Visual;I)I
    .locals 0

    .line 39
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->posSura:I

    return p1
.end method

.method static synthetic access$700(Ling/galgaev/quran/common/PlayQuran_Visual;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->unBindService()V

    return-void
.end method

.method static synthetic access$800(Ling/galgaev/quran/common/PlayQuran_Visual;)Z
    .locals 0

    .line 39
    iget-boolean p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->isNiceReadRolik:Z

    return p0
.end method

.method static synthetic access$900(Ling/galgaev/quran/common/PlayQuran_Visual;)V
    .locals 0

    .line 39
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->state_STOP()V

    return-void
.end method

.method private bindServicePlayer()V
    .locals 4

    const/4 v0, 0x1

    .line 161
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->isBoundPlayService:Z

    .line 162
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ing.galgaev.quran.service.Quran_Audio_Service"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->intentBind:Landroid/content/Intent;

    .line 164
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual$1;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->sConn:Landroid/content/ServiceConnection;

    .line 184
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    const-class v2, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 185
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->sConn:Landroid/content/ServiceConnection;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    .line 188
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->startRecordScreenService()V

    return-void
.end method

.method private broadcast_Connection()V
    .locals 3

    .line 242
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual$3;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->br:Landroid/content/BroadcastReceiver;

    .line 344
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "ing.galgaev.quran.service.Quran_Audio_Service_BROADCAST"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 346
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/content/Context;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private downloawdingInProcess()V
    .locals 2

    .line 471
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->loading_panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 472
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f09019e

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->loading_panel:Landroid/widget/LinearLayout;

    .line 473
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->loading_panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 474
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f09021e

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->myProgressBar:Landroid/widget/ProgressBar;

    .line 475
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->myProgressBar:Landroid/widget/ProgressBar;

    const/16 v1, 0x64

    invoke-virtual {v0, v1}, Landroid/widget/ProgressBar;->setMax(I)V

    .line 476
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f090391

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->tvStatus:Landroid/widget/TextView;

    .line 477
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->tvStatus:Landroid/widget/TextView;

    const-string v1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442\u0441\u044f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private layouts()V
    .locals 2

    .line 433
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901a0

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->player_panel:Landroid/widget/LinearLayout;

    .line 435
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->player_panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private mStartService(Landroid/content/Intent;)V
    .locals 2

    .line 394
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 395
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 396
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    invoke-virtual {v0, p1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :goto_0
    return-void
.end method

.method private perviiPuskCheck()V
    .locals 4

    .line 139
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "First_Start"

    const/4 v2, 0x1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 141
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x0

    .line 142
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "Bez_intervalnoe_chtenie"

    .line 143
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "SelectedChtecInterval"

    const-string v3, "Alafasy_128kbps"

    .line 144
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v1, "Audio_Translate"

    .line 145
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "Audio_Tafsir"

    .line 146
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 147
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method private rootVisualPositon()V
    .locals 2

    .line 698
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->posAya:I

    if-lez v0, :cond_0

    .line 699
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/Q_VisualAya;->newAyaPlayer(I)V

    goto :goto_0

    .line 701
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_VisualAya;->newAyaPlayer(I)V

    :goto_0
    return-void
.end method

.method private setPlayerNewState(I)V
    .locals 3

    .line 408
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    const-class v2, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "MP_NEW_STATE"

    .line 409
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "otKogoPrishel"

    const-string v1, "pref_Quran_VisualPlayer"

    .line 410
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 411
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->mStartService(Landroid/content/Intent;)V

    return-void
.end method

.method private startRecordScreenService()V
    .locals 4

    .line 194
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Ling/galgaev/quran/service/RecordService;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Landroid/content/Context;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 195
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Ling/galgaev/quran/service/RecordService;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->connectionRec:Landroid/content/ServiceConnection;

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/Context;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method private state_END()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "state_END"

    .line 664
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 666
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    .line 668
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btPlayPause:Landroid/widget/ImageView;

    const v1, 0x1080024

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 669
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya;->playerEnd()V

    return-void
.end method

.method private state_PAUSE()V
    .locals 2

    .line 649
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btPlayPause:Landroid/widget/ImageView;

    const v1, 0x1080024

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x2

    .line 650
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    return-void
.end method

.method private state_PLAY()V
    .locals 2

    .line 643
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btPlayPause:Landroid/widget/ImageView;

    const v1, 0x1080023

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x1

    .line 644
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    return-void
.end method

.method private state_PREPARING()V
    .locals 1

    .line 678
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->state_PLAY()V

    const/4 v0, 0x3

    .line 681
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    return-void
.end method

.method private state_STOP()V
    .locals 2

    const/4 v0, 0x0

    .line 655
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    .line 657
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btPlayPause:Landroid/widget/ImageView;

    const v1, 0x1080024

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 658
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    if-eqz v0, :cond_0

    .line 659
    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya;->playerEnd()V

    :cond_0
    return-void
.end method

.method private unBindService()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "PlayQuran Visual unBindService()"

    .line 351
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 354
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->isBoundPlayService:Z

    if-nez v0, :cond_0

    return-void

    .line 356
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 357
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->sConn:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    .line 359
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->connectionRec:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/content/Context;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    .line 361
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->isBoundPlayService:Z

    return-void
.end method


# virtual methods
.method public destroyPlayer()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "* destroyPlayer "

    .line 366
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 368
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->isBoundPlayService:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x6

    .line 369
    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->setPlayerNewState(I)V

    .line 371
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->unBindService()V

    .line 374
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual;->state_PAUSE()V

    const/4 v0, 0x1

    .line 376
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->isRootClassDestroyed:Z

    const/4 v0, 0x0

    .line 378
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    .line 379
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    return-void
.end method

.method public getAyaCurrentPos()I
    .locals 1

    .line 691
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->playerService:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getAyaCurrentPos()I

    move-result v0

    return v0
.end method

.method public getAyaUri()Landroid/net/Uri;
    .locals 1

    .line 637
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->playerService:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getAyaUri()Landroid/net/Uri;

    move-result-object v0

    return-object v0
.end method

.method public getDurationAya()I
    .locals 1

    .line 687
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->playerService:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getDurationAya()I

    move-result v0

    return v0
.end method

.method public getImyaChteca()Ljava/lang/String;
    .locals 1

    .line 633
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->playerService:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getImyaChteca()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getPlayingAya()I
    .locals 1

    .line 706
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->posAya:I

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public isPlaying()Z
    .locals 4

    .line 673
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    if-ne v3, v2, :cond_1

    const/4 v1, 0x1

    :cond_1
    or-int/2addr v0, v1

    return v0
.end method

.method loadingPanelInit(Ljava/lang/String;)V
    .locals 2

    .line 483
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->loading_panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 484
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f09019e

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->loading_panel:Landroid/widget/LinearLayout;

    .line 485
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f09021e

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->myProgressBar:Landroid/widget/ProgressBar;

    .line 487
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f090391

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->tvStatus:Landroid/widget/TextView;

    .line 490
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->loading_panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 491
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 492
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->myProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method public playAyaNow(I)V
    .locals 3

    .line 400
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    const-class v2, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "MP_NEW_STATE"

    const/16 v2, 0x64

    .line 401
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->posSura:I

    const-string v2, "posSura"

    .line 402
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "posAya"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "otKogoPrishel"

    const-string v1, "pref_Quran_VisualPlayer"

    .line 403
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 404
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->mStartService(Landroid/content/Intent;)V

    return-void
.end method

.method public resumePlayerSD(II)V
    .locals 3

    const-string v0, "myLogs"

    const-string v1, "PlatQuranVisual resumePlayer()"

    .line 416
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 418
    iget-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->isBoundPlayService:Z

    iget-boolean v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->isNiceReadRolik:Z

    xor-int/lit8 v2, v2, 0x1

    and-int/2addr v1, v2

    if-eqz v1, :cond_0

    .line 419
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "PlatQuranVisual isBoundPlayService  resumePlayer "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ","

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 420
    new-instance p1, Landroid/content/Intent;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->ctx:Landroid/content/Context;

    const-class v1, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {p1, v0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v0, 0x14

    const-string v1, "MP_NEW_STATE"

    .line 421
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->posSura:I

    const-string v1, "posSura"

    .line 422
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "posAya"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    const-string p2, "otKogoPrishel"

    const-string v0, "pref_Quran_VisualPlayer"

    .line 423
    invoke-virtual {p1, p2, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 424
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Visual;->mStartService(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public setNewPOSITION(II)V
    .locals 2

    .line 384
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "PlayQuran_Vusual setNewPOSITION \u043f\u0440\u043e\u0438\u0433\u0440\u044b\u0432\u0430\u0442\u0435\u043b\u044f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 385
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->posSura:I

    .line 386
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->posAya:I

    .line 389
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->mediaPlayerState:I

    if-eqz p1, :cond_0

    .line 390
    invoke-virtual {p0, p2}, Ling/galgaev/quran/common/PlayQuran_Visual;->playAyaNow(I)V

    :cond_0
    return-void
.end method

.method public startScreenRecord(IILandroid/content/Intent;)V
    .locals 1

    const/16 v0, 0x65

    if-ne p1, v0, :cond_0

    const/4 p1, -0x1

    if-ne p2, p1, :cond_0

    .line 226
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->projectionManager:Landroid/media/projection/MediaProjectionManager;

    invoke-virtual {p1, p2, p3}, Landroid/media/projection/MediaProjectionManager;->getMediaProjection(ILandroid/content/Intent;)Landroid/media/projection/MediaProjection;

    move-result-object p1

    .line 227
    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->recordService:Ling/galgaev/quran/service/RecordService;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/service/RecordService;->setMediaProject(Landroid/media/projection/MediaProjection;)V

    .line 228
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->recordService:Ling/galgaev/quran/service/RecordService;

    invoke-virtual {p1}, Ling/galgaev/quran/service/RecordService;->startRecord()V

    .line 230
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual;->btRecord:Landroid/widget/ImageView;

    const p2, 0x7f0801e6

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageResource(I)V

    const-string p1, "myLogs"

    const-string p2, "\u221f\u221f Record Start"

    .line 232
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method
