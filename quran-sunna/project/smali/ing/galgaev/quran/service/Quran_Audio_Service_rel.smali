.class public Ling/galgaev/quran/service/Quran_Audio_Service_rel;
.super Landroidx/media/MediaBrowserServiceCompat;
.source "Quran_Audio_Service_rel.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;
.implements Ling/galgaev/quran/intrface/DownloadSteps;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/service/Quran_Audio_Service_rel$AudioUpdateIntent;,
        Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;,
        Ling/galgaev/quran/service/Quran_Audio_Service_rel$MySessionCallback;,
        Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyBinder;
    }
.end annotation


# static fields
.field static final ARRAY:Ljava/lang/String; = "array"

.field public static final AUDIO_NONE_CHOOSE:I = 0x0

.field public static final AUDIO_QURAN:I = 0x1

.field public static final AUDIO_TAFSIR:I = 0x3

.field public static final AUDIO_TRANSLATE:I = 0x2

.field public static final BROADCAST_ACTION:Ljava/lang/String; = "ing.galgaev.quran.service.Quran_Audio_Service_BROADCAST"

.field public static final BR_RESULT:Ljava/lang/String; = "result"

.field public static final BR_STATUS:Ljava/lang/String; = "status"

.field public static final BR_TXT_MESSAGE:Ljava/lang/String; = "message"

.field static final D0:Ljava/lang/String; = "0"

.field static final D00:Ljava/lang/String; = "00"

.field static DB_URL_BEGIN:Ljava/lang/String; = "http://android.quran.com/data/databases/audio//"

.field static final IN_DIR:Ljava/lang/String; = "/"

.field public static final LOADING_END:I = 0x2be

.field public static final LOADING_PROGRESS:I = 0x2bd

.field public static final LOADING_START:I = 0x2bc

.field static final LOG_TAG:Ljava/lang/String; = "myLogs"

.field static final MP3:Ljava/lang/String; = ".mp3"

.field public static final MP_CHANGE_POZ:I = 0x14

.field public static final MP_CURRENT_TEXT_VER:Ljava/lang/String; = "MP_TEXT_PLAYING"

.field public static final MP_NICE_READ_MODE:I = 0x1f4

.field public static final MP_PUSH_BACK:I = 0x5

.field public static final MP_PUSH_NEXT:I = 0x4

.field public static final MP_PUSH_PAUSE_PLAY:I = 0x7

.field public static final MP_PUSH_STOP:I = 0x6

.field public static final MP_ROLIK_CHTEC:Ljava/lang/String; = "nice_read_Chtec"

.field public static final MP_ROLIK_END_AYA:Ljava/lang/String; = "nice_read_aya_end"

.field public static final MP_SET_NEW_STATE:Ljava/lang/String; = "MP_NEW_STATE"

.field public static final MP_STATE_END:I = 0x9

.field public static final MP_STATE_PAUSING:I = 0x2

.field public static final MP_STATE_PLAYING:I = 0x1

.field public static final MP_STATE_PREPARING:I = 0x3

.field public static final MP_TURN_OFF:I = 0x65

.field public static final MP_TURN_ON_OR_NEWPOS:I = 0x64

.field public static final MP_UI_HIDE_PLAY_PANEL:I = 0xc

.field public static final MP_UI_NEXT_STEP:I = 0xb

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"

.field public static final PLAYER_ACTION:Ljava/lang/String; = "ing.galgaev.quran.service.Quran_Audio_Service"

.field private static final REQUEST_CODE_MAIN:I = 0x0

.field private static final REQUEST_CODE_PAUSE:I = 0x2

.field private static final REQUEST_CODE_PREVIOUS:I = 0x1

.field private static final REQUEST_CODE_RESUME:I = 0x5

.field private static final REQUEST_CODE_SKIP:I = 0x3

.field private static final REQUEST_CODE_STOP:I = 0x4

.field static vaiQURANdir:Ljava/lang/String;


# instance fields
.field final EVERY_SURA:Ljava/lang/String;

.field final NOTIFICATION_ID:I

.field final TIMING_ERROR_WRONG_INDX:I

.field final TIMING_SWITCH_FILE:I

.field final URL_OLD_TAFSIR:Ljava/lang/String;

.field final URL_TRANS_OLD_JUZE:Ljava/lang/String;

.field am:Landroid/media/AudioManager;

.field appContext:Landroid/content/Context;

.field private audioTextPlayer:I

.field audioThread:Ljava/lang/Thread;

.field bez_interval:Z

.field binder:Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyBinder;

.field private chek_first_request_to_different_audio:I

.field chetTimeShojdenii_NowPos_lastPos:I

.field chtecKorana_adr:Ljava/lang/String;

.field private chtecaNEmenyali:Z

.field private ctx:Landroid/content/Context;

.field currentAudioPositionMP:Ljava/lang/Runnable;

.field eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

.field eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

.field es:Ljava/util/concurrent/ExecutorService;

.field fileChecker:Ling/galgaev/quran/download/MyFileChecker;

.field firstDownload:Ling/galgaev/quran/download/DownloadInetFile;

.field handler:Landroid/os/Handler;

.field indx_Cthec:I

.field private intentBroadcast:Landroid/content/Intent;

.field intervalChanged:Z

.field private isAutoChtecIntervalMode:Z

.field private isFirtsSAWvolIn:Z

.field isFocusLoss:Z

.field private isGoToNextSura:Z

.field isLocalSwitchToSimpleMode:Z

.field private isNiceReadMode:Z

.field private isNotifError:Z

.field private isReverbBindSession:Z

.field private isReverbQuranALL:Z

.field private isReverbQuranEND:Z

.field private isReverbTranslate:Z

.field private isSAWvolumeIn:Z

.field private isSoftVolume_IN:Z

.field private isSomeChanged_bezInterval:Z

.field private isStarDynamChtech:Z

.field private isStopAudioPotok:Z

.field isToldBismillah:Z

.field private isWaitSeeking:Z

.field private isСanceledThreads:Z

