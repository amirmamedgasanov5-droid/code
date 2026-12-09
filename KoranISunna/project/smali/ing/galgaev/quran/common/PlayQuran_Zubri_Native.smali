.class public Ling/galgaev/quran/common/PlayQuran_Zubri_Native;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri_Native.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.implements Ling/galgaev/quran/intrface/DownloadSteps;
.implements Ling/galgaev/quran/intrface/PlayerZubriFace;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;,
        Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;
    }
.end annotation


# static fields
.field static final D0:Ljava/lang/String; = "0"

.field static final D00:Ljava/lang/String; = "00"

.field public static final DEF_ZUBRI_CHTEC:Ljava/lang/String; = "Husary_Muallim_128kbps"

.field public static final DEF_ZUBRI_CHTEC_INDX:I = 0x1f

.field static final IN_DIR:Ljava/lang/String; = "/"

.field public static final KEY_LAST_CHTEC:Ljava/lang/String; = "Last_SelectedChtecInterval"

.field public static final KEY_LAST_CHTEC_INDX:Ljava/lang/String; = "Last_Indx_Chtec_Interval"

.field static final MP3:Ljava/lang/String; = ".mp3"

.field static final MP_MODE_NEXT:I = 0x0

.field static final MP_MODE_REPEAT:I = 0x1

.field static final MP_MODE_TOCH_LV:I = 0x2

.field static final MP_STATE_FIRST:I = 0x0

.field static final PACKAGENAME:Ljava/lang/String; = "ing.galgaev.quran"

.field static final PAUSE:I = 0x3

.field static final PLAY:I = 0x1

.field static final RES_ARRAY:Ljava/lang/String; = "array"

.field public static final RES_WORDS_RU:Ljava/lang/String; = "ru_words_"

.field static final RES_WORDS_TJVD:Ljava/lang/String; = "st"

.field static final STOP:I = 0x2

.field static final STRING_EMPTY:Ljava/lang/String; = ""

.field public static final STRING_H_TAB:Ljava/lang/String; = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"

.field public static final STRING_TAB:Ljava/lang/String; = "    "

.field static final WORDS_MUSHAF_AND_TRANS:I = 0x3

.field static final WORDS_MUSHAF_SIMPLE:I = 0x1

.field static final WORDS_MUSHAF_TAJVID:I = 0x2

.field static vaiQURANdir:Ljava/lang/String;


# instance fields
.field private Dynamic_chtec:Z

.field final INFINITY:I

.field private Podkrashivat_chitaemoe:Z

.field final QURAN_ZUBRI:Ljava/lang/String;

.field final RES_WORDS:Ljava/lang/String;

.field private Sledovat_chtec:Z

.field final UNDERSCORE:Ljava/lang/String;

.field adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

.field private allZakladkiPagesRepeat:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;>;"
        }
    .end annotation
.end field

.field private audioThread:Ljava/lang/Thread;

.field private ayaTimeDuration:I

.field btModeBackResID:I

.field private btMode_Cycle:Landroid/widget/ImageView;

.field private btMode_Sequence:Landroid/widget/ImageView;

.field private btMode_Toch:Landroid/widget/ImageView;

.field btPlayPause:Landroid/widget/ImageView;

.field btRange:Landroid/widget/ImageView;

.field btStop:Landroid/widget/ImageView;

.field chtecKorana_adr:Ljava/lang/String;

.field private chtecaNeMenyali:Z

