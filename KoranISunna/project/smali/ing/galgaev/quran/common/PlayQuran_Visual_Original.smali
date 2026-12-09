.class public Ling/galgaev/quran/common/PlayQuran_Visual_Original;
.super Ljava/lang/Object;
.source "PlayQuran_Visual_Original.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;
    }
.end annotation


# static fields
.field static final D0:Ljava/lang/String; = "0"

.field static final D00:Ljava/lang/String; = "00"

.field static DB_URL_BEGIN:Ljava/lang/String; = "http://android.quran.com/data/databases/audio//"

.field static final IN_DIR:Ljava/lang/String; = "/"

.field static final MP3:Ljava/lang/String; = ".mp3"

.field static vaiQURANdir:Ljava/lang/String;


# instance fields
.field Dynamic_chtec:Z

.field final EVERY_SURA:Ljava/lang/String;

.field private final MP_STATE_PAUSING:I

.field private final MP_STATE_PLAYING:I

.field private final MP_STATE_PREPARING:I

.field Sledovat_chtec:Z

.field bez_interval:Z

.field btBack:Landroid/widget/ImageView;

.field btNext:Landroid/widget/ImageView;

.field btPlayPause:Landroid/widget/ImageView;

.field btSettings:Landroid/widget/ImageView;

.field btStop:Landroid/widget/ImageView;

.field chtecKorana_adr:Ljava/lang/String;