.field kol_ayatov:[I

.field konst:Ling/galgaev/quran/common/PlayQuran_Constant;

.field lastBezIntervalQuranChtec:Ljava/lang/String;

.field lastJuzeNum:I

.field lastPlayPos:I

.field lastTafsirFileName:Ljava/lang/String;

.field private mEqualizer:Landroid/media/audiofx/Equalizer;

.field private mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

.field private mNoisyReceiver:Landroid/content/BroadcastReceiver;

.field private mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

.field private mNotificationColor:I

.field private mNotificationIcon:Landroid/graphics/Bitmap;

.field private mNotificationManager:Landroid/app/NotificationManager;

.field private mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

.field private mStateBuilder:Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

.field mediaPlayer:Landroid/media/MediaPlayer;

.field public mediaPlayerQURAN:Landroid/media/MediaPlayer;

.field private mediaPlayerState:I

.field public mediaPlayerTafsir:Landroid/media/MediaPlayer;

.field mediaPlayerToRelease:Landroid/media/MediaPlayer;

.field public mediaPlayerTranslate:Landroid/media/MediaPlayer;

.field mediaPrepareNextAya:Landroid/media/MediaPlayer;

.field nBuilder:Landroid/app/Notification;

.field nextIntent:Landroid/app/PendingIntent;

.field private onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field private onCompletionQuran:Landroid/media/MediaPlayer$OnCompletionListener;

.field private onCompletionWithTimerListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field pause_play_Intent:Landroid/app/PendingIntent;

.field pi:Landroid/app/PendingIntent;

.field play_Quran:Ljava/lang/Boolean;

.field play_Tafsir:Ljava/lang/Boolean;

.field play_Translate:Ljava/lang/Boolean;

.field playingNowPosInRun:I

.field private posAya:I

.field private posSura:I

.field predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

.field previousIntent:Landroid/app/PendingIntent;

.field rever:I

.field rusVirtualizer:Landroid/media/audiofx/Virtualizer;

.field private rvbFx_Decay:I

.field private rvbFx_Density:I

.field private rvbFx_Diffusion:I

.field private rvbFx_Filtr:I

.field private rvbFx_Room:I

.field private rvbFx_delay_reflect:I

.field private rvbFx_delay_reverb:I

.field private rvbFx_level:F

.field private rvbFx_lvl_reflect:I

.field private rvbFx_lvl_reverb:I

.field sPref:Landroid/content/SharedPreferences;

.field settingsIntent:Landroid/app/PendingIntent;

.field private skolkoTextovOdnogoLV_Proigrano:I

.field private skolkoTextovOdnogoLV_Proigrano_someChanged:I

.field softReverbOutThread:Ljava/lang/Thread;

.field soundVolume:F

.field stars:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field startId:I

.field stopIntent:Landroid/app/PendingIntent;

.field private stopLastAyaRolik:I

.field private sur_names_rus:[Ljava/lang/String;

.field tafVirtualizer:Landroid/media/audiofx/Virtualizer;

.field private tafsEqualizer:Landroid/media/audiofx/Equalizer;

.field private timeCorrection:I

.field timeDB:Ling/galgaev/quran/database/DB_Timings;

.field timerDownloading:Ljava/util/Timer;

.field timingList:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private transEqualizer:Landroid/media/audiofx/Equalizer;

.field virtualizerQuran:Landroid/media/audiofx/Virtualizer;

.field volUpper:Ljava/lang/Thread;

.field volumeIST_CURVE:F

.field volumeInSoftTime:Ljava/lang/Runnable;

.field private volumePerevod:F

.field private volumeQuran:F

.field private volumeTafsir:F

.field private whatPlayer:Ljava/lang/String;

.field zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 3

    .line 80
    invoke-direct {p0}, Landroidx/media/MediaBrowserServiceCompat;-><init>()V

    .line 82
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyBinder;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyBinder;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->binder:Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyBinder;

    const-string v0, "https://download.quranicaudio.com/quran/"

    .line 112
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->EVERY_SURA:Ljava/lang/String;

    const-string v0, "http://u10657ikd.ha002.t.justns.ru/mp3/quran/"

    .line 113
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->URL_TRANS_OLD_JUZE:Ljava/lang/String;

    const-string v0, "http://vgala.xyz/"

    .line 115
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->URL_OLD_TAFSIR:Ljava/lang/String;

    const/4 v0, 0x1

    .line 120
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecaNEmenyali:Z

    .line 124
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerState:I

    .line 160
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    .line 166
    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Translate:Ljava/lang/Boolean;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    .line 169
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chek_first_request_to_different_audio:I

    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timeCorrection:I

    .line 171
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    .line 190
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNotifError:Z

    .line 192
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNiceReadMode:Z

    .line 453
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$2;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNoisyReceiver:Landroid/content/BroadcastReceiver;

    .line 664
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isToldBismillah:Z

    .line 1113
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$6;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->currentAudioPositionMP:Ljava/lang/Runnable;

    .line 1255
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano:I

    .line 1256
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    .line 1724
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$8;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumeInSoftTime:Ljava/lang/Runnable;

    const/16 v0, -0xb

    .line 1786
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->TIMING_ERROR_WRONG_INDX:I

    const/4 v0, -0x5

    .line 1787
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->TIMING_SWITCH_FILE:I

    const/4 v0, -0x1

    .line 1896
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopLastAyaRolik:I

    .line 1936
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$11;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$11;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->onCompletionWithTimerListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 1954
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$12;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$12;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->onCompletionQuran:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 2086
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$13;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    const/16 v0, -0x2328

    .line 3635
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rever:I

    const/4 v0, 0x4

    .line 4045
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->NOTIFICATION_ID:I

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Landroid/content/Context;
    .locals 0

    .line 80
    iget-object p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$1000(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    return-void
.end method

.method static synthetic access$1100(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->state_PAUSE()V

    return-void
.end method

.method static synthetic access$1200(Ling/galgaev/quran/service/Quran_Audio_Service_rel;IZ)I
    .locals 0

    .line 80
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getAyaTime(IZ)I

    move-result p0

    return p0
.end method

.method static synthetic access$1300(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)I
    .locals 0

    .line 80
    iget p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timeCorrection:I

    return p0
.end method

.method static synthetic access$1400(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z
    .locals 0

    .line 80
    iget-boolean p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNiceReadMode:Z

    return p0
.end method

.method static synthetic access$1500(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z
    .locals 0

    .line 80
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->niceReadQuranMPend()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1600(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Landroid/media/MediaPlayer$OnCompletionListener;
    .locals 0

    .line 80
    iget-object p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->onCompletionWithTimerListener:Landroid/media/MediaPlayer$OnCompletionListener;

    return-object p0
.end method

.method static synthetic access$1700(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Landroid/media/MediaPlayer$OnCompletionListener;
    .locals 0

    .line 80
    iget-object p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->onCompletionQuran:Landroid/media/MediaPlayer$OnCompletionListener;

    return-object p0
.end method

.method static synthetic access$1800(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z
    .locals 0

    .line 80
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playNEXT()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1900(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z
    .locals 0

    .line 80
    iget-boolean p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isStopAudioPotok:Z

    return p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mpSetPause()V

    return-void
.end method

.method static synthetic access$2000(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)I
    .locals 0

    .line 80
    iget p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    return p0
.end method

.method static synthetic access$2100(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)F
    .locals 0

    .line 80
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getMaxVolume()F

    move-result p0

    return p0
.end method

.method static synthetic access$2200(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z
    .locals 0

    .line 80
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->nextStepCount()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2300(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startThreadWait_OneAya_End()V

    return-void
.end method

.method static synthetic access$2400(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z
    .locals 0

    .line 80
    iget-boolean p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecaNEmenyali:Z

    return p0
.end method

.method static synthetic access$2402(Ling/galgaev/quran/service/Quran_Audio_Service_rel;Z)Z
    .locals 0

    .line 80
    iput-boolean p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecaNEmenyali:Z

    return p1
.end method

.method static synthetic access$2500(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->state_PREPARING()V

    return-void
.end method

.method static synthetic access$300(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    return-void
.end method

.method static synthetic access$400(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)I
    .locals 0

    .line 80
    iget p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    return p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)I
    .locals 0

    .line 80
    iget p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    return p0
.end method

.method static synthetic access$502(Ling/galgaev/quran/service/Quran_Audio_Service_rel;I)I
    .locals 0

    .line 80
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    return p1
.end method

.method static synthetic access$508(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)I
    .locals 2

    .line 80
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    return v0
.end method

.method static synthetic access$600(Ling/galgaev/quran/service/Quran_Audio_Service_rel;I)I
    .locals 0

    .line 80
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getAyaTime(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$700(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Z
    .locals 0

    .line 80
    iget-boolean p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isСanceledThreads:Z

    return p0
.end method

.method static synthetic access$800(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)Ljava/lang/String;
    .locals 0

    .line 80
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->messWhatTextNow()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$900(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V
    .locals 0

    .line 80
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lets_GO()V

    return-void
.end method

.method private audioFX_Cycle()V
    .locals 4

    .line 1639
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNiceReadMode:Z

    if-eqz v0, :cond_0

    return-void

    .line 1643
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_1

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    :cond_1
    const-string v0, "myLogs"

    const-string v1, " audioFX_Cycle()"

    .line 1646
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1649
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 1650
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranEND:Z

    iget-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranALL:Z

    or-int/2addr v0, v2

    if-eqz v0, :cond_3

    .line 1651
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz v0, :cond_2

    .line 1653
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_level:F

    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    .line 1659
    :cond_2
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSoftVolume_IN:Z

    if-nez v0, :cond_3

    .line 1661
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getMaxVolume()F

    move-result v2

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getMaxVolume()F

    move-result v3

    invoke-virtual {v0, v2, v3}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 1665
    :cond_3
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranEND:Z

    if-eqz v0, :cond_4

    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    if-ne v0, v1, :cond_4

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->kolichestvo_Vosproizvodimogo_AudioTexta()I

    move-result v0

    if-ne v0, v1, :cond_4

    .line 1666
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranEND:Z

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->reverbationIn_Aya_END(Landroid/media/MediaPlayer;Z)V

    .line 1668
    :cond_4
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->softVolume_IN()V

    return-void
.end method

.method private audioFX_Once()V
    .locals 3

    .line 1673
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNiceReadMode:Z

    if-eqz v0, :cond_0

    return-void

    .line 1676
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_1

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 1679
    :cond_1
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSAWvolumeIn:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 1681
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isFirtsSAWvolIn:Z

    .line 1685
    :cond_2
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranALL:Z

    if-eqz v0, :cond_3

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    if-ne v2, v1, :cond_3

    .line 1686
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-direct {p0, v2, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->reverbation_ALL_Aya(Landroid/media/MediaPlayer;Z)V

    .line 1689
    :cond_3
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioFX_Cycle()V

    .line 1693
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    if-ne v0, v1, :cond_4

    const-string v0, "Equalizer_OnOff_Quran"

    .line 1694
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setEqualizerFX(Ljava/lang/String;)V

    const-string v0, "Virtualizer_OnOff_Quran"

    .line 1695
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setVirtualizationFX(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const/4 v1, 0x2

    if-ne v0, v1, :cond_5

    const-string v0, "Equalizer_OnOff_Translate"

    .line 1697
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setEqualizerFX(Ljava/lang/String;)V

    const-string v0, "Virtualizer_OnOff_Translate"

    .line 1698
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setVirtualizationFX(Ljava/lang/String;)V

    goto :goto_0

    :cond_5
    const/4 v1, 0x3

    if-ne v0, v1, :cond_6

    const-string v0, "Equalizer_OnOff_Tafsir"

    .line 1700
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setEqualizerFX(Ljava/lang/String;)V

    const-string v0, "Virtualizer_OnOff_Tafsir"

    .line 1701
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setVirtualizationFX(Ljava/lang/String;)V

    :cond_6
    :goto_0
    return-void
.end method

.method private beforeSwitch_Pause()V
    .locals 5

    .line 1412
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    and-int/2addr v0, v1

    if-eqz v0, :cond_5

    .line 1415
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranEND:Z

    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranALL:Z

    or-int/2addr v0, v1

    if-eqz v0, :cond_4

    .line 1419
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 1421
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz v4, :cond_2

    const/4 v2, 0x1

    :cond_2
    or-int/2addr v0, v2

    if-eqz v0, :cond_3

    .line 1423
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    :cond_3
    const-string v0, "myLogs"

    const-string v1, "\u2192\u2192\u2192\u2192beforeSwitch_Pause START AUDIO_QURAN   "

    .line 1430
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1432
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel$7;

    invoke-direct {v1, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$7;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1452
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    goto :goto_2

    .line 1455
    :cond_4
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    goto :goto_2

    .line 1460
    :cond_5
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    :goto_2
    return-void
.end method

.method private bez_intervalResumePlayer()V
    .locals 3

    .line 2922
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-eqz v0, :cond_0

    .line 2925
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    const-string v0, "myLogs"

    const-string v2, "bez_intervalResumePlayer()"

    .line 2926
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2927
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopThread()V

    .line 2928
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timerDownloadKill()V

    .line 2931
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chek_first_request_to_different_audio:I

    const/4 v0, 0x0

    .line 2932
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    .line 2936
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2937
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    const/4 v0, 0x0

    .line 2939
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 2947
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    :cond_0
    return-void
.end method

.method private bismillah()Z
    .locals 5

    .line 670
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    and-int/2addr v0, v1

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eq v1, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    return v2

    .line 673
    :cond_1
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    return v2

    .line 677
    :cond_2
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    if-ne v0, v3, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    if-eq v1, v3, :cond_4

    const/4 v1, 0x1

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    and-int/2addr v0, v1

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    const/16 v4, 0x9

    if-eq v1, v4, :cond_5

    const/4 v1, 0x1

    goto :goto_3

    :cond_5
    const/4 v1, 0x0

    :goto_3
    and-int/2addr v0, v1

    if-eqz v0, :cond_6

    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isToldBismillah:Z

    if-nez v0, :cond_6

    .line 678
    iput-boolean v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isToldBismillah:Z

    .line 680
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    .line 682
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    const v1, 0x7f0f0014

    invoke-static {v0, v1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 683
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 684
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel$3;

    invoke-direct {v1, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$3;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    return v3

    .line 700
    :cond_6
    iput-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isToldBismillah:Z

    return v2
.end method

.method private checkSuraDBdata()V
    .locals 5

    .line 853
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "checkSuraDBdata() "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 859
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->indx_Cthec:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0xf

    if-le v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->indx_Cthec:I

    const/4 v4, -0x1

    if-ne v3, v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    or-int/2addr v0, v1

    if-eqz v0, :cond_3

    .line 860
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timingList:Ljava/util/List;

    .line 863
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "array"

    const-string v4, "ing.galgaev.quran"

    invoke-virtual {v0, v1, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 867
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 886
    :goto_2
    array-length v1, v0

    if-ge v2, v1, :cond_2

    .line 887
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timingList:Ljava/util/List;

    aget v3, v0, v2

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 889
    :cond_2
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playSURA()V

    return-void

    .line 870
    :catch_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->handler:Landroid/os/Handler;

    new-instance v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel$4;

    invoke-direct {v1, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$4;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 881
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setMpStop()V

    return-void

    .line 895
    :cond_3
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    invoke-direct {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->dbPathMaker(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 896
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_4

    .line 899
    new-instance v1, Ling/galgaev/quran/database/DB_Timings;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Ling/galgaev/quran/database/DB_Timings;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timeDB:Ling/galgaev/quran/database/DB_Timings;

    .line 900
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timeDB:Ling/galgaev/quran/database/DB_Timings;

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ling/galgaev/quran/database/DB_Timings;->open(Ljava/lang/String;)V

    .line 903
    :try_start_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timeDB:Ling/galgaev/quran/database/DB_Timings;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    invoke-virtual {v0, v1}, Ling/galgaev/quran/database/DB_Timings;->getTimingArray(I)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timingList:Ljava/util/List;
    :try_end_1
    .catch Ljava/lang/IllegalStateException; {:try_start_1 .. :try_end_1} :catch_1

    .line 911
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playSURA()V

    goto :goto_3

    .line 906
    :catch_1
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    .line 907
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->state_PAUSE()V

    return-void

    .line 915
    :cond_4
    invoke-direct {p0, v4, v4}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    :goto_3
    return-void
.end method

.method private chtecKorana_DIR()V
    .locals 3

    .line 3006
    new-instance v0, Ljava/io/File;

    sget-object v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vaiQURANdir:Ljava/lang/String;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 3008
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 3009
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-void
.end method

.method private chtecSwitcher()Ljava/lang/String;
    .locals 3

    .line 3158
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-eqz v0, :cond_5

    const/4 v0, 0x0

    .line 3161
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_2

    .line 3163
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNiceReadMode:Z

    if-eqz v0, :cond_0

    .line 3164
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    return-object v0

    .line 3166
    :cond_0
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isStarDynamChtech:Z

    if-eqz v0, :cond_1

    .line 3167
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastBezIntervalQuranChtec:Ljava/lang/String;

    goto :goto_0

    .line 3169
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "SelectedChtecBezintrvl"

    const-string v2, "nasser_bin_ali_alqatami"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_2
    const/4 v2, 0x2

    if-ne v1, v2, :cond_3

    const-string v0, "russian_quran_mp3"

    goto :goto_0

    :cond_3
    const/4 v2, 0x3

    if-ne v1, v2, :cond_4

    const-string v0, "tafsir_saadi"

    .line 3183
    :cond_4
    :goto_0
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    .line 3187
    :cond_5
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    return-object v0
.end method

.method private createPendings()V
    .locals 5

    .line 4070
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->appContext:Landroid/content/Context;

    .line 4072
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->appContext:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Ling/galgaev/quran/activity/AudioDlg_Activity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v2, 0x20000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x8000000

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->settingsIntent:Landroid/app/PendingIntent;

    .line 4073
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->appContext:Landroid/content/Context;

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getAudioIntent(I)Landroid/content/Intent;

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v0, v3, v1, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->previousIntent:Landroid/app/PendingIntent;

    .line 4074
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->appContext:Landroid/content/Context;

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getAudioIntent(I)Landroid/content/Intent;

    move-result-object v3

    const/4 v4, 0x3

    invoke-static {v0, v4, v3, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->nextIntent:Landroid/app/PendingIntent;

    .line 4075
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->appContext:Landroid/content/Context;

    const/4 v3, 0x7

    invoke-virtual {p0, v3}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getAudioIntent(I)Landroid/content/Intent;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v0, v4, v3, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->pause_play_Intent:Landroid/app/PendingIntent;

    .line 4076
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->appContext:Landroid/content/Context;

    const/4 v3, 0x6

    invoke-virtual {p0, v3}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getAudioIntent(I)Landroid/content/Intent;

    move-result-object v3

    invoke-static {v0, v1, v3, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopIntent:Landroid/app/PendingIntent;

    return-void
.end method

.method private dbPathMaker(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 3239
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_DB_names:[Ljava/lang/String;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->indx_Cthec:I

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".db"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3242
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

.method private fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;
    .locals 9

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

    .line 2178
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 2181
    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "connectivity"

    .line 2182
    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/ConnectivityManager;

    .line 2183
    invoke-virtual {v3}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 2186
    invoke-virtual {v3}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2191
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const-string v4, "myLogs"

    if-eqz v3, :cond_2

    .line 2194
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object p2, p2, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_DB_names:[Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->indx_Cthec:I

    aget-object p2, p2, v3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".zip"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2197
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->DB_URL_BEGIN:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2199
    new-instance v3, Ling/galgaev/quran/download/DownloadInetFile;

    iget-object v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-direct {v3, v5, p1, v6}, Ling/galgaev/quran/download/DownloadInetFile;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V

    iput-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    const-string p1, "\u0411\u0430\u0437\u0430 \u0414\u0430\u043d\u043d\u044b\u0445"

    .line 2200
    invoke-static {v4, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 2207
    :cond_2
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->generateURL(II)Ljava/lang/String;

    move-result-object v3

    .line 2210
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_DIR()V

    .line 2213
    new-instance v5, Ling/galgaev/quran/download/DownloadInetFile;

    iget-object v6, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-direct {v5, v6, p1, p2}, Ling/galgaev/quran/download/DownloadInetFile;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V

    iput-object v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    move-object p2, v3

    .line 2216
    :goto_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0417\u0430\u043f\u0443\u0441\u043a\u0430\u044e AsyncTask \u0434\u043b\u044f \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2218
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-virtual {p1, p0}, Ling/galgaev/quran/download/DownloadInetFile;->setDownloadListner(Ling/galgaev/quran/intrface/DownloadSteps;)V

    .line 2219
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    new-array v1, v1, [Ljava/lang/String;

    aput-object p2, v1, v2

    invoke-virtual {p1, v1}, Ling/galgaev/quran/download/DownloadInetFile;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    const/16 p1, 0x2bc

    .line 2221
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-direct {p0, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->makeLoadMsg(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vSendBroadcastWithMessage(ILjava/lang/String;)V

    .line 2223
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    return-object p1

    .line 2229
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_4

    .line 2230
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
    const-string p1, "\u041d\u0435 \u043c\u043e\u0433\u0443 \u0441\u043a\u0430\u0447\u0430\u0442\u044c \u0444\u0430\u0439\u043b, \u043d\u0443\u0436\u0435\u043d \u0418\u043d\u0442\u0435\u0440\u043d\u0435\u0442"

    .line 2235
    :goto_3
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->handler:Landroid/os/Handler;

    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$14;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$14;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;Ljava/lang/String;)V

    invoke-virtual {p2, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 2244
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->state_PAUSE()V

    const/4 p1, 0x0

    return-object p1
.end method

.method private fileExist(I)Z
    .locals 4

    .line 2380
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    invoke-direct {p0, v2, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2384
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 2386
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    invoke-direct {p0, v3, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    return v2

    .line 2390
    :cond_0
    invoke-direct {p0, v0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->fileSizeFull(Ljava/io/File;I)Z

    move-result p1

    if-nez p1, :cond_1

    return v2

    :cond_1
    const-string p1, "myLogs"

    const-string v0, "\u041a\u0430\u0447\u0430\u0442\u044c \u043d\u0435 \u0431\u0443\u0434\u0435\u043c, \u0444\u0430\u0439\u043b \u0435\u0441\u0442\u044c \u043d\u0430 SD"

    .line 2394
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method private fileSizeFull(Ljava/io/File;I)Z
    .locals 5

    .line 2402
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    invoke-direct {p0, v2, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/download/MyFileChecker;->checkHashFile(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 2403
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    invoke-direct {p0, v1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->make_mp3_adress(II)Ljava/lang/String;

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

.method private generateURL(II)Ljava/lang/String;
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "generateURL()"

    .line 3248
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3253
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-eqz v0, :cond_3

    .line 3255
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 3256
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://download.quranicaudio.com/quran/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 3266
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://u10657ikd.ha002.t.justns.ru/mp3/quran/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 3270
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://vgala.xyz/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    :cond_2
    const/4 p1, 0x0

    goto :goto_0

    .line 3273
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://www.quran.ink/oaz/aya/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private getAyaTime(I)I
    .locals 1

    const/4 v0, 0x0

    .line 1783
    invoke-direct {p0, p1, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getAyaTime(IZ)I

    move-result p1

    return p1
.end method

.method private getAyaTime(IZ)I
    .locals 4

    const/4 v0, 0x0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 1800
    :cond_0
    :try_start_0
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_3

    .line 1803
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->kol_ayatov:[I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    sub-int/2addr v1, v2

    aget p2, p2, v1

    if-ne p2, p1, :cond_1

    .line 1806
    iget p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->indx_Cthec:I

    const/16 v1, 0xd

    if-ne p2, v1, :cond_1

    iget p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    if-ne p2, v2, :cond_1

    const-string p1, "myLogs"

    const-string p2, "getAyaTime() !!!!!!!!!!!!!!!!!!!!ERROR Override!!!!!!!!!!!!!!!!!!!!!!!!"

    .line 1808
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, -0xb

    return p1

    .line 1814
    :cond_1
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timingList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-nez p2, :cond_2

    .line 1815
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    const-string p2, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043f\u043b\u0435\u0435\u0440\u0430 - 505"

    invoke-static {p1, p2, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    const/4 p1, -0x5

    return p1

    .line 1821
    :cond_2
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timingList:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_0

    .line 1825
    :cond_3
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v3, 0x2

    if-ne v1, v3, :cond_4

    .line 1826
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Constant;->ru_timings_Names_massive:[Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    sub-int/2addr v3, v2

    aget-object v1, v1, v3

    const-string v2, "array"

    const-string v3, "ing.galgaev.quran"

    invoke-virtual {p2, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p2

    .line 1829
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, p2}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p2

    .line 1831
    aget p1, p2, p1

    goto :goto_0

    .line 1834
    :cond_4
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_5

    .line 1836
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getTafsirTime(IZ)I

    move-result p1
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    :goto_0
    move v0, p1

    goto :goto_1

    :catch_0
    move-exception p1

    .line 1842
    invoke-virtual {p1}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    .line 1844
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    .line 1845
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    :cond_5
    :goto_1
    return v0
.end method

.method private getMaxVolume()F
    .locals 2

    .line 1624
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1625
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumeQuran:F

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 1628
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumePerevod:F

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 1631
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumeTafsir:F

    goto :goto_0

    :cond_2
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_0
    return v0
.end method

.method private getNewPref(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "otKogoPrishel"

    .line 358
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 360
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WHAT_PLAYER_PREF "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 362
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->whatPlayer:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 363
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    const/4 v0, 0x1

    .line 365
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSomeChanged_bezInterval:Z

    .line 366
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecaNEmenyali:Z

    .line 369
    :cond_0
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->whatPlayer:Ljava/lang/String;

    .line 371
    invoke-virtual {p0, p1, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    .line 372
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 379
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPrefLoad()V

    return-void
.end method

.method private getTafsirTime(IZ)I
    .locals 6

    .line 1855
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0xc

    if-gt v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    const/16 v4, 0x14

    if-le v3, v4, :cond_1

    const/4 v3, 0x1

    goto :goto_1

    :cond_1
    const/4 v3, 0x0

    :goto_1
    or-int/2addr v0, v3

    if-eqz v0, :cond_4

    .line 1856
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v3, v3, Ling/galgaev/quran/common/PlayQuran_Constant;->ru_tafsir_timings_Names_massive:[Ljava/lang/String;

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    sub-int/2addr v4, v1

    aget-object v3, v3, v4

    const-string v4, "array"

    const-string v5, "ing.galgaev.quran"

    invoke-virtual {v0, v3, v4, v5}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 1859
    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    if-eqz p2, :cond_3

    mul-int/lit8 p1, p1, 0x2

    sub-int/2addr p1, v1

    if-gez p1, :cond_2

    const/4 p1, 0x0

    .line 1868
    :cond_2
    aget p1, v0, p1

    goto :goto_2

    :cond_3
    mul-int/lit8 p1, p1, 0x2

    .line 1870
    aget p1, v0, p1

    :goto_2
    move v2, p1

    :cond_4
    return v2
.end method

.method private homeplace_MediaPlayer_Objects()V
    .locals 5

    .line 1767
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chek_first_request_to_different_audio:I

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->kolichestvo_Vosproizvodimogo_AudioTexta()I

    move-result v1

    if-gt v0, v1, :cond_5

    .line 1769
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 1770
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    .line 1772
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    and-int/2addr v0, v1

    if-eqz v0, :cond_3

    .line 1773
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    .line 1775
    :cond_3
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v4, 0x3

    if-ne v1, v4, :cond_4

    const/4 v2, 0x1

    :cond_4
    and-int/2addr v0, v2

    if-eqz v0, :cond_5

    .line 1776
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    :cond_5
    return-void
.end method

.method private initNoisyReceiver()V
    .locals 2

    .line 462
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.media.AUDIO_BECOMING_NOISY"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 463
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNoisyReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private juzeChanged()Z
    .locals 5

    .line 3020
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    return v1

    .line 3024
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v0, v2, v3}, Ling/galgaev/quran/common/PlayQuran_Constant;->juze_number(II)I

    move-result v0

    .line 3026
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastJuzeNum:I

    if-ne v2, v0, :cond_1

    .line 3027
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastJuzeNum:I

    return v1

    .line 3030
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    add-int/2addr v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "juzeChanged - - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3031
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastJuzeNum:I

    return v4
.end method

.method private juze_mp3_adress(II)Ljava/lang/String;
    .locals 1

    .line 3038
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    invoke-virtual {v0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Constant;->juze_number(II)I

    move-result p1

    const/16 p2, 0xa

    if-ge p1, p2, :cond_0

    .line 3041
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "0"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 3043
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3045
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecSwitcher()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "juz"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".mp3"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private kolichestvo_Vosproizvodimogo_AudioTexta()I
    .locals 2

    .line 1885
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 1887
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 1889
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_2

    add-int/lit8 v0, v0, 0x1

    :cond_2
    return v0
.end method

.method private ktoBudetIgratPervim()V
    .locals 4

    const/4 v0, 0x0

    .line 646
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    .line 649
    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v3, 0x1

    if-nez v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    and-int/2addr v0, v1

    const-string v1, "myLogs"

    if-eqz v0, :cond_3

    const-string v0, "First ktoBudetIgratPervim() audioTextPlayer == AUDIO_NONE_CHOOSE"

    .line 650
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 651
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 652
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    goto :goto_0

    .line 654
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x2

    .line 655
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    goto :goto_0

    .line 657
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x3

    .line 658
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    goto :goto_0

    .line 660
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "First ktoBudetIgratPervim() audioTextPlayer == "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private lets_GO()V
    .locals 4

    .line 1062
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    .line 1066
    :cond_0
    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSoftVolume_IN:Z

    const/4 v2, 0x1

    xor-int/2addr v1, v2

    iget-boolean v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isFirtsSAWvolIn:Z

    xor-int/2addr v3, v2

    or-int/2addr v1, v3

    if-eqz v1, :cond_1

    .line 1067
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getMaxVolume()F

    move-result v1

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getMaxVolume()F

    move-result v3

    invoke-virtual {v0, v1, v3}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 1069
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0432\u0437\u044f\u043b \u044d\u0442\u043e \u0447\u0438\u0441\u043b\u043e \u0438\u0437 \u0431\u0430\u0437\u044b "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    sub-int/2addr v1, v2

    invoke-direct {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getAyaTime(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "postDelayed"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1071
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    sub-int/2addr v1, v2

    invoke-direct {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getAyaTime(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 1074
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 1078
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->homeplace_MediaPlayer_Objects()V

    .line 1082
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioFX_Once()V

    .line 1084
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->state_PLAY()V

    .line 1087
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->visualChangesLV(I)V

    .line 1091
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopLastAyaRolik:I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    if-ne v0, v1, :cond_2

    .line 1092
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-direct {p0, v0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->reverbationIn_Aya_END(Landroid/media/MediaPlayer;Z)V

    .line 1095
    :cond_2
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startThreadWait_OneAya_End()V

    .line 1098
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->updateNotification()V

    return-void
.end method

.method private makeLoadMsg(Z)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    const-string p1, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0439 \u0424\u0430\u0439\u043b"

    goto :goto_0

    .line 2278
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u044e \u0430\u0443\u0434\u0438\u043e "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->messWhatTextNow()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private makeURI(II)Landroid/net/Uri;
    .locals 2

    .line 2412
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2413
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2414
    invoke-static {p2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method private make_mp3_adress(II)Ljava/lang/String;
    .locals 4

    .line 3096
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget-boolean v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    and-int/2addr v0, v3

    if-eqz v0, :cond_1

    .line 3097
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->juze_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    .line 3099
    :cond_1
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v3, 0x3

    if-ne v0, v3, :cond_2

    const/4 v0, 0x1

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    iget-boolean v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    and-int/2addr v0, v3

    if-eqz v0, :cond_3

    .line 3100
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafsir_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    xor-int/lit8 v0, v3, 0x1

    .line 3102
    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    if-ne v3, v2, :cond_4

    const/4 v1, 0x1

    :cond_4
    or-int/2addr v0, v1

    if-eqz v0, :cond_5

    .line 3103
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->xxx_or_yyyxxx_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_5
    const/4 p1, 0x0

    :goto_2
    return-object p1
.end method

.method private messWhatTextNow()Ljava/lang/String;
    .locals 2

    .line 2284
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    const-string v0, "\u041a\u043e\u0440\u0430\u043d"

    return-object v0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    const-string v0, "\u0421\u043c\u044b\u0441\u043b\u044b"

    return-object v0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    const-string v0, "\u0422\u043e\u043b\u043a\u043e\u0432\u0430\u043d\u0438\u0435"

    return-object v0

    :cond_2
    const-string v0, ""

    return-object v0
.end method

.method private mpSetPause()V
    .locals 1

    .line 2588
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 2590
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->pauseNotification()V

    .line 2593
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2594
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 2595
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->state_PAUSE()V

    .line 2599
    :cond_0
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-eqz v0, :cond_1

    .line 2600
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopThread()V

    :cond_1
    return-void
.end method

.method private mpSetPlay()V
    .locals 1

    .line 2561
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSomeChanged_bezInterval:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 2562
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSomeChanged_bezInterval:Z

    .line 2563
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    .line 2564
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    return-void

    .line 2569
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 2571
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_2

    .line 2573
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 2574
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->state_PLAY()V

    .line 2577
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-eqz v0, :cond_2

    .line 2579
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startThreadWait_OneAya_End()V

    goto :goto_0

    .line 2584
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    :cond_2
    :goto_0
    return-void
.end method

.method private nextStepCount()Z
    .locals 5

    const-string v0, "myLogs"

    const-string v1, "nextStepCount()"

    .line 1466
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1472
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->kol_ayatov:[I

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    aget v1, v1, v2

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    add-int/lit8 v4, v2, 0x1

    if-lt v1, v4, :cond_0

    add-int/2addr v2, v3

    .line 1474
    iput v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    .line 1496
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nextStepCount "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    .line 1478
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    .line 1479
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->state_END()V

    .line 1483
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nextStepCount()  \u0432 \u0441\u0443\u0440\u0435 \u043d\u0435\u0442 \u0430\u044f\u0442\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1485
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    .line 1487
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isGoToNextSura:Z

    if-eqz v0, :cond_1

    .line 1488
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->switchToNextSURA()V

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private niceReadQuranMPend()Z
    .locals 5

    .line 1899
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nice Read Quran Clip stop stopLastAyaRolik = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopLastAyaRolik:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " posAya = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1902
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopLastAyaRolik:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    if-ne v0, v2, :cond_0

    .line 1903
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->reverbationIn_NiceRaed_END(Landroid/media/MediaPlayer;Z)V

    .line 1905
    :cond_0
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopLastAyaRolik:I

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    if-ne v0, v2, :cond_1

    .line 1909
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 1910
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    .line 1912
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->handler:Landroid/os/Handler;

    new-instance v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel$9;

    invoke-direct {v2, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$9;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    const-wide/16 v3, 0x1db0

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1921
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->handler:Landroid/os/Handler;

    new-instance v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel$10;

    invoke-direct {v2, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$10;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    const-wide/16 v3, 0x11f8

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private object_MP_audioTextPlayer_Switcher()V
    .locals 6

    .line 1526
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v1, v3, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    and-int/2addr v0, v1

    const/4 v1, 0x3

    const/4 v4, 0x2

    if-eqz v0, :cond_2

    .line 1529
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1530
    iput v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    .line 1531
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_2

    .line 1533
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1534
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    .line 1535
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_2

    .line 1541
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    if-ne v5, v4, :cond_3

    const/4 v5, 0x1

    goto :goto_1

    :cond_3
    const/4 v5, 0x0

    :goto_1
    and-int/2addr v0, v5

    if-eqz v0, :cond_5

    .line 1543
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1544
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    .line 1545
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_2

    .line 1546
    :cond_4
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1547
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    .line 1548
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_2

    .line 1555
    :cond_5
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    if-ne v5, v1, :cond_6

    const/4 v2, 0x1

    :cond_6
    and-int/2addr v0, v2

    if-eqz v0, :cond_8

    .line 1556
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1557
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    .line 1558
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_2

    .line 1559
    :cond_7
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1560
    iput v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    .line 1561
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    :cond_8
    :goto_2
    return-void
.end method

.method private p________()V
    .locals 0

    return-void
.end method

.method private p_________()V
    .locals 0

    return-void
.end method

.method private playAYA()V
    .locals 6

    .line 1980
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0412\u041e\u0421\u041f\u0420\u041e\u0418\u0417\u0412\u0415\u0421\u0422\u0418 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->makeURI(II)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1985
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    if-nez v0, :cond_0

    const-string v0, "\u041f\u0440\u0438\u0433\u043e\u0442\u043e\u0432\u0438\u043b \u0444\u0430\u0439\u043b \u043d\u0430 \u043c\u0435\u0441\u0442\u0435 Play"

    .line 1986
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1987
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 1988
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 1989
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    iget v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v4, v5}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->makeURI(II)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 1990
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 1995
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    goto :goto_0

    :cond_0
    const-string v0, "\u0424\u0430\u0439\u043b \u0417\u0430\u0433\u043e\u0442\u043e\u0432\u043a\u0430 Play"

    .line 1998
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2003
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 2006
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 2007
    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 2011
    :goto_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->state_PLAY()V

    .line 2015
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->visualChangesLV(I)V

    .line 2022
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isAutoChtecIntervalMode:Z

    if-eqz v0, :cond_1

    .line 2023
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 2024
    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v3, v3, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_random:[Ljava/lang/String;

    array-length v3, v3

    invoke-virtual {v0, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 2025
    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v3, v3, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_random:[Ljava/lang/String;

    aget-object v0, v3, v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    .line 2030
    :cond_1
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isStarDynamChtech:Z

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 2031
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stars:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-le v0, v3, :cond_2

    .line 2035
    new-instance v4, Ljava/util/Random;

    invoke-direct {v4}, Ljava/util/Random;-><init>()V

    .line 2036
    invoke-virtual {v4, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    .line 2039
    iget-object v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stars:Ljava/util/Set;

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v5, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 2041
    iget-object v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v5, v5, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_values:[Ljava/lang/String;

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aget-object v0, v5, v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    .line 2047
    :cond_2
    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

    .line 2050
    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 2053
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    add-int/2addr v0, v3

    .line 2056
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->kol_ayatov:[I

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    sub-int/2addr v4, v3

    aget v2, v2, v4

    if-gt v0, v2, :cond_4

    .line 2059
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->fileExist(I)Z

    move-result v2

    if-nez v2, :cond_3

    .line 2060
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    invoke-direct {p0, v2, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

    goto :goto_1

    .line 2064
    :cond_3
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    invoke-direct {p0, v2, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->prepareNextAyaFile(II)V

    .line 2068
    :cond_4
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const-string v0, "---IO Error occured"

    .line 2080
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :catch_1
    const-string v0, "Media Player is not in correct state"

    .line 2077
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :catch_2
    const-string v0, "URI cannot be accessed, permissed needed"

    .line 2074
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :catch_3
    const-string v0, "You might not set the URI correctly!"

    .line 2071
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method private playNEXT()Z
    .locals 9

    const-string v0, "myLogs"

    const-string v1, "/n - - _ _ - - _ _ playNEXT()"

    .line 1261
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1262
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->kolichestvo_Vosproizvodimogo_AudioTexta()I

    move-result v1

    .line 1264
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->juzeChanged()Z

    move-result v2

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafsirFileChanged()Z

    move-result v3

    or-int/2addr v2, v3

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    const-string v1, "juzeChanged() | tafsirFileChanged()"

    .line 1268
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1272
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->nextStepCount()Z

    .line 1274
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    .line 1275
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    return v3

    .line 1280
    :cond_0
    iget-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSomeChanged_bezInterval:Z

    const-string v4, " PLAYED"

    const-string v5, " : "

    const/4 v6, 0x1

    if-eqz v2, :cond_1

    const-string v2, "isSomeChanged_bezInterval \u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 \u0427\u0442\u0435\u0446\u0430 \u043f\u043e\u043c\u0435\u043d\u044f\u043b\u0438"

    .line 1281
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1285
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    add-int/2addr v2, v6

    iget v7, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano:I

    add-int/2addr v2, v7

    iput v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    .line 1287
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    if-lt v2, v1, :cond_1

    .line 1288
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1289
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    .line 1290
    iput-boolean v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSomeChanged_bezInterval:Z

    .line 1292
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->nextStepCount()Z

    .line 1294
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    .line 1295
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    return v3

    :cond_1
    const/4 v2, 0x2

    if-ne v1, v2, :cond_6

    .line 1306
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iget v7, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v8, 0x3

    if-eq v7, v8, :cond_2

    const/4 v7, 0x1

    goto :goto_0

    :cond_2
    const/4 v7, 0x0

    :goto_0
    and-int/2addr v2, v7

    if-eqz v2, :cond_6

    .line 1311
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v2, v6}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getTafsirTime(IZ)I

    move-result v2

    .line 1313
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v8, "\u0422\u0430\u0444\u0441\u0438\u0440 \u0432\u043a\u043b\u044e\u0447\u0430\u0442\u044c \u0438\u043b\u0438 \u043d\u0435\u0442 ?!?! "

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v2, :cond_3

    const/4 v7, 0x1

    goto :goto_1

    :cond_3
    const/4 v7, 0x0

    :goto_1
    const/4 v8, -0x7

    if-ne v2, v8, :cond_4

    const/4 v2, 0x1

    goto :goto_2

    :cond_4
    const/4 v2, 0x0

    :goto_2
    or-int/2addr v2, v7

    if-eqz v2, :cond_6

    const-string v1, "\u041d\u0435 \u043d\u0443\u0436\u043d\u043e \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0442\u044c \u0422\u0410\u0424\u0421\u0418\u0420 \u043f\u0440\u043e\u0441\u0442\u0430\u044f \u043b\u043e\u0433\u0438\u043a\u0430 "

    .line 1316
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1318
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano:I

    .line 1319
    iput-boolean v6, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isLocalSwitchToSimpleMode:Z

    .line 1320
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz v1, :cond_5

    .line 1321
    invoke-virtual {v1}, Landroid/media/audiofx/EnvironmentalReverb;->release()V

    const/4 v1, 0x0

    .line 1322
    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    const-string v1, "\u0423\u0431\u0438\u0440\u0430\u0435\u043c \u044d\u0445\u043e \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u043e\u0435 \u043f\u0440\u0438 \u0441\u0442\u0430\u0440\u0442\u0435  "

    .line 1323
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    const/4 v1, 0x1

    :cond_6
    if-ne v1, v6, :cond_9

    const-string v1, "\u041f\u0420\u041e\u0421\u0422\u0410\u042f \u041b\u041e\u0413\u0418\u041a\u0410(\u041e\u0434\u043d\u043e \u0410\u0423\u0414\u0418\u041e) - \u0412\u043a\u043b\u044e\u0447\u0435\u043d \u041e\u0414\u0418\u041d \u0410\u0443\u0434\u0438\u043e \u0422\u0415\u041a\u0421\u0422"

    .line 1338
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1339
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->nextStepCount()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1340
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->starsChtechi()Z

    move-result v0

    if-eqz v0, :cond_7

    return v3

    .line 1343
    :cond_7
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->visualChangesLV(I)V

    goto/16 :goto_3

    :cond_8
    return v3

    .line 1355
    :cond_9
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v2, :cond_a

    return v3

    .line 1357
    :cond_a
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->beforeSwitch_Pause()V

    .line 1360
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "pause() "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->messWhatTextNow()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u0410\u044f\u0442 \u2116 "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1363
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano:I

    add-int/2addr v2, v6

    iput v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano:I

    .line 1364
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano:I

    if-ne v2, v1, :cond_b

    .line 1365
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0410\u044f\u0442 "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1366
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano:I

    .line 1368
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->nextStepCount()Z

    move-result v2

    if-nez v2, :cond_b

    return v3

    .line 1372
    :cond_b
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->updateNotification()V

    .line 1375
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->object_MP_audioTextPlayer_Switcher()V

    .line 1378
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "object_MP_audioTextPlayer_Switcher \u0442\u0435\u043a\u0441\u0442 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0435\u043d \u043d\u0430 \u2116 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "  "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->messWhatTextNow()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1382
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chek_first_request_to_different_audio:I

    if-ge v2, v1, :cond_c

    add-int/2addr v2, v6

    .line 1387
    iput v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chek_first_request_to_different_audio:I

    .line 1388
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " \u0421\u041b\u041e\u0416\u041d\u042b\u0415 \u043f\u0435\u0440\u0432\u044b\u0435 \u0417\u0410\u041f\u0420\u041e\u0421\u042b "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chek_first_request_to_different_audio:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " (\u0440\u0430\u0432\u043d\u044b\u0435 \u043a\u043e\u043b.\u0442\u0435\u043a\u0441\u0442\u0430) \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0435\u043c \u0432 startFirstPlay()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1389
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    return v3

    .line 1395
    :cond_c
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->starsChtechi()Z

    move-result v0

    if-eqz v0, :cond_d

    return v3

    .line 1400
    :cond_d
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->seekToNextAudioPos()V

    .line 1403
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->visualChangesLV(I)V

    :goto_3
    return v6
.end method

.method private playSURA()V
    .locals 6

    const-string v0, "myLogs"

    :try_start_0
    const-string v1, "()playSURA() \u0413\u041e\u0422\u041e\u0412\u0418\u041c \u0412\u0441\u044e \u0421\u0423\u0420\u0423 \u043d\u0430 \u043c\u0435\u0441\u0442\u0435 Play"

    .line 961
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 962
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 963
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaPlayer;->setWakeMode(Landroid/content/Context;I)V

    .line 965
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 966
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "playSURA() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v2, v4}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->makeURI(II)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 967
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    iget v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v4, v5}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->makeURI(II)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 975
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepare()V

    .line 976
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    const/4 v1, 0x0

    .line 978
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isСanceledThreads:Z

    .line 980
    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isWaitSeeking:Z

    if-eqz v1, :cond_0

    .line 981
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;

    invoke-direct {v2, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$5;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1029
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 1032
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lets_GO()V

    .line 1035
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v1, v3}, Landroid/support/v4/media/session/MediaSessionCompat;->setActive(Z)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_4
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_6

    :catch_0
    move-exception v1

    goto :goto_1

    :catch_1
    move-exception v1

    goto :goto_2

    :catch_2
    move-exception v1

    goto :goto_3

    :catch_3
    move-exception v1

    goto :goto_4

    :catch_4
    move-exception v1

    goto :goto_5

    :goto_1
    const-string v2, "--- NullPointerException"

    .line 1050
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1051
    invoke-virtual {v1}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_6

    :goto_2
    const-string v2, "---IO Error occured"

    .line 1047
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1048
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_6

    :goto_3
    const-string v2, "Media Player is not in correct state"

    .line 1044
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1045
    invoke-virtual {v1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_6

    :goto_4
    const-string v2, "URI cannot be accessed, permissed needed"

    .line 1041
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1042
    invoke-virtual {v1}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_6

    :goto_5
    const-string v2, "You might not set the URI correctly!"

    .line 1038
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1039
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_6
    return-void
.end method

.method private prepareNextAyaFile(II)V
    .locals 2

    .line 2152
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 2153
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 2156
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->makeURI(II)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 2157
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2165
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 2163
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception p1

    .line 2161
    invoke-virtual {p1}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_0

    :catch_3
    move-exception p1

    .line 2159
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private releaseBezintervalBufferMp()V
    .locals 3

    .line 2816
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setActive(Z)V

    .line 2818
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopThread()V

    .line 2820
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->removeAudioFX()V

    const-string v0, "myLogs"

    const-string v2, "releaseBezintervalBufferMp() "

    .line 2826
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2827
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseMPresource(Landroid/media/MediaPlayer;)V

    const/4 v0, 0x0

    .line 2828
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    .line 2829
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    invoke-direct {p0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseMPresource(Landroid/media/MediaPlayer;)V

    .line 2830
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    .line 2831
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    invoke-direct {p0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseMPresource(Landroid/media/MediaPlayer;)V

    .line 2832
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    .line 2835
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-direct {p0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseMPresource(Landroid/media/MediaPlayer;)V

    .line 2838
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 2840
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v0, 0x1

    .line 2842
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chek_first_request_to_different_audio:I

    .line 2844
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->skolkoTextovOdnogoLV_Proigrano:I

    .line 2845
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timeDB:Ling/galgaev/quran/database/DB_Timings;

    if-eqz v0, :cond_0

    .line 2846
    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Timings;->close()V

    :cond_0
    return-void
.end method

.method private releaseMPresource(Landroid/media/MediaPlayer;)V
    .locals 1

    const-string v0, "myLogs"

    if-eqz p1, :cond_0

    .line 2870
    :try_start_0
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->stop()V

    .line 2871
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->reset()V

    .line 2872
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "releaseMPresource IllegalStateException"

    .line 2885
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    const-string p1, "releaseMPresource SecurityException"

    .line 2881
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_2
    const-string p1, "releaseMPresource IllegalArgumentException"

    .line 2878
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private removeAudioFX()V
    .locals 2

    .line 2850
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranEND:Z

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->softReverbOutThread:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 2851
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->softReverbOutThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 2853
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 2854
    invoke-virtual {v0}, Landroid/media/audiofx/EnvironmentalReverb;->release()V

    .line 2855
    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    .line 2858
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz v0, :cond_3

    .line 2859
    invoke-virtual {v0}, Landroid/media/audiofx/EnvironmentalReverb;->release()V

    .line 2860
    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    :cond_3
    return-void
.end method

.method private resumePanel()V
    .locals 3

    .line 2915
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    const/16 v0, 0xc

    const-wide/16 v1, -0x1

    .line 2916
    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vSendBroadcast(IJ)V

    :cond_0
    return-void
.end method

.method private reverbationIn_Aya_END(Landroid/media/MediaPlayer;Z)V
    .locals 4

    .line 3550
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    if-nez p2, :cond_0

    return-void

    .line 3553
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz p2, :cond_1

    .line 3554
    invoke-virtual {p2}, Landroid/media/audiofx/EnvironmentalReverb;->release()V

    .line 3556
    :cond_1
    new-instance p2, Landroid/media/audiofx/EnvironmentalReverb;

    const/4 v0, 0x1

    const/4 v1, 0x0

    invoke-direct {p2, v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;-><init>(II)V

    iput-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    .line 3557
    iget-boolean p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSoftVolume_IN:Z

    if-nez p2, :cond_2

    .line 3558
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getMaxVolume()F

    move-result v2

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getMaxVolume()F

    move-result v3

    invoke-virtual {p2, v2, v3}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 3607
    :cond_2
    :try_start_0
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    const/16 v2, 0x47e

    invoke-virtual {p2, v2}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayHFRatio(S)V

    .line 3608
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    const/16 v2, 0x157c

    invoke-virtual {p2, v2}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayTime(I)V

    .line 3609
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    const/16 v2, 0x3e8

    invoke-virtual {p2, v2}, Landroid/media/audiofx/EnvironmentalReverb;->setDensity(S)V

    .line 3610
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setRoomLevel(S)V

    .line 3611
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDiffusion(S)V

    .line 3614
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    const/16 v2, -0x2328

    invoke-virtual {p2, v2}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbLevel(S)V

    .line 3615
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbDelay(I)V

    .line 3617
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setEnabled(Z)I

    .line 3620
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p2}, Landroid/media/audiofx/EnvironmentalReverb;->getId()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->attachAuxEffect(I)V

    const p2, 0x3e99999a    # 0.3f

    .line 3621
    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    .line 3623
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->reverChangeInEndRealTime(Landroid/media/MediaPlayer;Landroid/media/audiofx/EnvironmentalReverb;)V
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    nop

    .line 3628
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    const-string p2, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0420\u0435\u0432\u0435\u0440\u0431\u0435\u0440\u0430\u0446\u0438\u0438 (\u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u043f\u043b\u0435\u0435\u0440 \u0438\u043b\u0438 \u043e\u0442\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u042d\u0445\u043e \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445)"

    invoke-static {p1, p2, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    .line 3629
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz p1, :cond_3

    .line 3630
    invoke-virtual {p1}, Landroid/media/audiofx/EnvironmentalReverb;->release()V

    :cond_3
    :goto_0
    return-void
.end method

.method private reverbationIn_NiceRaed_END(Landroid/media/MediaPlayer;Z)V
    .locals 2

    .line 3451
    new-instance p2, Landroid/media/audiofx/EnvironmentalReverb;

    const/4 v0, 0x0

    invoke-direct {p2, v0, v0}, Landroid/media/audiofx/EnvironmentalReverb;-><init>(II)V

    const/16 v1, 0x7d0

    .line 3454
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayHFRatio(S)V

    const/16 v1, 0x4e20

    .line 3455
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayTime(I)V

    const/16 v1, 0x3e8

    .line 3456
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDensity(S)V

    .line 3457
    invoke-virtual {p2, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setRoomLevel(S)V

    .line 3458
    invoke-virtual {p2, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setDiffusion(S)V

    const/16 v1, -0x2328

    .line 3461
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbLevel(S)V

    const/16 v1, 0x64

    .line 3462
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbDelay(I)V

    .line 3464
    invoke-virtual {p2, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setEnabled(Z)I

    .line 3465
    invoke-virtual {p2}, Landroid/media/audiofx/EnvironmentalReverb;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->attachAuxEffect(I)V

    const v0, 0x3f19999a    # 0.6f

    .line 3466
    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    .line 3468
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->reverChangeInEndRealTime(Landroid/media/MediaPlayer;Landroid/media/audiofx/EnvironmentalReverb;)V

    return-void
.end method

.method private reverbation_ALL_Aya(Landroid/media/MediaPlayer;Z)V
    .locals 3

    .line 3476
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    .line 3480
    :cond_0
    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSoftVolume_IN:Z

    if-nez v1, :cond_1

    .line 3481
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getMaxVolume()F

    move-result v1

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getMaxVolume()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 3483
    :cond_1
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbBindSession:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 3484
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0

    .line 3485
    new-instance v2, Landroid/media/audiofx/EnvironmentalReverb;

    invoke-direct {v2, v1, v0}, Landroid/media/audiofx/EnvironmentalReverb;-><init>(II)V

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    goto :goto_0

    .line 3487
    :cond_2
    new-instance v0, Landroid/media/audiofx/EnvironmentalReverb;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/media/audiofx/EnvironmentalReverb;-><init>(II)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    :goto_0
    const-string v0, "myLogs"

    const-string v1, " reverbation_ALL_Aya  "

    .line 3490
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3530
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_Filtr:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayHFRatio(S)V

    .line 3531
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_Decay:I

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayTime(I)V

    .line 3532
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_Density:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDensity(S)V

    .line 3533
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_Room:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setRoomLevel(S)V

    .line 3534
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_Diffusion:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDiffusion(S)V

    .line 3535
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_lvl_reflect:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReflectionsLevel(S)V

    .line 3536
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_delay_reflect:I

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReflectionsDelay(I)V

    .line 3537
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_lvl_reverb:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbLevel(S)V

    .line 3538
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_delay_reverb:I

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbDelay(I)V

    .line 3541
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {v0, p2}, Landroid/media/audiofx/EnvironmentalReverb;->setEnabled(Z)I

    .line 3542
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p2}, Landroid/media/audiofx/EnvironmentalReverb;->getId()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->attachAuxEffect(I)V

    .line 3543
    iget p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_level:F

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    return-void
.end method

.method private seekToNextAudioPos()V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "*!*!*!*seekToNextAudioPos()"

    .line 1568
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1570
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v1, :cond_0

    return-void

    .line 1576
    :cond_0
    :try_start_0
    iget-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSAWvolumeIn:Z

    if-eqz v2, :cond_1

    .line 1577
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getMaxVolume()F

    move-result v2

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getMaxVolume()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 1581
    :cond_1
    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSoftVolume_IN:Z

    if-eqz v1, :cond_2

    .line 1582
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 1604
    :cond_2
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    add-int/lit8 v2, v2, -0x1

    invoke-direct {p0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getAyaTime(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 1607
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V

    .line 1609
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioFX_Cycle()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v1, "seekToNewAudioTextPos IllegalStateException"

    .line 1616
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    const-string v1, "seekToNewAudioTextPos IllegalArgumentException"

    .line 1614
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private setEqualizerFX(Ljava/lang/String;)V
    .locals 9

    .line 3339
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "Equalizer_Bands_Count"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 3342
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v3, 0x13cfeb5f

    const-string v4, "Equalizer_OnOff_Quran"

    const-string v5, "Equalizer_OnOff_Translate"

    const-string v6, "Equalizer_OnOff_Tafsir"

    const/4 v7, 0x2

    const/4 v8, 0x0

    if-eq v2, v3, :cond_2

    const v3, 0x6647a712

    if-eq v2, v3, :cond_1

    const v3, 0x741f7f3f

    if-eq v2, v3, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    goto :goto_1

    :cond_2
    invoke-virtual {p1, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x2

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p1, -0x1

    :goto_1
    const-string v2, "_band_freq_"

    const/4 v3, 0x0

    if-eqz p1, :cond_8

    if-eq p1, v1, :cond_6

    if-eq p1, v7, :cond_4

    goto/16 :goto_5

    .line 3386
    :cond_4
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, v6, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 3387
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    and-int/2addr p1, v4

    if-eqz p1, :cond_5

    .line 3391
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_a

    const-string p1, "myLogs"

    const-string v3, " isONequalTafs & play_Tafsir  "

    .line 3392
    invoke-static {p1, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3393
    new-instance p1, Landroid/media/audiofx/Equalizer;

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v3

    invoke-direct {p1, v8, v3}, Landroid/media/audiofx/Equalizer;-><init>(II)V

    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafsEqualizer:Landroid/media/audiofx/Equalizer;

    .line 3394
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafsEqualizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {p1, v1}, Landroid/media/audiofx/Equalizer;->setEnabled(Z)I

    const/4 p1, 0x0

    :goto_2
    if-ge p1, v0, :cond_a

    .line 3397
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafsEqualizer:Landroid/media/audiofx/Equalizer;

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "Tafsir"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-short v3, v3

    invoke-virtual {v1, p1, v3}, Landroid/media/audiofx/Equalizer;->setBandLevel(SS)V

    add-int/lit8 p1, p1, 0x1

    int-to-short p1, p1

    goto :goto_2

    .line 3400
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafsEqualizer:Landroid/media/audiofx/Equalizer;

    if-eqz p1, :cond_a

    .line 3401
    invoke-virtual {p1}, Landroid/media/audiofx/Equalizer;->release()V

    .line 3402
    iput-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafsEqualizer:Landroid/media/audiofx/Equalizer;

    goto/16 :goto_5

    .line 3366
    :cond_6
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, v5, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 3367
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    and-int/2addr p1, v4

    if-eqz p1, :cond_7

    .line 3371
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_a

    .line 3372
    new-instance v3, Landroid/media/audiofx/Equalizer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result p1

    invoke-direct {v3, v8, p1}, Landroid/media/audiofx/Equalizer;-><init>(II)V

    iput-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->transEqualizer:Landroid/media/audiofx/Equalizer;

    .line 3373
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->transEqualizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {p1, v1}, Landroid/media/audiofx/Equalizer;->setEnabled(Z)I

    const/4 p1, 0x0

    :goto_3
    if-ge p1, v0, :cond_a

    .line 3376
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->transEqualizer:Landroid/media/audiofx/Equalizer;

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "Translate"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-short v3, v3

    invoke-virtual {v1, p1, v3}, Landroid/media/audiofx/Equalizer;->setBandLevel(SS)V

    add-int/lit8 p1, p1, 0x1

    int-to-short p1, p1

    goto :goto_3

    .line 3379
    :cond_7
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->transEqualizer:Landroid/media/audiofx/Equalizer;

    if-eqz p1, :cond_a

    .line 3380
    invoke-virtual {p1}, Landroid/media/audiofx/Equalizer;->release()V

    .line 3381
    iput-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->transEqualizer:Landroid/media/audiofx/Equalizer;

    goto :goto_5

    .line 3345
    :cond_8
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, v4, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 3346
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    and-int/2addr p1, v4

    if-eqz p1, :cond_9

    .line 3350
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_a

    .line 3351
    new-instance v3, Landroid/media/audiofx/Equalizer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result p1

    invoke-direct {v3, v8, p1}, Landroid/media/audiofx/Equalizer;-><init>(II)V

    iput-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mEqualizer:Landroid/media/audiofx/Equalizer;

    .line 3352
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mEqualizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {p1, v1}, Landroid/media/audiofx/Equalizer;->setEnabled(Z)I

    const/4 p1, 0x0

    :goto_4
    if-ge p1, v0, :cond_a

    .line 3355
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mEqualizer:Landroid/media/audiofx/Equalizer;

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "Quran"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4, v8}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-short v3, v3

    invoke-virtual {v1, p1, v3}, Landroid/media/audiofx/Equalizer;->setBandLevel(SS)V

    add-int/lit8 p1, p1, 0x1

    int-to-short p1, p1

    goto :goto_4

    .line 3358
    :cond_9
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mEqualizer:Landroid/media/audiofx/Equalizer;

    if-eqz p1, :cond_a

    .line 3359
    invoke-virtual {p1}, Landroid/media/audiofx/Equalizer;->release()V

    .line 3360
    iput-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mEqualizer:Landroid/media/audiofx/Equalizer;

    :cond_a
    :goto_5
    return-void
.end method

.method private setMediaPlaybackState(I)V
    .locals 4

    .line 468
    new-instance v0, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    invoke-direct {v0}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;-><init>()V

    const/4 v1, 0x3

    if-ne p1, v1, :cond_0

    const-wide/16 v1, 0x202

    .line 470
    invoke-virtual {v0, v1, v2}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->setActions(J)Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x204

    .line 472
    invoke-virtual {v0, v1, v2}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->setActions(J)Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    :goto_0
    const-wide/16 v1, -0x1

    const/4 v3, 0x0

    .line 474
    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->setState(IJF)Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    .line 475
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->build()Landroid/support/v4/media/session/PlaybackStateCompat;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->setPlaybackState(Landroid/support/v4/media/session/PlaybackStateCompat;)V

    return-void
.end method

.method private setNewEqualizerFreqValue(Ljava/lang/String;)V
    .locals 11

    const-string v0, "_band_freq_"

    .line 3410
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    .line 3411
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 3413
    invoke-static {v1}, Ljava/lang/Short;->valueOf(Ljava/lang/String;)Ljava/lang/Short;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Short;->shortValue()S

    move-result v1

    const-string v3, "Quran"

    .line 3416
    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v5, "_band_freq_Quran"

    const-string v6, " = "

    const-string v7, "!!!!!!!!! Quran_Audio_Service EQ  BAND "

    const-string v8, "myLogs"

    if-eqz v4, :cond_1

    .line 3417
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mEqualizer:Landroid/media/audiofx/Equalizer;

    if-eqz v4, :cond_0

    .line 3418
    iget-object v9, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v9, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-short v3, v3

    invoke-virtual {v4, v1, v3}, Landroid/media/audiofx/Equalizer;->setBandLevel(SS)V

    .line 3422
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v4, v9, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1
    const-string v3, "Translate"

    .line 3427
    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 3428
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->transEqualizer:Landroid/media/audiofx/Equalizer;

    if-eqz v4, :cond_2

    .line 3429
    iget-object v9, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v9, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v3

    int-to-short v3, v3

    invoke-virtual {v4, v1, v3}, Landroid/media/audiofx/Equalizer;->setBandLevel(SS)V

    .line 3433
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v4, v9, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v8, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3
    const-string v3, "Tafsir"

    .line 3437
    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 3438
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafsEqualizer:Landroid/media/audiofx/Equalizer;

    if-eqz p1, :cond_4

    .line 3439
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v4, v0, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-short v0, v0

    invoke-virtual {p1, v1, v0}, Landroid/media/audiofx/Equalizer;->setBandLevel(SS)V

    .line 3443
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v8, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    return-void
.end method

.method private setNewFxReverValue(FLjava/lang/String;)V
    .locals 4

    const/4 v0, -0x1

    .line 3911
    :try_start_0
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x5c9cbc2e

    const/4 v3, 0x1

    if-eq v1, v2, :cond_1

    const v2, 0x5e225876

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "fx_value_room"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const-string v1, "fx_value_FX_Level"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    const/4 v0, 0x0

    :cond_2
    :goto_0
    if-eqz v0, :cond_4

    if-eq v0, v3, :cond_3

    goto :goto_1

    .line 3921
    :cond_3
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz p2, :cond_5

    .line 3922
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    float-to-int p1, p1

    int-to-short p1, p1

    invoke-virtual {p2, p1}, Landroid/media/audiofx/EnvironmentalReverb;->setRoomLevel(S)V

    goto :goto_1

    .line 3914
    :cond_4
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz p2, :cond_5

    .line 3915
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_level:F

    .line 3916
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-virtual {p2, p1}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string p1, "myLogs"

    const-string p2, "Quran_Audio_Service FX \u041e\u0428\u0418\u0411\u041a\u0410 \u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041a\u0418 \u042d\u0424\u0424\u0415\u041a\u0422\u0410 FX \u041e\u0428\u0418\u0411\u041a\u0410 \u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041a\u0418 \u042d\u0424\u0424\u0415\u041a\u0422\u0410 FX \u041e\u0428\u0418\u0411\u041a\u0410 \u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041a\u0418 \u042d\u0424\u0424\u0415\u041a\u0422\u0410 "

    .line 3927
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_1
    return-void
.end method

.method private setNewFxVirtValue(Ljava/lang/String;)V
    .locals 6

    const/4 v0, -0x1

    .line 3935
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    const v2, -0x62ce1e0d

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eq v1, v2, :cond_2

    const v2, 0xd09df2b

    if-eq v1, v2, :cond_1

    const v2, 0x25418fc6

    if-eq v1, v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "Virtualizer_Strength_Translate"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const-string v1, "Virtualizer_Strength_Tafsir"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x2

    goto :goto_0

    :cond_2
    const-string v1, "Virtualizer_Strength_Quran"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const/4 v0, 0x0

    :cond_3
    :goto_0
    if-eqz v0, :cond_6

    if-eq v0, v4, :cond_5

    if-eq v0, v3, :cond_4

    goto :goto_1

    .line 3949
    :cond_4
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    if-eqz v0, :cond_7

    .line 3950
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v2, v2, v5

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    int-to-short p1, p1

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Virtualizer;->setStrength(S)V

    goto :goto_1

    .line 3944
    :cond_5
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    if-eqz v0, :cond_7

    .line 3945
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v2, v2, v5

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    int-to-short p1, p1

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Virtualizer;->setStrength(S)V

    goto :goto_1

    .line 3938
    :cond_6
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    if-eqz v0, :cond_7

    .line 3939
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v2, v2, v5

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    int-to-short p1, p1

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Virtualizer;->setStrength(S)V
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string p1, "myLogs"

    const-string v0, "Quran_Audio_Service FX \u041e\u0428\u0418\u0411\u041a\u0410 \u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041a\u0418 \u042d\u0424\u0424\u0415\u041a\u0422\u0410 FX \u041e\u0428\u0418\u0411\u041a\u0410 \u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041a\u0418 \u042d\u0424\u0424\u0415\u041a\u0422\u0410 FX \u041e\u0428\u0418\u0411\u041a\u0410 \u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041a\u0418 \u042d\u0424\u0424\u0415\u041a\u0422\u0410 "

    .line 3955
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_1
    return-void
.end method

.method private setUpAsForeground()V
    .locals 13

    .line 4098
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNiceReadMode:Z

    if-eqz v0, :cond_0

    return-void

    .line 4101
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->createPendings()V

    .line 4103
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->appContext:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Ling/galgaev/quran/Q_ListMiX;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v2, 0x10008000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    const-string v3, "nomerSuri"

    .line 4104
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    const-string v4, "nomerAya"

    invoke-virtual {v1, v4, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x8000000

    const/4 v4, 0x0

    .line 4103
    invoke-static {v0, v4, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->pi:Landroid/app/PendingIntent;

    .line 4110
    :try_start_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0801fe

    .line 4111
    invoke-static {v0, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 4112
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    .line 4113
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    .line 4114
    new-instance v5, Landroid/graphics/drawable/ColorDrawable;

    iget-object v6, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->appContext:Landroid/content/Context;

    const v7, 0x7f0600f9

    invoke-static {v6, v7}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v6

    invoke-direct {v5, v6}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    mul-int/lit8 v6, v1, 0x2

    mul-int/lit8 v7, v2, 0x2

    .line 4115
    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v6, v7, v8}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v6

    .line 4116
    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v6}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 4117
    invoke-virtual {v7}, Landroid/graphics/Canvas;->getWidth()I

    move-result v8

    invoke-virtual {v7}, Landroid/graphics/Canvas;->getHeight()I

    move-result v9

    invoke-virtual {v5, v4, v4, v8, v9}, Landroid/graphics/drawable/ColorDrawable;->setBounds(IIII)V

    .line 4118
    invoke-virtual {v5, v7}, Landroid/graphics/drawable/ColorDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 4119
    div-int/lit8 v1, v1, 0x2

    int-to-float v1, v1

    div-int/lit8 v2, v2, 0x2

    int-to-float v2, v2

    const/4 v5, 0x0

    invoke-virtual {v7, v0, v1, v2, v5}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 4120
    iput-object v6, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationIcon:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    const-string v0, "\u0425\u0432\u0430\u043b\u0430 \u0410\u043b\u043b\u0430\u0445\u0443"

    .line 4128
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1

    const-wide/16 v5, 0x0

    const-string v2, "\u0441\u0442\u043e\u043f"

    const v7, 0x7f0801f3

    const v8, 0x7f1000b7

    const v9, 0x7f0801f9

    if-nez v1, :cond_1

    .line 4129
    :try_start_2
    new-instance v1, Landroidx/core/app/NotificationCompat$Builder;

    iget-object v10, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->appContext:Landroid/content/Context;

    invoke-direct {v1, v10}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    .line 4130
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    .line 4131
    invoke-virtual {v1, v9}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    iget v10, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationColor:I

    .line 4132
    invoke-virtual {v1, v10}, Landroidx/core/app/NotificationCompat$Builder;->setColor(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 4133
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 4134
    invoke-virtual {p0, v8}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v1, v10}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    iget-object v10, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->pi:Landroid/app/PendingIntent;

    .line 4135
    invoke-virtual {v1, v10}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 4136
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 4137
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    const v10, 0x7f0801ee

    const-string v11, "\u041d\u0430\u0437\u0430\u0434"

    iget-object v12, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->previousIntent:Landroid/app/PendingIntent;

    .line 4139
    invoke-virtual {v1, v10, v11, v12}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    const v10, 0x7f0801f0

    const-string v11, "\u041f\u0430\u0443\u0437\u0430"

    iget-object v12, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->pause_play_Intent:Landroid/app/PendingIntent;

    .line 4140
    invoke-virtual {v1, v10, v11, v12}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    const v10, 0x7f0801ef

    const-string v11, "\u0412\u043f\u0435\u0440\u0435\u0434"

    iget-object v12, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->nextIntent:Landroid/app/PendingIntent;

    .line 4141
    invoke-virtual {v1, v10, v11, v12}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    iget-object v10, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopIntent:Landroid/app/PendingIntent;

    .line 4142
    invoke-virtual {v1, v7, v2, v10}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 4143
    invoke-virtual {v1, v4}, Landroidx/core/app/NotificationCompat$Builder;->setShowWhen(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 4144
    invoke-virtual {v1, v5, v6}, Landroidx/core/app/NotificationCompat$Builder;->setWhen(J)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    iget-object v10, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationIcon:Landroid/graphics/Bitmap;

    .line 4145
    invoke-virtual {v1, v10}, Landroidx/core/app/NotificationCompat$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4152
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setTicker(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4153
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4155
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    if-nez v1, :cond_2

    .line 4156
    new-instance v1, Landroidx/core/app/NotificationCompat$Builder;

    iget-object v10, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->appContext:Landroid/content/Context;

    invoke-direct {v1, v10}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    .line 4157
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    .line 4158
    invoke-virtual {v1, v9}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    iget v9, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationColor:I

    .line 4159
    invoke-virtual {v1, v9}, Landroidx/core/app/NotificationCompat$Builder;->setColor(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 4160
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 4161
    invoke-virtual {p0, v8}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getString(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v1, v8}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    iget-object v8, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->pi:Landroid/app/PendingIntent;

    .line 4162
    invoke-virtual {v1, v8}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 4163
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 4164
    invoke-virtual {v1, v3}, Landroidx/core/app/NotificationCompat$Builder;->setPriority(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    const v8, 0x7f0801f2

    const-string v9, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    iget-object v10, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->settingsIntent:Landroid/app/PendingIntent;

    .line 4166
    invoke-virtual {v1, v8, v9, v10}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    const v8, 0x7f0801f1

    const v9, 0x7f10018a

    .line 4167
    invoke-virtual {p0, v9}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getString(I)Ljava/lang/String;

    move-result-object v9

    iget-object v10, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->pause_play_Intent:Landroid/app/PendingIntent;

    invoke-virtual {v1, v8, v9, v10}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    iget-object v8, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopIntent:Landroid/app/PendingIntent;

    .line 4168
    invoke-virtual {v1, v7, v2, v8}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 4169
    invoke-virtual {v1, v4}, Landroidx/core/app/NotificationCompat$Builder;->setShowWhen(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    .line 4170
    invoke-virtual {v1, v5, v6}, Landroidx/core/app/NotificationCompat$Builder;->setWhen(J)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationIcon:Landroid/graphics/Bitmap;

    .line 4171
    invoke-virtual {v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4178
    :cond_2
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v1, v0}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    const/4 v0, 0x4

    .line 4180
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v1}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v1

    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startForeground(ILandroid/app/Notification;)V
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 4183
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 4184
    iput-boolean v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNotifError:Z

    :goto_0
    return-void
.end method

.method private setVirtualizationFX(Ljava/lang/String;)V
    .locals 8

    .line 3281
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x65d76a97

    const-string v2, "Virtualizer_OnOff_Quran"

    const-string v3, "Virtualizer_OnOff_Tafsir"

    const-string v4, "Virtualizer_OnOff_Translate"

    const/4 v5, 0x2

    const/4 v6, 0x1

    const/4 v7, 0x0

    if-eq v0, v1, :cond_2

    const v1, -0xa058b98

    if-eq v0, v1, :cond_1

    const v1, 0x7b6b3116

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x0

    goto :goto_1

    :cond_1
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x2

    goto :goto_1

    :cond_2
    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_3

    const/4 p1, 0x1

    goto :goto_1

    :cond_3
    :goto_0
    const/4 p1, -0x1

    :goto_1
    const/4 v0, 0x0

    if-eqz p1, :cond_8

    if-eq p1, v6, :cond_6

    if-eq p1, v5, :cond_4

    goto/16 :goto_2

    .line 3316
    :cond_4
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, v3, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 3318
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    and-int/2addr p1, v1

    if-eqz p1, :cond_5

    .line 3320
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v0, v0, v7

    const-string v1, "Virtualizer_Strength_Tafsir"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 3321
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_a

    const-string v0, "myLogs"

    const-string v1, " isONvirTafs & play_Tafsir  "

    .line 3322
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3323
    new-instance v0, Landroid/media/audiofx/Virtualizer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v1

    invoke-direct {v0, v7, v1}, Landroid/media/audiofx/Virtualizer;-><init>(II)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    .line 3324
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    invoke-virtual {v0, v6}, Landroid/media/audiofx/Virtualizer;->setEnabled(Z)I

    .line 3325
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    int-to-short p1, p1

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Virtualizer;->setStrength(S)V

    goto/16 :goto_2

    .line 3327
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    if-eqz p1, :cond_a

    .line 3328
    invoke-virtual {p1}, Landroid/media/audiofx/Virtualizer;->release()V

    .line 3329
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    goto/16 :goto_2

    .line 3300
    :cond_6
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, v4, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 3302
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    and-int/2addr p1, v1

    if-eqz p1, :cond_7

    .line 3303
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v0, v0, v7

    const-string v1, "Virtualizer_Strength_Translate"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 3304
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_a

    .line 3305
    new-instance v1, Landroid/media/audiofx/Virtualizer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0

    invoke-direct {v1, v7, v0}, Landroid/media/audiofx/Virtualizer;-><init>(II)V

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    .line 3306
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    invoke-virtual {v0, v6}, Landroid/media/audiofx/Virtualizer;->setEnabled(Z)I

    .line 3307
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    int-to-short p1, p1

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Virtualizer;->setStrength(S)V

    goto :goto_2

    .line 3309
    :cond_7
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    if-eqz p1, :cond_a

    .line 3310
    invoke-virtual {p1}, Landroid/media/audiofx/Virtualizer;->release()V

    .line 3311
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    goto :goto_2

    .line 3284
    :cond_8
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 3285
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    and-int/2addr p1, v1

    if-eqz p1, :cond_9

    .line 3286
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v0, v0, v7

    const-string v1, "Virtualizer_Strength_Quran"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 3287
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_a

    .line 3288
    new-instance v1, Landroid/media/audiofx/Virtualizer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0

    invoke-direct {v1, v7, v0}, Landroid/media/audiofx/Virtualizer;-><init>(II)V

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    .line 3289
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    invoke-virtual {v0, v6}, Landroid/media/audiofx/Virtualizer;->setEnabled(Z)I

    .line 3290
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    int-to-short p1, p1

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Virtualizer;->setStrength(S)V

    goto :goto_2

    .line 3292
    :cond_9
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    if-eqz p1, :cond_a

    .line 3293
    invoke-virtual {p1}, Landroid/media/audiofx/Virtualizer;->release()V

    .line 3294
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    :cond_a
    :goto_2
    return-void
.end method

.method private showNotification()V
    .locals 11

    .line 3964
    const-class v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    new-instance v1, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f0c00ad

    invoke-direct {v1, v2, v3}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 3965
    new-instance v2, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f0c00ae

    invoke-direct {v2, v3, v4}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    const/4 v3, 0x0

    const v4, 0x7f0902e5

    .line 3968
    invoke-virtual {v1, v4, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    const v4, 0x7f0902e1

    const/16 v5, 0x8

    .line 3969
    invoke-virtual {v1, v4, v5}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 3970
    invoke-static {p0}, Ling/galgaev/quran/common/PlayQuran_Constant;->getDefaultPlayerIcon(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    .line 3972
    new-instance v4, Landroid/content/Intent;

    const-class v5, Ling/galgaev/quran/Q_ListMiX;

    invoke-direct {v4, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "ing.galgaev.quran.service.Quran_Audio_Service"

    .line 3973
    invoke-virtual {v4, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const v5, 0x10008000

    .line 3974
    invoke-virtual {v4, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 3976
    invoke-static {p0, v3, v4, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 3978
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v6, 0x4

    const-string v7, "MP_NEW_STATE"

    .line 3980
    invoke-virtual {v5, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3981
    invoke-static {p0, v3, v5, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    .line 3983
    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v9, 0x7

    .line 3985
    invoke-virtual {v8, v7, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3986
    invoke-static {p0, v3, v8, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v8

    .line 3988
    new-instance v9, Landroid/content/Intent;

    invoke-direct {v9, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 3990
    invoke-virtual {v9, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3991
    invoke-static {p0, v3, v9, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v9

    .line 3993
    new-instance v10, Landroid/content/Intent;

    invoke-direct {v10, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x6

    .line 3996
    invoke-virtual {v10, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 3997
    invoke-static {p0, v3, v10, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const v3, 0x7f0902e8

    .line 3999
    invoke-virtual {v1, v3, v8}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 4000
    invoke-virtual {v2, v3, v8}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const v7, 0x7f0902e7

    .line 4002
    invoke-virtual {v1, v7, v9}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 4003
    invoke-virtual {v2, v7, v9}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const v7, 0x7f0902e9

    .line 4005
    invoke-virtual {v1, v7, v5}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 4006
    invoke-virtual {v2, v7, v5}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const v5, 0x7f0902e4

    .line 4008
    invoke-virtual {v1, v5, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 4009
    invoke-virtual {v2, v5, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const v0, 0x7f0800c3

    .line 4011
    invoke-virtual {v1, v3, v0}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 4012
    invoke-virtual {v2, v3, v0}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const-string v0, "Song Title"

    const v3, 0x7f0902ea

    .line 4014
    invoke-virtual {v1, v3, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 4015
    invoke-virtual {v2, v3, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    const-string v0, "Artist Name"

    const v3, 0x7f0902e3

    .line 4017
    invoke-virtual {v1, v3, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 4018
    invoke-virtual {v2, v3, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    const v0, 0x7f0902e2

    const-string v3, "Album Name"

    .line 4020
    invoke-virtual {v2, v0, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 4025
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->nBuilder:Landroid/app/Notification;

    .line 4028
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->nBuilder:Landroid/app/Notification;

    iput-object v1, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 4031
    iput-object v2, v0, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    const/4 v1, 0x2

    .line 4034
    iput v1, v0, Landroid/app/Notification;->flags:I

    const v1, 0x7f0801fe

    .line 4035
    iput v1, v0, Landroid/app/Notification;->icon:I

    .line 4036
    iput-object v4, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    .line 4037
    invoke-virtual {p0, v6, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startForeground(ILandroid/app/Notification;)V

    return-void
.end method

.method private softVolume_IN()V
    .locals 2

    .line 1712
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSoftVolume_IN:Z

    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isFirtsSAWvolIn:Z

    or-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 1714
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getMaxVolume()F

    move-result v0

    const v1, 0x3e99999a    # 0.3f

    mul-float v0, v0, v1

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->soundVolume:F

    .line 1715
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getMaxVolume()F

    move-result v0

    mul-float v0, v0, v1

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumeIST_CURVE:F

    .line 1717
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumeInSoftTime:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volUpper:Ljava/lang/Thread;

    .line 1718
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volUpper:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x0

    .line 1719
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isFirtsSAWvolIn:Z

    :cond_0
    return-void
.end method

.method private starsChtechi()Z
    .locals 5

    .line 3192
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isStarDynamChtech:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v3, 0x0

    if-eq v2, v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    or-int/2addr v0, v2

    if-eqz v0, :cond_1

    return v3

    .line 3196
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stars:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_2

    return v3

    .line 3202
    :cond_2
    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    .line 3203
    invoke-virtual {v2, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    .line 3206
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stars:Ljava/util/Set;

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v4, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 3208
    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 3209
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v2, v2, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_values_bezinterval:[Ljava/lang/String;

    aget-object v2, v2, v0

    .line 3211
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastBezIntervalQuranChtec:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 3212
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->indx_Cthec:I

    .line 3213
    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    .line 3215
    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastBezIntervalQuranChtec:Ljava/lang/String;

    .line 3221
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopThread()V

    .line 3222
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseMPresource(Landroid/media/MediaPlayer;)V

    const/4 v0, 0x0

    .line 3223
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    .line 3225
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startOneObject()V

    return v1

    :cond_3
    return v3
.end method

.method private startFirstPlay()V
    .locals 7

    .line 707
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNiceReadMode:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->successfullyRetrievedAudioFocus()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "myLogs"

    const-string v1, "---                 ---\u041f\u0415\u0420\u0412\u042b\u0419 \u043f\u0443\u0441\u043a \u041f\u0420\u041e\u0418\u0413\u0420\u042b\u0412\u0410\u0422\u0415\u041b\u042f"

    .line 714
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 717
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 718
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 719
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 720
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 729
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->state_PREPARING()V

    .line 731
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ktoBudetIgratPervim()V

    .line 733
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bismillah()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 737
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_Constant;->juze_number(II)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastJuzeNum:I

    .line 738
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafsirFile_name(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastTafsirFileName:Ljava/lang/String;

    .line 748
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->fileExist(I)Z

    move-result v0

    if-nez v0, :cond_3

    .line 750
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->firstDownload:Ling/galgaev/quran/download/DownloadInetFile;

    .line 751
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->firstDownload:Ling/galgaev/quran/download/DownloadInetFile;

    if-eqz v0, :cond_4

    .line 754
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timerDownloadKill()V

    .line 758
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    .line 759
    new-instance v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->firstDownload:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-direct {v2, p0, v1, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;)V

    const-wide/16 v3, 0x3e8

    const-wide/16 v5, 0x1f4

    .line 762
    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_0

    .line 769
    :cond_3
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playNOW()V

    :cond_4
    :goto_0
    return-void
.end method

.method private startOneObject()V
    .locals 7

    const-string v0, "myLogs"

    const-string v1, "---\u041e\u0431\u043d\u043e\u0432\u043b\u044f\u0435\u043c \u041e\u0434\u0438\u043d \u041e\u0411\u042a\u0415\u041a\u0422 \u041f\u0420\u041e\u0418\u0413\u0420\u042b\u0412\u0410\u0422\u0415\u041b\u042f"

    .line 776
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 782
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopThread()V

    .line 785
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->state_PREPARING()V

    .line 799
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->fileExist(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 801
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->firstDownload:Ling/galgaev/quran/download/DownloadInetFile;

    .line 802
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->firstDownload:Ling/galgaev/quran/download/DownloadInetFile;

    if-eqz v0, :cond_1

    .line 805
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timerDownloadKill()V

    .line 809
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    .line 810
    new-instance v2, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->firstDownload:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-direct {v2, p0, v1, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyTimerTask;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;)V

    const-wide/16 v3, 0x3e8

    const-wide/16 v5, 0x1f4

    .line 813
    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_0

    .line 820
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playNOW()V

    :cond_1
    :goto_0
    return-void
.end method

.method private startThreadWait_OneAya_End()V
    .locals 2

    const/4 v0, 0x0

    .line 1102
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isStopAudioPotok:Z

    .line 1103
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->currentAudioPositionMP:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioThread:Ljava/lang/Thread;

    .line 1104
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private state_END()V
    .locals 3

    const-string v0, "myLogs"

    const-string v1, "state_END"

    .line 2641
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 2643
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerState:I

    const/16 v0, 0x9

    const-wide/16 v1, -0x1

    .line 2644
    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vSendBroadcast(IJ)V

    .line 2645
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->pauseNotification()V

    return-void
.end method

.method private state_PAUSE()V
    .locals 3

    const-string v0, "myLogs"

    const-string v1, "state_PAUSE"

    .line 2631
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 2633
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerState:I

    const-wide/16 v1, -0x1

    .line 2634
    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vSendBroadcast(IJ)V

    .line 2635
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->pauseNotification()V

    return-void
.end method

.method private state_PLAY()V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "state_PLAY"

    .line 2619
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2620
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 2622
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerState:I

    const-wide/16 v2, -0x1

    .line 2623
    invoke-virtual {p0, v1, v2, v3}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vSendBroadcast(IJ)V

    .line 2625
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->updateNotification()V

    :cond_0
    return-void
.end method

.method private state_PREPARING()V
    .locals 1

    .line 2723
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->state_PLAY()V

    const/4 v0, 0x3

    .line 2725
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerState:I

    return-void
.end method

.method private stopDownloadTask()V
    .locals 2

    .line 2606
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 2607
    invoke-virtual {v0, v1}, Ling/galgaev/quran/download/DownloadInetFile;->cancel(Z)Z

    :cond_0
    return-void
.end method

.method private successfullyRetrievedAudioFocus()Z
    .locals 3

    .line 387
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->am:Landroid/media/AudioManager;

    const/4 v1, 0x1

    const/4 v2, 0x3

    invoke-virtual {v0, p0, v2, v1}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result v0

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method private switchToNextSURA()V
    .locals 3

    .line 1504
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    const/16 v1, 0x72

    if-ge v0, v1, :cond_1

    const/4 v1, 0x1

    add-int/2addr v0, v1

    .line 1505
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    .line 1506
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0421\u043b\u0435\u0434. \u0441\u0443\u0440\u0430 "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "myLogs"

    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1508
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    if-eqz v0, :cond_0

    .line 1512
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    invoke-virtual {v0, v2, v1}, Ling/galgaev/quran/Q_ListMiX;->someEvent(II)V

    .line 1517
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    :cond_1
    return-void
.end method

.method private tafsirFileChanged()Z
    .locals 4

    .line 3056
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    return v1

    .line 3060
    :cond_0
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-direct {p0, v0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafsirFile_name(II)Ljava/lang/String;

    move-result-object v0

    .line 3062
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastTafsirFileName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 3063
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastTafsirFileName:Ljava/lang/String;

    return v1

    .line 3067
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "tafsirChanged - - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3068
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastTafsirFileName:Ljava/lang/String;

    return v3
.end method

.method private tafsirFile_name(II)Ljava/lang/String;
    .locals 2

    .line 3074
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    invoke-virtual {v0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Constant;->tafsirFile_number(II)Ljava/lang/String;

    move-result-object v0

    .line 3076
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    const-string v1, "SIMPLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 3077
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->xxx_or_yyyxxx_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_0
    return-object v0
.end method

.method private tafsir_mp3_adress(II)Ljava/lang/String;
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-le p1, v1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    :goto_0
    const/16 v3, 0x3c

    if-ge p1, v3, :cond_1

    const/4 v0, 0x1

    :cond_1
    and-int/2addr v0, v2

    if-eqz v0, :cond_2

    .line 3085
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecSwitcher()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->tafsirFile_name(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".mp3"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3088
    :cond_2
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->xxx_or_yyyxxx_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private visualChangesLV(I)V
    .locals 3

    .line 2678
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->intentBroadcast:Landroid/content/Intent;

    const-string v1, "status"

    const/16 v2, 0xb

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2679
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->intentBroadcast:Landroid/content/Intent;

    const-string v1, "result"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2680
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->intentBroadcast:Landroid/content/Intent;

    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-eqz v0, :cond_0

    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    const-string v1, "MP_TEXT_PLAYING"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2681
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->intentBroadcast:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private xxx_or_yyyxxx_mp3_adress(II)Ljava/lang/String;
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

    .line 3115
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_2
    if-gt p1, v2, :cond_3

    .line 3117
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    if-le p1, v4, :cond_4

    .line 3119
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_4
    move-object p1, v7

    .line 3123
    :goto_2
    iget-boolean v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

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

    .line 3130
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_8
    if-le p2, v4, :cond_9

    .line 3132
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_9
    if-gt p2, v2, :cond_a

    .line 3135
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 3143
    :cond_a
    :goto_5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecSwitcher()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".mp3"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3144
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, " xxx_or_yyyxxx_mp3_adress  - "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "myLogs"

    invoke-static {v0, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method


# virtual methods
.method public PlayNewPOSITION(II)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "PlayNewPOSITION()"

    .line 2732
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2734
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-eqz v0, :cond_0

    .line 2735
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    goto :goto_0

    .line 2737
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseNowPlayMP()V

    .line 2739
    :goto_0
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    .line 2740
    iput p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    .line 2742
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPrefLoad()V

    .line 2748
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    return-void
.end method

.method public getAudioIntent(I)Landroid/content/Intent;
    .locals 2

    .line 4060
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "MP_NEW_STATE"

    .line 4061
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-object v0
.end method

.method public getAyaCurrentPos()I
    .locals 3

    .line 3701
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mpIsPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3702
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-eqz v0, :cond_0

    .line 3704
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timingList:Ljava/util/List;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v0, v1

    return v0

    .line 3706
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    return v0

    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method public getAyaUri()Landroid/net/Uri;
    .locals 2

    .line 2426
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->fileExist(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2427
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->makeURI(II)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDurationAya()I
    .locals 3

    .line 3692
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-eqz v0, :cond_0

    .line 3694
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timingList:Ljava/util/List;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timingList:Ljava/util/List;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v0, v1

    return v0

    .line 3696
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    return v0
.end method

.method public getExternalStorageFiles()[Ljava/io/File;
    .locals 2

    .line 619
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    .line 620
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 622
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImyaChteca()Ljava/lang/String;
    .locals 3

    .line 2422
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->indx_Cthec:I

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_Constant;->getImyaChteca(ZI)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method includeMediaSession()V
    .locals 3

    .line 395
    new-instance v0, Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-direct {v0, v1, v2}, Landroid/support/v4/media/session/MediaSessionCompat;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    .line 398
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setFlags(I)V

    .line 403
    new-instance v0, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    invoke-direct {v0}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;-><init>()V

    const-wide/16 v1, 0x237

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->setActions(J)Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mStateBuilder:Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    .line 410
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mStateBuilder:Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    invoke-virtual {v1}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->build()Landroid/support/v4/media/session/PlaybackStateCompat;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setPlaybackState(Landroid/support/v4/media/session/PlaybackStateCompat;)V

    .line 413
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    new-instance v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MySessionCallback;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$MySessionCallback;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;Ling/galgaev/quran/service/Quran_Audio_Service_rel$1;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setCallback(Landroid/support/v4/media/session/MediaSessionCompat$Callback;)V

    .line 416
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat;->getSessionToken()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object v0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setSessionToken(Landroid/support/v4/media/session/MediaSessionCompat$Token;)V

    .line 417
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setActive(Z)V

    return-void
.end method

.method public killPlayer()V
    .locals 3

    const/4 v0, 0x6

    const-wide/16 v1, -0x1

    .line 2799
    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vSendBroadcast(IJ)V

    .line 2801
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timerDownloadKill()V

    .line 2803
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    .line 2804
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseOldMP()V

    .line 2805
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopDownloadTask()V

    .line 2807
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseMPresource(Landroid/media/MediaPlayer;)V

    const/4 v0, 0x0

    .line 2808
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 2811
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stop()V

    return-void
.end method

.method public mpIsPlaying()Z
    .locals 1

    .line 3713
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 3714
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onAudioFocusChange(I)V
    .locals 4

    .line 523
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Quran_Audio_Service \u0410\u0443\u0434\u0438\u043e \u0424\u041e\u041a\u0423\u0421 \u0438\u0437\u043c\u0435\u043d\u0438\u043b\u0441\u044f "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x3

    if-eq p1, v0, :cond_b

    const/4 v0, -0x2

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eq p1, v0, :cond_7

    const/4 v0, -0x1

    if-eq p1, v0, :cond_3

    if-eq p1, v2, :cond_0

    goto :goto_4

    .line 545
    :cond_0
    iget-boolean p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isFocusLoss:Z

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    and-int/2addr p1, v0

    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerState:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    and-int/2addr p1, v2

    if-eqz p1, :cond_b

    .line 546
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isFocusLoss:Z

    .line 547
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mpSetPlay()V

    goto :goto_4

    .line 527
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    :goto_2
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerState:I

    if-ne v0, v2, :cond_5

    const/4 v1, 0x1

    :cond_5
    and-int/2addr p1, v1

    if-eqz p1, :cond_6

    .line 528
    iput-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isFocusLoss:Z

    .line 530
    :cond_6
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mpSetPause()V

    goto :goto_4

    .line 534
    :cond_7
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    goto :goto_3

    :cond_8
    const/4 p1, 0x0

    :goto_3
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerState:I

    if-ne v0, v2, :cond_9

    const/4 v1, 0x1

    :cond_9
    and-int/2addr p1, v1

    if-eqz p1, :cond_a

    .line 535
    iput-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isFocusLoss:Z

    .line 537
    :cond_a
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mpSetPause()V

    :cond_b
    :goto_4
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "Quran_Audio_Service onBind()"

    .line 558
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 564
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->binder:Ling/galgaev/quran/service/Quran_Audio_Service_rel$MyBinder;

    return-object p1
.end method

.method public onCancelled()V
    .locals 3

    const/16 v0, 0x2be

    const-wide/16 v1, -0x1

    .line 2269
    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vSendBroadcast(IJ)V

    return-void
.end method

.method public onCreate()V
    .locals 2

    .line 209
    invoke-super {p0}, Landroidx/media/MediaBrowserServiceCompat;->onCreate()V

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service onCreate"

    .line 210
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Quran_Audio_Service \u0421\u043e\u0437\u0434\u0430\u043b\u0438 \u041f\u041b\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0420"

    .line 211
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 215
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    if-eqz v0, :cond_0

    .line 216
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->killPlayer()V

    .line 219
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->handler:Landroid/os/Handler;

    .line 223
    iput-object p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    .line 224
    new-instance v0, Ling/galgaev/quran/download/MyFileChecker;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    .line 225
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Constant;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Constant;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    .line 230
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v0

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getKol_aya_v_surah()[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->kol_ayatov:[I

    .line 231
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    invoke-static {v0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vaiQURANdir:Ljava/lang/String;

    .line 232
    sget-object v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vaiQURANdir:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 233
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stop()V

    .line 236
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getExternalStorageFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_2

    .line 238
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->handler:Landroid/os/Handler;

    new-instance v1, Ling/galgaev/quran/service/Quran_Audio_Service_rel$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$1;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 249
    :cond_2
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033368

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sur_names_rus:[Ljava/lang/String;

    .line 250
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ing.galgaev.quran.service.Quran_Audio_Service_BROADCAST"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->intentBroadcast:Landroid/content/Intent;

    const-string v0, "audio"

    .line 253
    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->am:Landroid/media/AudioManager;

    .line 255
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->includeMediaSession()V

    .line 260
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->initNoisyReceiver()V

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 593
    invoke-super {p0}, Landroidx/media/MediaBrowserServiceCompat;->onDestroy()V

    .line 595
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    .line 596
    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 598
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->am:Landroid/media/AudioManager;

    invoke-virtual {v0, p0}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    .line 599
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNoisyReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 600
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat;->release()V

    .line 601
    invoke-static {p0}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationManagerCompat;->cancel(I)V

    .line 603
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    const/4 v1, 0x0

    iput-object v1, v0, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service onDestroy"

    .line 605
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDowloadComplite(Ljava/lang/Integer;)V
    .locals 2

    const/16 p1, 0x2be

    const-wide/16 v0, -0x1

    .line 2255
    invoke-virtual {p0, p1, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vSendBroadcast(IJ)V

    return-void
.end method

.method public onGetRoot(Ljava/lang/String;ILandroid/os/Bundle;)Landroidx/media/MediaBrowserServiceCompat$BrowserRoot;
    .locals 0

    .line 570
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 571
    new-instance p1, Landroidx/media/MediaBrowserServiceCompat$BrowserRoot;

    const p3, 0x7f1000b7

    invoke-virtual {p0, p3}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getString(I)Ljava/lang/String;

    move-result-object p3

    invoke-direct {p1, p3, p2}, Landroidx/media/MediaBrowserServiceCompat$BrowserRoot;-><init>(Ljava/lang/String;Landroid/os/Bundle;)V

    return-object p1

    :cond_0
    return-object p2
.end method

.method public onLoadChildren(Ljava/lang/String;Landroidx/media/MediaBrowserServiceCompat$Result;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Landroidx/media/MediaBrowserServiceCompat$Result<",
            "Ljava/util/List<",
            "Landroid/support/v4/media/MediaBrowserCompat$MediaItem;",
            ">;>;)V"
        }
    .end annotation

    const/4 p1, 0x0

    .line 579
    invoke-virtual {p2, p1}, Landroidx/media/MediaBrowserServiceCompat$Result;->sendResult(Ljava/lang/Object;)V

    return-void
.end method

.method public varargs onProgress([Ljava/lang/Long;)V
    .locals 2

    const/4 v0, 0x0

    .line 2260
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    const/16 p1, 0x2bd

    invoke-virtual {p0, p1, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vSendBroadcast(IJ)V

    return-void
.end method

.method public onRebind(Landroid/content/Intent;)V
    .locals 1

    .line 583
    invoke-super {p0, p1}, Landroidx/media/MediaBrowserServiceCompat;->onRebind(Landroid/content/Intent;)V

    const-string p1, "myLogs"

    const-string v0, "Quran_Audio_Service onRebind"

    .line 584
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 9

    .line 3823
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Quran_Audio_Service onSharedPreferenceChanged "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3826
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, -0x1

    .line 3828
    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v1

    const-string v2, "fx_value_room"

    const-string v3, "fx_value_FX_Level"

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x4

    const/4 v7, 0x0

    const/4 v8, 0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x4

    goto :goto_0

    :sswitch_1
    const-string v1, "volume_Perevod"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :sswitch_2
    const-string v1, "volume_Tafsir"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x0

    goto :goto_0

    :sswitch_3
    const-string v1, "volume_Quran"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x2

    goto :goto_0

    :sswitch_4
    invoke-virtual {p2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const/4 v0, 0x3

    :cond_0
    :goto_0
    if-eqz v0, :cond_e

    const/high16 v1, 0x3f800000    # 1.0f

    if-eq v0, v8, :cond_d

    if-eq v0, v5, :cond_c

    if-eq v0, v4, :cond_b

    if-eq v0, v6, :cond_a

    const-string v0, "Virtualizer_OnOff"

    .line 3851
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3852
    invoke-direct {p0, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setVirtualizationFX(Ljava/lang/String;)V

    return-void

    :cond_1
    const-string v0, "Virtualizer_Strength"

    .line 3856
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 3857
    invoke-direct {p0, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setNewFxVirtValue(Ljava/lang/String;)V

    return-void

    :cond_2
    const-string v0, "Equalizer_OnOff"

    .line 3861
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 3862
    invoke-direct {p0, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setEqualizerFX(Ljava/lang/String;)V

    return-void

    :cond_3
    const-string v0, "_band_freq_"

    .line 3867
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3868
    invoke-direct {p0, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setNewEqualizerFreqValue(Ljava/lang/String;)V

    return-void

    :cond_4
    const-string v0, "reverb_OnOff_Quran"

    .line 3872
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "reverb_inEND_OnOff_Quran"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v1, v3

    if-eqz v1, :cond_8

    .line 3874
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->removeAudioFX()V

    .line 3876
    invoke-interface {p1, v0, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 3877
    iput-boolean v8, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranALL:Z

    .line 3878
    iget-boolean p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-eqz p2, :cond_5

    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    goto :goto_1

    :cond_5
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    :goto_1
    invoke-direct {p0, p2, v8}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->reverbation_ALL_Aya(Landroid/media/MediaPlayer;Z)V

    .line 3881
    :cond_6
    invoke-interface {p1, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 3882
    iput-boolean v8, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranEND:Z

    .line 3883
    iget-boolean p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    iget-boolean p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranEND:Z

    and-int/2addr p1, p2

    if-eqz p1, :cond_7

    iget p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    if-ne p1, v8, :cond_7

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->kolichestvo_Vosproizvodimogo_AudioTexta()I

    move-result p1

    if-ne p1, v8, :cond_7

    .line 3884
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-direct {p0, p1, v8}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->reverbationIn_Aya_END(Landroid/media/MediaPlayer;Z)V

    :cond_7
    return-void

    .line 3890
    :cond_8
    sget-object p1, Ling/galgaev/quran/menu/MenuF_Audio;->DATA_PATH:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 3891
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->pathFolderChanged()V

    return-void

    .line 3895
    :cond_9
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->someChanged()V

    goto :goto_2

    .line 3847
    :cond_a
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    aget v0, v0, v6

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0, p1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setNewFxReverValue(FLjava/lang/String;)V

    return-void

    .line 3843
    :cond_b
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    aget v0, v0, v7

    int-to-float v0, v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    invoke-direct {p0, p1, v3}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setNewFxReverValue(FLjava/lang/String;)V

    return-void

    .line 3839
    :cond_c
    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setNewVolumeQuran(F)V

    return-void

    .line 3835
    :cond_d
    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setNewVolumePerevod(F)V

    return-void

    :cond_e
    const v0, 0x3f19999a    # 0.6f

    .line 3831
    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setNewVolumeTafsir(F)V

    return-void

    .line 3899
    :cond_f
    :goto_2
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_10

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_10

    .line 3900
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->someChanged()V

    .line 3903
    :cond_10
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPrefLoad()V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x5c9cbc2e -> :sswitch_4
        -0x52339a0a -> :sswitch_3
        0xfbfdb88 -> :sswitch_2
        0x1c18f89e -> :sswitch_1
        0x5e225876 -> :sswitch_0
    .end sparse-switch
.end method

.method public onStart()V
    .locals 0

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 7

    .line 270
    iput p3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startId:I

    .line 273
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Quran_Audio_Service onStartCommand startId = "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string p3, "myLogs"

    invoke-static {p3, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p2, -0x1

    const-string v0, "MP_NEW_STATE"

    .line 274
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 276
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Quran_Audio_Service onStartCommand() newState "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eq v0, p2, :cond_8

    .line 283
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getApplication()Landroid/app/Application;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/MyApp;

    iget-object v1, v1, Ling/galgaev/quran/MyApp;->playerSD_Others:Ling/galgaev/quran/service/BonusPlayerService;

    if-eqz v1, :cond_0

    const-string v1, "Quran_Audio_Service MAIN playerSD_common!=null"

    .line 284
    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 285
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getApplication()Landroid/app/Application;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/MyApp;

    iget-object v1, v1, Ling/galgaev/quran/MyApp;->playerSD_Others:Ling/galgaev/quran/service/BonusPlayerService;

    invoke-virtual {v1}, Ling/galgaev/quran/service/BonusPlayerService;->killServiceBonusPlayer()V

    :cond_0
    const/16 v1, 0x1f4

    const-string v2, "posAya"

    const-string v3, "posSura"

    if-ne v0, v1, :cond_1

    const-string v1, "Quran_Audio_Service MP_NICE_READ_MODE"

    .line 289
    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 290
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNiceReadMode:Z

    .line 291
    invoke-virtual {p1, v3, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    .line 292
    invoke-virtual {p1, v2, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    const-string v4, "nice_read_aya_end"

    .line 293
    invoke-virtual {p1, v4, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopLastAyaRolik:I

    const-string v4, "nice_read_Chtec"

    .line 294
    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    .line 295
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-boolean v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    iget-object v6, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Ling/galgaev/quran/common/PlayQuran_Constant;->getChtecIndex(ZLjava/lang/String;)I

    move-result v4

    iput v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->indx_Cthec:I

    .line 296
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    .line 299
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPrefLoadNiceRead()V

    .line 300
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0427\u0442\u0435\u0446 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u0418\u043d\u0434\u0435\u043a\u0441 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->indx_Cthec:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 301
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    :cond_1
    const/16 v1, 0x64

    if-ne v0, v1, :cond_3

    const-string v1, "Quran_Audio_Service MP_TURN_ON_OR_NEWPOS"

    .line 306
    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 307
    invoke-virtual {p1, v3, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    .line 308
    invoke-virtual {p1, v2, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    .line 310
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getNewPref(Landroid/content/Intent;)V

    .line 312
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v1, :cond_2

    .line 313
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Quran_Audio_Service MP_TURN_ON_OR_NEWPOS mediaPlayer == null  \u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418 = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->whatPlayer:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "notification"

    .line 314
    invoke-virtual {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationManager:Landroid/app/NotificationManager;

    .line 316
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setUpAsForeground()V

    .line 318
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    goto :goto_0

    .line 320
    :cond_2
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-virtual {p0, v1, v4}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->PlayNewPOSITION(II)V

    :cond_3
    :goto_0
    const/16 v1, 0x14

    if-ne v0, v1, :cond_4

    const-string v1, "Quran_Audio_Service MP_CHANGE_POZ"

    .line 326
    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 327
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getNewPref(Landroid/content/Intent;)V

    .line 329
    invoke-virtual {p1, v3, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p1, v2, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, v1, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setNewPOZPlay(II)V

    :cond_4
    const/4 p1, 0x7

    if-ne v0, p1, :cond_5

    const-string p1, "Quran_Audio_Service MP_PUSH_PAUSE_PLAY"

    .line 333
    invoke-static {p3, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 334
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setMpPlayPause()V

    :cond_5
    const/4 p1, 0x4

    if-ne v0, p1, :cond_6

    .line 338
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setMpNext()V

    :cond_6
    const/4 p1, 0x5

    if-ne v0, p1, :cond_7

    .line 342
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->setMpBack()V

    :cond_7
    const/4 p1, 0x6

    if-ne v0, p1, :cond_8

    const-string p1, "Quran_Audio_Service MP_PUSH_STOP"

    .line 346
    invoke-static {p3, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 348
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->killPlayer()V

    :cond_8
    const/4 p1, 0x2

    return p1
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "MyService onUnbind"

    .line 588
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public pathFolderChanged()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "\u041f\u041b\u0415\u0415\u0420 ListMiX \u0418\u0437\u043c\u0435\u043d\u0438\u043b\u0438 \u043c\u0435\u0441\u0442\u043e \u0425\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0444\u0430\u0439\u043b\u043e\u0432"

    .line 2969
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2970
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    invoke-static {v0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vaiQURANdir:Ljava/lang/String;

    return-void
.end method

.method pauseNotification()V
    .locals 4

    .line 4090
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNotifError:Z

    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNiceReadMode:Z

    or-int/2addr v0, v1

    if-eqz v0, :cond_0

    return-void

    .line 4093
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sur_names_rus:[Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    add-int/lit8 v3, v3, -0x1

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4094
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationManager:Landroid/app/NotificationManager;

    const/4 v1, 0x4

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v2}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method public playNOW()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, " playNOW() \u043b\u043e\u0433\u0438\u043a\u0430: \"\u0424\u0430\u0439\u043b\u044b\" \u0438\u043b\u0438 \u0422\u0430\u0439\u043c\u0438\u043d\u0433\u0438 Play"

    .line 826
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 827
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-eqz v0, :cond_3

    .line 830
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 832
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timingList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 833
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 834
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timingList:Ljava/util/List;

    .line 837
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->checkSuraDBdata()V

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 839
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playSURA()V

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    .line 842
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playSURA()V

    goto :goto_0

    .line 847
    :cond_3
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->playAYA()V

    :cond_4
    :goto_0
    return-void
.end method

.method public releaseNowPlayMP()V
    .locals 2

    .line 2766
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setActive(Z)V

    .line 2769
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 2772
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 2773
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 2774
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2776
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public releaseOldMP()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "--- \u0418\u043d\u0442\u0435\u0440\u0432\u0430\u043b\u044c\u043d\u044b\u0439 \u0440\u0435\u0436\u0438\u043c \u041e\u0447\u0438\u0449\u0430\u0435\u043c \u0440\u0435\u0441\u0443\u0440\u0441\u044b \u043e\u0442\u044b\u0433\u0440\u0430\u043d\u043d\u043e\u0433\u043e \u0430\u044f\u0442\u0430 \u041f\u0435\u0440\u0435\u0434 \u0441\u043b\u0435\u0434."

    .line 2783
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2784
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerToRelease:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 2787
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 2788
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerToRelease:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 2789
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerToRelease:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2791
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public requestMultiplePermissions()V
    .locals 4

    .line 630
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    check-cast v0, Landroidx/appcompat/app/AppCompatActivity;

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "android.permission.READ_EXTERNAL_STORAGE"

    aput-object v3, v1, v2

    const/4 v2, 0x1

    const-string v3, "android.permission.RECORD_AUDIO"

    aput-object v3, v1, v2

    const/16 v2, 0xc8

    invoke-static {v0, v1, v2}, Landroidx/core/app/ActivityCompat;->requestPermissions(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void
.end method

.method public declared-synchronized reverChangeInEndRealTime(Landroid/media/MediaPlayer;Landroid/media/audiofx/EnvironmentalReverb;)V
    .locals 1

    monitor-enter p0

    const/16 p1, -0x1f40

    .line 3641
    :try_start_0
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rever:I

    .line 3643
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;

    invoke-direct {v0, p0, p2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel$15;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service_rel;Landroid/media/audiofx/EnvironmentalReverb;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->softReverbOutThread:Ljava/lang/Thread;

    .line 3686
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->softReverbOutThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3688
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public sPrefLoad()V
    .locals 6

    .line 3748
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "Bez_intervalnoe_chtenie"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    .line 3751
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    const/16 v2, 0x11

    const/4 v3, 0x0

    if-eqz v0, :cond_0

    .line 3753
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "SelectedChtecBezintrvl"

    const-string v5, "nasser_bin_ali_alqatami"

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    .line 3754
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastBezIntervalQuranChtec:Ljava/lang/String;

    .line 3755
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "Indx_Chtec_Bezintrvl"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->indx_Cthec:I

    .line 3756
    iput-boolean v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isAutoChtecIntervalMode:Z

    .line 3759
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v4, "stars_bez_interval"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stars:Ljava/util/Set;

    goto :goto_0

    .line 3763
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "SelectedChtecInterval"

    const-string v5, "Alafasy_128kbps"

    invoke-interface {v0, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    .line 3764
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "Indx_Chtec_Interval"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->indx_Cthec:I

    .line 3766
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Dynamic_chtec"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isAutoChtecIntervalMode:Z

    .line 3768
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/util/LinkedHashSet;

    invoke-direct {v2}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v4, "stars_interval"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stars:Ljava/util/Set;

    .line 3771
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "StarDynamChtec"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isStarDynamChtech:Z

    .line 3773
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "GoToNextSura"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isGoToNextSura:Z

    .line 3774
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "WaitWhileSeekPos"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isWaitSeeking:Z

    .line 3775
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const/high16 v2, 0x3f800000    # 1.0f

    const-string v4, "volume_Quran"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumeQuran:F

    .line 3776
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v4, "volume_Perevod"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumePerevod:F

    .line 3777
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const v2, 0x3f19999a    # 0.6f

    const-string v4, "volume_Tafsir"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumeTafsir:F

    .line 3782
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    aget v2, v2, v3

    int-to-float v2, v2

    const-string v4, "fx_value_FX_Level"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_level:F

    .line 3783
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    aget v2, v2, v1

    const-string v4, "fx_value_hi_filtr"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_Filtr:I

    .line 3784
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v4, 0x2

    aget v2, v2, v4

    const-string v4, "fx_value_decay_time"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_Decay:I

    .line 3785
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v4, 0x3

    aget v2, v2, v4

    const-string v4, "fx_value_density"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_Density:I

    .line 3786
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v4, 0x4

    aget v2, v2, v4

    const-string v4, "fx_value_room"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_Room:I

    .line 3787
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v4, 0x5

    aget v2, v2, v4

    const-string v4, "fx_value_diffusion"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_Diffusion:I

    .line 3788
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v4, 0x6

    aget v2, v2, v4

    const-string v4, "fx_value_level_reflections"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_lvl_reflect:I

    .line 3789
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v4, 0x7

    aget v2, v2, v4

    const-string v4, "fx_value_delay_reflections"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_delay_reflect:I

    .line 3790
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/16 v4, 0x8

    aget v2, v2, v4

    const-string v4, "fx_value_level_reverbation"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_lvl_reverb:I

    .line 3791
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/16 v4, 0x9

    aget v2, v2, v4

    const-string v4, "fx_value_delay_reverbation"

    invoke-interface {v0, v4, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->rvbFx_delay_reverb:I

    .line 3800
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Audio_Quran"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    .line 3801
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Audio_Translate"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Translate:Ljava/lang/Boolean;

    .line 3803
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    const/16 v2, 0xc

    if-gt v0, v2, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    const/16 v4, 0x14

    if-le v2, v4, :cond_2

    const/4 v2, 0x1

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    :goto_2
    or-int/2addr v0, v2

    if-eqz v0, :cond_3

    .line 3804
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Audio_Tafsir"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    goto :goto_3

    .line 3806
    :cond_3
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    .line 3809
    :goto_3
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "reverb_inEND_OnOff_Quran"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranEND:Z

    .line 3810
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "reverb_OnOff_Quran"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranALL:Z

    .line 3811
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "reverb_Bind_Session"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbBindSession:Z

    .line 3812
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "reverb_OnOff_Translate"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbTranslate:Z

    .line 3813
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "volume_OnOff_SoftIn"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSoftVolume_IN:Z

    .line 3814
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "volume_OnOff_SAWin"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSAWvolumeIn:Z

    .line 3816
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "synchron_Audio"

    const-string v2, "0"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timeCorrection:I

    return-void
.end method

.method public sPrefLoadNiceRead()V
    .locals 5

    const/4 v0, 0x0

    .line 3719
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "pref_Quran_VisualPlayer"

    invoke-virtual {p0, v2, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    .line 3721
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecKorana_adr:Ljava/lang/String;

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->lastBezIntervalQuranChtec:Ljava/lang/String;

    .line 3722
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isAutoChtecIntervalMode:Z

    .line 3723
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v4, "stars_bez_interval"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stars:Ljava/util/Set;

    .line 3725
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isStarDynamChtech:Z

    .line 3727
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isGoToNextSura:Z

    .line 3728
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPref:Landroid/content/SharedPreferences;

    const/4 v3, 0x1

    const-string v4, "WaitWhileSeekPos"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isWaitSeeking:Z

    const/high16 v2, 0x3f800000    # 1.0f

    .line 3729
    iput v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumeQuran:F

    .line 3731
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Quran:Ljava/lang/Boolean;

    .line 3732
    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Translate:Ljava/lang/Boolean;

    .line 3733
    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->play_Tafsir:Ljava/lang/Boolean;

    .line 3736
    iput-boolean v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranEND:Z

    .line 3737
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbQuranALL:Z

    .line 3738
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isReverbBindSession:Z

    return-void
.end method

.method setMpBack()V
    .locals 5

    .line 2463
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerState:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    const/4 v1, 0x1

    :cond_1
    or-int/2addr v0, v1

    if-eqz v0, :cond_2

    return-void

    .line 2476
    :cond_2
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    if-lez v0, :cond_3

    .line 2478
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    .line 2479
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    sub-int/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    .line 2480
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    :cond_3
    return-void
.end method

.method setMpNext()V
    .locals 5

    .line 2517
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerState:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    const/4 v1, 0x1

    :cond_1
    or-int/2addr v0, v1

    if-eqz v0, :cond_2

    return-void

    .line 2524
    :cond_2
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    .line 2525
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    add-int/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    .line 2527
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->kol_ayatov:[I

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    sub-int/2addr v3, v2

    aget v1, v1, v3

    if-le v0, v1, :cond_3

    .line 2528
    iput v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    .line 2531
    :cond_3
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startFirstPlay()V

    return-void
.end method

.method setMpPlayPause()V
    .locals 3

    const-string v0, "myLogs"

    const-string v1, "set Mp Play Pause()"

    .line 2539
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2540
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayerState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    .line 2545
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->ctx:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "..."

    invoke-static {v0, v2, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 2554
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mpSetPlay()V

    goto :goto_0

    .line 2549
    :cond_2
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mpSetPause()V

    :goto_0
    return-void
.end method

.method public setMpStop()V
    .locals 3

    .line 2494
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationManager:Landroid/app/NotificationManager;

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    .line 2495
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    .line 2498
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timerDownloadKill()V

    .line 2500
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->releaseBezintervalBufferMp()V

    .line 2502
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopDownloadTask()V

    const/4 v0, 0x6

    const-wide/16 v1, -0x1

    .line 2505
    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->vSendBroadcast(IJ)V

    .line 2506
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stop()V

    return-void
.end method

.method public setNewPOZPlay(II)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Quran Audio Service setNewPOZPlay"

    .line 2893
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 2897
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecaNEmenyali:Z

    .line 2901
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    if-eq v1, p1, :cond_0

    .line 2903
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    .line 2904
    iput p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    .line 2905
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "resumePlayer \u0410\u044f\u0442 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2907
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_intervalResumePlayer()V

    :cond_0
    return-void
.end method

.method public setNewVolumePerevod(F)V
    .locals 2

    .line 2990
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumePerevod:F

    .line 2991
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 2992
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_0
    return-void
.end method

.method public setNewVolumeQuran(F)V
    .locals 2

    .line 2974
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumeQuran:F

    .line 2976
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 2977
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_0
    return-void
.end method

.method public setNewVolumeTafsir(F)V
    .locals 2

    .line 2982
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->volumeTafsir:F

    .line 2984
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->audioTextPlayer:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 2985
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_0
    return-void
.end method

.method public someChanged()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, " \u2192 \u041f\u041b\u0415\u0415\u0420 -  someChanged() - \u041e\u0411\u041d\u041e\u0412\u041b\u042f\u0415\u041c \u041f\u041e\u041b\u042f  "

    .line 2955
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2957
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->removeAudioFX()V

    .line 2959
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sPrefLoad()V

    const/4 v0, 0x0

    .line 2963
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chtecaNEmenyali:Z

    const/4 v0, 0x1

    .line 2965
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isSomeChanged_bezInterval:Z

    return-void
.end method

.method stop()V
    .locals 2

    .line 609
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Quran_Audio_Service MyRun#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " end, stopSelfResult("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startId:I

    .line 610
    invoke-virtual {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopSelfResult(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    .line 609
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 611
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->startId:I

    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->stopSelfResult(I)Z

    return-void
.end method

.method stopThread()V
    .locals 3

    const/4 v0, 0x1

    .line 2444
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isСanceledThreads:Z

    .line 2446
    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->bez_interval:Z

    if-eqz v1, :cond_0

    const-string v1, "myLogs"

    const-string v2, "stopThread()"

    .line 2448
    invoke-static {v1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2450
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isStopAudioPotok:Z

    const/4 v0, 0x0

    .line 2457
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->chetTimeShojdenii_NowPos_lastPos:I

    :cond_0
    return-void
.end method

.method public timerDownloadKill()V
    .locals 2

    .line 2753
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timerDownloading:Ljava/util/Timer;

    if-eqz v0, :cond_0

    const-string v0, "myLogs"

    const-string v1, "timerDownloadKill() timerDownloading  \u0435\u0441\u0442\u044c - \u043e\u0431\u043d\u0443\u043b\u044f\u0435\u043c"

    .line 2754
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2755
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timerDownloading:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 2756
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timerDownloading:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    const/4 v0, 0x0

    .line 2757
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->timerDownloading:Ljava/util/Timer;

    :cond_0
    return-void
.end method

.method updateNotification()V
    .locals 5

    .line 4080
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNotifError:Z

    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->isNiceReadMode:Z

    or-int/2addr v0, v1

    if-eqz v0, :cond_0

    return-void

    .line 4083
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->appContext:Landroid/content/Context;

    const/4 v1, 0x0

    new-instance v2, Landroid/content/Intent;

    const-class v3, Ling/galgaev/quran/Q_ListMiX;

    invoke-direct {v2, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v3, 0x10008000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v2

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    const-string v4, "nomerSuri"

    .line 4084
    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    add-int/lit8 v3, v3, -0x1

    const-string v4, "nomerAya"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    const/high16 v3, 0x8000000

    .line 4083
    invoke-static {v0, v1, v2, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->pi:Landroid/app/PendingIntent;

    .line 4085
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sur_names_rus:[Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posSura:I

    add-int/lit8 v3, v3, -0x1

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->posAya:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4086
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationManager:Landroid/app/NotificationManager;

    const/4 v1, 0x4

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v2}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method public vSendBroadcast(IJ)V
    .locals 2

    .line 2656
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->intentBroadcast:Landroid/content/Intent;

    if-eqz v0, :cond_0

    const-string v1, "status"

    .line 2657
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2658
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->intentBroadcast:Landroid/content/Intent;

    const-string v0, "result"

    invoke-virtual {p1, v0, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;J)Landroid/content/Intent;

    .line 2659
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->intentBroadcast:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sendBroadcast(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public vSendBroadcastWithMessage(ILjava/lang/String;)V
    .locals 2

    .line 2664
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->intentBroadcast:Landroid/content/Intent;

    if-eqz v0, :cond_0

    const-string v1, "status"

    .line 2665
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2667
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->intentBroadcast:Landroid/content/Intent;

    const-string v0, "message"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2668
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->intentBroadcast:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service_rel;->sendBroadcast(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