.field chteci_random:[Ljava/lang/String;

.field chteci_values:[Ljava/lang/String;

.field private colorArabic:I

.field private counterQuantity:I

.field private ctx:Landroid/content/Context;

.field currentWordPositionMP:Ljava/lang/Runnable;

.field db:Ling/galgaev/quran/database/DB_Local_Timings;

.field fileChecker:Ling/galgaev/quran/download/MyFileChecker;

.field firsTimer:Ljava/util/Timer;

.field ic_pause_res_id:I

.field ic_play_res_id:I

.field private indx_Cthec:I

.field inxWord:I

.field private isAddTab:Z

.field private isClickWord:Z

.field private isEveryWord:Z

.field private isStarDynamChtech:Z

.field private isStopNextWordPotok:Z

.field private karetkaAya:Landroid/widget/SeekBar;

.field private karetkaIsVisible:Z

.field private knopkaRabotaet:Z

.field kolAyatov:I

.field private lastPlayPos:I

.field private lastPosElement:I

.field loading_panel:Landroid/widget/LinearLayout;

.field lvFrag:Landroid/widget/ListView;

.field mHandler:Landroid/os/Handler;

.field mPlayerMODE:I

.field private mPlayerSTATE:I

.field mainView:Landroid/view/View;

.field mediaPlayer:Landroid/media/MediaPlayer;

.field mediaPrepareNextAya:Landroid/media/MediaPlayer;

.field modeTitle:[Ljava/lang/String;

.field private moveSeekBarThread:Ljava/lang/Runnable;

.field myProgressBar:Landroid/widget/ProgressBar;

.field private nextAya:I

.field private numInListLAST:I

.field private onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field onPlayPauseClickListener:Landroid/view/View$OnClickListener;

.field onRangeClickListener:Landroid/view/View$OnClickListener;

.field onStopClickListener:Landroid/view/View$OnClickListener;

.field oneMP_Mode_Change_ClickListener:Landroid/view/View$OnClickListener;

.field private playingNowPosInRun:I

.field private posAya:I

.field private posSura:I

.field private postSetGreyThread:Ljava/lang/Runnable;

.field predvaritDownloadPotok:Ling/galgaev/quran/download/DownloadInetFile;

.field quranCounterArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;"
        }
    .end annotation
.end field

.field rCycle:I

.field rFull:I

.field rMushaf:I

.field rPanClose:I

.field rPlayPause:I

.field rQuantity:I

.field rRange:I

.field rRightPanel:I

.field rSeek:I

.field rSequence:I

.field rSettings:I

.field rStop:I

.field rToch:I

.field private restoredNow:Z

.field sPref:Landroid/content/SharedPreferences;

.field spinQuantity:Landroid/widget/Spinner;

.field spinQuantityListner:Landroid/widget/AdapterView$OnItemSelectedListener;

.field stars:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private timingMap:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field tvStatus:Landroid/widget/TextView;

.field wordBoxOld:Landroid/widget/RelativeLayout;

.field words:[Ljava/lang/String;

.field wordsMushafVer:I

.field zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;


# direct methods
.method public constructor <init>(Landroidx/appcompat/app/AppCompatActivity;Ling/galgaev/quran/intrface/PlayerSyncUiFace;ILjava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/appcompat/app/AppCompatActivity;",
            "Ling/galgaev/quran/intrface/PlayerSyncUiFace;",
            "I",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;)V"
        }
    .end annotation

    .line 145
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, -0x1

    .line 81
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    const-string v0, "pref_Quran_Zubri"

    .line 89
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->QURAN_ZUBRI:Ljava/lang/String;

    const v0, 0x1869f

    .line 92
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->INFINITY:I

    .line 93
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->counterQuantity:I

    const/4 v0, 0x0

    .line 117
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->knopkaRabotaet:Z

    const/4 v1, 0x2

    .line 118
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerSTATE:I

    .line 124
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerMODE:I

    .line 131
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mHandler:Landroid/os/Handler;

    .line 438
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$2;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->moveSeekBarThread:Ljava/lang/Runnable;

    .line 636
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$3;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->currentWordPositionMP:Ljava/lang/Runnable;

    const-string v0, "_"

    .line 839
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->UNDERSCORE:Ljava/lang/String;

    .line 840
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->RES_WORDS:Ljava/lang/String;

    .line 908
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$4;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 1370
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$6;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$6;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->postSetGreyThread:Ljava/lang/Runnable;

    .line 1746
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$12;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->onPlayPauseClickListener:Landroid/view/View$OnClickListener;

    .line 1838
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$13;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$13;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->onStopClickListener:Landroid/view/View$OnClickListener;

    .line 1873
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$14;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$14;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->onRangeClickListener:Landroid/view/View$OnClickListener;

    const v0, 0x7f0801e4

    .line 1908
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ic_play_res_id:I

    const v0, 0x7f0801e2

    .line 1909
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ic_pause_res_id:I

    const v0, 0x7f080251

    .line 1989
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btModeBackResID:I

    .line 1991
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$17;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$17;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->oneMP_Mode_Change_ClickListener:Landroid/view/View$OnClickListener;

    .line 2078
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$18;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$18;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->spinQuantityListner:Landroid/widget/AdapterView$OnItemSelectedListener;

    .line 148
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    .line 149
    check-cast p1, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    .line 151
    iput-object p4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    .line 154
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->allZakladkiPagesRepeat:Ljava/util/List;

    .line 155
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->allZakladkiPagesRepeat:Ljava/util/List;

    invoke-interface {p1, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 159
    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    .line 162
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->vaiQURANdir:Ljava/lang/String;

    .line 163
    new-instance p1, Ling/galgaev/quran/download/MyFileChecker;

    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    invoke-direct {p1, p2}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    .line 165
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->kolAyatov:I

    .line 168
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0334ad

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chteci_random:[Ljava/lang/String;

    .line 169
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0334b1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chteci_values:[Ljava/lang/String;

    .line 170
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f03409c

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->modeTitle:[Ljava/lang/String;

    .line 172
    iput p3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    .line 174
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPrefLoad()V

    .line 179
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/MyApp;

    iget-object p1, p1, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    const-string p2, "myLogs"

    if-eqz p1, :cond_0

    const-string p1, "MAIN playerSD_Quran!=null"

    .line 180
    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/MyApp;

    iget-object p1, p1, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {p1}, Ling/galgaev/quran/service/Quran_Audio_Service;->killPlayer()V

    :cond_0
    const-string p1, "PlayQuranZubriFromSD \u0421\u043e\u0437\u0434\u0430\u043d"

    .line 185
    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private AyaDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;
    .locals 5

    .line 1026
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    .line 1027
    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 1028
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1031
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1034
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://www.quran.ink/oaz/aya/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->make_adress(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1036
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0417\u0430\u043f\u0443\u0441\u043a\u0430\u044e AsyncTask \u0434\u043b\u044f \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1038
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chtecKorana_DIR()V

    .line 1040
    new-instance v1, Ling/galgaev/quran/download/DownloadInetFile;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1041
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->make_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, v2, p1}, Ling/galgaev/quran/download/DownloadInetFile;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 1043
    invoke-virtual {v1, p0}, Ling/galgaev/quran/download/DownloadInetFile;->setDownloadListner(Ling/galgaev/quran/intrface/DownloadSteps;)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/String;

    const/4 p2, 0x0

    aput-object v0, p1, p2

    .line 1044
    invoke-virtual {v1, p1}, Ling/galgaev/quran/download/DownloadInetFile;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-object v1

    .line 1051
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$5;

    invoke-direct {v0, p0, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$5;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private Bottoms()V
    .locals 6

    const-string v0, "myLogs"

    const-string v1, "\u041a\u043d\u043e\u043f\u043a\u0438\u0438\u0438\u0438\u0438\u0438"

    .line 1609
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1610
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rSeek:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaAya:Landroid/widget/SeekBar;

    .line 1611
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaIsVisible:Z

    if-eqz v0, :cond_0

    .line 1612
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaAya:Landroid/widget/SeekBar;

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    goto :goto_0

    .line 1614
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaAya:Landroid/widget/SeekBar;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 1616
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rPlayPause:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btPlayPause:Landroid/widget/ImageView;

    .line 1617
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btPlayPause:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->onPlayPauseClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1619
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rStop:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btStop:Landroid/widget/ImageView;

    .line 1620
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btStop:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->onStopClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1622
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rRange:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btRange:Landroid/widget/ImageView;

    .line 1623
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btRange:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->onRangeClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1625
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rSettings:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 1627
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$7;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$7;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1638
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0902ac

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 1639
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rFull:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    .line 1640
    new-instance v2, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$8;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$8;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;Landroid/widget/RelativeLayout;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1650
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rMushaf:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 1651
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$9;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$9;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1660
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rPanClose:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 1661
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$10;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$10;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1669
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rRightPanel:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 1670
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$11;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$11;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1679
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901d7

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    const/16 v1, 0x8

    .line 1680
    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 1683
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rSequence:I

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btMode_Sequence:Landroid/widget/ImageView;

    .line 1684
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btMode_Sequence:Landroid/widget/ImageView;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->oneMP_Mode_Change_ClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1685
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btMode_Sequence:Landroid/widget/ImageView;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btModeBackResID:I

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 1687
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rCycle:I

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btMode_Cycle:Landroid/widget/ImageView;

    .line 1688
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btMode_Cycle:Landroid/widget/ImageView;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->oneMP_Mode_Change_ClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1690
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rToch:I

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btMode_Toch:Landroid/widget/ImageView;

    .line 1691
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btMode_Toch:Landroid/widget/ImageView;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->oneMP_Mode_Change_ClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1693
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rQuantity:I

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->spinQuantity:Landroid/widget/Spinner;

    .line 1695
    new-instance v0, Landroid/widget/ArrayAdapter;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    const v3, 0x7f0c00fd

    .line 1696
    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v4

    const v5, 0x7f03409d

    invoke-virtual {v4, v5}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v4

    invoke-direct {v0, v2, v3, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v2, 0x1090009

    .line 1697
    invoke-virtual {v0, v2}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 1698
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->spinQuantity:Landroid/widget/Spinner;

    invoke-virtual {v2, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 1700
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->spinQuantity:Landroid/widget/Spinner;

    const/4 v2, 0x5

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setSelection(I)V

    .line 1702
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->spinQuantity:Landroid/widget/Spinner;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->spinQuantityListner:Landroid/widget/AdapterView$OnItemSelectedListener;

    invoke-virtual {v0, v2}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    .line 1704
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v2, 0x7f090292

    invoke-virtual {v0, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    .line 1705
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Landroid/content/Context;
    .locals 0

    .line 75
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Landroid/widget/SeekBar;
    .locals 0

    .line 75
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaAya:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$1000(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Z
    .locals 0

    .line 75
    iget-boolean p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chtecaNeMenyali:Z

    return p0
.end method

.method static synthetic access$1002(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;Z)Z
    .locals 0

    .line 75
    iput-boolean p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chtecaNeMenyali:Z

    return p1
.end method

.method static synthetic access$1100(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->logicNextPlay()V

    return-void
.end method

.method static synthetic access$1200(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I
    .locals 0

    .line 75
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->nextAya:I

    return p0
.end method

.method static synthetic access$1300(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->setGreyBackAllListItems()V

    return-void
.end method

.method static synthetic access$1400(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)V
    .locals 0

    .line 75
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->coloringListItem(I)V

    return-void
.end method

.method static synthetic access$1500(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I
    .locals 0

    .line 75
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerSTATE:I

    return p0
.end method

.method static synthetic access$1600(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer_Start()V

    return-void
.end method

.method static synthetic access$1700(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->seekBarStart()V

    return-void
.end method

.method static synthetic access$1800(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)V
    .locals 0

    .line 75
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->scrolLV(I)V

    return-void
.end method

.method static synthetic access$1900(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->statePlay()V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I
    .locals 0

    .line 75
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->playingNowPosInRun:I

    return p0
.end method

.method static synthetic access$2000(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->setPanelNormal()V

    return-void
.end method

.method static synthetic access$202(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)I
    .locals 0

    .line 75
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->playingNowPosInRun:I

    return p1
.end method

.method static synthetic access$2100(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer_Pause()V

    return-void
.end method

.method static synthetic access$2200(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->statePause()V

    return-void
.end method

.method static synthetic access$2300(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Z
    .locals 0

    .line 75
    iget-boolean p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->knopkaRabotaet:Z

    return p0
.end method

.method static synthetic access$2400(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->showSelectRange()V

    return-void
.end method

.method static synthetic access$2500(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->setZubriModeSequence()V

    return-void
.end method

.method static synthetic access$2600(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;Ljava/lang/String;)V
    .locals 0

    .line 75
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$2700(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stopAction()V

    return-void
.end method

.method static synthetic access$2800(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->setZubriModeCycle()V

    return-void
.end method

.method static synthetic access$2900(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->setZubriModeToch()V

    return-void
.end method

.method static synthetic access$300(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)I
    .locals 0

    .line 75
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    return p0
.end method

.method static synthetic access$3002(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)I
    .locals 0

    .line 75
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->counterQuantity:I

    return p1
.end method

.method static synthetic access$302(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)I
    .locals 0

    .line 75
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    return p1
.end method

.method static synthetic access$400(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;II)V
    .locals 0

    .line 75
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->changeWordColor(II)V

    return-void
.end method

.method static synthetic access$502(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)I
    .locals 0

    .line 75
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->lastPlayPos:I

    return p1
.end method

.method static synthetic access$600(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Z
    .locals 0

    .line 75
    iget-boolean p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isStopNextWordPotok:Z

    return p0
.end method

.method static synthetic access$700(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)Ljava/lang/Thread;
    .locals 0

    .line 75
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->audioThread:Ljava/lang/Thread;

    return-object p0
.end method

.method static synthetic access$702(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;Ljava/lang/Thread;)Ljava/lang/Thread;
    .locals 0

    .line 75
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->audioThread:Ljava/lang/Thread;

    return-object p1
.end method

.method static synthetic access$800(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V
    .locals 0

    .line 75
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->seekBarReset()V

    return-void
.end method

.method static synthetic access$900(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)V
    .locals 0

    .line 75
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->odinaRazProzvushal(I)V

    return-void
.end method

.method private bottomStateUIpotok(I)V
    .locals 2

    .line 1896
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$16;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$16;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;I)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private changeVisualCounter(I)V
    .locals 1

    .line 1455
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0, p1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->changeVisualCounter(I)V

    return-void
.end method

.method private changeWordColor(II)V
    .locals 2

    .line 710
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->wordsMushafVer:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    .line 711
    :cond_1
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->words:[Ljava/lang/String;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    invoke-direct {p0, v0, v1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->collectAyaSpaned([Ljava/lang/String;II)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    .line 713
    :goto_1
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v1, p1, p2, v0}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->changeWordColor(IILandroid/text/SpannableStringBuilder;)V

    return-void
.end method

.method private chtecKorana_DIR()V
    .locals 3

    .line 2138
    new-instance v0, Ljava/io/File;

    sget-object v1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->vaiQURANdir:Ljava/lang/String;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chtecKorana_adr:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2140
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2141
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-void
.end method

.method private collectAyaSpaned([Ljava/lang/String;II)Landroid/text/SpannableStringBuilder;
    .locals 7

    .line 762
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 764
    :goto_0
    array-length v3, p1

    if-ge v2, v3, :cond_3

    const/4 v3, 0x0

    .line 767
    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->wordsMushafVer:I

    const/4 v5, 0x2

    if-ne v4, v5, :cond_0

    .line 768
    new-instance v3, Landroid/text/SpannableString;

    aget-object v4, p1, v2

    invoke-static {v4}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v4

    invoke-direct {v3, v4}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    goto :goto_1

    :cond_0
    const/4 v5, 0x1

    if-ne v4, v5, :cond_1

    .line 771
    new-instance v3, Landroid/text/SpannableString;

    aget-object v4, p1, v2

    invoke-direct {v3, v4}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    :cond_1
    :goto_1
    if-ne v2, p3, :cond_2

    .line 774
    new-instance v4, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;

    const v5, -0xffff01

    invoke-direct {v4, p0, p2, v2, v5}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;III)V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v5

    const/16 v6, 0x21

    invoke-virtual {v3, v4, v1, v5, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_2

    .line 776
    :cond_2
    new-instance v4, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;

    iget v5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->colorArabic:I

    invoke-direct {v4, p0, p2, v2, v5}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$VaiSpan;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;III)V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v5

    const/high16 v6, 0xff0000

    invoke-virtual {v3, v4, v1, v5, v6}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 779
    :goto_2
    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const-string v3, "    "

    .line 780
    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method private coloringListItem(I)V
    .locals 1

    .line 1336
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0, p1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->coloringListItem(I)V

    .line 1338
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->lastPosElement:I

    return-void
.end method

.method private downloadAnd_PlayAYA(I)Z
    .locals 9

    .line 371
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->fileExist(I)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 373
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->setGreyBackAllListItems()V

    .line 375
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    invoke-direct {p0, v0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->AyaDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    move-result-object v0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v3, 0x0

    .line 380
    :goto_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->killTimer()V

    if-eqz v0, :cond_1

    .line 384
    new-instance v1, Ljava/util/Timer;

    invoke-direct {v1}, Ljava/util/Timer;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->firsTimer:Ljava/util/Timer;

    .line 385
    new-instance v4, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->firsTimer:Ljava/util/Timer;

    invoke-direct {v4, p0, v1, v0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$MyTimerTask;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;Ljava/util/Timer;Ling/galgaev/quran/download/DownloadInetFile;I)V

    .line 388
    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->firsTimer:Ljava/util/Timer;

    const-wide/16 v5, 0x3e8

    const-wide/16 v7, 0x1f4

    invoke-virtual/range {v3 .. v8}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return v2

    :cond_1
    if-eqz v3, :cond_2

    return v2

    :cond_2
    return v1
.end method

.method private fileExist(I)Z
    .locals 4

    .line 990
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    invoke-direct {p0, v2, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->make_adress(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 994
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    .line 996
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v3, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    invoke-direct {p0, v3, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->make_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    return v2

    .line 1000
    :cond_0
    invoke-direct {p0, v0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->fileSizeFull(Ljava/io/File;I)Z

    move-result p1

    if-nez p1, :cond_1

    return v2

    :cond_1
    const-string p1, "myLogs"

    const-string v0, "\u041a\u0430\u0447\u0430\u0442\u044c \u043d\u0435 \u0431\u0443\u0434\u0435\u043c, \u0444\u0430\u0439\u043b \u0435\u0441\u0442\u044c \u043d\u0430 SD"

    .line 1004
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method private fileSizeFull(Ljava/io/File;I)Z
    .locals 5

    .line 1011
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    invoke-direct {p0, v2, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->make_adress(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/download/MyFileChecker;->checkHashFile(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 1012
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    invoke-direct {p0, v1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->make_adress(II)Ljava/lang/String;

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

.method private findNextCounter(I)I
    .locals 1

    add-int/lit8 p1, p1, -0x1

    .line 1271
    :goto_0
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->kolAyatov:I

    if-ge p1, v0, :cond_1

    .line 1275
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v0

    if-lez v0, :cond_0

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_0
    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    :cond_1
    const/4 p1, -0x1

    return p1
.end method

.method private getWords(I)[Ljava/lang/String;
    .locals 7

    .line 848
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 851
    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->wordsMushafVer:I

    const-string v2, "ing.galgaev.quran"

    const-string v3, "array"

    const-string v4, "_"

    const/4 v5, 0x1

    if-eq v1, v5, :cond_1

    const/4 v5, 0x3

    if-ne v1, v5, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_1

    .line 852
    :cond_1
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->RES_WORDS:Ljava/lang/String;

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 854
    :goto_1
    iget v5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->wordsMushafVer:I

    const/4 v6, 0x2

    if-ne v5, v6, :cond_2

    .line 855
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "st"

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    invoke-virtual {v1, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 858
    :cond_2
    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getWordsTimesOneSuraFromDB()V
    .locals 3

    .line 867
    new-instance v0, Ling/galgaev/quran/database/DB_Local_Timings;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Ling/galgaev/quran/database/DB_Local_Timings;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->db:Ling/galgaev/quran/database/DB_Local_Timings;

    .line 868
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->db:Ling/galgaev/quran/database/DB_Local_Timings;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Local_Timings;->checkAndOpen()V

    .line 873
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->db:Ling/galgaev/quran/database/DB_Local_Timings;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->indx_Cthec:I

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/database/DB_Local_Timings;->getTimingArray(II)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->timingMap:Ljava/util/Map;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 877
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0411\u0430\u0437\u0430 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/IllegalStateException;->getMessage()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method private killTimer()V
    .locals 2

    .line 1966
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->firsTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 1968
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 1969
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->firsTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    const/4 v0, 0x0

    .line 1970
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->firsTimer:Ljava/util/Timer;

    const-string v0, "myLogs"

    const-string v1, "\u0422\u0430\u0439\u043c\u0435\u0440 \u0435\u0441\u0442\u044c - \u043e\u0431\u043d\u0443\u043b\u044f\u0435\u043c"

    .line 1971
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private logicNextPlay()V
    .locals 2

    .line 1192
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerMODE:I

    if-nez v0, :cond_0

    .line 1193
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    .line 1195
    :cond_0
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->playLOGIC(I)V

    .line 1197
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "logicNextPlay posAya: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private make_adress(II)Ljava/lang/String;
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

    .line 2116
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_2
    if-gt p1, v2, :cond_3

    .line 2118
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    if-le p1, v4, :cond_4

    .line 2120
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_4
    move-object p1, v7

    :goto_2
    if-le p2, v2, :cond_5

    const/4 v3, 0x1

    goto :goto_3

    :cond_5
    const/4 v3, 0x0

    :goto_3
    if-gt p2, v4, :cond_6

    goto :goto_4

    :cond_6
    const/4 v0, 0x0

    :goto_4
    and-int/2addr v0, v3

    if-eqz v0, :cond_7

    .line 2123
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_7
    if-le p2, v4, :cond_8

    .line 2125
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_8
    if-gt p2, v2, :cond_9

    .line 2127
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2130
    :cond_9
    :goto_5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chtecKorana_adr:Ljava/lang/String;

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

.method private mediaPlayer_Pause()V
    .locals 1

    const/4 v0, 0x1

    .line 614
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isStopNextWordPotok:Z

    .line 615
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->pause()V

    return-void
.end method

.method private mediaPlayer_Start()V
    .locals 1

    .line 605
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->audioThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 606
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 608
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 609
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->startThreadEverywordEnd()V

    return-void
.end method

.method private obnulitVseCounterArray()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1538
    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1540
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v2

    if-lez v2, :cond_0

    .line 1543
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v2, v0}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    :cond_0
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_1
    return-void
.end method

.method private odinaRazProzvushal(I)V
    .locals 5

    .line 1295
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    const v4, 0x1869f

    if-ge v0, v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v1, 0x0

    :goto_1
    and-int/2addr v1, v3

    if-eqz v1, :cond_2

    .line 1299
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Counter_Obj;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    :cond_2
    if-ge v0, v4, :cond_3

    .line 1304
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->changeVisualCounter(I)V

    .line 1306
    :cond_3
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->Podkrashivat_chitaemoe:Z

    if-eqz v0, :cond_4

    .line 1307
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->removeColorListItem(I)V

    :cond_4
    return-void
.end method

.method private playLOGIC(I)V
    .locals 6

    add-int/lit8 v0, p1, -0x1

    .line 1206
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "playLOGIC index "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1209
    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->kolAyatov:I

    const/4 v3, 0x0

    if-ge v0, v1, :cond_0

    .line 1210
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1214
    :goto_0
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "playLOGIC index \u041f\u043e\u0432\u0442\u043e\u0440\u0435\u043d\u0438\u044f "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    if-lez v1, :cond_1

    .line 1218
    invoke-virtual {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->playAYA(I)V

    goto :goto_2

    .line 1221
    :cond_1
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerMODE:I

    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 1222
    iput-boolean v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->knopkaRabotaet:Z

    .line 1223
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stateStop()V

    goto :goto_2

    :cond_2
    if-eq p1, v1, :cond_6

    const/4 p1, 0x0

    .line 1233
    :goto_1
    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->kolAyatov:I

    if-ge v0, v1, :cond_6

    const/4 v1, 0x1

    add-int/2addr p1, v1

    .line 1237
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v4, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v4}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v4

    if-lez v4, :cond_3

    add-int/2addr v0, v1

    .line 1241
    invoke-virtual {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->playAYA(I)V

    goto :goto_2

    .line 1246
    :cond_3
    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->kolAyatov:I

    if-ne p1, v4, :cond_4

    const-string p1, "playLOGIC \u043f\u0440\u043e\u0448\u0435\u043b \u0432\u0441\u0451 - \u0421\u0442\u043e\u043f \u0446\u0438\u043a\u043b"

    .line 1247
    invoke-static {v2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1248
    iput-boolean v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->knopkaRabotaet:Z

    .line 1249
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stateStop()V

    goto :goto_2

    :cond_4
    add-int/lit8 v4, v4, -0x1

    if-ne v0, v4, :cond_5

    .line 1257
    invoke-direct {p0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->playLOGIC(I)V

    goto :goto_2

    :cond_5
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_6
    :goto_2
    return-void
.end method

.method private prepareNextAyaFile(II)V
    .locals 2

    .line 957
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 958
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    const/4 v1, 0x3

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 961
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ayaMakeUri(II)Landroid/net/Uri;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 962
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 970
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    goto :goto_0

    :catch_1
    move-exception p1

    .line 968
    invoke-virtual {p1}, Ljava/lang/IllegalStateException;->printStackTrace()V

    goto :goto_0

    :catch_2
    move-exception p1

    .line 966
    invoke-virtual {p1}, Ljava/lang/SecurityException;->printStackTrace()V

    goto :goto_0

    :catch_3
    move-exception p1

    .line 964
    invoke-virtual {p1}, Ljava/lang/IllegalArgumentException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private refreshAllCountersUI()V
    .locals 1

    .line 1460
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->refreshAllCountersUI()V

    return-void
.end method

.method private removeColorListItem(I)V
    .locals 3

    .line 1385
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isEveryWord:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->words:[Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 1386
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->wordsMushafVer:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v2, 0x2

    if-ne v0, v2, :cond_1

    .line 1387
    :cond_0
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->lastPosElement:I

    add-int/2addr v0, v1

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->getWords(I)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    invoke-direct {p0, v0, p1, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->collectAyaSpaned([Ljava/lang/String;II)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1389
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v1, p1, v0}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->removeColorListItem(ILandroid/text/SpannableStringBuilder;)V

    return-void
.end method

.method private resetAllListUI()V
    .locals 2

    .line 1885
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$15;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$15;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private resetModeBottoms()V
    .locals 2

    .line 2057
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btMode_Sequence:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 2058
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btMode_Cycle:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 2059
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btMode_Toch:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void
.end method

.method private resetZubriValues()V
    .locals 1

    .line 2070
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->restoredNow:Z

    if-nez v0, :cond_0

    .line 2071
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->releasePrepareNextAya()V

    .line 2072
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stopAction()V

    :cond_0
    return-void
.end method

.method private scrolLV(I)V
    .locals 1

    .line 1524
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0, p1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->scrolLV(I)V

    return-void
.end method

.method private seekBarReset()V
    .locals 2

    .line 470
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaIsVisible:Z

    if-eqz v0, :cond_0

    .line 471
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->moveSeekBarThread:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 472
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaAya:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    :cond_0
    return-void
.end method

.method private seekBarStart()V
    .locals 4

    .line 460
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaIsVisible:Z

    if-eqz v0, :cond_0

    .line 461
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->getDuration()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ayaTimeDuration:I

    .line 462
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaAya:Landroid/widget/SeekBar;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ayaTimeDuration:I

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setMax(I)V

    .line 463
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->moveSeekBarThread:Ljava/lang/Runnable;

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private setCounterInTextView(Landroid/widget/TextView;I)V
    .locals 1

    .line 1511
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result p2

    if-lez p2, :cond_1

    const/4 v0, 0x0

    .line 1514
    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const v0, 0x1869f

    if-lt p2, v0, :cond_0

    const-string p2, "\u221e"

    .line 1516
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 1518
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    :cond_1
    const/16 p2, 0x8

    .line 1520
    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    :goto_0
    return-void
.end method

.method private setGreyBackAllListItems()V
    .locals 1

    .line 1379
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->setGreyBackAllListItems()V

    return-void
.end method

.method private setPanelFull()V
    .locals 2

    .line 282
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaIsVisible:Z

    if-eqz v0, :cond_0

    .line 283
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaAya:Landroid/widget/SeekBar;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 285
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;->setPanelFull()V

    return-void
.end method

.method private setPanelHidden()V
    .locals 1

    .line 297
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;->setPanelHidden()V

    return-void
.end method

.method private setPanelNormal()V
    .locals 2

    .line 289
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaIsVisible:Z

    if-eqz v0, :cond_0

    .line 290
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaAya:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 292
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;->setPanelNormal()V

    .line 293
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;->hideCustAppBar()V

    return-void
.end method

.method private setZubriModeCycle()V
    .locals 2

    .line 2025
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->resetModeBottoms()V

    const/4 v0, 0x1

    .line 2027
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerMODE:I

    .line 2028
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->spinQuantity:Landroid/widget/Spinner;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 2029
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->resetZubriValues()V

    .line 2031
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btMode_Cycle:Landroid/widget/ImageView;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btModeBackResID:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void
.end method

.method private setZubriModeSequence()V
    .locals 2

    .line 2036
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->resetModeBottoms()V

    const/4 v0, 0x0

    .line 2038
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerMODE:I

    .line 2040
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->spinQuantity:Landroid/widget/Spinner;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 2042
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btMode_Sequence:Landroid/widget/ImageView;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btModeBackResID:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void
.end method

.method private setZubriModeToch()V
    .locals 2

    .line 2046
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->resetModeBottoms()V

    const/4 v0, 0x2

    .line 2048
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerMODE:I

    .line 2049
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->spinQuantity:Landroid/widget/Spinner;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 2050
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->resetZubriValues()V

    .line 2052
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btMode_Toch:Landroid/widget/ImageView;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btModeBackResID:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void
.end method

.method private showSelectRange()V
    .locals 1

    .line 301
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;->showDialogRange()V

    return-void
.end method

.method private showToast(Ljava/lang/String;)V
    .locals 6

    .line 2064
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    const/16 v3, 0x50

    const/16 v4, 0x64

    const/4 v5, 0x0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    return-void
.end method

.method private startThreadEverywordEnd()V
    .locals 2

    .line 622
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isEveryWord:Z

    if-nez v0, :cond_0

    return-void

    .line 625
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->currentWordPositionMP:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->audioThread:Ljava/lang/Thread;

    const/4 v0, 0x0

    .line 626
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isStopNextWordPotok:Z

    .line 628
    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    invoke-direct {p0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->getWords(I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->words:[Ljava/lang/String;

    .line 629
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->inxWord:I

    .line 630
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->audioThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private statePause()V
    .locals 2

    .line 1936
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btPlayPause:Landroid/widget/ImageView;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ic_play_res_id:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x3

    .line 1937
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerSTATE:I

    const-string v0, "myLogs"

    const-string v1, "Bottom state: PLAY (icon Pause)"

    .line 1939
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private statePlay()V
    .locals 2

    .line 1928
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btPlayPause:Landroid/widget/ImageView;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ic_pause_res_id:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x1

    .line 1929
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerSTATE:I

    const-string v0, "myLogs"

    const-string v1, "Bottom state: PLAY (icon Pause)"

    .line 1931
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private stopAction()V
    .locals 2

    const/4 v0, 0x1

    .line 1856
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isStopNextWordPotok:Z

    .line 1857
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    const/4 v1, -0x1

    invoke-interface {v0, v1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->setPlayingAyaNow(I)V

    .line 1860
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->obnulitVseCounterArray()V

    const/4 v0, 0x0

    .line 1862
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->knopkaRabotaet:Z

    .line 1864
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->releaseMP()V

    .line 1865
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stateStop()V

    .line 1867
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " stopAction "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1868
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->resetAllListUI()V

    return-void
.end method

.method private uvelichitCounter(I)V
    .locals 5

    .line 1313
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v0

    const v1, 0x1869f

    const/4 v2, 0x0

    if-ge v0, v1, :cond_3

    .line 1316
    iget v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->counterQuantity:I

    add-int/2addr v0, v3

    const/4 v3, 0x1

    if-ge v0, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/16 v4, 0x21

    if-le v0, v4, :cond_1

    const/4 v2, 0x1

    :cond_1
    and-int/2addr v1, v2

    if-eqz v1, :cond_2

    .line 1319
    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->counterQuantity:I

    goto :goto_1

    :cond_2
    move v2, v0

    goto :goto_1

    .line 1322
    :cond_3
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->releasePrepareNextAya()V

    .line 1324
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v0, v2}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    .line 1326
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->changeVisualCounter(I)V

    return-void
.end method


# virtual methods
.method ayaMakeUri(II)Landroid/net/Uri;
    .locals 2

    .line 2103
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->make_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2104
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2105
    invoke-static {p2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method public destroyPlayer()V
    .locals 1

    const/4 v0, 0x1

    .line 1959
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isStopNextWordPotok:Z

    .line 1960
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->killTimer()V

    .line 1961
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->releaseMP()V

    return-void
.end method

.method firstPlayBottom()V
    .locals 2

    const/4 v0, 0x0

    .line 1819
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    const/4 v0, 0x0

    .line 1821
    :goto_0
    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->kolAyatov:I

    if-ge v0, v1, :cond_1

    .line 1822
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v1

    if-lez v1, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 1827
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    .line 1828
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->playLOGIC(I)V

    .line 1829
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "firstPlayBottom posAya: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    :goto_1
    return-void
.end method

.method public getWordTime()I
    .locals 6

    const-string v0, "_"

    .line 884
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->words:[Ljava/lang/String;

    array-length v1, v1

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->inxWord:I

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-ne v1, v2, :cond_0

    .line 885
    iput-boolean v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isStopNextWordPotok:Z

    const/4 v0, 0x0

    .line 886
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->inxWord:I

    return v3

    .line 896
    :cond_0
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->timingMap:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->inxWord:I

    add-int/2addr v0, v4

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v1, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    return v0

    :catch_0
    return v3
.end method

.method public isPlayingNow()Z
    .locals 1

    .line 788
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 789
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public karetkaVisible_ON_OFF()V
    .locals 2

    .line 2207
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaAya:Landroid/widget/SeekBar;

    iget-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaIsVisible:Z

    if-eqz v1, :cond_0

    const/4 v1, 0x0

    goto :goto_0

    :cond_0
    const/4 v1, 0x4

    :goto_0
    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    return-void
.end method

.method public listItemClicked(II)V
    .locals 1

    .line 191
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    const/4 p1, 0x1

    .line 194
    iput-boolean p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->knopkaRabotaet:Z

    .line 196
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerMODE:I

    const/4 v0, 0x2

    if-eq p1, v0, :cond_0

    .line 197
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->uvelichitCounter(I)V

    .line 204
    :cond_0
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerMODE:I

    if-ne p1, v0, :cond_5

    add-int/lit8 p1, p2, 0x1

    .line 205
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    .line 207
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->releasePrepareNextAya()V

    .line 211
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->numInListLAST:I

    if-eq p1, p2, :cond_1

    .line 213
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->obnulitVseCounterArray()V

    .line 216
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->refreshAllCountersUI()V

    .line 217
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stopAction()V

    .line 218
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->uvelichitCounter(I)V

    .line 219
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    invoke-virtual {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->playAYA(I)V

    .line 220
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->statePlay()V

    goto :goto_0

    .line 225
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_3

    .line 228
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 229
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer_Pause()V

    .line 230
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->statePause()V

    goto :goto_0

    .line 234
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-nez p1, :cond_4

    .line 235
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer_Start()V

    .line 236
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->statePlay()V

    .line 237
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->seekBarStart()V

    goto :goto_0

    .line 242
    :cond_3
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->setGreyBackAllListItems()V

    .line 244
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->uvelichitCounter(I)V

    .line 245
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    invoke-virtual {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->playAYA(I)V

    .line 249
    :cond_4
    :goto_0
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->numInListLAST:I

    :cond_5
    return-void
.end method

.method public listItemLongClicked(II)V
    .locals 1

    .line 269
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->releasePrepareNextAya()V

    .line 271
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Counter_Obj;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    .line 272
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->changeVisualCounter(I)V

    const/4 p1, 0x1

    .line 275
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->findNextCounter(I)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_0

    const-string p1, "myLogs"

    const-string p2, "---findNextCounter: "

    .line 276
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stopAction()V

    :cond_0
    return-void
.end method

.method loadingPanelInit(Ljava/lang/String;)V
    .locals 2

    .line 1093
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->loading_panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    .line 1094
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f09019e

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->loading_panel:Landroid/widget/LinearLayout;

    .line 1095
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f09021e

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->myProgressBar:Landroid/widget/ProgressBar;

    .line 1096
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f090391

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->tvStatus:Landroid/widget/TextView;

    .line 1098
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->loading_panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 1099
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1100
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->myProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method public onCancelled()V
    .locals 2

    .line 1085
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->loading_panel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public onDowloadComplite(Ljava/lang/Integer;)V
    .locals 1

    .line 1070
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->loading_panel:Landroid/widget/LinearLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public varargs onProgress([Ljava/lang/Long;)V
    .locals 3

    .line 1075
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->myProgressBar:Landroid/widget/ProgressBar;

    const/4 v1, 0x0

    aget-object p1, p1, v1

    invoke-virtual {p1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    long-to-int p1, v1

    invoke-virtual {v0, p1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    return-void
.end method

.method public onStart()V
    .locals 1

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0436\u0430\u044e \u0410\u0443\u0434\u0438\u043e"

    .line 1080
    invoke-virtual {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->loadingPanelInit(Ljava/lang/String;)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 411
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz p1, :cond_0

    .line 413
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 415
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->moveSeekBarThread:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 3

    .line 424
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_1

    .line 427
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result v0

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerSTATE:I

    const/4 v2, 0x3

    if-ne v1, v2, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    or-int/2addr v0, v1

    if-eqz v0, :cond_1

    .line 428
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-virtual {v0, p1}, Landroid/media/MediaPlayer;->seekTo(I)V

    .line 430
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer_Start()V

    .line 431
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->moveSeekBarThread:Ljava/lang/Runnable;

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 432
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->statePlay()V

    :cond_1
    return-void
.end method

.method protected playAYA(I)V
    .locals 6

    .line 479
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "playAYA - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    invoke-virtual {p0, v1, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ayaMakeUri(II)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 481
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    .line 487
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->downloadAnd_PlayAYA(I)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 496
    :cond_0
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    const-string v0, "+&+&+& \u041f\u0440\u0438\u0433\u043e\u0442\u043e\u0432\u0438\u043b \u0444\u0430\u0439\u043b \u043d\u0430 \u043c\u0435\u0441\u0442\u0435"

    .line 497
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 498
    new-instance v0, Landroid/media/MediaPlayer;

    invoke-direct {v0}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 499
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v3, 0x3

    invoke-virtual {v0, v3}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 500
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    invoke-virtual {p0, v4, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ayaMakeUri(II)Landroid/net/Uri;

    move-result-object v4

    invoke-virtual {v0, v3, v4}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 501
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepare()V

    .line 502
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer_Start()V

    goto :goto_0

    :cond_1
    const-string v0, "*&*&*& \u0424\u0430\u0439\u043b \u0417\u0430\u0433\u043e\u0442\u043e\u0432\u043a\u0430"

    .line 505
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 506
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->start()V

    .line 507
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 508
    iput-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 512
    :goto_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->seekBarStart()V

    .line 514
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0, p1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->setPlayingAyaNow(I)V

    .line 516
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->Podkrashivat_chitaemoe:Z

    if-eqz v0, :cond_2

    add-int/lit8 v0, p1, -0x1

    .line 517
    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->coloringListItem(I)V

    .line 519
    :cond_2
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->statePlay()V

    .line 521
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->Sledovat_chtec:Z

    const/4 v3, 0x1

    if-eqz v0, :cond_3

    .line 522
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posAya:I

    sub-int/2addr v0, v3

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->scrolLV(I)V

    .line 525
    :cond_3
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->Dynamic_chtec:Z

    if-eqz v0, :cond_4

    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isEveryWord:Z

    if-nez v0, :cond_4

    .line 526
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 527
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chteci_random:[Ljava/lang/String;

    array-length v4, v4

    invoke-virtual {v0, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 528
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chteci_random:[Ljava/lang/String;

    aget-object v4, v4, v0

    iput-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chtecKorana_adr:Ljava/lang/String;

    .line 529
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "???Random "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chtecKorana_adr:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 533
    :cond_4
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isStarDynamChtech:Z

    if-eqz v0, :cond_5

    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isEveryWord:Z

    if-nez v0, :cond_5

    .line 534
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stars:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-le v0, v3, :cond_5

    .line 538
    new-instance v4, Ljava/util/Random;

    invoke-direct {v4}, Ljava/util/Random;-><init>()V

    .line 539
    invoke-virtual {v4, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    .line 542
    iget-object v5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stars:Ljava/util/Set;

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v5, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 544
    iget-object v5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chteci_values:[Ljava/lang/String;

    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    aget-object v0, v5, v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chtecKorana_adr:Ljava/lang/String;

    .line 545
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "??? isStarDynamChtech "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chtecKorana_adr:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_5
    add-int/2addr p1, v3

    .line 553
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->findNextCounter(I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->nextAya:I

    .line 557
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "---nextAya--- = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->nextAya:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 560
    iput-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->predvaritDownloadPotok:Ling/galgaev/quran/download/DownloadInetFile;

    .line 561
    iput-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    .line 564
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->nextAya:I

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->kolAyatov:I

    const/4 v2, 0x0

    if-gt p1, v0, :cond_6

    const/4 p1, 0x1

    goto :goto_1

    :cond_6
    const/4 p1, 0x0

    :goto_1
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->nextAya:I

    if-lez v0, :cond_7

    const/4 v2, 0x1

    :cond_7
    and-int/2addr p1, v2

    if-eqz p1, :cond_9

    .line 567
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->nextAya:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->fileExist(I)Z

    move-result p1

    if-nez p1, :cond_8

    .line 568
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->nextAya:I

    invoke-direct {p0, p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->AyaDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->predvaritDownloadPotok:Ling/galgaev/quran/download/DownloadInetFile;

    goto :goto_2

    .line 575
    :cond_8
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerMODE:I

    if-nez p1, :cond_9

    .line 576
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->nextAya:I

    invoke-direct {p0, p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->prepareNextAyaFile(II)V

    .line 585
    :cond_9
    :goto_2
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "---predvaritDownloadPotok = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->predvaritDownloadPotok:Ling/galgaev/quran/download/DownloadInetFile;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 589
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_3
    .catch Ljava/lang/SecurityException; {:try_start_0 .. :try_end_0} :catch_2
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_3

    :catch_0
    const-string p1, "---\u041e\u0448\u0438\u0431\u043a\u0430 \u041e\u0431\u0440\u0430\u0449\u0435\u043d\u0438\u044f \u043a \u0444\u0430\u0439\u043b\u0443"

    .line 599
    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :catch_1
    const-string p1, "Media Player is not in correct state"

    .line 597
    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :catch_2
    const-string p1, "URI cannot be accessed, permissed needed"

    .line 595
    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3

    :catch_3
    const-string p1, "You might not set the URI correctly!"

    .line 593
    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :goto_3
    return-void
.end method

.method public playOneWord(III)V
    .locals 0

    return-void
.end method

.method public releaseMP()V
    .locals 1

    .line 1944
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 1947
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 1948
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 1949
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPlayer:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1951
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    .line 1954
    :cond_0
    :goto_0
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->releasePrepareNextAya()V

    return-void
.end method

.method public releasePrepareNextAya()V
    .locals 1

    .line 1978
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 1980
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 1981
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 1982
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mediaPrepareNextAya:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1984
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method public restoreStatePlayQuran(Landroid/content/Context;Ling/galgaev/quran/intrface/PlayerSyncUiFace;)V
    .locals 2

    .line 1715
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    .line 1716
    move-object v0, p1

    check-cast v0, Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    .line 1717
    move-object v0, p1

    check-cast v0, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    .line 1719
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->allZakladkiPagesRepeat:Ljava/util/List;

    invoke-interface {p2, v0}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->restoreCounter(Ljava/util/List;)V

    .line 1723
    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    const/4 p2, 0x1

    .line 1726
    iput-boolean p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->restoredNow:Z

    .line 1727
    check-cast p1, Landroid/app/Activity;

    const p2, 0x7f0901b2

    invoke-virtual {p1, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ListView;

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->lvFrag:Landroid/widget/ListView;

    .line 1728
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->Bottoms()V

    .line 1731
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isPlayingNow()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 1732
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->statePlay()V

    .line 1733
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->seekBarStart()V

    .line 1735
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mHandler:Landroid/os/Handler;

    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->postSetGreyThread:Ljava/lang/Runnable;

    const-wide/16 v0, 0xc8

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 1737
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stateStop()V

    :goto_0
    return-void
.end method

.method public sPrefLoad()V
    .locals 5

    const-string v0, "myLogs"

    const-string v1, "\u041e\u0411\u041d\u041e\u0412\u0418\u041b \u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418 \u041f\u041b\u0415\u0415\u0420\u0410"

    .line 2153
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2154
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    const/4 v1, 0x0

    const-string v2, "pref_Quran_Zubri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    .line 2156
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "SelectedChtecInterval"

    const-string v3, "Alafasy_128kbps"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chtecKorana_adr:Ljava/lang/String;

    .line 2157
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Indx_Chtec_Interval"

    const/16 v3, 0x11

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->indx_Cthec:I

    .line 2158
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    const/4 v2, 0x1

    const-string v3, "karetkaAyaTime"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaIsVisible:Z

    .line 2159
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "ChtecaNeMenyali"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->chtecaNeMenyali:Z

    .line 2160
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Dynamic_chtec"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->Dynamic_chtec:Z

    .line 2161
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Sledovat_chtec"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->Sledovat_chtec:Z

    .line 2162
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Podkrashivat_za_chtecom"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->Podkrashivat_chitaemoe:Z

    .line 2164
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "colorFont_arab"

    const v4, -0xcdcdce

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->colorArabic:I

    .line 2167
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v4, "stars_interval"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stars:Ljava/util/Set;

    .line 2168
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "StarDynamChtec"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isStarDynamChtech:Z

    .line 2171
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "SecondMPanel"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2173
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->setSecondPlayer()V

    goto :goto_0

    .line 2175
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->setFirstPlayer()V

    .line 2179
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v4, "Choose_Quran_text"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2181
    iput-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isEveryWord:Z

    .line 2183
    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_3

    .line 2184
    iput-boolean v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isEveryWord:Z

    .line 2185
    iput v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->wordsMushafVer:I

    .line 2189
    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x2

    .line 2190
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->wordsMushafVer:I

    goto :goto_1

    .line 2191
    :cond_1
    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    .line 2192
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->wordsMushafVer:I

    .line 2195
    :cond_2
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "Razdelyat_slova_probelami"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isAddTab:Z

    .line 2196
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "Clickable_Word"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->isClickWord:Z

    .line 2198
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->getWordsTimesOneSuraFromDB()V

    :cond_3
    return-void
.end method

.method public setFirstPlayer()V
    .locals 1

    const v0, 0x7f0902b5

    .line 1580
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rSeek:I

    const v0, 0x7f0901e0

    .line 1581
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rPlayPause:I

    const v0, 0x7f0901eb

    .line 1582
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rStop:I

    const v0, 0x7f0901e4

    .line 1583
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rRange:I

    const v0, 0x7f0901d2

    .line 1584
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rSettings:I

    const v0, 0x7f090189

    .line 1585
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rMushaf:I

    const v0, 0x7f0901da

    .line 1586
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rSequence:I

    const v0, 0x7f0901d8

    .line 1587
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rCycle:I

    const v0, 0x7f0901dc

    .line 1588
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rToch:I

    const v0, 0x7f0902d6

    .line 1589
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rQuantity:I

    const v0, 0x7f0901ea

    .line 1590
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rFull:I

    const v0, 0x7f0901d6

    .line 1591
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rPanClose:I

    const v0, 0x7f0901e7

    .line 1592
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rRightPanel:I

    .line 1594
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->Bottoms()V

    .line 1599
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->setZubriModeSequence()V

    return-void
.end method

.method public setNewGroupsZakladki(Ljava/util/ArrayList;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;",
            "Ljava/util/List<",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;>;)V"
        }
    .end annotation

    return-void
.end method

.method public setNewValueTempo(F)V
    .locals 0

    return-void
.end method

.method public setPagerPos(I)V
    .locals 0

    return-void
.end method

.method public setRange(III)V
    .locals 1

    .line 306
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    .line 309
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stopAction()V

    const/4 p1, 0x1

    .line 312
    iput-boolean p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->knopkaRabotaet:Z

    .line 315
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->obnulitVseCounterArray()V

    .line 317
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge p1, p3, :cond_0

    .line 319
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p3

    .line 321
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native$1;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri_Native;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    :goto_0
    if-gt p2, p3, :cond_1

    .line 333
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->quranCounterArray:Ljava/util/ArrayList;

    add-int/lit8 v0, p2, -0x1

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Counter_Obj;

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->counterQuantity:I

    invoke-virtual {p1, v0}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 339
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->refreshAllCountersUI()V

    return-void
.end method

.method public setSecondPlayer()V
    .locals 1

    const v0, 0x7f0901ea

    .line 1551
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rFull:I

    const v0, 0x7f0901e1

    .line 1553
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rPlayPause:I

    const v0, 0x7f0901ec

    .line 1554
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rStop:I

    const v0, 0x7f0901e5

    .line 1555
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rRange:I

    const v0, 0x7f0901d3

    .line 1556
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rSettings:I

    const v0, 0x7f09018a

    .line 1557
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rMushaf:I

    const v0, 0x7f0901db

    .line 1558
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rSequence:I

    const v0, 0x7f0901d9

    .line 1559
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rCycle:I

    const v0, 0x7f0901dd

    .line 1560
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rToch:I

    const v0, 0x7f0902d7

    .line 1561
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rQuantity:I

    const v0, 0x7f0902b5

    .line 1563
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rSeek:I

    const v0, 0x7f0901d6

    .line 1564
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rPanClose:I

    const v0, 0x7f0901e7

    .line 1565
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->rRightPanel:I

    .line 1568
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->Bottoms()V

    .line 1572
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->setZubriModeSequence()V

    return-void
.end method

.method public setStopPlayer()V
    .locals 0

    .line 1850
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->stopAction()V

    return-void
.end method

.method startWordAct(II)V
    .locals 3

    .line 822
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 823
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    const-class v2, Ling/galgaev/quran/activity/ShowOtherWords;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 824
    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->posSura:I

    const-string v2, "nomerSuri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "nomerAya"

    .line 825
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "nomerSlova"

    .line 826
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 827
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public stateStop()V
    .locals 2

    .line 1912
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->btPlayPause:Landroid/widget/ImageView;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->ic_play_res_id:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    const/4 v0, 0x2

    .line 1913
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->mPlayerSTATE:I

    const-string v0, "myLogs"

    const-string v1, "Bottom state: STOP (icon Play)"

    .line 1914
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1916
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->karetkaAya:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setProgress(I)V

    .line 1918
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->wordBoxOld:Landroid/widget/RelativeLayout;

    if-eqz v0, :cond_0

    .line 1919
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setBackgroundResource(I)V

    .line 1921
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri_Native;->setPanelFull()V

    return-void
.end method