.field chteci_DB_names:[Ljava/lang/String;

.field chteci_random:[Ljava/lang/String;

.field chteci_values:[Ljava/lang/String;

.field private ctx:Landroid/content/Context;

.field currentAudioPositionMP:Ljava/lang/Runnable;

.field fileChecker:Ling/galgaev/quran/download/MyFileChecker;

.field firsTimer:Ljava/util/Timer;

.field h:Landroid/os/Handler;

.field indxChtec:I

.field private isCanceled:Z

.field private isRootClassDestroyed:Z

.field isSomeChanges:Z

.field kol_ayatov:[I

.field mContentScrollView:Ling/galgaev/quran/Q_VisualAya$Content;

.field mediaPlayer:Landroid/media/MediaPlayer;

.field private mediaPlayerState:I

.field mediaPlayerToRelease:Landroid/media/MediaPlayer;

.field mediaPrepareNextAya:Landroid/media/MediaPlayer;

.field onBackClickListener:Landroid/view/View$OnClickListener;

.field private onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field private onCompletionWithTimerListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field onNextClickListener:Landroid/view/View$OnClickListener;

.field onPlayPauseClickListener:Landroid/view/View$OnClickListener;

.field onStopClickListener:Landroid/view/View$OnClickListener;

.field player_panel:Landroid/widget/LinearLayout;

.field private posAya:I

.field private posSura:I

.field predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

.field rever:I

.field private reverbationState:Z

.field rootClass:Ling/galgaev/quran/Q_VisualAya;

.field sPref:Landroid/content/SharedPreferences;

.field softReverbOutThread:Ljava/lang/Thread;

.field private stopLastAyaRolik:I

.field timeDB:Ling/galgaev/quran/database/DB_Timings;

.field timingList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;IIILjava/lang/String;[ILing/galgaev/quran/Q_VisualAya$Content;)V
    .locals 3

    .line 140
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "https://download.quranicaudio.com/quran/"

    .line 58
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->EVERY_SURA:Ljava/lang/String;

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbationState:Z

    const/4 v1, 0x2

    .line 69
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayerState:I

    const/4 v2, 0x1

    .line 71
    iput v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->MP_STATE_PLAYING:I

    .line 72
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->MP_STATE_PAUSING:I

    const/4 v1, 0x3

    .line 73
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->MP_STATE_PREPARING:I

    .line 82
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isSomeChanges:Z

    .line 89
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isCanceled:Z

    .line 433
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->currentAudioPositionMP:Ljava/lang/Runnable;

    .line 550
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$6;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$6;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onCompletionWithTimerListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 672
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 1060
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onPlayPauseClickListener:Landroid/view/View$OnClickListener;

    .line 1117
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$13;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$13;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onStopClickListener:Landroid/view/View$OnClickListener;

    .line 1140
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onBackClickListener:Landroid/view/View$OnClickListener;

    .line 1168
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onNextClickListener:Landroid/view/View$OnClickListener;

    const/16 v0, -0x2328

    .line 1674
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rever:I

    .line 142
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    .line 143
    move-object v0, p1

    check-cast v0, Ling/galgaev/quran/Q_VisualAya;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    const-string v0, "myLogs"

    const-string v1, "\u0421\u043e\u0437\u0434\u0430\u043b\u0438 \u041f\u041b\u0415\u0415\u0415\u0415\u0420 \u041a\u0420\u0410\u0421\u0418\u0412\u041e\u0415 \u0427\u0422\u0415\u041d\u0418\u0415 "

    .line 145
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 146
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    .line 147
    iput p3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    .line 148
    iput-object p6, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->kol_ayatov:[I

    .line 149
    iput-object p7, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mContentScrollView:Ling/galgaev/quran/Q_VisualAya$Content;

    .line 150
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->sPrefLoad()V

    .line 153
    iput-boolean v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    .line 154
    iput-object p5, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chtecKorana_adr:Ljava/lang/String;

    .line 155
    iput p4, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->stopLastAyaRolik:I

    .line 157
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->layouts()V

    .line 158
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->Bottoms()V

    .line 160
    invoke-static {p1}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->vaiQURANdir:Ljava/lang/String;

    .line 161
    new-instance p2, Ling/galgaev/quran/download/MyFileChecker;

    invoke-direct {p2, p1}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    .line 163
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0334a9

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chteci_DB_names:[Ljava/lang/String;

    .line 165
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {p1}, Ling/galgaev/quran/Q_VisualAya;->niceReadVideoClipInit()V

    .line 167
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    .line 169
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    new-instance p2, Ling/galgaev/quran/common/PlayQuran_Visual_Original$1;

    invoke-direct {p2, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$1;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    const-wide/16 p3, 0x1f4

    invoke-virtual {p1, p2, p3, p4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;II[ILing/galgaev/quran/Q_VisualAya$Content;)V
    .locals 3

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "https://download.quranicaudio.com/quran/"

    .line 58
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->EVERY_SURA:Ljava/lang/String;

    const/4 v0, 0x0

    .line 65
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbationState:Z

    const/4 v1, 0x2

    .line 69
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayerState:I

    const/4 v2, 0x1

    .line 71
    iput v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->MP_STATE_PLAYING:I

    .line 72
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->MP_STATE_PAUSING:I

    const/4 v1, 0x3

    .line 73
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->MP_STATE_PREPARING:I

    .line 82
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isSomeChanges:Z

    .line 89
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isCanceled:Z

    .line 433
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$3;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->currentAudioPositionMP:Ljava/lang/Runnable;

    .line 550
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$6;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$6;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onCompletionWithTimerListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 672
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$7;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 1060
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$12;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onPlayPauseClickListener:Landroid/view/View$OnClickListener;

    .line 1117
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$13;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$13;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onStopClickListener:Landroid/view/View$OnClickListener;

    .line 1140
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$14;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onBackClickListener:Landroid/view/View$OnClickListener;

    .line 1168
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$15;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onNextClickListener:Landroid/view/View$OnClickListener;

    const/16 v0, -0x2328

    .line 1674
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rever:I

    .line 92
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    .line 93
    move-object v0, p1

    check-cast v0, Ling/galgaev/quran/Q_VisualAya;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    const-string v0, "myLogs"

    const-string v1, "\u0421\u043e\u0437\u0434\u0430\u043b\u0438 \u041f\u041b\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0420"

    .line 95
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 96
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    .line 97
    iput p3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    .line 98
    iput-object p4, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->kol_ayatov:[I

    .line 99
    iput-object p5, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mContentScrollView:Ling/galgaev/quran/Q_VisualAya$Content;

    .line 100
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->sPrefLoad()V

    .line 102
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->layouts()V

    .line 103
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->Bottoms()V

    .line 106
    invoke-static {p1}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    sput-object p2, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->vaiQURANdir:Ljava/lang/String;

    .line 107
    new-instance p2, Ling/galgaev/quran/download/MyFileChecker;

    invoke-direct {p2, p1}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    .line 109
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0334a9

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chteci_DB_names:[Ljava/lang/String;

    .line 110
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    const/4 p1, -0x1

    .line 113
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->stopLastAyaRolik:I

    return-void
.end method

.method private Bottoms()V
    .locals 2

    .line 1008
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901eb

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->btStop:Landroid/widget/ImageView;

    .line 1009
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901de

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->btNext:Landroid/widget/ImageView;

    .line 1010
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901d4

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->btBack:Landroid/widget/ImageView;

    .line 1011
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901e8

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->btSettings:Landroid/widget/ImageView;

    .line 1013
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901e0

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->btPlayPause:Landroid/widget/ImageView;

    .line 1016
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->btPlayPause:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onPlayPauseClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1017
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->btStop:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onStopClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1018
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->btNext:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onNextClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1019
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->btBack:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onBackClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1020
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->btSettings:Landroid/widget/ImageView;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original$9;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$9;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1031
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f090315

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 1033
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original$10;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$10;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->startFirstPlay()V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I
    .locals 0

    .line 43
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    return p0
.end method

.method static synthetic access$1000(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Z
    .locals 0

    .line 43
    iget-boolean p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isRootClassDestroyed:Z

    return p0
.end method

.method static synthetic access$102(Ling/galgaev/quran/common/PlayQuran_Visual_Original;I)I
    .locals 0

    .line 43
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    return p1
.end method

.method static synthetic access$108(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I
    .locals 2

    .line 43
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    return v0
.end method

.method static synthetic access$110(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I
    .locals 2

    .line 43
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    add-int/lit8 v1, v0, -0x1

    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    return v0
.end method

.method static synthetic access$1100(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->set_1_Aya()V

    return-void
.end method

.method static synthetic access$1200(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->playNOW()V

    return-void
.end method

.method static synthetic access$1300(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->state_PAUSE()V

    return-void
.end method

.method static synthetic access$1400(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->state_PLAY()V

    return-void
.end method

.method static synthetic access$1500(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I
    .locals 0

    .line 43
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayerState:I

    return p0
.end method

.method static synthetic access$1600(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->killTimer()V

    return-void
.end method

.method static synthetic access$1700(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->changeTimePosiotionMP()V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Z
    .locals 0

    .line 43
    iget-boolean p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isCanceled:Z

    return p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Landroid/content/Context;
    .locals 0

    .line 43
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->lets_GO()V

    return-void
.end method

.method static synthetic access$500(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I
    .locals 0

    .line 43
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->stopLastAyaRolik:I

    return p0
.end method

.method static synthetic access$600(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Z
    .locals 0

    .line 43
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->niceReadQuranMPend()Z

    move-result p0

    return p0
.end method

.method static synthetic access$700(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)I
    .locals 0

    .line 43
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    return p0
.end method

.method static synthetic access$800(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V
    .locals 0

    .line 43
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootVisualPositon()V

    return-void
.end method

.method static synthetic access$900(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)Landroid/media/MediaPlayer$OnCompletionListener;
    .locals 0

    .line 43
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onCompletionWithTimerListener:Landroid/media/MediaPlayer$OnCompletionListener;

    return-object p0
.end method

.method private changeTimePosiotionMP()V
    .locals 3

    .line 565
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootVisualPositon()V

    .line 569
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->currentAudioPositionMP:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 572
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 573
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timingList:Ljava/util/List;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 574
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 575
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->state_PLAY()V

    goto :goto_0

    .line 577
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->startFirstPlay()V

    :goto_0
    return-void
.end method

.method private checkFile(Ljava/io/File;I)Z
    .locals 5

    .line 773
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    invoke-direct {p0, v2, p2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/download/MyFileChecker;->checkHashFile(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 775
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    invoke-direct {p0, v1, p2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, " \u0424\u0410\u0419\u041b\u0418 \u0411\u0418\u0422\u042b\u0419 - \u0440\u0430\u0437\u043c\u0435\u0440 \u0444\u0430\u0439\u043b\u0430 "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/io/File;->length()J

    move-result-wide p1

    invoke-virtual {v0, p1, p2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "myLogs"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1

    :cond_0
    const/4 p1, 0x1

    return p1
.end method

.method private chtecKorana_DIR()V
    .locals 3

    .line 1449
    new-instance v0, Ljava/io/File;

    sget-object v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->vaiQURANdir:Ljava/lang/String;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chtecKorana_adr:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 1451
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1452
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-void
.end method

.method private closeTimingDB()V
    .locals 1

    .line 1270
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timeDB:Ling/galgaev/quran/database/DB_Timings;

    if-eqz v0, :cond_0

    .line 1271
    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Timings;->close()V

    :cond_0
    return-void
.end method

.method private fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;
    .locals 7

    const/4 v0, -0x1

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-ne p2, v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    and-int/2addr v0, v3

    .line 791
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 794
    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    .line 795
    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "connectivity"

    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/ConnectivityManager;

    .line 796
    invoke-virtual {v3}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v3

    const/4 v4, 0x0

    if-eqz v3, :cond_3

    .line 799
    invoke-virtual {v3}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 804
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0417\u0430\u043f\u0443\u0441\u043a\u0430\u044e AsyncTask \u0434\u043b\u044f \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f "

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "myLogs"

    invoke-static {v4, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 807
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-nez v0, :cond_2

    .line 811
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->generateURL(II)Ljava/lang/String;

    move-result-object v0

    .line 814
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chtecKorana_DIR()V

    .line 816
    new-instance v3, Ling/galgaev/quran/download/DownloadInetFile;

    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v6, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-direct {v3, v4, p1, p2}, Ling/galgaev/quran/download/DownloadInetFile;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V

    iput-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    goto :goto_2

    .line 820
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chteci_DB_names:[Ljava/lang/String;

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->indxChtec:I

    aget-object p2, p2, v0

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".zip"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 823
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->DB_URL_BEGIN:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 825
    new-instance p2, Ling/galgaev/quran/download/DownloadInetFile;

    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chtecKorana_adr:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "/"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v4

    invoke-direct {p2, v3, p1, v4}, Ling/galgaev/quran/download/DownloadInetFile;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V

    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    .line 828
    :goto_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    new-array p2, v1, [Ljava/lang/String;

    aput-object v0, p2, v2

    invoke-virtual {p1, p2}, Ling/galgaev/quran/download/DownloadInetFile;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    .line 831
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    return-object p1

    .line 837
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_4

    .line 838
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0410\u044f\u0442 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " (\u0447\u0442\u0435\u0446 ... ) \u043d\u0435\u0442 \u043d\u0430 SD\n\u0438 \u043d\u0435\u0442 \u0418\u043d\u0442\u0435\u0440\u043d\u0435\u0442\u0430 (\u0441\u043a\u0430\u0447\u0430\u0442\u044c)"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_4
    const-string p1, "\u041d\u0435 \u043c\u043e\u0433\u0443 \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0438\u043d\u0442\u0435\u0440\u0432\u0430\u043b\u044b, \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0418\u043d\u0442\u0435\u0440\u043d\u0435\u0442"

    .line 843
    :goto_3
    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    check-cast p2, Landroid/app/Activity;

    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$8;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$8;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-object v4
.end method

.method private fileExist(I)Z
    .locals 4

    .line 752
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    invoke-direct {p0, v2, p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 756
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 758
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    invoke-direct {p0, v3, p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    return v2

    .line 762
    :cond_0
    invoke-direct {p0, v0, p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->checkFile(Ljava/io/File;I)Z

    move-result p1

    if-nez p1, :cond_1

    return v2

    :cond_1
    const-string p1, "myLogs"

    const-string v0, "\u041a\u0430\u0447\u0430\u0442\u044c \u043d\u0435 \u0431\u0443\u0434\u0435\u043c, \u0444\u0430\u0439\u043b \u0435\u0441\u0442\u044c \u043d\u0430 SD"

    .line 766
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method private generateURL(II)Ljava/lang/String;
    .locals 2

    .line 988
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    if-eqz v0, :cond_0

    const-string v0, "https://download.quranicaudio.com/quran/"

    goto :goto_0

    :cond_0
    const-string v0, "https://www.quran.ink/oaz/aya/"

    .line 989
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getChtecIndex(Ljava/lang/String;)I
    .locals 5

    .line 118
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    if-eqz v0, :cond_0

    .line 119
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0334b2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chteci_values:[Ljava/lang/String;

    goto :goto_0

    .line 121
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0334b1

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chteci_values:[Ljava/lang/String;

    .line 123
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0334ad

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chteci_random:[Ljava/lang/String;

    .line 127
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chteci_values:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1
    if-ge v2, v1, :cond_2

    aget-object v4, v0, v2

    .line 128
    invoke-virtual {v4, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_2

    :cond_1
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    :cond_2
    :goto_2
    return v3
.end method

.method private killTimer()V
    .locals 2

    .line 1260
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->firsTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 1262
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 1263
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->firsTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    const/4 v0, 0x0

    .line 1264
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->firsTimer:Ljava/util/Timer;

    const-string v0, "myLogs"

    const-string v1, "\u0422\u0430\u0439\u043c\u0435\u0440 \u0435\u0441\u0442\u044c - \u043e\u0431\u043d\u0443\u043b\u044f\u0435\u043c"

    .line 1265
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private layouts()V
    .locals 2

    .line 999
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901a0

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->player_panel:Landroid/widget/LinearLayout;

    .line 1001
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->player_panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method private lets_GO()V
    .locals 4

    .line 409
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isCanceled:Z

    if-eqz v0, :cond_0

    return-void

    .line 412
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 414
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timingList:Ljava/util/List;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 416
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 418
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->state_PLAY()V

    .line 420
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootVisualPositon()V

    .line 424
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->stopLastAyaRolik:I

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    if-ne v0, v1, :cond_1

    .line 425
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-direct {p0, v0, v3}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbationIn_Aya_END(Landroid/media/MediaPlayer;Z)V

    .line 428
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->currentAudioPositionMP:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private makeTimerList()V
    .locals 8

    .line 262
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chtecKorana_adr:Ljava/lang/String;

    const-string v1, "haidan"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 263
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timingList:Ljava/util/List;

    .line 264
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0338e0

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    const/4 v1, 0x0

    .line 265
    :goto_0
    array-length v2, v0

    if-ge v1, v2, :cond_0

    .line 266
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timingList:Ljava/util/List;

    aget v3, v0, v1

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 268
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->playSURA()V

    return-void

    .line 273
    :cond_1
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chtecKorana_adr:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->dbPathMaker(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 274
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_2

    .line 277
    new-instance v0, Ling/galgaev/quran/database/DB_Timings;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Ling/galgaev/quran/database/DB_Timings;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timeDB:Ling/galgaev/quran/database/DB_Timings;

    .line 278
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timeDB:Ling/galgaev/quran/database/DB_Timings;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chtecKorana_adr:Ljava/lang/String;

    invoke-virtual {p0, v1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->dbPathMaker(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/database/DB_Timings;->open(Ljava/lang/String;)V

    .line 279
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timeDB:Ling/galgaev/quran/database/DB_Timings;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    invoke-virtual {v0, v1}, Ling/galgaev/quran/database/DB_Timings;->getTimingArray(I)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timingList:Ljava/util/List;

    .line 281
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->playSURA()V

    goto :goto_1

    :cond_2
    const/4 v0, -0x1

    .line 286
    invoke-direct {p0, v0, v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    move-result-object v0

    if-eqz v0, :cond_3

    .line 291
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->killTimer()V

    .line 295
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->firsTimer:Ljava/util/Timer;

    .line 296
    new-instance v3, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->firsTimer:Ljava/util/Timer;

    invoke-direct {v3, p0, v1, v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;)V

    .line 299
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->firsTimer:Ljava/util/Timer;

    const-wide/16 v4, 0x3e8

    const-wide/16 v6, 0x1f4

    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    :cond_3
    :goto_1
    return-void
.end method

.method private make_mp3_adress(II)Ljava/lang/String;
    .locals 8

    const/4 v0, 0x1

    const/4 v1, 0x0

    const/16 v2, 0x9

    if-le p1, v2, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    const/16 v4, 0x63

    if-gt p1, v4, :cond_1

    const/4 v5, 0x1

    goto :goto_1

    :cond_1
    const/4 v5, 0x0

    :goto_1
    and-int/2addr v3, v5

    const-string v5, "00"

    const-string v6, "0"

    const/4 v7, 0x0

    if-eqz v3, :cond_2

    .line 958
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_2
    if-gt p1, v2, :cond_3

    .line 960
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    if-le p1, v4, :cond_4

    .line 962
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_4
    move-object p1, v7

    .line 966
    :goto_2
    iget-boolean v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    if-eqz v3, :cond_5

    const-string v7, ""

    goto :goto_5

    :cond_5
    if-le p2, v2, :cond_6

    const/4 v3, 0x1

    goto :goto_3

    :cond_6
    const/4 v3, 0x0

    :goto_3
    if-gt p2, v4, :cond_7

    goto :goto_4

    :cond_7
    const/4 v0, 0x0

    :goto_4
    and-int/2addr v0, v3

    if-eqz v0, :cond_8

    .line 973
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_8
    if-le p2, v4, :cond_9

    .line 975
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_9
    if-gt p2, v2, :cond_a

    .line 978
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 983
    :cond_a
    :goto_5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chtecKorana_adr:Ljava/lang/String;

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".mp3"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private niceReadQuranMPend()Z
    .locals 5

    .line 503
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "niceReadQuranClip stop stopLastAyaRolik = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->stopLastAyaRolik:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " posAya = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 506
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->stopLastAyaRolik:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    if-ne v0, v2, :cond_0

    .line 507
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbationIn_Aya_END(Landroid/media/MediaPlayer;Z)V

    .line 509
    :cond_0
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->stopLastAyaRolik:I

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    if-ne v0, v2, :cond_1

    .line 513
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 514
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    .line 516
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    new-instance v2, Ling/galgaev/quran/common/PlayQuran_Visual_Original$4;

    invoke-direct {v2, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$4;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    const-wide/16 v3, 0x1db0

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 529
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    new-instance v2, Ling/galgaev/quran/common/PlayQuran_Visual_Original$5;

    invoke-direct {v2, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$5;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    const-wide/16 v3, 0x11f8

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private playAYA()V
    .locals 6

    .line 584
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "********-\u041e\u0434\u0438\u043d \u0430\u044f\u0442 Play "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    invoke-virtual {p0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ayaMakeUri(II)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 589
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    const-string v0, "\u041f\u0440\u0438\u0433\u043e\u0442\u043e\u0432\u0438\u043b \u0410\u044f\u0442 \u043d\u0430 \u043c\u0435\u0441\u0442\u0435 Play"

    .line 590
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 591
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 592
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 593
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    iget v5, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    invoke-virtual {p0, v4, v5}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ayaMakeUri(II)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 597
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbationState:Z

    if-eqz v0, :cond_0

    .line 598
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-boolean v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbationState:Z

    invoke-direct {p0, v0, v3}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbPreset(Landroid/media/MediaPlayer;Z)V

    .line 600
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 601
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    goto :goto_0

    :cond_1
    const-string v0, "\u0424\u0430\u0439\u043b \u0417\u0430\u0433\u043e\u0442\u043e\u0432\u043a\u0430 Play"

    .line 603
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 606
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbationState:Z

    if-eqz v0, :cond_2

    .line 607
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    iget-boolean v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbationState:Z

    invoke-direct {p0, v0, v3}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbPreset(Landroid/media/MediaPlayer;Z)V

    .line 609
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 610
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 611
    iput-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 619
    :goto_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootVisualPositon()V

    .line 621
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->state_PLAY()V

    .line 625
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->Dynamic_chtec:Z

    if-eqz v0, :cond_3

    .line 626
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 627
    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chteci_random:[Ljava/lang/String;

    array-length v3, v3

    invoke-virtual {v0, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 628
    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chteci_random:[Ljava/lang/String;

    aget-object v0, v3, v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chtecKorana_adr:Ljava/lang/String;

    .line 632
    :cond_3
    iput-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

    .line 635
    iput-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 638
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    add-int/lit8 v0, v0, 0x1

    .line 641
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->kol_ayatov:[I

    iget v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    add-int/lit8 v3, v3, -0x1

    aget v2, v2, v3

    if-gt v0, v2, :cond_5

    .line 643
    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->fileExist(I)Z

    move-result v2

    if-nez v2, :cond_4

    .line 644
    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    invoke-direct {p0, v2, v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

    goto :goto_1

    .line 648
    :cond_4
    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    invoke-direct {p0, v2, v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->prepareNextAyaFile(II)V

    .line 653
    :cond_5
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const-string v0, "---IO Error occured"

    .line 665
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :catch_1
    const-string v0, "Media Player is not in correct state"

    .line 662
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :catch_2
    const-string v0, "URI cannot be accessed, permissed needed"

    .line 659
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :catch_3
    const-string v0, "You might not set the URI correctly!"

    .line 656
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 668
    :goto_2
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->releaseOldMP()V

    return-void
.end method

.method private playNOW()V
    .locals 2

    .line 248
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timingList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 249
    invoke-interface {v0}, Ljava/util/List;->clear()V

    :cond_0
    const-string v0, "myLogs"

    const-string v1, " playNOW() \u043b\u043e\u0433\u0438\u043a\u0430: \"\u0424\u0430\u0439\u043b\u044b\" \u0438\u043b\u0438 \u0422\u0430\u0439\u043c\u0438\u043d\u0433\u0438 Play"

    .line 253
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 254
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    if-eqz v0, :cond_1

    .line 255
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->makeTimerList()V

    goto :goto_0

    .line 257
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->playAYA()V

    :goto_0
    return-void
.end method

.method private playSURA()V
    .locals 5

    const-string v0, "myLogs"

    :try_start_0
    const-string v1, "playSURA() \u0413\u041e\u0422\u041e\u0412\u0418\u041c \u0412\u0441\u044e \u0421\u0423\u0420\u0423 \u043d\u0430 \u043c\u0435\u0441\u0442\u0435 Play"

    .line 320
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 321
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 322
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 323
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    iget v3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    invoke-virtual {p0, v3, v4}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ayaMakeUri(II)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 326
    iget-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbationState:Z

    if-eqz v1, :cond_0

    .line 327
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-boolean v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbationState:Z

    invoke-direct {p0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbPreset(Landroid/media/MediaPlayer;Z)V

    .line 329
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepare()V

    .line 330
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 332
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;

    invoke-direct {v2, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$2;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 379
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v1, "---IO Error occured"

    .line 400
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    const-string v1, "Media Player is not in correct state"

    .line 397
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_2
    const-string v1, "URI cannot be accessed, permissed needed"

    .line 394
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_3
    const-string v1, "You might not set the URI correctly!"

    .line 391
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private prepareNextAyaFile(II)V
    .locals 2

    .line 731
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 732
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 735
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ayaMakeUri(II)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 736
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 744
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 742
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception p1

    .line 740
    invoke-virtual {p1}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_0

    :catch_3
    move-exception p1

    .line 738
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private reverbEnviron(Landroid/media/MediaPlayer;)V
    .locals 4

    .line 1532
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0

    .line 1534
    new-instance v1, Landroid/media/audiofx/EnvironmentalReverb;

    const/4 v2, 0x1

    invoke-direct {v1, v2, v0}, Landroid/media/audiofx/EnvironmentalReverb;-><init>(II)V

    const/16 v0, 0x3e8

    .line 1535
    invoke-virtual {v1, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayHFRatio(S)V

    const/16 v3, 0x2710

    .line 1536
    invoke-virtual {v1, v3}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayTime(I)V

    .line 1537
    invoke-virtual {v1, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setDensity(S)V

    .line 1538
    invoke-virtual {v1, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setDiffusion(S)V

    .line 1539
    invoke-virtual {v1, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbLevel(S)V

    const/16 v0, 0x64

    .line 1540
    invoke-virtual {v1, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbDelay(I)V

    .line 1541
    invoke-virtual {v1, v2}, Landroid/media/audiofx/EnvironmentalReverb;->setEnabled(Z)I

    .line 1542
    invoke-virtual {p0, v1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbStat(Landroid/media/audiofx/EnvironmentalReverb;)V

    .line 1543
    invoke-virtual {v1}, Landroid/media/audiofx/EnvironmentalReverb;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->attachAuxEffect(I)V

    return-void
.end method

.method private reverbPreset(Landroid/media/MediaPlayer;Z)V
    .locals 3

    .line 1503
    new-instance v0, Landroid/media/audiofx/EnvironmentalReverb;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1}, Landroid/media/audiofx/EnvironmentalReverb;-><init>(II)V

    const/16 v1, 0x7d0

    .line 1513
    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayHFRatio(S)V

    const/16 v1, 0x4e20

    .line 1514
    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayTime(I)V

    const/16 v1, 0x3e8

    .line 1515
    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDensity(S)V

    const/16 v1, -0x3e8

    .line 1516
    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setRoomLevel(S)V

    const/16 v1, 0x64

    .line 1517
    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDiffusion(S)V

    const/16 v2, -0x1194

    .line 1518
    invoke-virtual {v0, v2}, Landroid/media/audiofx/EnvironmentalReverb;->setReflectionsLevel(S)V

    const/16 v2, 0x12c

    .line 1519
    invoke-virtual {v0, v2}, Landroid/media/audiofx/EnvironmentalReverb;->setReflectionsDelay(I)V

    const/16 v2, -0x1388

    .line 1520
    invoke-virtual {v0, v2}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbLevel(S)V

    .line 1521
    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbDelay(I)V

    .line 1523
    invoke-virtual {v0, p2}, Landroid/media/audiofx/EnvironmentalReverb;->setEnabled(Z)I

    .line 1524
    invoke-virtual {v0}, Landroid/media/audiofx/EnvironmentalReverb;->getId()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->attachAuxEffect(I)V

    const/high16 p2, 0x3f800000    # 1.0f

    .line 1525
    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    return-void
.end method

.method private reverbationIn_Aya_END(Landroid/media/MediaPlayer;Z)V
    .locals 2

    .line 1610
    new-instance p2, Landroid/media/audiofx/EnvironmentalReverb;

    const/4 v0, 0x0

    invoke-direct {p2, v0, v0}, Landroid/media/audiofx/EnvironmentalReverb;-><init>(II)V

    const/16 v1, 0x7d0

    .line 1656
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayHFRatio(S)V

    const/16 v1, 0x4e20

    .line 1657
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayTime(I)V

    const/16 v1, 0x3e8

    .line 1658
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDensity(S)V

    .line 1659
    invoke-virtual {p2, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setRoomLevel(S)V

    .line 1660
    invoke-virtual {p2, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setDiffusion(S)V

    const/16 v1, -0x2328

    .line 1663
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbLevel(S)V

    const/16 v1, 0x64

    .line 1664
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbDelay(I)V

    .line 1666
    invoke-virtual {p2, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setEnabled(Z)I

    .line 1667
    invoke-virtual {p2}, Landroid/media/audiofx/EnvironmentalReverb;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->attachAuxEffect(I)V

    const v0, 0x3f19999a    # 0.6f

    .line 1668
    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    .line 1670
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverChangeInEndRealTime(Landroid/media/MediaPlayer;Landroid/media/audiofx/EnvironmentalReverb;)V

    return-void
.end method

.method private rootVisualPositon()V
    .locals 2

    .line 1402
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    if-lez v0, :cond_0

    .line 1403
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/Q_VisualAya;->newAyaPlayer(I)V

    goto :goto_0

    .line 1405
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_VisualAya;->newAyaPlayer(I)V

    :goto_0
    return-void
.end method

.method private set_1_Aya()V
    .locals 2

    const/4 v0, 0x1

    .line 1196
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    .line 1199
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original$16;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$16;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 1209
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya;->playerEnd()V

    return-void
.end method

.method private startFirstPlay()V
    .locals 8

    const-string v0, "myLogs"

    const-string v1, "---\u041f\u0415\u0420\u0412\u042b\u0419 \u043f\u0443\u0441\u043a \u041f\u0420\u041e\u0418\u0413\u0420\u042b\u0412\u0410\u0422\u0415\u041b\u042f"

    .line 188
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 191
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 192
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 193
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 194
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 198
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->state_PREPARING()V

    .line 205
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->fileExist(I)Z

    move-result v0

    if-nez v0, :cond_1

    .line 207
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    move-result-object v0

    if-eqz v0, :cond_2

    .line 212
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->killTimer()V

    .line 216
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->firsTimer:Ljava/util/Timer;

    .line 217
    new-instance v3, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->firsTimer:Ljava/util/Timer;

    invoke-direct {v3, p0, v1, v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$MyTimerTask;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;)V

    .line 221
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->firsTimer:Ljava/util/Timer;

    const-wide/16 v4, 0x3e8

    const-wide/16 v6, 0x1f4

    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_0

    .line 227
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->playNOW()V

    :cond_2
    :goto_0
    return-void
.end method

.method private state_PAUSE()V
    .locals 2

    .line 1222
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->btPlayPause:Landroid/widget/ImageView;

    const v1, 0x1080024

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x2

    .line 1223
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayerState:I

    return-void
.end method

.method private state_PLAY()V
    .locals 2

    .line 1216
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->btPlayPause:Landroid/widget/ImageView;

    const v1, 0x1080023

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x1

    .line 1217
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayerState:I

    return-void
.end method

.method private state_PREPARING()V
    .locals 1

    .line 1227
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->state_PLAY()V

    const/4 v0, 0x3

    .line 1230
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayerState:I

    return-void
.end method

.method private stopDownloadTask()V
    .locals 2

    .line 1135
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 1136
    invoke-virtual {v0, v1}, Ling/galgaev/quran/download/DownloadInetFile;->cancel(Z)Z

    :cond_0
    return-void
.end method


# virtual methods
.method ayaMakeUri(II)Landroid/net/Uri;
    .locals 2

    .line 945
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 946
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 947
    invoke-static {p2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method dbPathMaker(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 236
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chteci_DB_names:[Ljava/lang/String;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->indxChtec:I

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".db"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 237
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0410\u0434\u0440\u0435\u0441 \u0431\u0430\u0437\u044b \u0414\u0430\u043d\u043d\u044b\u0445 - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method public destroyPlayer()V
    .locals 3

    const/4 v0, 0x1

    .line 1309
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isCanceled:Z

    const-string v1, "myLogs"

    const-string v2, "* destroyPlayer "

    .line 1312
    invoke-static {v1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1314
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->state_PAUSE()V

    .line 1316
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->killTimer()V

    .line 1318
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->releaseMP()V

    .line 1319
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->releaseOldMP()V

    const/4 v1, 0x0

    .line 1322
    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    .line 1323
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isRootClassDestroyed:Z

    .line 1325
    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    .line 1326
    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rootClass:Ling/galgaev/quran/Q_VisualAya;

    return-void
.end method

.method public getAyaCurrentPos()I
    .locals 3

    .line 1368
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mpIsPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1371
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    if-eqz v0, :cond_0

    .line 1373
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timingList:Ljava/util/List;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v0, v1

    return v0

    .line 1377
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    return v0

    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method public getAyaUri()Landroid/net/Uri;
    .locals 2

    .line 936
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->fileExist(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 938
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ayaMakeUri(II)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDurationAya()I
    .locals 3

    .line 1359
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    if-eqz v0, :cond_0

    .line 1361
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timingList:Ljava/util/List;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->timingList:Ljava/util/List;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v0, v1

    return v0

    .line 1363
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    return v0
.end method

.method public getImyaChteca()Ljava/lang/String;
    .locals 2

    .line 859
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    if-eqz v1, :cond_0

    const v1, 0x7f0334ae

    goto :goto_0

    :cond_0
    const v1, 0x7f0334af

    :goto_0
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 861
    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->indxChtec:I

    aget-object v0, v0, v1

    return-object v0
.end method

.method public getPlayingAya()I
    .locals 1

    .line 1417
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public getReverbation()Z
    .locals 1

    .line 1458
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbationState:Z

    return v0
.end method

.method public mpIsPausing()Z
    .locals 1

    .line 1392
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 1393
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public mpIsPlaying()Z
    .locals 1

    .line 1384
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 1385
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public releaseMP()V
    .locals 1

    .line 1277
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->closeTimingDB()V

    .line 1278
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->stopHandler()V

    .line 1280
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 1283
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 1284
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 1285
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1287
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public releaseOldMP()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "--- \u0417\u0430\u0442\u0438\u0440\u0430\u0435\u043c \u041f\u0440\u0435\u0434\u0435\u0434\u0443\u0449\u0438\u0439 \u0430\u044f\u0442 \u041f\u0435\u0440\u0435\u0434 \u043d\u043e\u0432\u044b\u043c"

    .line 1295
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1296
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayerToRelease:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 1299
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 1300
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayerToRelease:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 1301
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayerToRelease:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1303
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public resumePlayer(Landroid/content/Context;II)V
    .locals 3

    const-string v0, "myLogs"

    const-string v1, "* resumePlayer "

    .line 1331
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1332
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    const/4 v0, 0x1

    .line 1336
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isSomeChanges:Z

    .line 1342
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    .line 1345
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mpIsPlaying()Z

    move-result v1

    if-eqz v1, :cond_0

    add-int/lit8 v1, p3, -0x1

    .line 1346
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    .line 1347
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0421\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u0435 \u0410\u0443\u0434\u0438\u043e - \u0421\u0443\u0440\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " \u0430\u044f\u0442 "

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    .line 1348
    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 1350
    :cond_0
    iput p3, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    :goto_0
    return-void
.end method

.method public declared-synchronized reverChangeInEndRealTime(Landroid/media/MediaPlayer;Landroid/media/audiofx/EnvironmentalReverb;)V
    .locals 1

    monitor-enter p0

    const/16 p1, -0x1f40

    .line 1680
    :try_start_0
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->rever:I

    .line 1682
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;

    invoke-direct {v0, p0, p2}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$17;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;Landroid/media/audiofx/EnvironmentalReverb;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->softReverbOutThread:Ljava/lang/Thread;

    .line 1739
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->softReverbOutThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1741
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public reverbStat(Landroid/media/audiofx/EnvironmentalReverb;)V
    .locals 11

    .line 1574
    invoke-virtual {p1}, Landroid/media/audiofx/EnvironmentalReverb;->getDecayHFRatio()S

    move-result v0

    .line 1575
    invoke-virtual {p1}, Landroid/media/audiofx/EnvironmentalReverb;->getDecayTime()I

    move-result v1

    .line 1576
    invoke-virtual {p1}, Landroid/media/audiofx/EnvironmentalReverb;->getDensity()S

    move-result v2

    .line 1577
    invoke-virtual {p1}, Landroid/media/audiofx/EnvironmentalReverb;->getDiffusion()S

    move-result v3

    .line 1578
    invoke-virtual {p1}, Landroid/media/audiofx/EnvironmentalReverb;->getReflectionsDelay()I

    move-result v4

    .line 1579
    invoke-virtual {p1}, Landroid/media/audiofx/EnvironmentalReverb;->getReflectionsLevel()S

    move-result v5

    .line 1580
    invoke-virtual {p1}, Landroid/media/audiofx/EnvironmentalReverb;->getReverbDelay()I

    move-result v6

    .line 1581
    invoke-virtual {p1}, Landroid/media/audiofx/EnvironmentalReverb;->getReverbLevel()S

    move-result v7

    .line 1582
    invoke-virtual {p1}, Landroid/media/audiofx/EnvironmentalReverb;->getRoomHFLevel()S

    move-result v8

    .line 1583
    invoke-virtual {p1}, Landroid/media/audiofx/EnvironmentalReverb;->getRoomLevel()S

    move-result p1

    const/16 v9, 0xa

    new-array v9, v9, [Ljava/lang/Object;

    .line 1587
    invoke-static {v0}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    const/4 v10, 0x0

    aput-object v0, v9, v10

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    aput-object v0, v9, v1

    invoke-static {v2}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    const/4 v1, 0x2

    aput-object v0, v9, v1

    invoke-static {v3}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    const/4 v1, 0x3

    aput-object v0, v9, v1

    .line 1588
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x4

    aput-object v0, v9, v1

    invoke-static {v5}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    const/4 v1, 0x5

    aput-object v0, v9, v1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x6

    aput-object v0, v9, v1

    .line 1589
    invoke-static {v7}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    const/4 v1, 0x7

    aput-object v0, v9, v1

    invoke-static {v8}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object v0

    const/16 v1, 0x8

    aput-object v0, v9, v1

    invoke-static {p1}, Ljava/lang/Short;->valueOf(S)Ljava/lang/Short;

    move-result-object p1

    const/16 v0, 0x9

    aput-object p1, v9, v0

    const-string p1, "decay hf ratio: %s, decay time: %s, density: %s, diffusion: %s, reflections delay: %s, reflections level: %s, reverb delay: %s, reverb level: %s, room hf level: %s, room level: %s"

    .line 1585
    invoke-static {p1, v9}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "prototype_reverbStat"

    .line 1584
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public sPrefLoad()V
    .locals 5

    const-string v0, "myLogs"

    const-string v1, "-- sPrefLoad "

    .line 1422
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1423
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "pref_Quran_Visual"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->sPref:Landroid/content/SharedPreferences;

    .line 1425
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Bez_intervalnoe_chtenie"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    .line 1428
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    const/16 v2, 0x11

    if-eqz v0, :cond_0

    .line 1430
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "SelectedChtecBezintrvl"

    const-string v4, "nasser_bin_ali_alqatami"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chtecKorana_adr:Ljava/lang/String;

    .line 1431
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Indx_Chtec_Bezintrvl"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->indxChtec:I

    .line 1432
    iput-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->Dynamic_chtec:Z

    goto :goto_0

    .line 1436
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "SelectedChtecInterval"

    const-string v4, "Alafasy_128kbps"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->chtecKorana_adr:Ljava/lang/String;

    .line 1437
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Indx_Chtec_Interval"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->indxChtec:I

    .line 1438
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Dynamic_chtec"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->Dynamic_chtec:Z

    .line 1442
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "Sledovat_chtec"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->Sledovat_chtec:Z

    return-void
.end method

.method public setNewPOSITION(II)V
    .locals 0

    .line 1236
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posSura:I

    .line 1237
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->posAya:I

    .line 1238
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->state_PAUSE()V

    .line 1245
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->killTimer()V

    .line 1247
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_1

    .line 1248
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1250
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->releaseMP()V

    .line 1251
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->startFirstPlay()V

    goto :goto_0

    .line 1253
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->releaseMP()V

    .line 1254
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->state_PAUSE()V

    :cond_1
    :goto_0
    return-void
.end method

.method public setReverbation(Z)V
    .locals 1

    .line 1464
    iput-boolean p1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbationState:Z

    .line 1465
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 1466
    invoke-direct {p0, v0, p1}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->reverbPreset(Landroid/media/MediaPlayer;Z)V

    :cond_0
    return-void
.end method

.method public someMPchanges()V
    .locals 1

    .line 1410
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->sPrefLoad()V

    const/4 v0, 0x1

    .line 1411
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->isSomeChanges:Z

    return-void
.end method

.method stopHandler()V
    .locals 2

    .line 495
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->bez_interval:Z

    if-eqz v0, :cond_0

    const-string v0, "myLogs"

    const-string v1, "stopHandler()"

    .line 497
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->h:Landroid/os/Handler;

    if-eqz v0, :cond_0

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->currentAudioPositionMP:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method waiting()V
    .locals 2

    .line 1051
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Visual_Original;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Visual_Original$11;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Visual_Original$11;-><init>(Ling/galgaev/quran/common/PlayQuran_Visual_Original;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
