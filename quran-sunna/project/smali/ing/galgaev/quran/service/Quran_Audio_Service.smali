.class public Ling/galgaev/quran/service/Quran_Audio_Service;
.super Landroidx/media/MediaBrowserServiceCompat;
.source "Quran_Audio_Service.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Landroid/media/AudioManager$OnAudioFocusChangeListener;
.implements Ling/galgaev/quran/intrface/DownloadSteps;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/service/Quran_Audio_Service$AudioUpdateIntent;,
        Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;,
        Ling/galgaev/quran/service/Quran_Audio_Service$MySessionCallback;,
        Ling/galgaev/quran/service/Quran_Audio_Service$MyBinder;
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

.field public static final BR_RESULT_TWO:Ljava/lang/String; = "result_2"

.field public static final BR_STATUS:Ljava/lang/String; = "status"

.field public static final BR_TXT_MESSAGE:Ljava/lang/String; = "message"

.field static final CHANEL_ID:Ljava/lang/String; = "Player_Chanel"

.field public static final CHTEC_NONE_NAME:Ljava/lang/String; = "reciter_inx_not_exist"

.field static final D0:Ljava/lang/String; = "0"

.field static final D00:Ljava/lang/String; = "00"

.field static DB_URL_BEGIN:Ljava/lang/String; = "http://android.quran.com/data/databases/audio//"

.field public static final DIR_RU_NEW_SMISLI:Ljava/lang/String; = "russianew_quran_mp3"

.field public static final DIR_RU_NEW_TAFSIR:Ljava/lang/String; = "tafsir_saadi_new"

.field public static final DIR_RU_OLD_SMISLI:Ljava/lang/String; = "russian_quran_mp3"

.field public static final DIR_RU_OLD_TAFSIR:Ljava/lang/String; = "tafsir_saadi"

.field private static final EMPTY_MESSAGE:Ljava/lang/String; = "EMPTY"

.field static final IN_DIR:Ljava/lang/String; = "/"

.field public static final LOADING_END:I = 0x2be

.field public static final LOADING_PROGRESS:I = 0x2bd

.field public static final LOADING_START:I = 0x2bc

.field static final LOG_TAG:Ljava/lang/String; = "myLogs"

.field static final MP3:Ljava/lang/String; = ".mp3"

.field public static final MP_AUTO_NEXT_SURA:I = 0x15

.field public static final MP_CHANGE_POZ:I = 0x14

.field public static final MP_CHTEC_ERROR:I = 0x16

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

.field public static final URL_BEZINT_QURANICAUDIO:Ljava/lang/String; = "https://download.quranicaudio.com/quran/"

.field public static final URL_EVERYAYA_INK:Ljava/lang/String; = "https://www.quran.ink/oaz/aya/"

.field public static final URL_NEW_TAFSIR:Ljava/lang/String; = "http://s757007813.onlinehome.us/audio/tfsru/tafsir_saadi_new/"

.field public static final URL_OLD_TAFSIR:Ljava/lang/String; = "http://s757007813.onlinehome.us/audio/tfsru/tafsir_saadi/"

.field public static final URL_QURAN_BEZINT_INK:Ljava/lang/String; = "https://www.quran.ink/oaz/bezint/"

.field public static final URL_TRANS_MUSULMANIN_COM:Ljava/lang/String; = "http://s2.musulmanin.com/quran-rus/quran-rus/"

.field public static final URL_TRANS_OLD_JUZE:Ljava/lang/String; = "http://u10657ikd.ha002.t.justns.ru/mp3/quran/russian_quran_mp3/"

.field static vaiQURANdir:Ljava/lang/String;


# instance fields
.field final NOTIFICATION_ID:I

.field final TIME_ERROR:I

.field final TIMING_ERROR_WRONG_INDX:I

.field final TIMING_SWITCH_FILE:I

.field am:Landroid/media/AudioManager;

.field appContext:Landroid/content/Context;

.field private audioTextPlayer:I

.field audioThread:Ljava/lang/Thread;

.field bez_interval:Z

.field binder:Ling/galgaev/quran/service/Quran_Audio_Service$MyBinder;

.field bismiLlah:[I

.field private chek_first_request_to_different_audio:I

.field chetTimeShojdenii_NowPos_lastPos:I

.field chtecKorana_papk:Ljava/lang/String;

.field private chtecaNEmenyali:Z

.field private ctx:Landroid/content/Context;

.field currentAudioPositionMP:Ljava/lang/Runnable;

.field eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

.field eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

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

.field private mChannel:Landroid/app/NotificationChannel;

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

.field name:Ljava/lang/CharSequence;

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

.field private qiraatQuranVer:I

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

.field sPrefPaper:Landroid/content/SharedPreferences;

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

.field private timesPerevod:[I

.field private timesTafsir:[I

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

.field private transTafsirTextVer:Ljava/lang/String;

.field private translateTextVer:Ljava/lang/String;

.field private verBasmalla:I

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

    .line 89
    invoke-direct {p0}, Landroidx/media/MediaBrowserServiceCompat;-><init>()V

    .line 91
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service$MyBinder;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service$MyBinder;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->binder:Ling/galgaev/quran/service/Quran_Audio_Service$MyBinder;

    const/4 v0, 0x1

    .line 158
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecaNEmenyali:Z

    .line 162
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerState:I

    .line 197
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    .line 203
    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Translate:Ljava/lang/Boolean;

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

    .line 206
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chek_first_request_to_different_audio:I

    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timeCorrection:I

    .line 208
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    .line 227
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isNotifError:Z

    .line 229
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isNiceReadMode:Z

    const-string v0, ""

    .line 233
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transTafsirTextVer:Ljava/lang/String;

    .line 529
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service$1;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mNoisyReceiver:Landroid/content/BroadcastReceiver;

    .line 747
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isToldBismillah:Z

    const/16 v0, 0x8

    new-array v0, v0, [I

    .line 749
    fill-array-data v0, :array_0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bismiLlah:[I

    .line 1239
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service$4;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->currentAudioPositionMP:Ljava/lang/Runnable;

    .line 1388
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano:I

    .line 1389
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    .line 1845
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service$5;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service$5;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volumeInSoftTime:Ljava/lang/Runnable;

    const/16 v0, -0xb

    .line 1907
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->TIMING_ERROR_WRONG_INDX:I

    const/16 v0, -0x64

    .line 1908
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->TIME_ERROR:I

    const/4 v0, -0x5

    .line 1909
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->TIMING_SWITCH_FILE:I

    const/4 v0, -0x1

    .line 2035
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stopLastAyaRolik:I

    .line 2072
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service$8;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service$8;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->onCompletionWithTimerListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 2090
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service$9;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service$9;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->onCompletionQuran:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 2222
    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service$10;

    invoke-direct {v0, p0}, Ling/galgaev/quran/service/Quran_Audio_Service$10;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    const/16 v0, -0x2328

    .line 3851
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rever:I

    const/4 v0, 0x4

    .line 4264
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->NOTIFICATION_ID:I

    const-string v0, "\u041a\u043e\u0440\u0430\u043d \u0438 \u0421\u0443\u043d\u043d\u0430"

    .line 4319
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->name:Ljava/lang/CharSequence;

    return-void

    nop

    :array_0
    .array-data 4
        0x7f0f0014
        0x7f0f0015
        0x7f0f0016
        0x7f0f0017
        0x7f0f0018
        0x7f0f0019
        0x7f0f001a
        0x7f0f0014
    .end array-data
.end method

.method static synthetic access$100(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->mpSetPause()V

    return-void
.end method

.method static synthetic access$1000(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->state_PAUSE()V

    return-void
.end method

.method static synthetic access$1100(Ling/galgaev/quran/service/Quran_Audio_Service;IZ)I
    .locals 0

    .line 89
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->getAyaTime(IZ)I

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Ling/galgaev/quran/service/Quran_Audio_Service;)I
    .locals 0

    .line 89
    iget p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timeCorrection:I

    return p0
.end method

.method static synthetic access$1300(Ling/galgaev/quran/service/Quran_Audio_Service;)Z
    .locals 0

    .line 89
    iget-boolean p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isNiceReadMode:Z

    return p0
.end method

.method static synthetic access$1400(Ling/galgaev/quran/service/Quran_Audio_Service;)Z
    .locals 0

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->niceReadQuranMPend()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1500(Ling/galgaev/quran/service/Quran_Audio_Service;)Landroid/media/MediaPlayer$OnCompletionListener;
    .locals 0

    .line 89
    iget-object p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->onCompletionWithTimerListener:Landroid/media/MediaPlayer$OnCompletionListener;

    return-object p0
.end method

.method static synthetic access$1600(Ling/galgaev/quran/service/Quran_Audio_Service;)Landroid/media/MediaPlayer$OnCompletionListener;
    .locals 0

    .line 89
    iget-object p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->onCompletionQuran:Landroid/media/MediaPlayer$OnCompletionListener;

    return-object p0
.end method

.method static synthetic access$1700(Ling/galgaev/quran/service/Quran_Audio_Service;)Z
    .locals 0

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->playNEXT()Z

    move-result p0

    return p0
.end method

.method static synthetic access$1800(Ling/galgaev/quran/service/Quran_Audio_Service;)Z
    .locals 0

    .line 89
    iget-boolean p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isStopAudioPotok:Z

    return p0
.end method

.method static synthetic access$1900(Ling/galgaev/quran/service/Quran_Audio_Service;)F
    .locals 0

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getMaxVolume()F

    move-result p0

    return p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    return-void
.end method

.method static synthetic access$2000(Ling/galgaev/quran/service/Quran_Audio_Service;)Z
    .locals 0

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->nextStepCount()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2100(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startThreadWait_OneAya_End()V

    return-void
.end method

.method static synthetic access$2200(Ling/galgaev/quran/service/Quran_Audio_Service;)I
    .locals 0

    .line 89
    iget p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    return p0
.end method

.method static synthetic access$2300(Ling/galgaev/quran/service/Quran_Audio_Service;)Z
    .locals 0

    .line 89
    iget-boolean p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecaNEmenyali:Z

    return p0
.end method

.method static synthetic access$2302(Ling/galgaev/quran/service/Quran_Audio_Service;Z)Z
    .locals 0

    .line 89
    iput-boolean p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecaNEmenyali:Z

    return p1
.end method

.method static synthetic access$2400(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->state_PREPARING()V

    return-void
.end method

.method static synthetic access$2500(Ling/galgaev/quran/service/Quran_Audio_Service;)Z
    .locals 0

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->checkTimingsOnRes()Z

    move-result p0

    return p0
.end method

.method static synthetic access$2600(Ling/galgaev/quran/service/Quran_Audio_Service;II)Ljava/lang/String;
    .locals 0

    .line 89
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$2700(Ling/galgaev/quran/service/Quran_Audio_Service;)Landroid/content/Context;
    .locals 0

    .line 89
    iget-object p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/service/Quran_Audio_Service;)I
    .locals 0

    .line 89
    iget p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    return p0
.end method

.method static synthetic access$302(Ling/galgaev/quran/service/Quran_Audio_Service;I)I
    .locals 0

    .line 89
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    return p1
.end method

.method static synthetic access$308(Ling/galgaev/quran/service/Quran_Audio_Service;)I
    .locals 2

    .line 89
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    return v0
.end method

.method static synthetic access$400(Ling/galgaev/quran/service/Quran_Audio_Service;I)I
    .locals 0

    .line 89
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->getAyaTime(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/service/Quran_Audio_Service;)Z
    .locals 0

    .line 89
    iget-boolean p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isСanceledThreads:Z

    return p0
.end method

.method static synthetic access$600(Ling/galgaev/quran/service/Quran_Audio_Service;)Ljava/lang/String;
    .locals 0

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->messWhatTextNow()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$700(Ling/galgaev/quran/service/Quran_Audio_Service;Ljava/lang/String;)V
    .locals 0

    .line 89
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$800(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->lets_GO()V

    return-void
.end method

.method static synthetic access$900(Ling/galgaev/quran/service/Quran_Audio_Service;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    return-void
.end method

.method private audioFX_Cycle()V
    .locals 3

    .line 1764
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stopLastAyaRolik:I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    const/4 v2, 0x1

    if-ne v0, v1, :cond_0

    .line 1765
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-direct {p0, v0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->reverbationIn_Aya_END(Landroid/media/MediaPlayer;Z)V

    .line 1767
    :cond_0
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isNiceReadMode:Z

    if-eqz v0, :cond_1

    return-void

    .line 1771
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_2

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_2

    return-void

    :cond_2
    const-string v0, "myLogs"

    const-string v1, " audioFX_Cycle()"

    .line 1774
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1778
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    if-ne v0, v2, :cond_4

    .line 1779
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbQuranALL:Z

    if-eqz v0, :cond_3

    .line 1780
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-direct {p0, v1, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->reverbation_ALL_Aya(Landroid/media/MediaPlayer;Z)V

    .line 1784
    :cond_3
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbQuranEND:Z

    if-eqz v0, :cond_4

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->kolichestvo_Vosproizvodimogo_AudioTexta()I

    move-result v0

    if-le v0, v2, :cond_4

    .line 1785
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbQuranEND:Z

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->reverbationIn_Aya_END(Landroid/media/MediaPlayer;Z)V

    .line 1789
    :cond_4
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->softVolume_IN()V

    return-void
.end method

.method private audioFX_Once()V
    .locals 2

    .line 1794
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isNiceReadMode:Z

    if-eqz v0, :cond_0

    return-void

    .line 1797
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_1

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_1

    return-void

    .line 1800
    :cond_1
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSAWvolumeIn:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 1802
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isFirtsSAWvolIn:Z

    .line 1810
    :cond_2
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->audioFX_Cycle()V

    .line 1814
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    if-ne v0, v1, :cond_3

    const-string v0, "Equalizer_OnOff_Quran"

    .line 1815
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setEqualizerFX(Ljava/lang/String;)V

    const-string v0, "Virtualizer_OnOff_Quran"

    .line 1816
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setVirtualizationFX(Ljava/lang/String;)V

    goto :goto_0

    :cond_3
    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    const-string v0, "Equalizer_OnOff_Translate"

    .line 1818
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setEqualizerFX(Ljava/lang/String;)V

    const-string v0, "Virtualizer_OnOff_Translate"

    .line 1819
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setVirtualizationFX(Ljava/lang/String;)V

    goto :goto_0

    :cond_4
    const/4 v1, 0x3

    if-ne v0, v1, :cond_5

    const-string v0, "Equalizer_OnOff_Tafsir"

    .line 1821
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setEqualizerFX(Ljava/lang/String;)V

    const-string v0, "Virtualizer_OnOff_Tafsir"

    .line 1822
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setVirtualizationFX(Ljava/lang/String;)V

    :cond_5
    :goto_0
    return-void
.end method

.method private beforeSwitch_Pause()V
    .locals 5

    .line 1544
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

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

    .line 1547
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbQuranEND:Z

    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbQuranALL:Z

    or-int/2addr v0, v1

    if-eqz v0, :cond_4

    .line 1551
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 1553
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz v4, :cond_2

    const/4 v2, 0x1

    :cond_2
    or-int/2addr v0, v2

    if-eqz v0, :cond_3

    .line 1555
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    :cond_3
    const-string v0, "myLogs"

    const-string v1, "\u2192\u2192\u2192\u2192beforeSwitch_Pause START AUDIO_QURAN   "

    .line 1563
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 1586
    :cond_4
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    goto :goto_2

    .line 1591
    :cond_5
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    :goto_2
    return-void
.end method

.method private bez_intervalResumePlayer()V
    .locals 3

    .line 3081
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    if-eqz v0, :cond_0

    .line 3084
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    const-string v0, "myLogs"

    const-string v2, "bez_intervalResumePlayer()"

    .line 3085
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3086
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->stopThread()V

    .line 3087
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->timerDownloadKill()V

    .line 3090
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chek_first_request_to_different_audio:I

    const/4 v0, 0x0

    .line 3091
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    .line 3095
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3096
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    const/4 v0, 0x0

    .line 3098
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 3106
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    :cond_0
    return-void
.end method

.method private bismillah()Z
    .locals 5

    .line 755
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    and-int/2addr v0, v1

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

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

    .line 758
    :cond_1
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_8

    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isNiceReadMode:Z

    if-eqz v0, :cond_2

    goto :goto_4

    .line 762
    :cond_2
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    if-ne v0, v3, :cond_3

    const/4 v0, 0x1

    goto :goto_1

    :cond_3
    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    if-eq v1, v3, :cond_4

    const/4 v1, 0x1

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    :goto_2
    and-int/2addr v0, v1

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    const/16 v4, 0x9

    if-eq v1, v4, :cond_5

    const/4 v1, 0x1

    goto :goto_3

    :cond_5
    const/4 v1, 0x0

    :goto_3
    and-int/2addr v0, v1

    if-eqz v0, :cond_7

    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isToldBismillah:Z

    if-nez v0, :cond_7

    .line 763
    iput-boolean v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isToldBismillah:Z

    .line 765
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    .line 767
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->verBasmalla:I

    if-nez v0, :cond_6

    .line 768
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bismiLlah:[I

    array-length v1, v1

    sub-int/2addr v1, v3

    invoke-virtual {v0, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->verBasmalla:I

    .line 770
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "verBasmalla "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->verBasmalla:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 773
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bismiLlah:[I

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->verBasmalla:I

    aget v1, v1, v2

    invoke-static {v0, v1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 774
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 775
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance v1, Ling/galgaev/quran/service/Quran_Audio_Service$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/service/Quran_Audio_Service$2;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    return v3

    .line 791
    :cond_7
    iput-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isToldBismillah:Z

    :cond_8
    :goto_4
    return v2
.end method

.method private checkSuraDBdata()V
    .locals 3

    .line 1003
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "checkSuraDBdata() "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1009
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->checkTimingsOnRes()Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 1014
    :cond_0
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    invoke-direct {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->dbPathMaker(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1015
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 1018
    new-instance v1, Ling/galgaev/quran/database/DB_Timings;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-direct {v1, v2}, Ling/galgaev/quran/database/DB_Timings;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timeDB:Ling/galgaev/quran/database/DB_Timings;

    .line 1019
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timeDB:Ling/galgaev/quran/database/DB_Timings;

    invoke-virtual {v0}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ling/galgaev/quran/database/DB_Timings;->open(Ljava/lang/String;)V

    .line 1022
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timeDB:Ling/galgaev/quran/database/DB_Timings;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    invoke-virtual {v0, v1}, Ling/galgaev/quran/database/DB_Timings;->getTimingArray(I)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timingList:Ljava/util/List;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1030
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->playSURA()V

    goto :goto_0

    .line 1025
    :catch_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    .line 1026
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->state_PAUSE()V

    return-void

    :cond_1
    const/4 v0, -0x1

    .line 1034
    invoke-direct {p0, v0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    :goto_0
    return-void
.end method

.method private checkTimingsOnRes()Z
    .locals 9

    .line 1048
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getActualChtec()Ljava/lang/String;

    .line 1050
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    const/16 v1, 0x16

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-le v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    const/4 v5, -0x1

    if-ne v4, v5, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    or-int/2addr v0, v4

    if-eqz v0, :cond_5

    .line 1051
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timingList:Ljava/util/List;

    .line 1052
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    const-string v4, "yamani"

    .line 1054
    invoke-virtual {v0, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_2

    move-object v0, v4

    .line 1057
    :cond_2
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    const-string v6, "rolik/"

    invoke-virtual {v4, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 1058
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    const-string v4, ""

    invoke-virtual {v0, v6, v4}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    .line 1062
    :cond_3
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const-string v7, "array"

    const-string v8, "ing.galgaev.quran"

    invoke-virtual {v4, v6, v7, v8}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v4

    .line 1066
    :try_start_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getResources()Landroid/content/res/Resources;

    move-result-object v6

    invoke-virtual {v6, v4}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1078
    :goto_2
    array-length v1, v0

    if-ge v2, v1, :cond_4

    .line 1079
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timingList:Ljava/util/List;

    aget v4, v0, v2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v1, v4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 1081
    :cond_4
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->playSURA()V

    return v3

    .line 1068
    :catch_0
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 1069
    const-class v4, Ling/galgaev/quran/activity/VaiMessage;

    invoke-virtual {v2, p0, v4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const/high16 v4, 0x10000000

    .line 1070
    invoke-virtual {v2, v4}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string v4, "reciter_inx_not_exist"

    .line 1071
    invoke-virtual {v2, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1072
    invoke-virtual {p0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->startActivity(Landroid/content/Intent;)V

    .line 1073
    invoke-virtual {p0, v1, v5}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcast(II)V

    .line 1074
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setMpStop()V

    return v3

    :cond_5
    return v2
.end method

.method private chtecKorana_DIR()V
    .locals 3

    .line 3165
    new-instance v0, Ljava/io/File;

    sget-object v1, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 3167
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 3168
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-void
.end method

.method private createPendings()V
    .locals 5

    .line 4289
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->appContext:Landroid/content/Context;

    .line 4291
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->appContext:Landroid/content/Context;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Ling/galgaev/quran/activity/AudioDlg_Activity;

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->whatPlayer:Ljava/lang/String;

    const-string v3, "otKogoPrishel"

    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x20000000

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v1

    const/high16 v2, 0x8000000

    const/4 v3, 0x0

    invoke-static {v0, v3, v1, v2}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->settingsIntent:Landroid/app/PendingIntent;

    .line 4292
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->appContext:Landroid/content/Context;

    const/4 v1, 0x5

    invoke-virtual {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->getAudioIntent(I)Landroid/content/Intent;

    move-result-object v1

    const/4 v3, 0x1

    invoke-static {v0, v3, v1, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->previousIntent:Landroid/app/PendingIntent;

    .line 4293
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->appContext:Landroid/content/Context;

    const/4 v1, 0x4

    invoke-virtual {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->getAudioIntent(I)Landroid/content/Intent;

    move-result-object v3

    const/4 v4, 0x3

    invoke-static {v0, v4, v3, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->nextIntent:Landroid/app/PendingIntent;

    .line 4294
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->appContext:Landroid/content/Context;

    const/4 v3, 0x7

    invoke-virtual {p0, v3}, Ling/galgaev/quran/service/Quran_Audio_Service;->getAudioIntent(I)Landroid/content/Intent;

    move-result-object v3

    const/4 v4, 0x2

    invoke-static {v0, v4, v3, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->pause_play_Intent:Landroid/app/PendingIntent;

    .line 4295
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->appContext:Landroid/content/Context;

    const/4 v3, 0x6

    invoke-virtual {p0, v3}, Ling/galgaev/quran/service/Quran_Audio_Service;->getAudioIntent(I)Landroid/content/Intent;

    move-result-object v3

    invoke-static {v0, v1, v3, v2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stopIntent:Landroid/app/PendingIntent;

    return-void
.end method

.method private dbPathMaker(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 3423
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object p1, p1, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_DB_names:[Ljava/lang/String;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    aget-object p1, p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".db"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3426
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

    .line 2314
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    .line 2317
    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "connectivity"

    .line 2318
    invoke-virtual {v3, v4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/net/ConnectivityManager;

    .line 2319
    invoke-virtual {v3}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v3

    if-eqz v3, :cond_3

    .line 2322
    invoke-virtual {v3}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v3

    if-eqz v3, :cond_3

    .line 2327
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    const-string v4, "myLogs"

    if-eqz v3, :cond_2

    .line 2330
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object p2, p2, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_DB_names:[Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    aget-object p2, p2, v3

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".zip"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2333
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Ling/galgaev/quran/service/Quran_Audio_Service;->DB_URL_BEGIN:Ljava/lang/String;

    invoke-virtual {p2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 2335
    new-instance v3, Ling/galgaev/quran/download/DownloadInetFile;

    iget-object v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v7, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v7, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "/"

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v6

    invoke-direct {v3, v5, p1, v6}, Ling/galgaev/quran/download/DownloadInetFile;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V

    iput-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    const-string p1, "\u0411\u0430\u0437\u0430 \u0414\u0430\u043d\u043d\u044b\u0445"

    .line 2336
    invoke-static {v4, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    .line 2343
    :cond_2
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->generateURL(II)Ljava/lang/String;

    move-result-object v3

    .line 2346
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_DIR()V

    .line 2348
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "$$$$$$$$$$$$$$$$$$$$  \u0410\u0434\u0440\u0435\u0441 "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v6, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2351
    new-instance v5, Ling/galgaev/quran/download/DownloadInetFile;

    iget-object v6, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v8, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p2

    invoke-direct {v5, v6, p1, p2}, Ling/galgaev/quran/download/DownloadInetFile;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V

    iput-object v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    move-object p2, v3

    .line 2354
    :goto_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0417\u0430\u043f\u0443\u0441\u043a\u0430\u044e AsyncTask \u0434\u043b\u044f \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f "

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v4, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2356
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-virtual {p1, p0}, Ling/galgaev/quran/download/DownloadInetFile;->setDownloadListner(Ling/galgaev/quran/intrface/DownloadSteps;)V

    .line 2358
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    sget-object v3, Landroid/os/AsyncTask;->THREAD_POOL_EXECUTOR:Ljava/util/concurrent/Executor;

    new-array v1, v1, [Ljava/lang/String;

    aput-object p2, v1, v2

    invoke-virtual {p1, v3, v1}, Ling/galgaev/quran/download/DownloadInetFile;->executeOnExecutor(Ljava/util/concurrent/Executor;[Ljava/lang/Object;)Landroid/os/AsyncTask;

    const/16 p1, 0x2bc

    .line 2360
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    invoke-direct {p0, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->makeLoadMsg(Z)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcastWithMessage(ILjava/lang/String;)V

    .line 2362
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    return-object p1

    .line 2368
    :cond_3
    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    if-nez p1, :cond_4

    .line 2369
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

    .line 2373
    :goto_3
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->showToast(Ljava/lang/String;)V

    .line 2383
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->state_PAUSE()V

    const/4 p1, 0x0

    return-object p1
.end method

.method private fileExist(I)Z
    .locals 4

    .line 2537
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    invoke-direct {p0, v2, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2541
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 2543
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    invoke-direct {p0, v3, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    return v2

    .line 2547
    :cond_0
    invoke-direct {p0, v0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->fileSizeFull(Ljava/io/File;I)Z

    move-result p1

    if-nez p1, :cond_1

    return v2

    :cond_1
    const-string p1, "myLogs"

    const-string v0, "\u041a\u0430\u0447\u0430\u0442\u044c \u043d\u0435 \u0431\u0443\u0434\u0435\u043c, \u0444\u0430\u0439\u043b \u0435\u0441\u0442\u044c \u043d\u0430 SD"

    .line 2551
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method private fileSizeFull(Ljava/io/File;I)Z
    .locals 5

    .line 2559
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    invoke-direct {p0, v2, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/download/MyFileChecker;->checkHashFile(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 2560
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    invoke-direct {p0, v1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->make_mp3_adress(II)Ljava/lang/String;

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
    .locals 7

    const-string v0, "myLogs"

    const-string v1, "generateURL()"

    .line 3432
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3437
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    if-eqz v0, :cond_8

    .line 3439
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_3

    .line 3440
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "https://download.quranicaudio.com/quran/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3443
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    const-string v3, "nasser_bin_ali_alqatami"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const-string v3, "https://www.quran.ink/oaz/bezint/"

    if-eqz v2, :cond_0

    .line 3444
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 3446
    :cond_0
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    const/16 v4, 0x17

    const/4 v5, 0x0

    if-le v2, v4, :cond_1

    const/4 v2, 0x1

    goto :goto_0

    :cond_1
    const/4 v2, 0x0

    :goto_0
    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    const/4 v6, -0x1

    if-ne v4, v6, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    or-int/2addr v1, v2

    if-eqz v1, :cond_9

    .line 3447
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2

    :cond_3
    const/4 v1, 0x2

    if-ne v0, v1, :cond_5

    .line 3456
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->translateTextVer:Ljava/lang/String;

    const-string v1, "ru_old_ver"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 3457
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://u10657ikd.ha002.t.justns.ru/mp3/quran/russian_quran_mp3/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->juze_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto/16 :goto_2

    .line 3459
    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "http://s2.musulmanin.com/quran-rus/quran-rus/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->xxx_or_yyyxxx_mp3_file(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_5
    const/4 v1, 0x3

    if-ne v0, v1, :cond_7

    .line 3467
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transTafsirTextVer:Ljava/lang/String;

    const-string v1, "ru_tafsir_old_ver"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "http://s757007813.onlinehome.us/audio/tfsru/tafsir_saadi_new/"

    if-eqz v0, :cond_6

    .line 3468
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "http://s757007813.onlinehome.us/audio/tfsru/tafsir_saadi/"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsir_mp3_adress(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0xf

    if-ne p1, v2, :cond_9

    .line 3471
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsir_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    .line 3473
    :cond_6
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsir_new_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_7
    const/4 v0, 0x0

    goto :goto_2

    .line 3478
    :cond_8
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://www.quran.ink/oaz/aya/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :cond_9
    :goto_2
    return-object v0
.end method

.method private getActualChtec()Ljava/lang/String;
    .locals 3

    .line 3322
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->qiraatQuranVer:I

    const/4 v1, 0x6

    if-ne v0, v1, :cond_0

    .line 3323
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v0

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getKol_aya_v_surah_mushaf6()[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->kol_ayatov:[I

    const/4 v0, 0x1

    .line 3324
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    .line 3325
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isGoToNextSura:Z

    const/4 v0, 0x0

    .line 3326
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isStarDynamChtech:Z

    .line 3327
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isAutoChtecIntervalMode:Z

    const-string v1, "ahmad_al_haddad"

    .line 3328
    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    const/16 v2, 0x1a

    .line 3329
    iput v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    .line 3330
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastBezIntervalQuranChtec:Ljava/lang/String;

    .line 3331
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Translate:Ljava/lang/Boolean;

    .line 3332
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

    return-object v1

    .line 3336
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "SelectedChtecBezintrvl"

    const-string v2, "nasser_bin_ali_alqatami"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private getAyaTime(I)I
    .locals 1

    const/4 v0, 0x0

    .line 1904
    invoke-direct {p0, p1, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getAyaTime(IZ)I

    move-result p1

    return p1
.end method

.method private getAyaTime(IZ)I
    .locals 3

    const/4 v0, 0x0

    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 1922
    :cond_0
    :try_start_0
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v2, 0x1

    if-ne v1, v2, :cond_4

    .line 1925
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->kol_ayatov:[I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    sub-int/2addr v1, v2

    aget p2, p2, v1

    if-ne p2, p1, :cond_1

    .line 1928
    iget p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    const/16 v1, 0xd

    if-ne p2, v1, :cond_1

    iget p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    if-ne p2, v2, :cond_1

    const-string p1, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043f\u043b\u0435\u0435\u0440\u0430 - 504"

    .line 1930
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->showToast(Ljava/lang/String;)V

    const-string p1, "myLogs"

    const-string p2, "getAyaTime() !!!!!!!!!!!!!!!!!!!!ERROR Override!!!!!!!!!!!!!!!!!!!!!!!!"

    .line 1931
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, -0xb

    return p1

    .line 1937
    :cond_1
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timingList:Ljava/util/List;

    if-eqz p2, :cond_3

    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timingList:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-nez p2, :cond_2

    goto :goto_0

    .line 1944
    :cond_2
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timingList:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_1

    :cond_3
    :goto_0
    const-string p1, "\u041e\u0448\u0438\u0431\u043a\u0430 \u043f\u043b\u0435\u0435\u0440\u0430 - 505"

    .line 1938
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->showToast(Ljava/lang/String;)V

    const/16 p1, -0x64

    return p1

    .line 1948
    :cond_4
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v2, 0x2

    if-ne v1, v2, :cond_5

    .line 1949
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->getTranslateTime(I)I

    move-result v0

    goto :goto_1

    .line 1951
    :cond_5
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_6

    .line 1952
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->getTafsirTime(IZ)I

    move-result v0
    :try_end_0
    .catch Ljava/lang/ArrayIndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 1961
    invoke-virtual {p1}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    .line 1962
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    .line 1963
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    goto :goto_1

    :catch_1
    move-exception p1

    .line 1957
    invoke-virtual {p1}, Ljava/lang/ArrayIndexOutOfBoundsException;->printStackTrace()V

    .line 1958
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    .line 1959
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    :cond_6
    :goto_1
    return v0
.end method

.method private getMaxVolume()F
    .locals 2

    .line 1748
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 1749
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volumeQuran:F

    goto :goto_0

    :cond_0
    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 1752
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volumePerevod:F

    goto :goto_0

    :cond_1
    const/4 v1, 0x3

    if-ne v0, v1, :cond_2

    .line 1755
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volumeTafsir:F

    goto :goto_0

    :cond_2
    const/high16 v0, 0x3f800000    # 1.0f

    :goto_0
    return v0
.end method

.method private getNewPref(Landroid/content/Intent;)V
    .locals 2

    const-string v0, "otKogoPrishel"

    .line 429
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 431
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "WHAT_PLAYER_PREF "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 433
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->whatPlayer:Ljava/lang/String;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    .line 434
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    const/4 v0, 0x1

    .line 436
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSomeChanged_bezInterval:Z

    .line 437
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecaNEmenyali:Z

    .line 440
    :cond_0
    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->whatPlayer:Ljava/lang/String;

    .line 442
    invoke-virtual {p0, p1, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    .line 443
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 450
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->sPrefLoad()V

    return-void
.end method

.method private getTafsirMp3FileName(II)Ljava/lang/String;
    .locals 2

    .line 3231
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transTafsirTextVer:Ljava/lang/String;

    const-string v1, "ru_tafsir_old_ver"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 3232
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsir_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3234
    :cond_0
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsir_new_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getTafsirTime(IZ)I
    .locals 0

    if-eqz p2, :cond_1

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, -0x1

    if-gez p1, :cond_0

    const/4 p1, 0x0

    .line 2006
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timesTafsir:[I

    aget p1, p2, p1

    goto :goto_0

    .line 2008
    :cond_1
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timesTafsir:[I

    mul-int/lit8 p1, p1, 0x2

    aget p1, p2, p1

    :goto_0
    return p1
.end method

.method private getTranslateTime(I)I
    .locals 1

    .line 1983
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timesPerevod:[I

    aget p1, v0, p1

    return p1
.end method

.method private homeplace_MediaPlayer_Objects()V
    .locals 5

    .line 1888
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chek_first_request_to_different_audio:I

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->kolichestvo_Vosproizvodimogo_AudioTexta()I

    move-result v1

    if-gt v0, v1, :cond_5

    .line 1890
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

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

    .line 1891
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    .line 1893
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v4, 0x2

    if-ne v1, v4, :cond_2

    const/4 v1, 0x1

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    and-int/2addr v0, v1

    if-eqz v0, :cond_3

    .line 1894
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    .line 1896
    :cond_3
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v4, 0x3

    if-ne v1, v4, :cond_4

    const/4 v2, 0x1

    :cond_4
    and-int/2addr v0, v2

    if-eqz v0, :cond_5

    .line 1897
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    :cond_5
    return-void
.end method

.method private initNoisyReceiver()V
    .locals 2

    .line 538
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "android.media.AUDIO_BECOMING_NOISY"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 539
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mNoisyReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private juzeChanged()Z
    .locals 5

    .line 3179
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v1, 0x0

    const/4 v2, 0x2

    if-eq v0, v2, :cond_0

    return v1

    .line 3183
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-virtual {v0, v2, v3}, Ling/galgaev/quran/common/PlayQuran_Constant;->juze_number(II)I

    move-result v0

    .line 3185
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastJuzeNum:I

    if-ne v2, v0, :cond_1

    .line 3186
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastJuzeNum:I

    return v1

    .line 3189
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    add-int/2addr v2, v4

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "juzeChanged - - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3190
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastJuzeNum:I

    return v4
.end method

.method private juze_mp3_adress(II)Ljava/lang/String;
    .locals 1

    .line 3197
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    invoke-virtual {v0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Constant;->juze_number(II)I

    move-result p1

    const/16 p2, 0xa

    if-ge p1, p2, :cond_0

    .line 3200
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "0"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_0

    .line 3202
    :cond_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, ""

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 3204
    :goto_0
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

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

    .line 2024
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 2026
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eqz v1, :cond_1

    add-int/lit8 v0, v0, 0x1

    .line 2028
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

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

    .line 729
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    .line 732
    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v3, 0x1

    if-nez v2, :cond_0

    const/4 v0, 0x1

    :cond_0
    and-int/2addr v0, v1

    const-string v1, "myLogs"

    if-eqz v0, :cond_3

    const-string v0, "First ktoBudetIgratPervim() audioTextPlayer == AUDIO_NONE_CHOOSE"

    .line 733
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 734
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 735
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    goto :goto_0

    .line 737
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x2

    .line 738
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    goto :goto_0

    .line 740
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    const/4 v0, 0x3

    .line 741
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    goto :goto_0

    .line 743
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "First ktoBudetIgratPervim() audioTextPlayer == "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4
    :goto_0
    return-void
.end method

.method private lets_GO()V
    .locals 3

    .line 1193
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    .line 1197
    :cond_0
    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSoftVolume_IN:Z

    xor-int/lit8 v1, v1, 0x1

    iget-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isFirtsSAWvolIn:Z

    xor-int/lit8 v2, v2, 0x1

    or-int/2addr v1, v2

    if-eqz v1, :cond_1

    .line 1198
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getMaxVolume()F

    move-result v1

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getMaxVolume()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 1200
    :cond_1
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0432\u0437\u044f\u043b \u044d\u0442\u043e \u0447\u0438\u0441\u043b\u043e \u0438\u0437 \u0431\u0430\u0437\u044b "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    add-int/lit8 v1, v1, -0x1

    invoke-direct {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->getAyaTime(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "postDelayed"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1202
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    add-int/lit8 v1, v1, -0x1

    invoke-direct {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->getAyaTime(I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 1205
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 1209
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->homeplace_MediaPlayer_Objects()V

    .line 1213
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->audioFX_Once()V

    .line 1215
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->state_PLAY()V

    .line 1218
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->visualChangesLV(II)V

    .line 1222
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startThreadWait_OneAya_End()V

    .line 1224
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->updateNotification()V

    return-void
.end method

.method private loadTimingsArrays()V
    .locals 7

    .line 870
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->translateTextVer:Ljava/lang/String;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v1, "ru_old_ver"

    .line 875
    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 876
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Constant;->ru_timings_Names_massive:[Ljava/lang/String;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    goto :goto_0

    .line 878
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v0, v0, Ling/galgaev/quran/common/PlayQuran_Constant;->ru_new_timings_Names_massive:[Ljava/lang/String;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    add-int/lit8 v1, v1, -0x1

    aget-object v0, v0, v1

    .line 880
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "ing.galgaev.quran"

    const-string v3, "array"

    invoke-virtual {v1, v0, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 882
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timesPerevod:[I

    const/4 v0, 0x0

    .line 888
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transTafsirTextVer:Ljava/lang/String;

    const-string v4, "ru_tafsir_new_ver"

    invoke-virtual {v1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 889
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Constant;->ru_tafsir_new_timings_Names_massive:[Ljava/lang/String;

    iget v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    add-int/lit8 v5, v5, -0x1

    aget-object v1, v1, v5

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 893
    :cond_2
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transTafsirTextVer:Ljava/lang/String;

    const-string v5, "ru_tafsir_old_ver"

    invoke-virtual {v1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 894
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Constant;->ru_tafsir_timings_Names_massive:[Ljava/lang/String;

    iget v6, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    add-int/lit8 v6, v6, -0x1

    aget-object v1, v1, v6

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 899
    :cond_3
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timesTafsir:[I
    :try_end_0
    .catch Landroid/content/res/Resources$NotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    .line 904
    :catch_0
    iput-object v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transTafsirTextVer:Ljava/lang/String;

    .line 905
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v1, v1, Ling/galgaev/quran/common/PlayQuran_Constant;->ru_tafsir_timings_Names_massive:[Ljava/lang/String;

    iget v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    add-int/lit8 v5, v5, -0x1

    aget-object v1, v1, v5

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 907
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timesTafsir:[I

    .line 910
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 911
    const-class v1, Ling/galgaev/quran/activity/VaiMessage;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const/high16 v1, 0x10000000

    .line 912
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    const-string v1, "reciter_inx_not_exist"

    .line 913
    invoke-virtual {v0, v1, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 914
    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startActivity(Landroid/content/Intent;)V

    :goto_1
    return-void
.end method

.method private makeLoadMsg(Z)Ljava/lang/String;
    .locals 1

    if-eqz p1, :cond_0

    const-string p1, "\u0414\u043e\u043f\u043e\u043b\u043d\u0438\u0442\u0435\u043b\u044c\u043d\u044b\u0439 \u0424\u0430\u0439\u043b"

    goto :goto_0

    .line 2417
    :cond_0
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u044e \u0430\u0443\u0434\u0438\u043e "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->messWhatTextNow()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method private makeURI(II)Landroid/net/Uri;
    .locals 2

    .line 2569
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->make_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2570
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2571
    invoke-static {p2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method private make_mp3_adress(II)Ljava/lang/String;
    .locals 4

    .line 3272
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    const-string v1, "/"

    const/4 v2, 0x1

    if-eqz v0, :cond_6

    .line 3274
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    if-ne v0, v2, :cond_2

    .line 3276
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isNiceReadMode:Z

    if-eqz v0, :cond_0

    .line 3277
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->xxx_or_yyyxxx_mp3_file(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3279
    :cond_0
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isStarDynamChtech:Z

    if-eqz v0, :cond_1

    .line 3280
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastBezIntervalQuranChtec:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    goto :goto_0

    .line 3282
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getActualChtec()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    .line 3285
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->xxx_or_yyyxxx_mp3_file(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_2

    :cond_2
    const/4 v1, 0x2

    if-ne v0, v1, :cond_4

    .line 3289
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->translateTextVer:Ljava/lang/String;

    const-string v1, "ru_old_ver"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string v0, "russian_quran_mp3"

    .line 3290
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    .line 3291
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "russian_quran_mp3/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->juze_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto/16 :goto_2

    :cond_3
    const-string v0, "russianew_quran_mp3"

    .line 3293
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    .line 3294
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "russianew_quran_mp3/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->xxx_or_yyyxxx_mp3_file(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_4
    const/4 v1, 0x3

    if-ne v0, v1, :cond_8

    .line 3300
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transTafsirTextVer:Ljava/lang/String;

    const-string v1, "ru_tafsir_old_ver"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_5

    const-string v0, "tafsir_saadi"

    .line 3301
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    .line 3302
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tafsir_saadi/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsir_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_5
    const-string v0, "tafsir_saadi_new"

    .line 3304
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    .line 3305
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "tafsir_saadi_new/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsir_new_mp3_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_6
    xor-int/2addr v0, v2

    .line 3311
    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    if-ne v3, v2, :cond_7

    goto :goto_1

    :cond_7
    const/4 v2, 0x0

    :goto_1
    or-int/2addr v0, v2

    if-eqz v0, :cond_8

    .line 3312
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->xxx_or_yyyxxx_mp3_file(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_8
    const/4 p1, 0x0

    .line 3315
    :goto_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "******* chtecSwitcher - - "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "myLogs"

    invoke-static {v0, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object p1
.end method

.method private messWhatTextNow()Ljava/lang/String;
    .locals 2

    .line 2423
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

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

    .line 2744
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 2746
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->pauseNotification()V

    .line 2749
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2750
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    .line 2751
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->state_PAUSE()V

    .line 2755
    :cond_0
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    if-eqz v0, :cond_1

    .line 2756
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->stopThread()V

    :cond_1
    return-void
.end method

.method private mpSetPlay()V
    .locals 1

    .line 2717
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSomeChanged_bezInterval:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    .line 2718
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSomeChanged_bezInterval:Z

    .line 2719
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    .line 2720
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    return-void

    .line 2725
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 2727
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-nez v0, :cond_2

    .line 2729
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 2730
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->state_PLAY()V

    .line 2733
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    if-eqz v0, :cond_2

    .line 2735
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startThreadWait_OneAya_End()V

    goto :goto_0

    .line 2740
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    :cond_2
    :goto_0
    return-void
.end method

.method private nextStepCount()Z
    .locals 5

    const-string v0, "myLogs"

    const-string v1, "nextStepCount()"

    .line 1597
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1603
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->kol_ayatov:[I

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    const/4 v3, 0x1

    sub-int/2addr v2, v3

    aget v1, v1, v2

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    add-int/lit8 v4, v2, 0x1

    if-lt v1, v4, :cond_0

    add-int/2addr v2, v3

    .line 1605
    iput v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    .line 1627
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nextStepCount "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v3

    .line 1609
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    .line 1610
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->state_END()V

    .line 1614
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nextStepCount()  \u0432 \u0441\u0443\u0440\u0435 \u043d\u0435\u0442 \u0430\u044f\u0442\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1616
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    .line 1618
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isGoToNextSura:Z

    if-eqz v0, :cond_1

    .line 1619
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->switchToNextSURA()V

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private niceReadQuranMPend()Z
    .locals 5

    .line 2038
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "nice Read Quran Clip stop stopLastAyaRolik = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stopLastAyaRolik:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " posAya = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2040
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stopLastAyaRolik:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    if-ne v0, v2, :cond_0

    .line 2041
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->reverbationIn_NiceRaed_END(Landroid/media/MediaPlayer;Z)V

    .line 2043
    :cond_0
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stopLastAyaRolik:I

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    if-ne v0, v2, :cond_1

    .line 2045
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 2046
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    .line 2048
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->handler:Landroid/os/Handler;

    new-instance v2, Ling/galgaev/quran/service/Quran_Audio_Service$6;

    invoke-direct {v2, p0}, Ling/galgaev/quran/service/Quran_Audio_Service$6;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    const-wide/16 v3, 0x1db0

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 2057
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->handler:Landroid/os/Handler;

    new-instance v2, Ling/galgaev/quran/service/Quran_Audio_Service$7;

    invoke-direct {v2, p0}, Ling/galgaev/quran/service/Quran_Audio_Service$7;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    const-wide/16 v3, 0x11f8

    invoke-virtual {v0, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return v1

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private object_MP_audioTextPlayer_Switcher()V
    .locals 6

    .line 1650
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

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

    .line 1653
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1654
    iput v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    .line 1655
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_2

    .line 1657
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1658
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    .line 1659
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_2

    .line 1665
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    if-ne v5, v4, :cond_3

    const/4 v5, 0x1

    goto :goto_1

    :cond_3
    const/4 v5, 0x0

    :goto_1
    and-int/2addr v0, v5

    if-eqz v0, :cond_5

    .line 1667
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_4

    .line 1668
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    .line 1669
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_2

    .line 1670
    :cond_4
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1671
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    .line 1672
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_2

    .line 1679
    :cond_5
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    iget v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    if-ne v5, v1, :cond_6

    const/4 v2, 0x1

    :cond_6
    and-int/2addr v0, v2

    if-eqz v0, :cond_8

    .line 1680
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    .line 1681
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    .line 1682
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_2

    .line 1683
    :cond_7
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1684
    iput v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    .line 1685
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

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

    .line 2116
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0412\u041e\u0421\u041f\u0420\u041e\u0418\u0417\u0412\u0415\u0421\u0422\u0418 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->makeURI(II)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2121
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    if-nez v0, :cond_0

    const-string v0, "\u041f\u0440\u0438\u0433\u043e\u0442\u043e\u0432\u0438\u043b \u0444\u0430\u0439\u043b \u043d\u0430 \u043c\u0435\u0441\u0442\u0435 Play"

    .line 2122
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2123
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 2124
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 2125
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v4, v5}, Ling/galgaev/quran/service/Quran_Audio_Service;->makeURI(II)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 2126
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 2131
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    goto :goto_0

    :cond_0
    const-string v0, "\u0424\u0430\u0439\u043b \u0417\u0430\u0433\u043e\u0442\u043e\u0432\u043a\u0430 Play"

    .line 2134
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2139
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 2142
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 2143
    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 2147
    :goto_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->state_PLAY()V

    .line 2151
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v0, v3}, Ling/galgaev/quran/service/Quran_Audio_Service;->visualChangesLV(II)V

    .line 2158
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isAutoChtecIntervalMode:Z

    if-eqz v0, :cond_1

    .line 2159
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 2160
    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v3, v3, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_random:[Ljava/lang/String;

    array-length v3, v3

    invoke-virtual {v0, v3}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 2161
    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v3, v3, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_random:[Ljava/lang/String;

    aget-object v0, v3, v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    .line 2166
    :cond_1
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isStarDynamChtech:Z

    const/4 v3, 0x1

    if-eqz v0, :cond_2

    .line 2167
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stars:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-le v0, v3, :cond_2

    .line 2171
    new-instance v4, Ljava/util/Random;

    invoke-direct {v4}, Ljava/util/Random;-><init>()V

    .line 2172
    invoke-virtual {v4, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    .line 2175
    iget-object v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stars:Ljava/util/Set;

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v5, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 2177
    iget-object v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v5, v5, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_values:[Ljava/lang/String;

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aget-object v0, v5, v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    .line 2183
    :cond_2
    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

    .line 2186
    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 2189
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    add-int/2addr v0, v3

    .line 2192
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->kol_ayatov:[I

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    sub-int/2addr v4, v3

    aget v2, v2, v4

    if-gt v0, v2, :cond_4

    .line 2195
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->fileExist(I)Z

    move-result v2

    if-nez v2, :cond_3

    .line 2196
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    invoke-direct {p0, v2, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->predvaritDownload:Ling/galgaev/quran/download/DownloadInetFile;

    goto :goto_1

    .line 2200
    :cond_3
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    invoke-direct {p0, v2, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->prepareNextAyaFile(II)V

    .line 2204
    :cond_4
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v0, v2}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    const-string v0, "---IO Error occured"

    .line 2216
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :catch_1
    const-string v0, "Media Player is not in correct state"

    .line 2213
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :catch_2
    const-string v0, "URI cannot be accessed, permissed needed"

    .line 2210
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2

    :catch_3
    const-string v0, "You might not set the URI correctly!"

    .line 2207
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_2
    return-void
.end method

.method private playNEXT()Z
    .locals 9

    const-string v0, "myLogs"

    const-string v1, "/n - - _ _ - - _ _ playNEXT()"

    .line 1394
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1395
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->kolichestvo_Vosproizvodimogo_AudioTexta()I

    move-result v1

    .line 1397
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->juzeChanged()Z

    move-result v2

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsirFileChanged()Z

    move-result v3

    or-int/2addr v2, v3

    const/4 v3, 0x0

    if-eqz v2, :cond_0

    const-string v1, "juzeChanged() | tafsirFileChanged()"

    .line 1401
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1405
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->nextStepCount()Z

    .line 1407
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    .line 1408
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    return v3

    .line 1413
    :cond_0
    iget-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSomeChanged_bezInterval:Z

    const-string v4, " PLAYED"

    const-string v5, " : "

    const/4 v6, 0x1

    if-eqz v2, :cond_1

    const-string v2, "isSomeChanged_bezInterval \u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440 \u0427\u0442\u0435\u0446\u0430 \u043f\u043e\u043c\u0435\u043d\u044f\u043b\u0438"

    .line 1414
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1418
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    add-int/2addr v2, v6

    iget v7, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano:I

    add-int/2addr v2, v7

    iput v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    .line 1420
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    if-lt v2, v1, :cond_1

    .line 1421
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1422
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano_someChanged:I

    .line 1423
    iput-boolean v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSomeChanged_bezInterval:Z

    .line 1425
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->nextStepCount()Z

    .line 1427
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    .line 1428
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    return v3

    :cond_1
    const/4 v2, 0x2

    if-ne v1, v2, :cond_6

    .line 1438
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v2

    iget v7, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v8, 0x3

    if-eq v7, v8, :cond_2

    const/4 v7, 0x1

    goto :goto_0

    :cond_2
    const/4 v7, 0x0

    :goto_0
    and-int/2addr v2, v7

    if-eqz v2, :cond_6

    .line 1443
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v2, v6}, Ling/galgaev/quran/service/Quran_Audio_Service;->getTafsirTime(IZ)I

    move-result v2

    .line 1445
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

    .line 1448
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1450
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano:I

    .line 1451
    iput-boolean v6, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isLocalSwitchToSimpleMode:Z

    .line 1452
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz v1, :cond_5

    .line 1453
    invoke-virtual {v1}, Landroid/media/audiofx/EnvironmentalReverb;->release()V

    const/4 v1, 0x0

    .line 1454
    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    const-string v1, "\u0423\u0431\u0438\u0440\u0430\u0435\u043c \u044d\u0445\u043e \u0432\u043a\u043b\u044e\u0447\u0435\u043d\u043d\u043e\u0435 \u043f\u0440\u0438 \u0441\u0442\u0430\u0440\u0442\u0435  "

    .line 1455
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    const/4 v1, 0x1

    :cond_6
    if-ne v1, v6, :cond_9

    const-string v1, "\u041f\u0420\u041e\u0421\u0422\u0410\u042f \u041b\u041e\u0413\u0418\u041a\u0410(\u041e\u0434\u043d\u043e \u0410\u0423\u0414\u0418\u041e) - \u0412\u043a\u043b\u044e\u0447\u0435\u043d \u041e\u0414\u0418\u041d \u0410\u0443\u0434\u0438\u043e \u0422\u0415\u041a\u0421\u0422"

    .line 1470
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1471
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->nextStepCount()Z

    move-result v0

    if-eqz v0, :cond_8

    .line 1472
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->starsChtechi()Z

    move-result v0

    if-eqz v0, :cond_7

    return v3

    .line 1475
    :cond_7
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->visualChangesLV(II)V

    goto/16 :goto_3

    :cond_8
    return v3

    .line 1487
    :cond_9
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v2, :cond_a

    return v3

    .line 1489
    :cond_a
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->beforeSwitch_Pause()V

    .line 1492
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "pause() "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, " "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->messWhatTextNow()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u0410\u044f\u0442 \u2116 "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1495
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano:I

    add-int/2addr v2, v6

    iput v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano:I

    .line 1496
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano:I

    if-ne v2, v1, :cond_b

    .line 1497
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v7, "\u0410\u044f\u0442 "

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v7, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1498
    iput v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano:I

    .line 1500
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->nextStepCount()Z

    move-result v2

    if-nez v2, :cond_b

    return v3

    .line 1504
    :cond_b
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->updateNotification()V

    .line 1507
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->object_MP_audioTextPlayer_Switcher()V

    .line 1510
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "object_MP_audioTextPlayer_Switcher \u0442\u0435\u043a\u0441\u0442 \u043f\u0435\u0440\u0435\u043a\u043b\u044e\u0447\u0435\u043d \u043d\u0430 \u2116 "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "  "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->messWhatTextNow()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1514
    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chek_first_request_to_different_audio:I

    if-ge v2, v1, :cond_c

    add-int/2addr v2, v6

    .line 1519
    iput v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chek_first_request_to_different_audio:I

    .line 1520
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " \u0421\u041b\u041e\u0416\u041d\u042b\u0415 \u043f\u0435\u0440\u0432\u044b\u0435 \u0417\u0410\u041f\u0420\u041e\u0421\u042b "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chek_first_request_to_different_audio:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " (\u0440\u0430\u0432\u043d\u044b\u0435 \u043a\u043e\u043b.\u0442\u0435\u043a\u0441\u0442\u0430) \u043e\u0442\u043f\u0440\u0430\u0432\u043b\u044f\u0435\u043c \u0432 startFirstPlay()"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1521
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    return v3

    .line 1527
    :cond_c
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->starsChtechi()Z

    move-result v0

    if-eqz v0, :cond_d

    return v3

    .line 1532
    :cond_d
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->seekToNextAudioPos()V

    .line 1535
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->visualChangesLV(II)V

    :goto_3
    return v6
.end method

.method private playSURA()V
    .locals 6

    const-string v0, "myLogs"

    :try_start_0
    const-string v1, "()playSURA() \u0413\u041e\u0422\u041e\u0412\u0418\u041c \u0412\u0441\u044e \u0421\u0423\u0420\u0423 \u043d\u0430 \u043c\u0435\u0441\u0442\u0435 Play"

    .line 1094
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1095
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 1096
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x1

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaPlayer;->setWakeMode(Landroid/content/Context;I)V

    .line 1098
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 1099
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "playSURA() "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v2, v4}, Ling/galgaev/quran/service/Quran_Audio_Service;->makeURI(II)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1100
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v4, v5}, Ling/galgaev/quran/service/Quran_Audio_Service;->makeURI(II)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v1, v2, v4}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 1108
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->prepare()V

    .line 1109
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    const/4 v1, 0x0

    .line 1111
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isСanceledThreads:Z

    .line 1113
    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isWaitSeeking:Z

    if-eqz v1, :cond_0

    .line 1114
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ling/galgaev/quran/service/Quran_Audio_Service$3;

    invoke-direct {v2, p0}, Ling/galgaev/quran/service/Quran_Audio_Service$3;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 1166
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 1169
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->lets_GO()V

    .line 1172
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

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

    .line 1187
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1188
    invoke-virtual {v1}, Ljava/lang/NullPointerException;->printStackTrace()V

    goto :goto_6

    :goto_2
    const-string v2, "---IO Error occured"

    .line 1184
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1185
    invoke-virtual {v1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_6

    :goto_3
    const-string v2, "Media Player is not in correct state"

    .line 1181
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1182
    invoke-virtual {v1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_6

    :goto_4
    const-string v2, "URI cannot be accessed, permissed needed"

    .line 1178
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1179
    invoke-virtual {v1}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_6

    :goto_5
    const-string v2, "You might not set the URI correctly!"

    .line 1175
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1176
    invoke-virtual {v1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_6
    return-void
.end method

.method private prepareNextAyaFile(II)V
    .locals 2

    .line 2288
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 2289
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 2292
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->makeURI(II)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 2293
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 2301
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 2299
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception p1

    .line 2297
    invoke-virtual {p1}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_0

    :catch_3
    move-exception p1

    .line 2295
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private releaseBezintervalBufferMp()V
    .locals 3

    .line 2975
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setActive(Z)V

    .line 2977
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->stopThread()V

    .line 2979
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->removeAudioFX()V

    const-string v0, "myLogs"

    const-string v2, "releaseBezintervalBufferMp() "

    .line 2985
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2986
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseMPresource(Landroid/media/MediaPlayer;)V

    const/4 v0, 0x0

    .line 2987
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    .line 2988
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    invoke-direct {p0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseMPresource(Landroid/media/MediaPlayer;)V

    .line 2989
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    .line 2990
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    invoke-direct {p0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseMPresource(Landroid/media/MediaPlayer;)V

    .line 2991
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    .line 2994
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-direct {p0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseMPresource(Landroid/media/MediaPlayer;)V

    .line 2997
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 2999
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v0, 0x1

    .line 3001
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chek_first_request_to_different_audio:I

    .line 3003
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->skolkoTextovOdnogoLV_Proigrano:I

    .line 3004
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timeDB:Ling/galgaev/quran/database/DB_Timings;

    if-eqz v0, :cond_1

    .line 3005
    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Timings;->close()V

    :cond_1
    return-void
.end method

.method private releaseMPresource(Landroid/media/MediaPlayer;)V
    .locals 1

    const-string v0, "myLogs"

    if-eqz p1, :cond_0

    .line 3029
    :try_start_0
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->stop()V

    .line 3030
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->reset()V

    .line 3031
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->release()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "releaseMPresource IllegalStateException"

    .line 3044
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    const-string p1, "releaseMPresource SecurityException"

    .line 3040
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_2
    const-string p1, "releaseMPresource IllegalArgumentException"

    .line 3037
    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    :goto_0
    return-void
.end method

.method private removeAudioFX()V
    .locals 2

    .line 3009
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbQuranEND:Z

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->softReverbOutThread:Ljava/lang/Thread;

    if-eqz v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    and-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 3010
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->softReverbOutThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 3012
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    const/4 v1, 0x0

    if-eqz v0, :cond_2

    .line 3013
    invoke-virtual {v0}, Landroid/media/audiofx/EnvironmentalReverb;->release()V

    .line 3014
    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    .line 3017
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz v0, :cond_3

    .line 3018
    invoke-virtual {v0}, Landroid/media/audiofx/EnvironmentalReverb;->release()V

    .line 3019
    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    :cond_3
    return-void
.end method

.method private resumePanel()V
    .locals 2

    .line 3074
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    const/16 v0, 0xc

    const/4 v1, -0x1

    .line 3075
    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcast(II)V

    :cond_0
    return-void
.end method

.method private reverbationIn_Aya_END(Landroid/media/MediaPlayer;Z)V
    .locals 3

    .line 3770
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    if-nez p2, :cond_0

    return-void

    .line 3773
    :cond_0
    iget-boolean p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbBindSession:Z

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p2, :cond_1

    .line 3774
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result p2

    .line 3775
    new-instance v2, Landroid/media/audiofx/EnvironmentalReverb;

    invoke-direct {v2, v0, p2}, Landroid/media/audiofx/EnvironmentalReverb;-><init>(II)V

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    goto :goto_0

    .line 3777
    :cond_1
    new-instance p2, Landroid/media/audiofx/EnvironmentalReverb;

    invoke-direct {p2, v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;-><init>(II)V

    iput-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    .line 3823
    :goto_0
    :try_start_0
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    const/16 v0, 0x47e

    invoke-virtual {p2, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayHFRatio(S)V

    .line 3824
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    const/16 v0, 0x157c

    invoke-virtual {p2, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayTime(I)V

    .line 3825
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    const/16 v0, 0x3e8

    invoke-virtual {p2, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setDensity(S)V

    .line 3826
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setRoomLevel(S)V

    .line 3827
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDiffusion(S)V

    .line 3830
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    const/16 v0, -0x2328

    invoke-virtual {p2, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbLevel(S)V

    .line 3831
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbDelay(I)V

    .line 3833
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setEnabled(Z)I

    .line 3837
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p2}, Landroid/media/audiofx/EnvironmentalReverb;->getId()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->attachAuxEffect(I)V

    const p2, 0x3e99999a    # 0.3f

    .line 3838
    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    .line 3839
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->reverChangeInEndRealTime(Landroid/media/MediaPlayer;Landroid/media/audiofx/EnvironmentalReverb;)V
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    nop

    const-string p1, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0420\u0435\u0432\u0435\u0440\u0431\u0435\u0440\u0430\u0446\u0438\u0438 (\u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u0435 \u043f\u043b\u0435\u0435\u0440 \u0438\u043b\u0438 \u043e\u0442\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u042d\u0445\u043e \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445)"

    .line 3843
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->showToast(Ljava/lang/String;)V

    .line 3846
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbEND:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz p1, :cond_2

    .line 3847
    invoke-virtual {p1}, Landroid/media/audiofx/EnvironmentalReverb;->release()V

    :cond_2
    :goto_1
    return-void
.end method

.method private reverbationIn_NiceRaed_END(Landroid/media/MediaPlayer;Z)V
    .locals 2

    .line 3656
    new-instance p2, Landroid/media/audiofx/EnvironmentalReverb;

    const/4 v0, 0x0

    invoke-direct {p2, v0, v0}, Landroid/media/audiofx/EnvironmentalReverb;-><init>(II)V

    const/16 v1, 0x7d0

    .line 3659
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayHFRatio(S)V

    const/16 v1, 0x4e20

    .line 3660
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayTime(I)V

    const/16 v1, 0x3e8

    .line 3661
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDensity(S)V

    .line 3662
    invoke-virtual {p2, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setRoomLevel(S)V

    .line 3663
    invoke-virtual {p2, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setDiffusion(S)V

    const/16 v1, -0x2328

    .line 3666
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbLevel(S)V

    const/16 v1, 0x64

    .line 3667
    invoke-virtual {p2, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbDelay(I)V

    .line 3669
    invoke-virtual {p2, v0}, Landroid/media/audiofx/EnvironmentalReverb;->setEnabled(Z)I

    .line 3670
    invoke-virtual {p2}, Landroid/media/audiofx/EnvironmentalReverb;->getId()I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->attachAuxEffect(I)V

    const v0, 0x3f19999a    # 0.6f

    .line 3671
    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    .line 3673
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->reverChangeInEndRealTime(Landroid/media/MediaPlayer;Landroid/media/audiofx/EnvironmentalReverb;)V

    return-void
.end method

.method private reverbation_ALL_Aya(Landroid/media/MediaPlayer;Z)V
    .locals 3

    .line 3686
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    .line 3691
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    if-nez v0, :cond_0

    return-void

    .line 3695
    :cond_0
    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSoftVolume_IN:Z

    if-nez v1, :cond_1

    .line 3696
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getMaxVolume()F

    move-result v1

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getMaxVolume()F

    move-result v2

    invoke-virtual {v0, v1, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    goto :goto_0

    :cond_1
    const v1, 0x3dcccccd    # 0.1f

    .line 3698
    invoke-virtual {v0, v1, v1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 3703
    :goto_0
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbBindSession:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_2

    .line 3704
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0

    .line 3705
    new-instance v2, Landroid/media/audiofx/EnvironmentalReverb;

    invoke-direct {v2, v1, v0}, Landroid/media/audiofx/EnvironmentalReverb;-><init>(II)V

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    goto :goto_1

    .line 3707
    :cond_2
    new-instance v0, Landroid/media/audiofx/EnvironmentalReverb;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Landroid/media/audiofx/EnvironmentalReverb;-><init>(II)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    :goto_1
    const-string v0, "myLogs"

    const-string v1, " reverbation_ALL_Aya  "

    .line 3710
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3750
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_Filtr:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayHFRatio(S)V

    .line 3751
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_Decay:I

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDecayTime(I)V

    .line 3752
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_Density:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDensity(S)V

    .line 3753
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_Room:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setRoomLevel(S)V

    .line 3754
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_Diffusion:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setDiffusion(S)V

    .line 3755
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_lvl_reflect:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReflectionsLevel(S)V

    .line 3756
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_delay_reflect:I

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReflectionsDelay(I)V

    .line 3757
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_lvl_reverb:I

    int-to-short v1, v1

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbLevel(S)V

    .line 3758
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_delay_reverb:I

    invoke-virtual {v0, v1}, Landroid/media/audiofx/EnvironmentalReverb;->setReverbDelay(I)V

    .line 3761
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {v0, p2}, Landroid/media/audiofx/EnvironmentalReverb;->setEnabled(Z)I

    .line 3762
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    invoke-virtual {p2}, Landroid/media/audiofx/EnvironmentalReverb;->getId()I

    move-result p2

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->attachAuxEffect(I)V

    .line 3763
    iget p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_level:F

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V

    return-void
.end method

.method private seekToNextAudioPos()V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "*!*!*!*seekToNextAudioPos()"

    .line 1692
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1694
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v1, :cond_0

    return-void

    .line 1700
    :cond_0
    :try_start_0
    iget-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSAWvolumeIn:Z

    if-eqz v2, :cond_1

    .line 1701
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getMaxVolume()F

    move-result v2

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getMaxVolume()F

    move-result v3

    invoke-virtual {v1, v2, v3}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 1705
    :cond_1
    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSoftVolume_IN:Z

    if-eqz v1, :cond_2

    .line 1706
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v2}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 1728
    :cond_2
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    add-int/lit8 v2, v2, -0x1

    invoke-direct {p0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->getAyaTime(I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 1731
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->start()V

    .line 1733
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->audioFX_Cycle()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v1, "seekToNewAudioTextPos IllegalStateException"

    .line 1740
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    :catch_1
    const-string v1, "seekToNewAudioTextPos IllegalArgumentException"

    .line 1738
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private setEqualizerFX(Ljava/lang/String;)V
    .locals 9

    .line 3544
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "Equalizer_Bands_Count"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 3547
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

    .line 3591
    :cond_4
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, v6, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 3592
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    and-int/2addr p1, v4

    if-eqz p1, :cond_5

    .line 3596
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_a

    const-string p1, "myLogs"

    const-string v3, " isONequalTafs & play_Tafsir  "

    .line 3597
    invoke-static {p1, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3598
    new-instance p1, Landroid/media/audiofx/Equalizer;

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    invoke-virtual {v3}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v3

    invoke-direct {p1, v8, v3}, Landroid/media/audiofx/Equalizer;-><init>(II)V

    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsEqualizer:Landroid/media/audiofx/Equalizer;

    .line 3599
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsEqualizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {p1, v1}, Landroid/media/audiofx/Equalizer;->setEnabled(Z)I

    const/4 p1, 0x0

    :goto_2
    if-ge p1, v0, :cond_a

    .line 3602
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsEqualizer:Landroid/media/audiofx/Equalizer;

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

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

    .line 3605
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsEqualizer:Landroid/media/audiofx/Equalizer;

    if-eqz p1, :cond_a

    .line 3606
    invoke-virtual {p1}, Landroid/media/audiofx/Equalizer;->release()V

    .line 3607
    iput-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsEqualizer:Landroid/media/audiofx/Equalizer;

    goto/16 :goto_5

    .line 3571
    :cond_6
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, v5, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 3572
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    and-int/2addr p1, v4

    if-eqz p1, :cond_7

    .line 3576
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_a

    .line 3577
    new-instance v3, Landroid/media/audiofx/Equalizer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result p1

    invoke-direct {v3, v8, p1}, Landroid/media/audiofx/Equalizer;-><init>(II)V

    iput-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transEqualizer:Landroid/media/audiofx/Equalizer;

    .line 3578
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transEqualizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {p1, v1}, Landroid/media/audiofx/Equalizer;->setEnabled(Z)I

    const/4 p1, 0x0

    :goto_3
    if-ge p1, v0, :cond_a

    .line 3581
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transEqualizer:Landroid/media/audiofx/Equalizer;

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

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

    .line 3584
    :cond_7
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transEqualizer:Landroid/media/audiofx/Equalizer;

    if-eqz p1, :cond_a

    .line 3585
    invoke-virtual {p1}, Landroid/media/audiofx/Equalizer;->release()V

    .line 3586
    iput-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transEqualizer:Landroid/media/audiofx/Equalizer;

    goto :goto_5

    .line 3550
    :cond_8
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, v4, v8}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 3551
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v4}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v4

    and-int/2addr p1, v4

    if-eqz p1, :cond_9

    .line 3555
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_a

    .line 3556
    new-instance v3, Landroid/media/audiofx/Equalizer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result p1

    invoke-direct {v3, v8, p1}, Landroid/media/audiofx/Equalizer;-><init>(II)V

    iput-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mEqualizer:Landroid/media/audiofx/Equalizer;

    .line 3557
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mEqualizer:Landroid/media/audiofx/Equalizer;

    invoke-virtual {p1, v1}, Landroid/media/audiofx/Equalizer;->setEnabled(Z)I

    const/4 p1, 0x0

    :goto_4
    if-ge p1, v0, :cond_a

    .line 3560
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mEqualizer:Landroid/media/audiofx/Equalizer;

    iget-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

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

    .line 3563
    :cond_9
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mEqualizer:Landroid/media/audiofx/Equalizer;

    if-eqz p1, :cond_a

    .line 3564
    invoke-virtual {p1}, Landroid/media/audiofx/Equalizer;->release()V

    .line 3565
    iput-object v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mEqualizer:Landroid/media/audiofx/Equalizer;

    :cond_a
    :goto_5
    return-void
.end method

.method private setMediaPlaybackState(I)V
    .locals 4

    .line 544
    new-instance v0, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    invoke-direct {v0}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;-><init>()V

    const/4 v1, 0x3

    if-ne p1, v1, :cond_0

    const-wide/16 v1, 0x202

    .line 546
    invoke-virtual {v0, v1, v2}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->setActions(J)Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    goto :goto_0

    :cond_0
    const-wide/16 v1, 0x204

    .line 548
    invoke-virtual {v0, v1, v2}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->setActions(J)Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    :goto_0
    const-wide/16 v1, -0x1

    const/4 v3, 0x0

    .line 550
    invoke-virtual {v0, p1, v1, v2, v3}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->setState(IJF)Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    .line 551
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->build()Landroid/support/v4/media/session/PlaybackStateCompat;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/support/v4/media/session/MediaSessionCompat;->setPlaybackState(Landroid/support/v4/media/session/PlaybackStateCompat;)V

    return-void
.end method

.method private setNewEqualizerFreqValue(Ljava/lang/String;)V
    .locals 11

    const-string v0, "_band_freq_"

    .line 3615
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v1

    const/4 v2, 0x0

    .line 3616
    invoke-virtual {p1, v2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    .line 3618
    invoke-static {v1}, Ljava/lang/Short;->valueOf(Ljava/lang/String;)Ljava/lang/Short;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Short;->shortValue()S

    move-result v1

    const-string v3, "Quran"

    .line 3621
    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    const-string v5, "_band_freq_Quran"

    const-string v6, " = "

    const-string v7, "!!!!!!!!! Quran_Audio_Service EQ  BAND "

    const-string v8, "myLogs"

    if-eqz v4, :cond_1

    .line 3622
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mEqualizer:Landroid/media/audiofx/Equalizer;

    if-eqz v4, :cond_0

    .line 3623
    iget-object v9, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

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

    .line 3627
    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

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

    .line 3632
    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_3

    .line 3633
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transEqualizer:Landroid/media/audiofx/Equalizer;

    if-eqz v4, :cond_2

    .line 3634
    iget-object v9, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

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

    .line 3638
    :cond_2
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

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

    .line 3642
    invoke-virtual {p1, v3}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_5

    .line 3643
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->tafsEqualizer:Landroid/media/audiofx/Equalizer;

    if-eqz p1, :cond_4

    .line 3644
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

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

    .line 3648
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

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

    .line 4131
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

    .line 4141
    :cond_3
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz p2, :cond_5

    .line 4142
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    float-to-int p1, p1

    int-to-short p1, p1

    invoke-virtual {p2, p1}, Landroid/media/audiofx/EnvironmentalReverb;->setRoomLevel(S)V

    goto :goto_1

    .line 4134
    :cond_4
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->eReverbALL:Landroid/media/audiofx/EnvironmentalReverb;

    if-eqz p2, :cond_5

    .line 4135
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_level:F

    .line 4136
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-virtual {p2, p1}, Landroid/media/MediaPlayer;->setAuxEffectSendLevel(F)V
    :try_end_0
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    const-string p1, "myLogs"

    const-string p2, "Quran_Audio_Service FX \u041e\u0428\u0418\u0411\u041a\u0410 \u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041a\u0418 \u042d\u0424\u0424\u0415\u041a\u0422\u0410 FX \u041e\u0428\u0418\u0411\u041a\u0410 \u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041a\u0418 \u042d\u0424\u0424\u0415\u041a\u0422\u0410 FX \u041e\u0428\u0418\u0411\u041a\u0410 \u0423\u0421\u0422\u0410\u041d\u041e\u0412\u041a\u0418 \u042d\u0424\u0424\u0415\u041a\u0422\u0410 "

    .line 4147
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    :goto_1
    return-void
.end method

.method private setNewFxVirtValue(Ljava/lang/String;)V
    .locals 6

    const/4 v0, -0x1

    .line 4155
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

    .line 4169
    :cond_4
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    if-eqz v0, :cond_7

    .line 4170
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v2, v2, v5

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    int-to-short p1, p1

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Virtualizer;->setStrength(S)V

    goto :goto_1

    .line 4164
    :cond_5
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    if-eqz v0, :cond_7

    .line 4165
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v2, v2, v5

    invoke-interface {v1, p1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    int-to-short p1, p1

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Virtualizer;->setStrength(S)V

    goto :goto_1

    .line 4158
    :cond_6
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    if-eqz v0, :cond_7

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    if-eqz v0, :cond_7

    .line 4159
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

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

    .line 4175
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_7
    :goto_1
    return-void
.end method

.method private setUpAsForeground()V
    .locals 16

    move-object/from16 v1, p0

    .line 4331
    iget-boolean v0, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->isNiceReadMode:Z

    if-eqz v0, :cond_0

    return-void

    .line 4334
    :cond_0
    invoke-direct/range {p0 .. p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->createPendings()V

    .line 4336
    iget-object v0, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->appContext:Landroid/content/Context;

    new-instance v2, Landroid/content/Intent;

    const-class v3, Ling/galgaev/quran/Q_ListMiX;

    invoke-direct {v2, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v3, 0x10008000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v2

    iget v3, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    const-string v4, "nomerSuri"

    .line 4337
    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    iget v3, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    const/4 v4, 0x1

    sub-int/2addr v3, v4

    const-string v5, "nomerAya"

    invoke-virtual {v2, v5, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    const/high16 v3, 0x8000000

    const/4 v5, 0x0

    .line 4336
    invoke-static {v0, v5, v2, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->pi:Landroid/app/PendingIntent;

    const/4 v0, 0x2

    .line 4340
    :try_start_0
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const v3, 0x7f0801fe

    .line 4341
    invoke-static {v2, v3}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;I)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 4342
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    .line 4343
    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v6

    .line 4344
    new-instance v7, Landroid/graphics/drawable/ColorDrawable;

    iget-object v8, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->appContext:Landroid/content/Context;

    const v9, 0x7f0600f9

    invoke-static {v8, v9}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v8

    invoke-direct {v7, v8}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    mul-int/lit8 v8, v3, 0x2

    mul-int/lit8 v9, v6, 0x2

    .line 4345
    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v8, v9, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v8

    .line 4346
    new-instance v9, Landroid/graphics/Canvas;

    invoke-direct {v9, v8}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 4347
    invoke-virtual {v9}, Landroid/graphics/Canvas;->getWidth()I

    move-result v10

    invoke-virtual {v9}, Landroid/graphics/Canvas;->getHeight()I

    move-result v11

    invoke-virtual {v7, v5, v5, v10, v11}, Landroid/graphics/drawable/ColorDrawable;->setBounds(IIII)V

    .line 4348
    invoke-virtual {v7, v9}, Landroid/graphics/drawable/ColorDrawable;->draw(Landroid/graphics/Canvas;)V

    .line 4349
    div-int/2addr v3, v0

    int-to-float v3, v3

    div-int/2addr v6, v0

    int-to-float v6, v6

    const/4 v7, 0x0

    invoke-virtual {v9, v2, v3, v6, v7}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 4350
    iput-object v8, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationIcon:Landroid/graphics/Bitmap;
    :try_end_0
    .catch Ljava/lang/OutOfMemoryError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    const-string v2, "\u0425\u0432\u0430\u043b\u0430 \u0410\u043b\u043b\u0430\u0445\u0443"

    .line 4357
    iget-object v3, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;
    :try_end_1
    .catch Ljava/lang/NullPointerException; {:try_start_1 .. :try_end_1} :catch_1

    const-wide/16 v6, 0x0

    const-string v8, "\u0441\u0442\u043e\u043f"

    const v9, 0x7f0801f3

    const v10, 0x7f1000b7

    const v11, 0x7f0801f9

    const/4 v12, 0x3

    const/4 v13, 0x4

    const/16 v14, 0x1a

    const-string v15, "Player_Chanel"

    if-nez v3, :cond_2

    .line 4359
    :try_start_2
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v3, v14, :cond_1

    .line 4361
    new-instance v3, Landroid/app/NotificationChannel;

    iget-object v14, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->name:Ljava/lang/CharSequence;

    invoke-direct {v3, v15, v14, v0}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 4362
    invoke-virtual {v3, v5}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 4364
    iget-object v14, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v14, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 4367
    :cond_1
    new-instance v3, Landroidx/core/app/NotificationCompat$Builder;

    iget-object v14, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->appContext:Landroid/content/Context;

    invoke-direct {v3, v14, v15}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v3, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    .line 4369
    iget-object v3, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    .line 4370
    invoke-virtual {v3, v11}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    iget v14, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationColor:I

    .line 4371
    invoke-virtual {v3, v14}, Landroidx/core/app/NotificationCompat$Builder;->setColor(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    .line 4372
    invoke-virtual {v3, v4}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    .line 4373
    invoke-virtual {v1, v10}, Ling/galgaev/quran/service/Quran_Audio_Service;->getString(I)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v3, v14}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    iget-object v14, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->pi:Landroid/app/PendingIntent;

    .line 4374
    invoke-virtual {v3, v14}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    .line 4375
    invoke-virtual {v3, v4}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    const v14, 0x7f0801ee

    const-string v10, "\u041d\u0430\u0437\u0430\u0434"

    iget-object v11, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->previousIntent:Landroid/app/PendingIntent;

    .line 4378
    invoke-virtual {v3, v14, v10, v11}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    const v10, 0x7f0801f0

    const-string v11, "\u041f\u0430\u0443\u0437\u0430"

    iget-object v14, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->pause_play_Intent:Landroid/app/PendingIntent;

    .line 4379
    invoke-virtual {v3, v10, v11, v14}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    const v10, 0x7f0801ef

    const-string v11, "\u0412\u043f\u0435\u0440\u0435\u0434"

    iget-object v14, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->nextIntent:Landroid/app/PendingIntent;

    .line 4380
    invoke-virtual {v3, v10, v11, v14}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    iget-object v10, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->stopIntent:Landroid/app/PendingIntent;

    .line 4381
    invoke-virtual {v3, v9, v8, v10}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    .line 4382
    invoke-virtual {v3, v5}, Landroidx/core/app/NotificationCompat$Builder;->setShowWhen(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    .line 4383
    invoke-virtual {v3, v6, v7}, Landroidx/core/app/NotificationCompat$Builder;->setWhen(J)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    iget-object v10, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationIcon:Landroid/graphics/Bitmap;

    .line 4384
    invoke-virtual {v3, v10}, Landroidx/core/app/NotificationCompat$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    new-instance v10, Landroidx/media/app/NotificationCompat$MediaStyle;

    invoke-direct {v10}, Landroidx/media/app/NotificationCompat$MediaStyle;-><init>()V

    new-array v11, v13, [I

    aput v5, v11, v5

    aput v4, v11, v4

    aput v0, v11, v0

    aput v12, v11, v12

    .line 4386
    invoke-virtual {v10, v11}, Landroidx/media/app/NotificationCompat$MediaStyle;->setShowActionsInCompactView([I)Landroidx/media/app/NotificationCompat$MediaStyle;

    move-result-object v10

    iget-object v11, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    .line 4387
    invoke-virtual {v11}, Landroid/support/v4/media/session/MediaSessionCompat;->getSessionToken()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object v11

    invoke-virtual {v10, v11}, Landroidx/media/app/NotificationCompat$MediaStyle;->setMediaSession(Landroid/support/v4/media/session/MediaSessionCompat$Token;)Landroidx/media/app/NotificationCompat$MediaStyle;

    move-result-object v10

    .line 4385
    invoke-virtual {v3, v10}, Landroidx/core/app/NotificationCompat$Builder;->setStyle(Landroidx/core/app/NotificationCompat$Style;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4390
    :cond_2
    iget-object v3, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v3, v2}, Landroidx/core/app/NotificationCompat$Builder;->setTicker(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4391
    iget-object v3, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v3, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4393
    iget-object v3, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    if-nez v3, :cond_4

    .line 4394
    new-instance v3, Landroidx/core/app/NotificationCompat$Builder;

    iget-object v10, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->appContext:Landroid/content/Context;

    invoke-direct {v3, v10, v15}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v3, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    .line 4395
    sget v3, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v10, 0x1a

    if-lt v3, v10, :cond_3

    .line 4397
    new-instance v3, Landroid/app/NotificationChannel;

    iget-object v10, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->name:Ljava/lang/CharSequence;

    invoke-direct {v3, v15, v10, v0}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 4398
    invoke-virtual {v3, v5}, Landroid/app/NotificationChannel;->enableVibration(Z)V

    .line 4399
    iget-object v10, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationManager:Landroid/app/NotificationManager;

    invoke-virtual {v10, v3}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 4402
    :cond_3
    iget-object v3, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    const v10, 0x7f0801f9

    .line 4403
    invoke-virtual {v3, v10}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    iget v10, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationColor:I

    .line 4404
    invoke-virtual {v3, v10}, Landroidx/core/app/NotificationCompat$Builder;->setColor(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    .line 4405
    invoke-virtual {v3, v4}, Landroidx/core/app/NotificationCompat$Builder;->setOngoing(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    const v10, 0x7f1000b7

    .line 4406
    invoke-virtual {v1, v10}, Ling/galgaev/quran/service/Quran_Audio_Service;->getString(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v3, v10}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    iget-object v10, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->pi:Landroid/app/PendingIntent;

    .line 4407
    invoke-virtual {v3, v10}, Landroidx/core/app/NotificationCompat$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    .line 4408
    invoke-virtual {v3, v4}, Landroidx/core/app/NotificationCompat$Builder;->setVisibility(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    const v10, 0x7f0801f2

    const-string v11, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    iget-object v14, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->settingsIntent:Landroid/app/PendingIntent;

    .line 4411
    invoke-virtual {v3, v10, v11, v14}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    const v10, 0x7f0801f1

    const v11, 0x7f10018a

    .line 4412
    invoke-virtual {v1, v11}, Ling/galgaev/quran/service/Quran_Audio_Service;->getString(I)Ljava/lang/String;

    move-result-object v11

    iget-object v14, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->pause_play_Intent:Landroid/app/PendingIntent;

    invoke-virtual {v3, v10, v11, v14}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    iget-object v10, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->stopIntent:Landroid/app/PendingIntent;

    .line 4413
    invoke-virtual {v3, v9, v8, v10}, Landroidx/core/app/NotificationCompat$Builder;->addAction(ILjava/lang/CharSequence;Landroid/app/PendingIntent;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    .line 4414
    invoke-virtual {v3, v5}, Landroidx/core/app/NotificationCompat$Builder;->setShowWhen(Z)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    .line 4415
    invoke-virtual {v3, v6, v7}, Landroidx/core/app/NotificationCompat$Builder;->setWhen(J)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    iget-object v6, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationIcon:Landroid/graphics/Bitmap;

    .line 4416
    invoke-virtual {v3, v6}, Landroidx/core/app/NotificationCompat$Builder;->setLargeIcon(Landroid/graphics/Bitmap;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v3

    new-instance v6, Landroidx/media/app/NotificationCompat$MediaStyle;

    invoke-direct {v6}, Landroidx/media/app/NotificationCompat$MediaStyle;-><init>()V

    new-array v7, v12, [I

    aput v5, v7, v5

    aput v4, v7, v4

    aput v0, v7, v0

    .line 4418
    invoke-virtual {v6, v7}, Landroidx/media/app/NotificationCompat$MediaStyle;->setShowActionsInCompactView([I)Landroidx/media/app/NotificationCompat$MediaStyle;

    move-result-object v0

    iget-object v5, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    .line 4419
    invoke-virtual {v5}, Landroid/support/v4/media/session/MediaSessionCompat;->getSessionToken()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object v5

    invoke-virtual {v0, v5}, Landroidx/media/app/NotificationCompat$MediaStyle;->setMediaSession(Landroid/support/v4/media/session/MediaSessionCompat$Token;)Landroidx/media/app/NotificationCompat$MediaStyle;

    move-result-object v0

    .line 4417
    invoke-virtual {v3, v0}, Landroidx/core/app/NotificationCompat$Builder;->setStyle(Landroidx/core/app/NotificationCompat$Style;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4423
    :cond_4
    iget-object v0, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setTicker(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4424
    iget-object v0, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v0, v2}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4427
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v0, v2, :cond_5

    .line 4429
    iget-object v0, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationManager:Landroid/app/NotificationManager;

    iget-object v2, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v2}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v0, v13, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_0

    .line 4431
    :cond_5
    iget-object v0, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    invoke-virtual {v1, v13, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startForeground(ILandroid/app/Notification;)V
    :try_end_2
    .catch Ljava/lang/NullPointerException; {:try_start_2 .. :try_end_2} :catch_1

    goto :goto_0

    :catch_1
    move-exception v0

    .line 4434
    invoke-virtual {v0}, Ljava/lang/NullPointerException;->printStackTrace()V

    .line 4435
    iput-boolean v4, v1, Ling/galgaev/quran/service/Quran_Audio_Service;->isNotifError:Z

    :goto_0
    return-void
.end method

.method private setVirtualizationFX(Ljava/lang/String;)V
    .locals 8

    .line 3486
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

    .line 3521
    :cond_4
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, v3, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 3523
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    and-int/2addr p1, v1

    if-eqz p1, :cond_5

    .line 3525
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v0, v0, v7

    const-string v1, "Virtualizer_Strength_Tafsir"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 3526
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_a

    const-string v0, "myLogs"

    const-string v1, " isONvirTafs & play_Tafsir  "

    .line 3527
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3528
    new-instance v0, Landroid/media/audiofx/Virtualizer;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTafsir:Landroid/media/MediaPlayer;

    invoke-virtual {v1}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v1

    invoke-direct {v0, v7, v1}, Landroid/media/audiofx/Virtualizer;-><init>(II)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    .line 3529
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    invoke-virtual {v0, v6}, Landroid/media/audiofx/Virtualizer;->setEnabled(Z)I

    .line 3530
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    int-to-short p1, p1

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Virtualizer;->setStrength(S)V

    goto/16 :goto_2

    .line 3532
    :cond_5
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    if-eqz p1, :cond_a

    .line 3533
    invoke-virtual {p1}, Landroid/media/audiofx/Virtualizer;->release()V

    .line 3534
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->tafVirtualizer:Landroid/media/audiofx/Virtualizer;

    goto/16 :goto_2

    .line 3505
    :cond_6
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, v4, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 3507
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Translate:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    and-int/2addr p1, v1

    if-eqz p1, :cond_7

    .line 3508
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v0, v0, v7

    const-string v1, "Virtualizer_Strength_Translate"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 3509
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerTranslate:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_a

    .line 3510
    new-instance v1, Landroid/media/audiofx/Virtualizer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0

    invoke-direct {v1, v7, v0}, Landroid/media/audiofx/Virtualizer;-><init>(II)V

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    .line 3511
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    invoke-virtual {v0, v6}, Landroid/media/audiofx/Virtualizer;->setEnabled(Z)I

    .line 3512
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    int-to-short p1, p1

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Virtualizer;->setStrength(S)V

    goto :goto_2

    .line 3514
    :cond_7
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    if-eqz p1, :cond_a

    .line 3515
    invoke-virtual {p1}, Landroid/media/audiofx/Virtualizer;->release()V

    .line 3516
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rusVirtualizer:Landroid/media/audiofx/Virtualizer;

    goto :goto_2

    .line 3489
    :cond_8
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    .line 3490
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    and-int/2addr p1, v1

    if-eqz p1, :cond_9

    .line 3491
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundFX;->VRTL_DEF_VALUES:[I

    aget v0, v0, v7

    const-string v1, "Virtualizer_Strength_Quran"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    .line 3492
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_a

    .line 3493
    new-instance v1, Landroid/media/audiofx/Virtualizer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getAudioSessionId()I

    move-result v0

    invoke-direct {v1, v7, v0}, Landroid/media/audiofx/Virtualizer;-><init>(II)V

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    .line 3494
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    invoke-virtual {v0, v6}, Landroid/media/audiofx/Virtualizer;->setEnabled(Z)I

    .line 3495
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    int-to-short p1, p1

    invoke-virtual {v0, p1}, Landroid/media/audiofx/Virtualizer;->setStrength(S)V

    goto :goto_2

    .line 3497
    :cond_9
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    if-eqz p1, :cond_a

    .line 3498
    invoke-virtual {p1}, Landroid/media/audiofx/Virtualizer;->release()V

    .line 3499
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->virtualizerQuran:Landroid/media/audiofx/Virtualizer;

    :cond_a
    :goto_2
    return-void
.end method

.method private showNotification()V
    .locals 11

    .line 4184
    const-class v0, Ling/galgaev/quran/service/Quran_Audio_Service;

    new-instance v1, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getPackageName()Ljava/lang/String;

    move-result-object v2

    const v3, 0x7f0c00ad

    invoke-direct {v1, v2, v3}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    .line 4185
    new-instance v2, Landroid/widget/RemoteViews;

    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getPackageName()Ljava/lang/String;

    move-result-object v3

    const v4, 0x7f0c00ae

    invoke-direct {v2, v3, v4}, Landroid/widget/RemoteViews;-><init>(Ljava/lang/String;I)V

    const/4 v3, 0x0

    const v4, 0x7f0902e5

    .line 4188
    invoke-virtual {v1, v4, v3}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    const v4, 0x7f0902e1

    const/16 v5, 0x8

    .line 4189
    invoke-virtual {v1, v4, v5}, Landroid/widget/RemoteViews;->setViewVisibility(II)V

    .line 4190
    invoke-static {p0}, Ling/galgaev/quran/common/PlayQuran_Constant;->getDefaultPlayerIcon(Landroid/content/Context;)Landroid/graphics/Bitmap;

    move-result-object v5

    invoke-virtual {v2, v4, v5}, Landroid/widget/RemoteViews;->setImageViewBitmap(ILandroid/graphics/Bitmap;)V

    .line 4192
    new-instance v4, Landroid/content/Intent;

    const-class v5, Ling/galgaev/quran/Q_ListMiX;

    invoke-direct {v4, p0, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v5, "ing.galgaev.quran.service.Quran_Audio_Service"

    .line 4193
    invoke-virtual {v4, v5}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const v5, 0x10008000

    .line 4194
    invoke-virtual {v4, v5}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    .line 4196
    invoke-static {p0, v3, v4, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v4

    .line 4198
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v6, 0x4

    const-string v7, "MP_NEW_STATE"

    .line 4200
    invoke-virtual {v5, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 4201
    invoke-static {p0, v3, v5, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v5

    .line 4203
    new-instance v8, Landroid/content/Intent;

    invoke-direct {v8, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v9, 0x7

    .line 4205
    invoke-virtual {v8, v7, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 4206
    invoke-static {p0, v3, v8, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v8

    .line 4208
    new-instance v9, Landroid/content/Intent;

    invoke-direct {v9, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 4210
    invoke-virtual {v9, v7, v6}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 4211
    invoke-static {p0, v3, v9, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v9

    .line 4213
    new-instance v10, Landroid/content/Intent;

    invoke-direct {v10, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/4 v0, 0x6

    .line 4216
    invoke-virtual {v10, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 4217
    invoke-static {p0, v3, v10, v3}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    const v3, 0x7f0902e8

    .line 4219
    invoke-virtual {v1, v3, v8}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 4220
    invoke-virtual {v2, v3, v8}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const v7, 0x7f0902e7

    .line 4222
    invoke-virtual {v1, v7, v9}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 4223
    invoke-virtual {v2, v7, v9}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const v7, 0x7f0902e9

    .line 4225
    invoke-virtual {v1, v7, v5}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 4226
    invoke-virtual {v2, v7, v5}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const v5, 0x7f0902e4

    .line 4228
    invoke-virtual {v1, v5, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    .line 4229
    invoke-virtual {v2, v5, v0}, Landroid/widget/RemoteViews;->setOnClickPendingIntent(ILandroid/app/PendingIntent;)V

    const v0, 0x7f0800c3

    .line 4231
    invoke-virtual {v1, v3, v0}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    .line 4232
    invoke-virtual {v2, v3, v0}, Landroid/widget/RemoteViews;->setImageViewResource(II)V

    const-string v0, "Song Title"

    const v3, 0x7f0902ea

    .line 4234
    invoke-virtual {v1, v3, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 4235
    invoke-virtual {v2, v3, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    const-string v0, "Artist Name"

    const v3, 0x7f0902e3

    .line 4237
    invoke-virtual {v1, v3, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 4238
    invoke-virtual {v2, v3, v0}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    const v0, 0x7f0902e2

    const-string v3, "Album Name"

    .line 4240
    invoke-virtual {v2, v0, v3}, Landroid/widget/RemoteViews;->setTextViewText(ILjava/lang/CharSequence;)V

    .line 4245
    new-instance v0, Landroid/app/Notification$Builder;

    invoke-direct {v0, p0}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;)V

    invoke-virtual {v0}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->nBuilder:Landroid/app/Notification;

    .line 4248
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->nBuilder:Landroid/app/Notification;

    iput-object v1, v0, Landroid/app/Notification;->contentView:Landroid/widget/RemoteViews;

    .line 4250
    iput-object v2, v0, Landroid/app/Notification;->bigContentView:Landroid/widget/RemoteViews;

    const/4 v1, 0x2

    .line 4253
    iput v1, v0, Landroid/app/Notification;->flags:I

    const v1, 0x7f0801fe

    .line 4254
    iput v1, v0, Landroid/app/Notification;->icon:I

    .line 4255
    iput-object v4, v0, Landroid/app/Notification;->contentIntent:Landroid/app/PendingIntent;

    .line 4256
    invoke-virtual {p0, v6, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startForeground(ILandroid/app/Notification;)V

    return-void
.end method

.method private showToast(Ljava/lang/String;)V
    .locals 2

    .line 4442
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->handler:Landroid/os/Handler;

    new-instance v1, Ling/galgaev/quran/service/Quran_Audio_Service$12;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service$12;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method private softVolume_IN()V
    .locals 2

    .line 1833
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSoftVolume_IN:Z

    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isFirtsSAWvolIn:Z

    or-int/2addr v0, v1

    if-eqz v0, :cond_0

    .line 1835
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getMaxVolume()F

    move-result v0

    const v1, 0x3e99999a    # 0.3f

    mul-float v0, v0, v1

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->soundVolume:F

    .line 1836
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getMaxVolume()F

    move-result v0

    mul-float v0, v0, v1

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volumeIST_CURVE:F

    .line 1838
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volumeInSoftTime:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volUpper:Ljava/lang/Thread;

    .line 1839
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volUpper:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 v0, 0x0

    .line 1840
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isFirtsSAWvolIn:Z

    :cond_0
    return-void
.end method

.method private starsChtechi()Z
    .locals 5

    .line 3376
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isStarDynamChtech:Z

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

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

    .line 3380
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stars:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v2, 0x2

    if-ge v0, v2, :cond_2

    return v3

    .line 3386
    :cond_2
    new-instance v2, Ljava/util/Random;

    invoke-direct {v2}, Ljava/util/Random;-><init>()V

    .line 3387
    invoke-virtual {v2, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v2

    .line 3390
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stars:Ljava/util/Set;

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v4, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 3392
    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    .line 3393
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-object v2, v2, Ling/galgaev/quran/common/PlayQuran_Constant;->chteci_values_bezinterval:[Ljava/lang/String;

    aget-object v2, v2, v0

    .line 3395
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastBezIntervalQuranChtec:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_3

    .line 3396
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    .line 3397
    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    .line 3399
    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastBezIntervalQuranChtec:Ljava/lang/String;

    .line 3405
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->stopThread()V

    .line 3406
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseMPresource(Landroid/media/MediaPlayer;)V

    const/4 v0, 0x0

    .line 3407
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    .line 3409
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startOneObject()V

    return v1

    :cond_3
    return v3
.end method

.method private startFirstPlay()V
    .locals 7

    .line 798
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isNiceReadMode:Z

    if-nez v0, :cond_0

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->successfullyRetrievedAudioFocus()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    const-string v0, "myLogs"

    const-string v1, "---                 ---\u041f\u0415\u0420\u0412\u042b\u0419 \u043f\u0443\u0441\u043a \u041f\u0420\u041e\u0418\u0413\u0420\u042b\u0412\u0410\u0422\u0415\u041b\u042f"

    .line 805
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 808
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 809
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 810
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 811
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 820
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->state_PREPARING()V

    .line 822
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->ktoBudetIgratPervim()V

    .line 824
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->loadTimingsArrays()V

    .line 826
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->bismillah()Z

    move-result v0

    if-eqz v0, :cond_2

    return-void

    .line 830
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_Constant;->juze_number(II)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastJuzeNum:I

    .line 831
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->getTafsirMp3FileName(II)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastTafsirFileName:Ljava/lang/String;

    .line 841
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->fileExist(I)Z

    move-result v0

    if-nez v0, :cond_3

    .line 843
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->firstDownload:Ling/galgaev/quran/download/DownloadInetFile;

    .line 844
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->firstDownload:Ling/galgaev/quran/download/DownloadInetFile;

    if-eqz v0, :cond_4

    .line 847
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->timerDownloadKill()V

    .line 850
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    .line 851
    new-instance v2, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->firstDownload:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-direct {v2, p0, v1, v0}, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;)V

    const-wide/16 v3, 0x3e8

    const-wide/16 v5, 0x1f4

    .line 854
    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_0

    .line 860
    :cond_3
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->playNOW()V

    :cond_4
    :goto_0
    return-void
.end method

.method private startOneObject()V
    .locals 7

    const-string v0, "myLogs"

    const-string v1, "---\u041e\u0431\u043d\u043e\u0432\u043b\u044f\u0435\u043c \u041e\u0434\u0438\u043d \u041e\u0411\u042a\u0415\u041a\u0422 \u041f\u0420\u041e\u0418\u0413\u0420\u042b\u0412\u0410\u0422\u0415\u041b\u042f"

    .line 926
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 932
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->stopThread()V

    .line 935
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->state_PREPARING()V

    .line 949
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->fileExist(I)Z

    move-result v0

    if-nez v0, :cond_0

    .line 951
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->fileDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->firstDownload:Ling/galgaev/quran/download/DownloadInetFile;

    .line 952
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->firstDownload:Ling/galgaev/quran/download/DownloadInetFile;

    if-eqz v0, :cond_1

    .line 955
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->timerDownloadKill()V

    .line 959
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    .line 960
    new-instance v2, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->firstDownload:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-direct {v2, p0, v1, v0}, Ling/galgaev/quran/service/Quran_Audio_Service$MyTimerTask;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;)V

    const-wide/16 v3, 0x3e8

    const-wide/16 v5, 0x1f4

    .line 963
    invoke-virtual/range {v1 .. v6}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    goto :goto_0

    .line 970
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->playNOW()V

    :cond_1
    :goto_0
    return-void
.end method

.method private startThreadWait_OneAya_End()V
    .locals 2

    const/4 v0, 0x0

    .line 1228
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isStopAudioPotok:Z

    .line 1229
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->currentAudioPositionMP:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioThread:Ljava/lang/Thread;

    .line 1230
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private state_END()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "state_END"

    .line 2797
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 2799
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerState:I

    const/16 v0, 0x9

    const/4 v1, -0x1

    .line 2800
    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcast(II)V

    .line 2801
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->pauseNotification()V

    return-void
.end method

.method private state_PAUSE()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "state_PAUSE"

    .line 2787
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 2789
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerState:I

    const/4 v1, -0x1

    .line 2790
    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcast(II)V

    .line 2791
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->pauseNotification()V

    return-void
.end method

.method private state_PLAY()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "state_PLAY"

    .line 2775
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2776
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    .line 2778
    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerState:I

    const/4 v0, -0x1

    .line 2779
    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcast(II)V

    .line 2781
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->updateNotification()V

    :cond_0
    return-void
.end method

.method private state_PREPARING()V
    .locals 1

    .line 2882
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->state_PLAY()V

    const/4 v0, 0x3

    .line 2884
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerState:I

    return-void
.end method

.method private stopDownloadTask()V
    .locals 2

    .line 2762
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->zagruzPotok:Ling/galgaev/quran/download/DownloadInetFile;

    if-eqz v0, :cond_0

    const/4 v1, 0x0

    .line 2763
    invoke-virtual {v0, v1}, Ling/galgaev/quran/download/DownloadInetFile;->cancel(Z)Z

    :cond_0
    return-void
.end method

.method private successfullyRetrievedAudioFocus()Z
    .locals 4

    const/4 v0, 0x0

    .line 459
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->am:Landroid/media/AudioManager;

    const/4 v2, 0x3

    const/4 v3, 0x1

    invoke-virtual {v1, p0, v2, v3}, Landroid/media/AudioManager;->requestAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;II)I

    move-result v1
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    if-ne v1, v3, :cond_0

    const/4 v0, 0x1

    :cond_0
    return v0

    :catch_0
    move-exception v1

    .line 461
    invoke-virtual {v1}, Ljava/lang/NullPointerException;->printStackTrace()V

    return v0
.end method

.method private switchToNextSURA()V
    .locals 2

    .line 1635
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    const/16 v1, 0x72

    if-ge v0, v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 1636
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    .line 1637
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0421\u043b\u0435\u0434. \u0441\u0443\u0440\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/16 v0, 0x15

    .line 1639
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcast(II)V

    .line 1641
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    :cond_0
    return-void
.end method

.method private tafsirFileChanged()Z
    .locals 4

    .line 3215
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v1, 0x0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    return v1

    .line 3218
    :cond_0
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    const/4 v3, 0x1

    add-int/2addr v2, v3

    invoke-direct {p0, v0, v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->getTafsirMp3FileName(II)Ljava/lang/String;

    move-result-object v0

    .line 3220
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastTafsirFileName:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    .line 3221
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastTafsirFileName:Ljava/lang/String;

    return v1

    .line 3225
    :cond_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    add-int/2addr v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "tafsirChanged - - "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3226
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastTafsirFileName:Ljava/lang/String;

    return v3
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

    if-eqz v0, :cond_3

    .line 3242
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    invoke-virtual {v0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Constant;->tafsirFile_number(II)Ljava/lang/String;

    move-result-object v0

    .line 3244
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    const-string v1, "SIMPLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 3245
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->xxx_or_yyyxxx_mp3_file(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3247
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".mp3"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3249
    :cond_3
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->xxx_or_yyyxxx_mp3_file(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private tafsir_new_mp3_adress(II)Ljava/lang/String;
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

    if-eqz v0, :cond_3

    .line 3257
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    invoke-static {p1, p2}, Ling/galgaev/quran/common/PlayQuran_Constant;->tafsir_NEW_File_number(II)Ljava/lang/String;

    move-result-object v0

    .line 3259
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    const-string v1, "SIMPLE"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 3260
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->xxx_or_yyyxxx_mp3_file(II)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3262
    :cond_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, ".mp3"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 3264
    :cond_3
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->xxx_or_yyyxxx_mp3_file(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private visualChangesLV(II)V
    .locals 3

    .line 2835
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->intentBroadcast:Landroid/content/Intent;

    const-string v1, "status"

    const/16 v2, 0xb

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2837
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->intentBroadcast:Landroid/content/Intent;

    const-string v1, "result"

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2838
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->intentBroadcast:Landroid/content/Intent;

    const-string v0, "result_2"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2839
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->intentBroadcast:Landroid/content/Intent;

    iget-boolean p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    if-eqz p2, :cond_0

    iget p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    goto :goto_0

    :cond_0
    const/4 p2, 0x1

    :goto_0
    const-string v0, "MP_TEXT_PLAYING"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2840
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->intentBroadcast:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->sendBroadcast(Landroid/content/Intent;)V

    return-void
.end method

.method private xxx_or_yyyxxx_mp3_file(II)Ljava/lang/String;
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

    .line 3346
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_2
    if-gt p1, v2, :cond_3

    .line 3348
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    if-le p1, v4, :cond_4

    .line 3350
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_4
    move-object p1, v7

    .line 3354
    :goto_2
    iget-boolean v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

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

    .line 3361
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_8
    if-le p2, v4, :cond_9

    .line 3363
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_9
    if-gt p2, v2, :cond_a

    .line 3366
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 3370
    :cond_a
    :goto_5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".mp3"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public PlayNewPOSITION(II)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "PlayNewPOSITION()"

    .line 2891
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2893
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    if-eqz v0, :cond_0

    .line 2894
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    goto :goto_0

    .line 2896
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseNowPlayMP()V

    .line 2898
    :goto_0
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    .line 2899
    iput p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    .line 2901
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->sPrefLoad()V

    .line 2907
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    return-void
.end method

.method public getAudioIntent(I)Landroid/content/Intent;
    .locals 2

    .line 4279
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "MP_NEW_STATE"

    .line 4280
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    return-object v0
.end method

.method public getAyaCurrentPos()I
    .locals 3

    .line 3912
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->mpIsPlaying()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 3913
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    if-eqz v0, :cond_0

    .line 3915
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timingList:Ljava/util/List;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v0, v1

    return v0

    .line 3917
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getCurrentPosition()I

    move-result v0

    return v0

    :cond_1
    const/4 v0, -0x1

    return v0
.end method

.method public getAyaUri()Landroid/net/Uri;
    .locals 2

    .line 2583
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->fileExist(I)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2584
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-direct {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->makeURI(II)Landroid/net/Uri;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDurationAya()I
    .locals 3

    .line 3903
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    if-eqz v0, :cond_0

    .line 3905
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timingList:Ljava/util/List;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timingList:Ljava/util/List;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    add-int/lit8 v2, v2, -0x1

    invoke-interface {v1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    sub-int/2addr v0, v1

    return v0

    .line 3907
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    return v0
.end method

.method public getExternalStorageFiles()[Ljava/io/File;
    .locals 2

    .line 702
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    const-string v1, "android.permission.READ_EXTERNAL_STORAGE"

    invoke-static {v0, v1}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_0

    .line 703
    invoke-static {}, Landroid/os/Environment;->getExternalStorageDirectory()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 705
    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    return-object v0

    :cond_0
    const/4 v0, 0x0

    return-object v0
.end method

.method public getImyaChteca()Ljava/lang/String;
    .locals 3

    .line 2579
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_Constant;->getImyaChteca(ZI)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method includeMediaSession()V
    .locals 5

    .line 469
    new-instance v0, Landroid/content/ComponentName;

    const-class v1, Landroidx/media/session/MediaButtonReceiver;

    invoke-direct {v0, p0, v1}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 471
    new-instance v1, Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getApplicationContext()Landroid/content/Context;

    move-result-object v2

    const/4 v3, 0x0

    const-string v4, "QuranSunnaApp"

    invoke-direct {v1, v2, v4, v0, v3}, Landroid/support/v4/media/session/MediaSessionCompat;-><init>(Landroid/content/Context;Ljava/lang/String;Landroid/content/ComponentName;Landroid/app/PendingIntent;)V

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    .line 474
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setFlags(I)V

    .line 479
    new-instance v0, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    invoke-direct {v0}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;-><init>()V

    const-wide/16 v1, 0x237

    invoke-virtual {v0, v1, v2}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->setActions(J)Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mStateBuilder:Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    .line 486
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mStateBuilder:Landroid/support/v4/media/session/PlaybackStateCompat$Builder;

    invoke-virtual {v1}, Landroid/support/v4/media/session/PlaybackStateCompat$Builder;->build()Landroid/support/v4/media/session/PlaybackStateCompat;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setPlaybackState(Landroid/support/v4/media/session/PlaybackStateCompat;)V

    .line 489
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    new-instance v1, Ling/galgaev/quran/service/Quran_Audio_Service$MySessionCallback;

    invoke-direct {v1, p0, v3}, Ling/galgaev/quran/service/Quran_Audio_Service$MySessionCallback;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;Ling/galgaev/quran/service/Quran_Audio_Service$1;)V

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setCallback(Landroid/support/v4/media/session/MediaSessionCompat$Callback;)V

    .line 492
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat;->getSessionToken()Landroid/support/v4/media/session/MediaSessionCompat$Token;

    move-result-object v0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setSessionToken(Landroid/support/v4/media/session/MediaSessionCompat$Token;)V

    .line 493
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setActive(Z)V

    return-void
.end method

.method public killPlayer()V
    .locals 2

    const/4 v0, 0x6

    const/4 v1, -0x1

    .line 2958
    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcast(II)V

    .line 2960
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->timerDownloadKill()V

    .line 2962
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    .line 2963
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseOldMP()V

    .line 2964
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->stopDownloadTask()V

    .line 2966
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseMPresource(Landroid/media/MediaPlayer;)V

    const/4 v0, 0x0

    .line 2967
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 2970
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->stop()V

    return-void
.end method

.method public mpIsPlaying()Z
    .locals 1

    .line 3924
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 3925
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public onAudioFocusChange(I)V
    .locals 4

    .line 601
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

    .line 623
    :cond_0
    iget-boolean p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isFocusLoss:Z

    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    const/4 v0, 0x1

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    and-int/2addr p1, v0

    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerState:I

    const/4 v3, 0x2

    if-ne v0, v3, :cond_2

    goto :goto_1

    :cond_2
    const/4 v2, 0x0

    :goto_1
    and-int/2addr p1, v2

    if-eqz p1, :cond_b

    .line 624
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isFocusLoss:Z

    .line 625
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->mpSetPlay()V

    goto :goto_4

    .line 605
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_4

    const/4 p1, 0x1

    goto :goto_2

    :cond_4
    const/4 p1, 0x0

    :goto_2
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerState:I

    if-ne v0, v2, :cond_5

    const/4 v1, 0x1

    :cond_5
    and-int/2addr p1, v1

    if-eqz p1, :cond_6

    .line 606
    iput-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isFocusLoss:Z

    .line 608
    :cond_6
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->mpSetPause()V

    goto :goto_4

    .line 612
    :cond_7
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    goto :goto_3

    :cond_8
    const/4 p1, 0x0

    :goto_3
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerState:I

    if-ne v0, v2, :cond_9

    const/4 v1, 0x1

    :cond_9
    and-int/2addr p1, v1

    if-eqz p1, :cond_a

    .line 613
    iput-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isFocusLoss:Z

    .line 615
    :cond_a
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->mpSetPause()V

    :cond_b
    :goto_4
    return-void
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "Quran_Audio_Service onBind()"

    .line 636
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 642
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->binder:Ling/galgaev/quran/service/Quran_Audio_Service$MyBinder;

    return-object p1
.end method

.method public onCancelled()V
    .locals 2

    const/16 v0, 0x2be

    const/4 v1, -0x1

    .line 2408
    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcast(II)V

    return-void
.end method

.method public onCreate()V
    .locals 4

    .line 250
    invoke-super {p0}, Landroidx/media/MediaBrowserServiceCompat;->onCreate()V

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service onCreate"

    .line 251
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "Quran_Audio_Service \u0421\u043e\u0437\u0434\u0430\u043b\u0438 \u041f\u041b\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0415\u0420"

    .line 252
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 256
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    if-eqz v0, :cond_0

    .line 257
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->killPlayer()V

    .line 260
    :cond_0
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->handler:Landroid/os/Handler;

    .line 264
    iput-object p0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    .line 265
    new-instance v0, Ling/galgaev/quran/download/MyFileChecker;

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    .line 266
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Constant;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Constant;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    .line 271
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v0

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getKol_aya_v_surah()[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->kol_ayatov:[I

    .line 283
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-static {v0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    .line 284
    sget-object v0, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    if-nez v0, :cond_1

    .line 285
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->stop()V

    .line 288
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getExternalStorageFiles()[Ljava/io/File;

    move-result-object v0

    if-nez v0, :cond_2

    const-string v0, "\u041d\u0435 \u043c\u043e\u0433\u0443 \u043f\u0440\u043e\u0438\u0433\u0440\u0430\u0442\u044c - \u041d\u0435\u0442 \u041f\u0440\u0430\u0432 \u0414\u043e\u0441\u0442\u0443\u043f\u0430"

    .line 290
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->showToast(Ljava/lang/String;)V

    return-void

    .line 302
    :cond_2
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033368

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sur_names_rus:[Ljava/lang/String;

    .line 303
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ing.galgaev.quran.service.Quran_Audio_Service_BROADCAST"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->intentBroadcast:Landroid/content/Intent;

    const-string v0, "audio"

    .line 306
    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->am:Landroid/media/AudioManager;

    .line 308
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->includeMediaSession()V

    .line 313
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->initNoisyReceiver()V

    .line 318
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_3

    .line 320
    new-instance v0, Landroid/app/NotificationChannel;

    const/4 v1, 0x1

    const-string v2, "Player_Chanel"

    const-string v3, "\u041a\u043e\u0440\u0430\u043d \u0438 \u0421\u0443\u043d\u043d\u0430"

    invoke-direct {v0, v2, v3, v1}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const-string v1, "notification"

    .line 322
    invoke-virtual {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    invoke-virtual {v1, v0}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 324
    new-instance v0, Landroidx/core/app/NotificationCompat$Builder;

    invoke-direct {v0, p0, v2}, Landroidx/core/app/NotificationCompat$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    const-string v1, ""

    .line 325
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 326
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    const v1, 0x7f0801f9

    .line 327
    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setSmallIcon(I)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 328
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Landroidx/core/app/NotificationCompat$Builder;->setWhen(J)Landroidx/core/app/NotificationCompat$Builder;

    move-result-object v0

    .line 329
    invoke-virtual {v0}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    const/4 v1, 0x4

    .line 331
    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startForeground(ILandroid/app/Notification;)V

    .line 334
    :cond_3
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iput-object p0, v0, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    return-void
.end method

.method public onDestroy()V
    .locals 2

    .line 671
    invoke-super {p0}, Landroidx/media/MediaBrowserServiceCompat;->onDestroy()V

    .line 673
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    if-eqz v0, :cond_0

    .line 674
    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 676
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->am:Landroid/media/AudioManager;

    if-eqz v0, :cond_1

    invoke-virtual {v0, p0}, Landroid/media/AudioManager;->abandonAudioFocus(Landroid/media/AudioManager$OnAudioFocusChangeListener;)I

    .line 678
    :cond_1
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mNoisyReceiver:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    .line 679
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    invoke-virtual {v0}, Landroid/support/v4/media/session/MediaSessionCompat;->release()V

    .line 680
    invoke-static {p0}, Landroidx/core/app/NotificationManagerCompat;->from(Landroid/content/Context;)Landroidx/core/app/NotificationManagerCompat;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationManagerCompat;->cancel(I)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 682
    invoke-virtual {v0}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    .line 686
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    const/4 v1, 0x0

    iput-object v1, v0, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    const-string v0, "myLogs"

    const-string v1, "Quran_Audio_Service onDestroy"

    .line 688
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDowloadComplite(Ljava/lang/Integer;)V
    .locals 1

    const/16 p1, 0x2be

    const/4 v0, -0x1

    .line 2394
    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcast(II)V

    return-void
.end method

.method public onGetRoot(Ljava/lang/String;ILandroid/os/Bundle;)Landroidx/media/MediaBrowserServiceCompat$BrowserRoot;
    .locals 0

    .line 648
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getPackageName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Landroid/text/TextUtils;->equals(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Z

    move-result p1

    const/4 p2, 0x0

    if-eqz p1, :cond_0

    .line 649
    new-instance p1, Landroidx/media/MediaBrowserServiceCompat$BrowserRoot;

    const p3, 0x7f1000b7

    invoke-virtual {p0, p3}, Ling/galgaev/quran/service/Quran_Audio_Service;->getString(I)Ljava/lang/String;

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

    .line 657
    invoke-virtual {p2, p1}, Landroidx/media/MediaBrowserServiceCompat$Result;->sendResult(Ljava/lang/Object;)V

    return-void
.end method

.method public varargs onProgress([Ljava/lang/Long;)V
    .locals 2

    const/4 v0, 0x0

    .line 2399
    aget-object p1, p1, v0

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    long-to-int p1, v0

    const/16 v0, 0x2bd

    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcast(II)V

    return-void
.end method

.method public onRebind(Landroid/content/Intent;)V
    .locals 1

    .line 661
    invoke-super {p0, p1}, Landroidx/media/MediaBrowserServiceCompat;->onRebind(Landroid/content/Intent;)V

    const-string p1, "myLogs"

    const-string v0, "Quran_Audio_Service onRebind"

    .line 662
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 9

    .line 4043
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Quran_Audio_Service onSharedPreferenceChanged "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 4046
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_f

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_f

    const/4 v0, -0x1

    .line 4048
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

    .line 4071
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 4072
    invoke-direct {p0, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->setVirtualizationFX(Ljava/lang/String;)V

    return-void

    :cond_1
    const-string v0, "Virtualizer_Strength"

    .line 4076
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    .line 4077
    invoke-direct {p0, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->setNewFxVirtValue(Ljava/lang/String;)V

    return-void

    :cond_2
    const-string v0, "Equalizer_OnOff"

    .line 4081
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 4082
    invoke-direct {p0, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->setEqualizerFX(Ljava/lang/String;)V

    return-void

    :cond_3
    const-string v0, "_band_freq_"

    .line 4087
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_4

    .line 4088
    invoke-direct {p0, p2}, Ling/galgaev/quran/service/Quran_Audio_Service;->setNewEqualizerFreqValue(Ljava/lang/String;)V

    return-void

    :cond_4
    const-string v0, "reverb_OnOff_Quran"

    .line 4092
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, "reverb_inEND_OnOff_Quran"

    invoke-virtual {p2, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    or-int/2addr v1, v3

    if-eqz v1, :cond_8

    .line 4094
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->removeAudioFX()V

    .line 4096
    invoke-interface {p1, v0, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p2

    if-eqz p2, :cond_6

    .line 4097
    iput-boolean v8, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbQuranALL:Z

    .line 4098
    iget-boolean p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    if-eqz p2, :cond_5

    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    goto :goto_1

    :cond_5
    iget-object p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    :goto_1
    invoke-direct {p0, p2, v8}, Ling/galgaev/quran/service/Quran_Audio_Service;->reverbation_ALL_Aya(Landroid/media/MediaPlayer;Z)V

    .line 4101
    :cond_6
    invoke-interface {p1, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_7

    .line 4102
    iput-boolean v8, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbQuranEND:Z

    .line 4103
    iget-boolean p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    iget-boolean p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbQuranEND:Z

    and-int/2addr p1, p2

    if-eqz p1, :cond_7

    iget p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    if-ne p1, v8, :cond_7

    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->kolichestvo_Vosproizvodimogo_AudioTexta()I

    move-result p1

    if-ne p1, v8, :cond_7

    .line 4104
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerQURAN:Landroid/media/MediaPlayer;

    invoke-direct {p0, p1, v8}, Ling/galgaev/quran/service/Quran_Audio_Service;->reverbationIn_Aya_END(Landroid/media/MediaPlayer;Z)V

    :cond_7
    return-void

    .line 4110
    :cond_8
    sget-object p1, Ling/galgaev/quran/menu/MenuF_Audio;->DATA_PATH:Ljava/lang/String;

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_9

    .line 4111
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->pathFolderChanged()V

    return-void

    .line 4115
    :cond_9
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->someChanged()V

    goto :goto_2

    .line 4067
    :cond_a
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    aget v0, v0, v6

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    int-to-float p1, p1

    invoke-direct {p0, p1, v2}, Ling/galgaev/quran/service/Quran_Audio_Service;->setNewFxReverValue(FLjava/lang/String;)V

    return-void

    .line 4063
    :cond_b
    sget-object v0, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    aget v0, v0, v7

    int-to-float v0, v0

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    invoke-direct {p0, p1, v3}, Ling/galgaev/quran/service/Quran_Audio_Service;->setNewFxReverValue(FLjava/lang/String;)V

    return-void

    .line 4059
    :cond_c
    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->setNewVolumeQuran(F)V

    return-void

    .line 4055
    :cond_d
    invoke-interface {p1, p2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->setNewVolumePerevod(F)V

    return-void

    :cond_e
    const v0, 0x3f19999a    # 0.6f

    .line 4051
    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->setNewVolumeTafsir(F)V

    return-void

    .line 4119
    :cond_f
    :goto_2
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_10

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_10

    .line 4120
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->someChanged()V

    .line 4123
    :cond_10
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->sPrefLoad()V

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

    .line 341
    iput p3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->startId:I

    .line 344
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

    .line 345
    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    .line 347
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Quran_Audio_Service onStartCommand() newState "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-eq v0, p2, :cond_8

    .line 354
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getApplication()Landroid/app/Application;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/MyApp;

    iget-object v1, v1, Ling/galgaev/quran/MyApp;->playerSD_Others:Ling/galgaev/quran/service/BonusPlayerService;

    if-eqz v1, :cond_0

    const-string v1, "Quran_Audio_Service MAIN playerSD_common!=null"

    .line 355
    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 356
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getApplication()Landroid/app/Application;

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

    .line 360
    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x1

    .line 361
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isNiceReadMode:Z

    .line 362
    invoke-virtual {p1, v3, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    .line 363
    invoke-virtual {p1, v2, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    const-string v4, "nice_read_aya_end"

    .line 364
    invoke-virtual {p1, v4, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v4

    iput v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stopLastAyaRolik:I

    const-string v4, "nice_read_Chtec"

    .line 365
    invoke-virtual {p1, v4}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iput-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    .line 366
    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->konst:Ling/galgaev/quran/common/PlayQuran_Constant;

    iget-boolean v5, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    iget-object v6, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Ling/galgaev/quran/common/PlayQuran_Constant;->getChtecIndex(ZLjava/lang/String;)I

    move-result v4

    iput v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    .line 367
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    .line 370
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->sPrefLoadNiceRead()V

    .line 371
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0427\u0442\u0435\u0446 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u0418\u043d\u0434\u0435\u043a\u0441 "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 372
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    :cond_1
    const/16 v1, 0x64

    if-ne v0, v1, :cond_3

    const-string v1, "Quran_Audio_Service MP_TURN_ON_OR_NEWPOS"

    .line 377
    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    invoke-virtual {p1, v3, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    .line 379
    invoke-virtual {p1, v2, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    .line 381
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->getNewPref(Landroid/content/Intent;)V

    .line 383
    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v1, :cond_2

    .line 384
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Quran_Audio_Service MP_TURN_ON_OR_NEWPOS mediaPlayer == null  \u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418 = "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->whatPlayer:Ljava/lang/String;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "notification"

    .line 385
    invoke-virtual {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/NotificationManager;

    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationManager:Landroid/app/NotificationManager;

    .line 387
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setUpAsForeground()V

    .line 389
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    goto :goto_0

    .line 391
    :cond_2
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    iget v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-virtual {p0, v1, v4}, Ling/galgaev/quran/service/Quran_Audio_Service;->PlayNewPOSITION(II)V

    :cond_3
    :goto_0
    const/16 v1, 0x14

    if-ne v0, v1, :cond_4

    const-string v1, "Quran_Audio_Service MP_CHANGE_POZ"

    .line 397
    invoke-static {p3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 398
    invoke-direct {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->getNewPref(Landroid/content/Intent;)V

    .line 400
    invoke-virtual {p1, v3, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-virtual {p1, v2, p2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    invoke-virtual {p0, v1, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->setNewPOZPlay(II)V

    :cond_4
    const/4 p1, 0x7

    if-ne v0, p1, :cond_5

    const-string p1, "Quran_Audio_Service MP_PUSH_PAUSE_PLAY"

    .line 404
    invoke-static {p3, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 405
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setMpPlayPause()V

    :cond_5
    const/4 p1, 0x4

    if-ne v0, p1, :cond_6

    .line 409
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setMpNext()V

    :cond_6
    const/4 p1, 0x5

    if-ne v0, p1, :cond_7

    .line 413
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->setMpBack()V

    :cond_7
    const/4 p1, 0x6

    if-ne v0, p1, :cond_8

    const-string p1, "Quran_Audio_Service MP_PUSH_STOP"

    .line 417
    invoke-static {p3, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 419
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->killPlayer()V

    :cond_8
    const/4 p1, 0x2

    return p1
.end method

.method public onUnbind(Landroid/content/Intent;)Z
    .locals 1

    const-string p1, "myLogs"

    const-string v0, "MyService onUnbind"

    .line 666
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method public pathFolderChanged()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "\u041f\u041b\u0415\u0415\u0420 ListMiX \u0418\u0437\u043c\u0435\u043d\u0438\u043b\u0438 \u043c\u0435\u0441\u0442\u043e \u0425\u0440\u0430\u043d\u0435\u043d\u0438\u044f \u0444\u0430\u0439\u043b\u043e\u0432"

    .line 3128
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3129
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

    invoke-static {v0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ling/galgaev/quran/service/Quran_Audio_Service;->vaiQURANdir:Ljava/lang/String;

    return-void
.end method

.method pauseNotification()V
    .locals 4

    .line 4309
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isNotifError:Z

    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isNiceReadMode:Z

    or-int/2addr v0, v1

    if-eqz v0, :cond_0

    return-void

    .line 4312
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sur_names_rus:[Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    add-int/lit8 v3, v3, -0x1

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4313
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationManager:Landroid/app/NotificationManager;

    const/4 v1, 0x4

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mPausedNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v2}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method public playNOW()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, " playNOW() \u043b\u043e\u0433\u0438\u043a\u0430: \"\u0424\u0430\u0439\u043b\u044b\" \u0438\u043b\u0438 \u0422\u0430\u0439\u043c\u0438\u043d\u0433\u0438 Play"

    .line 976
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 977
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    if-eqz v0, :cond_3

    .line 980
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 982
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timingList:Ljava/util/List;

    if-eqz v0, :cond_0

    .line 983
    invoke-interface {v0}, Ljava/util/List;->clear()V

    const/4 v0, 0x0

    .line 984
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timingList:Ljava/util/List;

    .line 987
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->checkSuraDBdata()V

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 989
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->playSURA()V

    goto :goto_0

    :cond_2
    const/4 v1, 0x3

    if-ne v0, v1, :cond_4

    .line 992
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->playSURA()V

    goto :goto_0

    .line 997
    :cond_3
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->playAYA()V

    :cond_4
    :goto_0
    return-void
.end method

.method public releaseNowPlayMP()V
    .locals 2

    .line 2925
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mMediaSessionCompat:Landroid/support/v4/media/session/MediaSessionCompat;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/support/v4/media/session/MediaSessionCompat;->setActive(Z)V

    .line 2928
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 2931
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 2932
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 2933
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2935
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public releaseOldMP()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "--- \u0418\u043d\u0442\u0435\u0440\u0432\u0430\u043b\u044c\u043d\u044b\u0439 \u0440\u0435\u0436\u0438\u043c \u041e\u0447\u0438\u0449\u0430\u0435\u043c \u0440\u0435\u0441\u0443\u0440\u0441\u044b \u043e\u0442\u044b\u0433\u0440\u0430\u043d\u043d\u043e\u0433\u043e \u0430\u044f\u0442\u0430 \u041f\u0435\u0440\u0435\u0434 \u0441\u043b\u0435\u0434."

    .line 2942
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2943
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerToRelease:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 2946
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 2947
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerToRelease:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 2948
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerToRelease:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 2950
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public requestMultiplePermissions()V
    .locals 4

    .line 713
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->ctx:Landroid/content/Context;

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

    .line 3856
    :try_start_0
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rever:I

    .line 3858
    new-instance p1, Ljava/lang/Thread;

    new-instance v0, Ling/galgaev/quran/service/Quran_Audio_Service$11;

    invoke-direct {v0, p0, p2}, Ling/galgaev/quran/service/Quran_Audio_Service$11;-><init>(Ling/galgaev/quran/service/Quran_Audio_Service;Landroid/media/audiofx/EnvironmentalReverb;)V

    invoke-direct {p1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->softReverbOutThread:Ljava/lang/Thread;

    .line 3898
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->softReverbOutThread:Ljava/lang/Thread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 3899
    monitor-exit p0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public sPrefLoad()V
    .locals 7

    .line 3958
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "Qiraat"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->qiraatQuranVer:I

    .line 3960
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Bez_intervalnoe_chtenie"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    .line 3962
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "0"

    const-string v3, "basmaLlah_ver"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->verBasmalla:I

    .line 3966
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    const/16 v3, 0x11

    const/4 v4, 0x0

    if-eqz v0, :cond_0

    .line 3968
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v5, "SelectedChtecBezintrvl"

    const-string v6, "nasser_bin_ali_alqatami"

    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    .line 3969
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastBezIntervalQuranChtec:Ljava/lang/String;

    .line 3970
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v5, "Indx_Chtec_Bezintrvl"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    .line 3971
    iput-boolean v4, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isAutoChtecIntervalMode:Z

    .line 3973
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v5, "stars_bez_interval"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stars:Ljava/util/Set;

    .line 3975
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "SelectedTRANSLATE"

    const-string v5, "ru_old_ver"

    invoke-interface {v0, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->translateTextVer:Ljava/lang/String;

    .line 3976
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "SelectedTRANSLATE_Tafsir"

    const-string v5, "ru_tafsir_old_ver"

    invoke-interface {v0, v3, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->transTafsirTextVer:Ljava/lang/String;

    goto :goto_0

    .line 3982
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v5, "SelectedChtecInterval"

    const-string v6, "Alafasy_128kbps"

    invoke-interface {v0, v5, v6}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    .line 3983
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v5, "Indx_Chtec_Interval"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->indx_Cthec:I

    .line 3985
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Dynamic_chtec"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isAutoChtecIntervalMode:Z

    .line 3987
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v5, "stars_interval"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stars:Ljava/util/Set;

    .line 3992
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "StarDynamChtec"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isStarDynamChtech:Z

    .line 3994
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "GoToNextSura"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isGoToNextSura:Z

    .line 3995
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "WaitWhileSeekPos"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isWaitSeeking:Z

    .line 3996
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const/high16 v3, 0x3f800000    # 1.0f

    const-string v5, "volume_Quran"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volumeQuran:F

    .line 3997
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v5, "volume_Perevod"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volumePerevod:F

    .line 3998
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const v3, 0x3f19999a    # 0.6f

    const-string v5, "volume_Tafsir"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volumeTafsir:F

    .line 4003
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    aget v3, v3, v4

    int-to-float v3, v3

    const-string v5, "fx_value_FX_Level"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_level:F

    .line 4004
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    aget v3, v3, v1

    const-string v5, "fx_value_hi_filtr"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_Filtr:I

    .line 4005
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v5, 0x2

    aget v3, v3, v5

    const-string v5, "fx_value_decay_time"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_Decay:I

    .line 4006
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v5, 0x3

    aget v3, v3, v5

    const-string v5, "fx_value_density"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_Density:I

    .line 4007
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v5, 0x4

    aget v3, v3, v5

    const-string v5, "fx_value_room"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_Room:I

    .line 4008
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v5, 0x5

    aget v3, v3, v5

    const-string v5, "fx_value_diffusion"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_Diffusion:I

    .line 4009
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v5, 0x6

    aget v3, v3, v5

    const-string v5, "fx_value_level_reflections"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_lvl_reflect:I

    .line 4010
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/4 v5, 0x7

    aget v3, v3, v5

    const-string v5, "fx_value_delay_reflections"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_delay_reflect:I

    .line 4011
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/16 v5, 0x8

    aget v3, v3, v5

    const-string v5, "fx_value_level_reverbation"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_lvl_reverb:I

    .line 4012
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogSoundFX;->RVB_DEF_VALUES:[I

    const/16 v5, 0x9

    aget v3, v3, v5

    const-string v5, "fx_value_delay_reverbation"

    invoke-interface {v0, v5, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->rvbFx_delay_reverb:I

    .line 4021
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Audio_Quran"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    .line 4022
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Audio_Translate"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Translate:Ljava/lang/Boolean;

    .line 4025
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Audio_Tafsir"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

    .line 4029
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "reverb_inEND_OnOff_Quran"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbQuranEND:Z

    .line 4030
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "reverb_OnOff_Quran"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbQuranALL:Z

    .line 4031
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "reverb_Bind_Session"

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbBindSession:Z

    .line 4032
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "reverb_OnOff_Translate"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbTranslate:Z

    .line 4033
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "volume_OnOff_SoftIn"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSoftVolume_IN:Z

    .line 4034
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "volume_OnOff_SAWin"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSAWvolumeIn:Z

    .line 4036
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "synchron_Audio"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timeCorrection:I

    return-void
.end method

.method public sPrefLoadNiceRead()V
    .locals 5

    const/4 v0, 0x0

    .line 3930
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const-string v2, "pref_Quran_VisualPlayer"

    invoke-virtual {p0, v2, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    .line 3932
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecKorana_papk:Ljava/lang/String;

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->lastBezIntervalQuranChtec:Ljava/lang/String;

    .line 3933
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isAutoChtecIntervalMode:Z

    .line 3934
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v4, "stars_bez_interval"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->stars:Ljava/util/Set;

    .line 3936
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isStarDynamChtech:Z

    .line 3938
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isGoToNextSura:Z

    .line 3939
    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sPref:Landroid/content/SharedPreferences;

    const/4 v3, 0x1

    const-string v4, "WaitWhileSeekPos"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isWaitSeeking:Z

    const/high16 v2, 0x3f800000    # 1.0f

    .line 3940
    iput v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volumeQuran:F

    .line 3942
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Quran:Ljava/lang/Boolean;

    .line 3943
    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Translate:Ljava/lang/Boolean;

    .line 3944
    iput-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->play_Tafsir:Ljava/lang/Boolean;

    .line 3947
    iput-boolean v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbQuranEND:Z

    .line 3948
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbQuranALL:Z

    .line 3949
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isReverbBindSession:Z

    return-void
.end method

.method setMpBack()V
    .locals 5

    .line 2619
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerState:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    const/4 v1, 0x1

    :cond_1
    or-int/2addr v0, v1

    if-eqz v0, :cond_2

    return-void

    .line 2632
    :cond_2
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    if-lez v0, :cond_3

    .line 2634
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    .line 2635
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    sub-int/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    .line 2636
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    :cond_3
    return-void
.end method

.method setMpNext()V
    .locals 5

    .line 2673
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerState:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    const/4 v1, 0x1

    :cond_1
    or-int/2addr v0, v1

    if-eqz v0, :cond_2

    return-void

    .line 2680
    :cond_2
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    .line 2681
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    add-int/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    .line 2683
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    iget-object v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->kol_ayatov:[I

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    sub-int/2addr v3, v2

    aget v1, v1, v3

    if-le v0, v1, :cond_3

    .line 2684
    iput v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    .line 2687
    :cond_3
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->startFirstPlay()V

    return-void
.end method

.method setMpPlayPause()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "set Mp Play Pause()"

    .line 2695
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2696
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayerState:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_2

    const/4 v1, 0x2

    if-eq v0, v1, :cond_1

    const/4 v1, 0x3

    if-eq v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v0, "..."

    .line 2701
    invoke-direct {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->showToast(Ljava/lang/String;)V

    goto :goto_0

    .line 2710
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->mpSetPlay()V

    goto :goto_0

    .line 2705
    :cond_2
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->mpSetPause()V

    :goto_0
    return-void
.end method

.method public setMpStop()V
    .locals 2

    .line 2650
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationManager:Landroid/app/NotificationManager;

    if-eqz v0, :cond_0

    const/4 v1, 0x4

    .line 2651
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->cancel(I)V

    .line 2654
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->timerDownloadKill()V

    .line 2656
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->releaseBezintervalBufferMp()V

    .line 2658
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->stopDownloadTask()V

    const/4 v0, 0x6

    const/4 v1, -0x1

    .line 2661
    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->vSendBroadcast(II)V

    .line 2662
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->stop()V

    return-void
.end method

.method public setNewPOZPlay(II)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Quran Audio Service setNewPOZPlay"

    .line 3052
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 3056
    iput-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecaNEmenyali:Z

    .line 3060
    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    if-eq v1, p1, :cond_0

    .line 3062
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    .line 3063
    iput p2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    .line 3064
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "resumePlayer \u0410\u044f\u0442 "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3066
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_intervalResumePlayer()V

    :cond_0
    return-void
.end method

.method public setNewVolumePerevod(F)V
    .locals 2

    .line 3149
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volumePerevod:F

    .line 3150
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    .line 3151
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_0
    return-void
.end method

.method public setNewVolumeQuran(F)V
    .locals 2

    .line 3133
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volumeQuran:F

    .line 3135
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 3136
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_0
    return-void
.end method

.method public setNewVolumeTafsir(F)V
    .locals 2

    .line 3141
    iput p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->volumeTafsir:F

    .line 3143
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->audioTextPlayer:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 3144
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    :cond_0
    return-void
.end method

.method public someChanged()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, " \u2192 \u041f\u041b\u0415\u0415\u0420 -  someChanged() - \u041e\u0411\u041d\u041e\u0412\u041b\u042f\u0415\u041c \u041f\u041e\u041b\u042f  "

    .line 3114
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 3116
    invoke-direct {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->removeAudioFX()V

    .line 3118
    invoke-virtual {p0}, Ling/galgaev/quran/service/Quran_Audio_Service;->sPrefLoad()V

    const/4 v0, 0x0

    .line 3122
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chtecaNEmenyali:Z

    const/4 v0, 0x1

    .line 3124
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isSomeChanged_bezInterval:Z

    return-void
.end method

.method stop()V
    .locals 2

    .line 692
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Quran_Audio_Service MyRun#"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->startId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " end, stopSelfResult("

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->startId:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ") = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->startId:I

    .line 693
    invoke-virtual {p0, v1}, Ling/galgaev/quran/service/Quran_Audio_Service;->stopSelfResult(I)Z

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    .line 692
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 694
    iget v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->startId:I

    invoke-virtual {p0, v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->stopSelfResult(I)Z

    return-void
.end method

.method stopThread()V
    .locals 3

    const/4 v0, 0x1

    .line 2601
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isСanceledThreads:Z

    .line 2603
    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->bez_interval:Z

    if-eqz v1, :cond_0

    const-string v1, "myLogs"

    const-string v2, "stopThread()"

    .line 2605
    invoke-static {v1, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2607
    iput-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isStopAudioPotok:Z

    const/4 v0, 0x0

    .line 2613
    iput v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->chetTimeShojdenii_NowPos_lastPos:I

    :cond_0
    return-void
.end method

.method public timerDownloadKill()V
    .locals 2

    .line 2912
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timerDownloading:Ljava/util/Timer;

    if-eqz v0, :cond_0

    const-string v0, "myLogs"

    const-string v1, "timerDownloadKill() timerDownloading  \u0435\u0441\u0442\u044c - \u043e\u0431\u043d\u0443\u043b\u044f\u0435\u043c"

    .line 2913
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2914
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timerDownloading:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 2915
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timerDownloading:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    const/4 v0, 0x0

    .line 2916
    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->timerDownloading:Ljava/util/Timer;

    :cond_0
    return-void
.end method

.method updateNotification()V
    .locals 5

    .line 4299
    iget-boolean v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isNotifError:Z

    iget-boolean v1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->isNiceReadMode:Z

    or-int/2addr v0, v1

    if-eqz v0, :cond_0

    return-void

    .line 4302
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->appContext:Landroid/content/Context;

    const/4 v1, 0x0

    new-instance v2, Landroid/content/Intent;

    const-class v3, Ling/galgaev/quran/Q_ListMiX;

    invoke-direct {v2, v0, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const v3, 0x10008000

    invoke-virtual {v2, v3}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v2

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    const-string v4, "nomerSuri"

    .line 4303
    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    add-int/lit8 v3, v3, -0x1

    const-string v4, "nomerAya"

    invoke-virtual {v2, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v2

    const/high16 v3, 0x8000000

    .line 4302
    invoke-static {v0, v1, v2, v3}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->pi:Landroid/app/PendingIntent;

    .line 4304
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->sur_names_rus:[Ljava/lang/String;

    iget v3, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posSura:I

    add-int/lit8 v3, v3, -0x1

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->posAya:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/core/app/NotificationCompat$Builder;->setContentText(Ljava/lang/CharSequence;)Landroidx/core/app/NotificationCompat$Builder;

    .line 4305
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationManager:Landroid/app/NotificationManager;

    const/4 v1, 0x4

    iget-object v2, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->mNotificationBuilder:Landroidx/core/app/NotificationCompat$Builder;

    invoke-virtual {v2}, Landroidx/core/app/NotificationCompat$Builder;->build()Landroid/app/Notification;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method public vSendBroadcast(II)V
    .locals 2

    .line 2813
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->intentBroadcast:Landroid/content/Intent;

    if-eqz v0, :cond_0

    const-string v1, "status"

    .line 2814
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2815
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->intentBroadcast:Landroid/content/Intent;

    const-string v0, "result"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2816
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->intentBroadcast:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->sendBroadcast(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method

.method public vSendBroadcastWithMessage(ILjava/lang/String;)V
    .locals 2

    .line 2821
    iget-object v0, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->intentBroadcast:Landroid/content/Intent;

    if-eqz v0, :cond_0

    const-string v1, "status"

    .line 2822
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 2824
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->intentBroadcast:Landroid/content/Intent;

    const-string v0, "message"

    invoke-virtual {p1, v0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 2825
    iget-object p1, p0, Ling/galgaev/quran/service/Quran_Audio_Service;->intentBroadcast:Landroid/content/Intent;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->sendBroadcast(Landroid/content/Intent;)V

    :cond_0
    return-void
.end method
