.class public Ling/galgaev/quran/common/PlayQuran_Zubri;
.super Ljava/lang/Object;
.source "PlayQuran_Zubri.java"

# interfaces
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.implements Ling/galgaev/quran/intrface/DownloadSteps;
.implements Ling/galgaev/quran/intrface/PlayerZubriFace;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;
    }
.end annotation


# static fields
.field static final D0:Ljava/lang/String; = "0"

.field static final D00:Ljava/lang/String; = "00"

.field public static final DEF_ZUBRI_CHTEC:Ljava/lang/String; = "Husary_Muallim_128kbps"

.field public static final DEF_ZUBRI_CHTEC_INDX:I = 0x1f

.field public static final INFINITY:I = 0x1869f

.field static final IN_DIR:Ljava/lang/String; = "/"

.field public static final KEY_LAST_CHTEC:Ljava/lang/String; = "Last_SelectedChtecInterval"

.field public static final KEY_LAST_CHTEC_INDX:Ljava/lang/String; = "Last_Indx_Chtec_Interval"

.field static final MP3:Ljava/lang/String; = ".mp3"

.field static final MP_MODE_NEXT:I = 0x0

.field static final MP_MODE_REPEAT:I = 0x1

.field static final MP_MODE_TOCH_LV:I = 0x2

.field static final MP_STATE_FIRST:I = 0x0

.field static final N_AYA:Ljava/lang/String; = "nomerAya"

.field static final N_SLOVO:Ljava/lang/String; = "nomerSlova"

.field static final N_SURA:Ljava/lang/String; = "nomerSuri"

.field static final PACKAGENAME:Ljava/lang/String; = "ing.galgaev.quran"

.field static final PAUSE:I = 0x3

.field static final PLAY:I = 0x1

.field static final PREPARE:I = 0x4

.field static final RES_ARRAY:Ljava/lang/String; = "array"

.field public static final RES_WORDS_RU:Ljava/lang/String;

.field static final RES_WORDS_TJVD:Ljava/lang/String;

.field static final STOP:I = 0x2

.field static final STRING_EMPTY:Ljava/lang/String; = ""

.field public static final STRING_H_TAB:Ljava/lang/String; = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;"

.field public static final STRING_TAB:Ljava/lang/String; = "    "

.field public static final WORDS_MUSHAF_AND_TRANS:I = 0x3

.field public static final WORDS_MUSHAF_SIMPLE:I = 0x1

.field public static final WORDS_MUSHAF_TAJVID:I = 0x2

.field static vaiQURANdir:Ljava/lang/String;


# instance fields
.field private Podkrashivat_chitaemoe:Z

.field final QURAN_ZUBRI:Ljava/lang/String;

.field final RES_WORDS:Ljava/lang/String;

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

.field counterValues:[I

.field private ctx:Landroid/content/Context;

.field currentWordPositionMP:Ljava/lang/Runnable;

.field db:Ling/galgaev/quran/database/DB_Local_Timings;

.field fileChecker:Ling/galgaev/quran/download/MyFileChecker;

.field firsTimer:Ljava/util/Timer;

.field private groupsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;"
        }
    .end annotation
.end field

.field private iSledovatZaChtec:Z

.field ic_pause_res_id:I

.field ic_play_res_id:I

.field private indx_Cthec:I

.field inxWord:I

.field private isAddTab:Z

.field private isAndroidSelectChtec:Z

.field private isClickWord:Z

.field private isEveryWord:Z

.field private isOfflineDecode:Z

.field private isStarDynamChtech:Z

.field private isStopNextWordPotok:Z

.field private isStoppedCheckStatus:Z

.field private isZakladkiPlay:Z

.field private karetkaAya:Landroid/widget/SeekBar;

.field private karetkaIsVisible:Z

.field kolAyatov:I

.field lastWords:[Ljava/lang/String;

.field loading_panel:Landroid/widget/LinearLayout;

.field mHandler:Landroid/os/Handler;

.field mPlayerMODE:I

.field private mPlayerSTATE:I

.field mRunCheckStatus:Ljava/lang/Runnable;

.field modeTitle:[Ljava/lang/String;

.field private move_SeekBarThread:Ljava/lang/Runnable;

.field myProgressBar:Landroid/widget/ProgressBar;

.field private nextAya:I

.field private numInListLAST:I

.field onPlayPauseClickListener:Landroid/view/View$OnClickListener;

.field onRangeClickListener:Landroid/view/View$OnClickListener;

.field onStopClickListener:Landroid/view/View$OnClickListener;

.field oneMP_Mode_Change_ClickListener:Landroid/view/View$OnClickListener;

.field private pageZakladNum:I

.field private playingNowPosInRun:I

.field private posAya:I

.field private posSura:I

.field private postSetGreyThread:Ljava/lang/Runnable;

.field private prBufferEndPercent:F

.field private prDurationSeconds:J

.field private prIsEOF:Z

.field private prIsPlaying:Z

.field private prLastDurationSeconds:J

.field private prLastPlaying:Z

.field private prLastPositionSeconds:J

.field private prLastSecondaryProgress:I

.field private prLastSeekProgress:I

.field private prPositionPercent:F

.field private prPositionSeconds:J

.field private prSlowdownTempo:F

.field predvaritDownloadPotok:Ling/galgaev/quran/download/DownloadInetFile;

.field private pwrPlayerThread:Ljava/lang/Thread;

.field private quranCounterArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;"
        }
    .end annotation
.end field

.field private quranRecycleCounterArray:Ljava/util/ArrayList;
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

.field res:Landroid/content/res/Resources;

.field private resNameRoot:Ljava/lang/String;

.field private restoredNow:Z

.field sPref:Landroid/content/SharedPreferences;

.field spinQuantity:Landroid/widget/Spinner;

.field spinQuantityListner:Landroid/widget/AdapterView$OnItemSelectedListener;

.field stars_chteci:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private start_SeekBarThread:Ljava/lang/Runnable;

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

.field words:[Ljava/lang/String;

.field wordsMushafVer:I

.field zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 1175
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sput-object v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->RES_WORDS_RU:Ljava/lang/String;

    .line 1176
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sput-object v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->RES_WORDS_TJVD:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroidx/appcompat/app/AppCompatActivity;Ling/galgaev/quran/intrface/PlayerSyncUiFace;ILjava/util/ArrayList;)V
    .locals 6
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

    .line 166
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 77
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isZakladkiPlay:Z

    const/4 v1, -0x1

    .line 83
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    const-string v2, "pref_Quran_Zubri"

    .line 91
    iput-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->QURAN_ZUBRI:Ljava/lang/String;

    const v3, 0x1869f

    .line 96
    iput v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->counterQuantity:I

    const/4 v3, 0x2

    .line 119
    iput v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerSTATE:I

    .line 126
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    .line 133
    new-instance v3, Landroid/os/Handler;

    invoke-direct {v3}, Landroid/os/Handler;-><init>()V

    iput-object v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mHandler:Landroid/os/Handler;

    const/4 v3, 0x0

    .line 146
    iput v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prBufferEndPercent:F

    const-wide/16 v4, 0x0

    .line 147
    iput-wide v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prDurationSeconds:J

    .line 148
    iput-wide v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prLastDurationSeconds:J

    .line 149
    iput-wide v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prPositionSeconds:J

    const-wide/16 v4, -0x1

    .line 150
    iput-wide v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prLastPositionSeconds:J

    .line 151
    iput v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prPositionPercent:F

    .line 152
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prLastSeekProgress:I

    .line 153
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prLastSecondaryProgress:I

    .line 154
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prLastPlaying:Z

    .line 155
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prIsPlaying:Z

    .line 156
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prIsEOF:Z

    const/high16 v1, 0x3f800000    # 1.0f

    .line 157
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prSlowdownTempo:F

    .line 158
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStoppedCheckStatus:Z

    .line 359
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$3;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$3;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mRunCheckStatus:Ljava/lang/Runnable;

    .line 678
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$5;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$5;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->move_SeekBarThread:Ljava/lang/Runnable;

    .line 697
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$6;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$6;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->start_SeekBarThread:Ljava/lang/Runnable;

    .line 971
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$9;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$9;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->currentWordPositionMP:Ljava/lang/Runnable;

    const-string v1, "_"

    .line 1184
    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->UNDERSCORE:Ljava/lang/String;

    .line 1185
    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->RES_WORDS:Ljava/lang/String;

    .line 1613
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$13;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$13;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->postSetGreyThread:Ljava/lang/Runnable;

    .line 1839
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$21;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$21;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->onPlayPauseClickListener:Landroid/view/View$OnClickListener;

    .line 1919
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$22;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$22;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->onStopClickListener:Landroid/view/View$OnClickListener;

    .line 2005
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$24;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$24;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->onRangeClickListener:Landroid/view/View$OnClickListener;

    const v1, 0x7f0801e4

    .line 2027
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ic_play_res_id:I

    const v1, 0x7f0801e2

    .line 2028
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ic_pause_res_id:I

    const v1, 0x7f080251

    .line 2117
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btModeBackResID:I

    .line 2119
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$29;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$29;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->oneMP_Mode_Change_ClickListener:Landroid/view/View$OnClickListener;

    const/4 v1, 0x6

    new-array v1, v1, [I

    .line 2222
    fill-array-data v1, :array_0

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->counterValues:[I

    .line 2224
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$31;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$31;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->spinQuantityListner:Landroid/widget/AdapterView$OnItemSelectedListener;

    .line 167
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isZakladkiPlay:Z

    .line 169
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    .line 170
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->res:Landroid/content/res/Resources;

    .line 171
    check-cast p1, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    .line 174
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->allZakladkiPagesRepeat:Ljava/util/List;

    .line 175
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->allZakladkiPagesRepeat:Ljava/util/List;

    invoke-interface {p1, p4}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 177
    iput-object p4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    .line 179
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->cloneCounterList()V

    .line 180
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->obnulitVseRecycleCounterArray()V

    .line 181
    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    .line 183
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Ling/galgaev/quran/common/PlayQuran_Zubri;->vaiQURANdir:Ljava/lang/String;

    .line 184
    new-instance p1, Ling/galgaev/quran/download/MyFileChecker;

    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-direct {p1, p2}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    .line 186
    invoke-virtual {p4}, Ljava/util/ArrayList;->size()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->kolAyatov:I

    .line 188
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0334ad

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chteci_random:[Ljava/lang/String;

    .line 189
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0334b1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chteci_values:[Ljava/lang/String;

    .line 190
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f03409c

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->modeTitle:[Ljava/lang/String;

    .line 192
    iput p3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posSura:I

    .line 193
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    .line 194
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->firstPrefLoad()V

    const-string p1, "myLogs"

    const-string p2, "PlayQuranZubriFromSD \u0421\u043e\u0437\u0434\u0430\u043d"

    .line 196
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    nop

    :array_0
    .array-data 4
        0x1
        0x3
        0x5
        0xa
        0x19
        0x1869f
    .end array-data
.end method

.method public constructor <init>(Landroidx/appcompat/app/AppCompatActivity;Ling/galgaev/quran/intrface/PlayerSyncUiFace;Ljava/util/ArrayList;ILjava/util/List;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/appcompat/app/AppCompatActivity;",
            "Ling/galgaev/quran/intrface/PlayerSyncUiFace;",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;I",
            "Ljava/util/List<",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;>;)V"
        }
    .end annotation

    .line 201
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    .line 77
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isZakladkiPlay:Z

    const/4 v1, -0x1

    .line 83
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    const-string v2, "pref_Quran_Zubri"

    .line 91
    iput-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->QURAN_ZUBRI:Ljava/lang/String;

    const v2, 0x1869f

    .line 96
    iput v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->counterQuantity:I

    const/4 v2, 0x2

    .line 119
    iput v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerSTATE:I

    .line 126
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    .line 133
    new-instance v2, Landroid/os/Handler;

    invoke-direct {v2}, Landroid/os/Handler;-><init>()V

    iput-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mHandler:Landroid/os/Handler;

    const/4 v2, 0x0

    .line 146
    iput v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prBufferEndPercent:F

    const-wide/16 v3, 0x0

    .line 147
    iput-wide v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prDurationSeconds:J

    .line 148
    iput-wide v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prLastDurationSeconds:J

    .line 149
    iput-wide v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prPositionSeconds:J

    const-wide/16 v3, -0x1

    .line 150
    iput-wide v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prLastPositionSeconds:J

    .line 151
    iput v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prPositionPercent:F

    .line 152
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prLastSeekProgress:I

    .line 153
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prLastSecondaryProgress:I

    .line 154
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prLastPlaying:Z

    .line 155
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prIsPlaying:Z

    .line 156
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prIsEOF:Z

    const/high16 v1, 0x3f800000    # 1.0f

    .line 157
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prSlowdownTempo:F

    .line 158
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStoppedCheckStatus:Z

    .line 359
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$3;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$3;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mRunCheckStatus:Ljava/lang/Runnable;

    .line 678
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$5;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$5;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->move_SeekBarThread:Ljava/lang/Runnable;

    .line 697
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$6;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$6;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->start_SeekBarThread:Ljava/lang/Runnable;

    .line 971
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$9;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$9;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->currentWordPositionMP:Ljava/lang/Runnable;

    const-string v1, "_"

    .line 1184
    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->UNDERSCORE:Ljava/lang/String;

    .line 1185
    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->RES_WORDS:Ljava/lang/String;

    .line 1613
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$13;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$13;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->postSetGreyThread:Ljava/lang/Runnable;

    .line 1839
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$21;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$21;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->onPlayPauseClickListener:Landroid/view/View$OnClickListener;

    .line 1919
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$22;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$22;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->onStopClickListener:Landroid/view/View$OnClickListener;

    .line 2005
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$24;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$24;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->onRangeClickListener:Landroid/view/View$OnClickListener;

    const v1, 0x7f0801e4

    .line 2027
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ic_play_res_id:I

    const v1, 0x7f0801e2

    .line 2028
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ic_pause_res_id:I

    const v1, 0x7f080251

    .line 2117
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btModeBackResID:I

    .line 2119
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$29;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$29;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->oneMP_Mode_Change_ClickListener:Landroid/view/View$OnClickListener;

    const/4 v1, 0x6

    new-array v1, v1, [I

    .line 2222
    fill-array-data v1, :array_0

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->counterValues:[I

    .line 2224
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$31;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$31;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->spinQuantityListner:Landroid/widget/AdapterView$OnItemSelectedListener;

    const/4 v1, 0x1

    .line 202
    iput-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isZakladkiPlay:Z

    .line 203
    iput-object p5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->allZakladkiPagesRepeat:Ljava/util/List;

    .line 205
    move-object p5, p1

    check-cast p5, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    iput-object p5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    .line 206
    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    .line 208
    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->allZakladkiPagesRepeat:Ljava/util/List;

    invoke-interface {p2, p4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/util/ArrayList;

    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    .line 209
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->cloneCounterList()V

    .line 210
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->obnulitVseRecycleCounterArray()V

    .line 212
    iput-object p3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->groupsList:Ljava/util/ArrayList;

    .line 213
    iput p4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->pageZakladNum:I

    .line 214
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    .line 216
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p1

    sput-object p1, Ling/galgaev/quran/common/PlayQuran_Zubri;->vaiQURANdir:Ljava/lang/String;

    .line 217
    new-instance p1, Ling/galgaev/quran/download/MyFileChecker;

    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-direct {p1, p2}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    .line 224
    invoke-virtual {p3, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->kolAyatov:I

    .line 226
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0334ad

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chteci_random:[Ljava/lang/String;

    .line 227
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0334b1

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chteci_values:[Ljava/lang/String;

    .line 228
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f03409c

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->modeTitle:[Ljava/lang/String;

    .line 231
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    const-string p2, "pref_qGroups"

    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    .line 232
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->firstPrefLoad()V

    return-void

    :array_0
    .array-data 4
        0x1
        0x3
        0x5
        0xa
        0x19
        0x1869f
    .end array-data
.end method

.method private AyaDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;
    .locals 5

    .line 1291
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "connectivity"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/net/ConnectivityManager;

    .line 1292
    invoke-virtual {v0}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1295
    invoke-virtual {v0}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1298
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "https://www.quran.ink/oaz/aya/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->make_adress(II)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1300
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0417\u0430\u043f\u0443\u0441\u043a\u0430\u044e AsyncTask \u0434\u043b\u044f \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u044f "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1302
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->chtecKorana_DIR()V

    .line 1304
    new-instance v1, Ling/galgaev/quran/download/DownloadInetFile;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v4, Ling/galgaev/quran/common/PlayQuran_Zubri;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->make_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    invoke-direct {v1, v2, p1, v3}, Ling/galgaev/quran/download/DownloadInetFile;-><init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/Boolean;)V

    .line 1306
    invoke-virtual {v1, p0}, Ling/galgaev/quran/download/DownloadInetFile;->setDownloadListner(Ling/galgaev/quran/intrface/DownloadSteps;)V

    const/4 p1, 0x1

    new-array p1, p1, [Ljava/lang/String;

    aput-object v0, p1, p2

    .line 1307
    invoke-virtual {v1, p1}, Ling/galgaev/quran/download/DownloadInetFile;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    return-object v1

    .line 1314
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri$10;

    invoke-direct {v0, p0, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri$10;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;I)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const/4 p1, 0x0

    return-object p1
.end method

.method private Bottoms()V
    .locals 5

    const-string v0, "myLogs"

    const-string v1, "\u041a\u043d\u043e\u043f\u043a\u0438\u0438\u0438\u0438\u0438\u0438"

    .line 1718
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1719
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rSeek:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaAya:Landroid/widget/SeekBar;

    .line 1720
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaIsVisible:Z

    if-eqz v0, :cond_0

    .line 1721
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaAya:Landroid/widget/SeekBar;

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    goto :goto_0

    .line 1723
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaAya:Landroid/widget/SeekBar;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 1725
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rPlayPause:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btPlayPause:Landroid/widget/ImageView;

    .line 1726
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btPlayPause:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->onPlayPauseClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1728
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rStop:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btStop:Landroid/widget/ImageView;

    .line 1729
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btStop:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->onStopClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1731
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rRange:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btRange:Landroid/widget/ImageView;

    .line 1732
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btRange:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->onRangeClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1734
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rSettings:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 1736
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$14;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$14;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1745
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isZakladkiPlay:Z

    if-nez v0, :cond_2

    .line 1746
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0902ac

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    .line 1747
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v1, Landroid/app/Activity;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rFull:I

    invoke-virtual {v1, v2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ImageView;

    if-eqz v1, :cond_1

    .line 1749
    new-instance v2, Ling/galgaev/quran/common/PlayQuran_Zubri$15;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri$15;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;Landroid/widget/RelativeLayout;)V

    invoke-virtual {v1, v2}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1757
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f090292

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    if-eqz v0, :cond_2

    .line 1759
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$16;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$16;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1781
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rMushaf:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 1782
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$17;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$17;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1789
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rPanClose:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 1790
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$18;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$18;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1797
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rRightPanel:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 1798
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$19;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$19;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1805
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    const v1, 0x7f0901d7

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 1806
    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$20;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$20;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1813
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rSequence:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btMode_Sequence:Landroid/widget/ImageView;

    .line 1814
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btMode_Sequence:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->oneMP_Mode_Change_ClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1817
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rCycle:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btMode_Cycle:Landroid/widget/ImageView;

    .line 1818
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btMode_Cycle:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->oneMP_Mode_Change_ClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1820
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rToch:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btMode_Toch:Landroid/widget/ImageView;

    .line 1821
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btMode_Toch:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->oneMP_Mode_Change_ClickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 1823
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rQuantity:I

    invoke-virtual {v0, v1}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->spinQuantity:Landroid/widget/Spinner;

    .line 1825
    new-instance v0, Landroid/widget/ArrayAdapter;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    const v2, 0x7f0c00fd

    .line 1826
    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f03409d

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1, v2, v3}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I[Ljava/lang/Object;)V

    const v1, 0x1090009

    .line 1827
    invoke-virtual {v0, v1}, Landroid/widget/ArrayAdapter;->setDropDownViewResource(I)V

    .line 1828
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->spinQuantity:Landroid/widget/Spinner;

    invoke-virtual {v1, v0}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 1832
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->spinQuantity:Landroid/widget/Spinner;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->spinQuantityListner:Landroid/widget/AdapterView$OnItemSelectedListener;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/common/PlayQuran_Zubri;)Ljava/util/List;
    .locals 0

    .line 73
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->allZakladkiPagesRepeat:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerUpdateStatus()V

    return-void
.end method

.method static synthetic access$1000(Ling/galgaev/quran/common/PlayQuran_Zubri;)I
    .locals 0

    .line 73
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ayaTimeDuration:I

    return p0
.end method

.method static synthetic access$1002(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I
    .locals 0

    .line 73
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ayaTimeDuration:I

    return p1
.end method

.method static synthetic access$1100(Ling/galgaev/quran/common/PlayQuran_Zubri;)I
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->getDuration()I

    move-result p0

    return p0
.end method

.method static synthetic access$1200(Ling/galgaev/quran/common/PlayQuran_Zubri;)Ljava/lang/Runnable;
    .locals 0

    .line 73
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->move_SeekBarThread:Ljava/lang/Runnable;

    return-object p0
.end method

.method static synthetic access$1300(Ling/galgaev/quran/common/PlayQuran_Zubri;)J
    .locals 2

    .line 73
    iget-wide v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prDurationSeconds:J

    return-wide v0
.end method

.method static synthetic access$1400(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->seekBarStart()V

    return-void
.end method

.method static synthetic access$1500(Ling/galgaev/quran/common/PlayQuran_Zubri;I)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->coloringListItem(I)V

    return-void
.end method

.method static synthetic access$1600(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->statePlay()V

    return-void
.end method

.method static synthetic access$1700(Ling/galgaev/quran/common/PlayQuran_Zubri;)Z
    .locals 0

    .line 73
    iget-boolean p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->iSledovatZaChtec:Z

    return p0
.end method

.method static synthetic access$1800(Ling/galgaev/quran/common/PlayQuran_Zubri;)I
    .locals 0

    .line 73
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    return p0
.end method

.method static synthetic access$1802(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I
    .locals 0

    .line 73
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    return p1
.end method

.method static synthetic access$1900(Ling/galgaev/quran/common/PlayQuran_Zubri;I)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->scrolLV(I)V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/common/PlayQuran_Zubri;)Ljava/lang/Thread;
    .locals 0

    .line 73
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerThread:Ljava/lang/Thread;

    return-object p0
.end method

.method static synthetic access$2000(Ling/galgaev/quran/common/PlayQuran_Zubri;)I
    .locals 0

    .line 73
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->playingNowPosInRun:I

    return p0
.end method

.method static synthetic access$2002(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I
    .locals 0

    .line 73
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->playingNowPosInRun:I

    return p1
.end method

.method static synthetic access$202(Ling/galgaev/quran/common/PlayQuran_Zubri;Ljava/lang/Thread;)Ljava/lang/Thread;
    .locals 0

    .line 73
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerThread:Ljava/lang/Thread;

    return-object p1
.end method

.method static synthetic access$2100(Ling/galgaev/quran/common/PlayQuran_Zubri;)I
    .locals 0

    .line 73
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerSTATE:I

    return p0
.end method

.method static synthetic access$2102(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I
    .locals 0

    .line 73
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerSTATE:I

    return p1
.end method

.method static synthetic access$2200(Ling/galgaev/quran/common/PlayQuran_Zubri;II)V
    .locals 0

    .line 73
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->changeWordColor(II)V

    return-void
.end method

.method static synthetic access$2300(Ling/galgaev/quran/common/PlayQuran_Zubri;)Z
    .locals 0

    .line 73
    iget-boolean p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStopNextWordPotok:Z

    return p0
.end method

.method static synthetic access$2400(Ling/galgaev/quran/common/PlayQuran_Zubri;)Ljava/lang/Thread;
    .locals 0

    .line 73
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->audioThread:Ljava/lang/Thread;

    return-object p0
.end method

.method static synthetic access$2402(Ling/galgaev/quran/common/PlayQuran_Zubri;Ljava/lang/Thread;)Ljava/lang/Thread;
    .locals 0

    .line 73
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->audioThread:Ljava/lang/Thread;

    return-object p1
.end method

.method static synthetic access$2500(Ling/galgaev/quran/common/PlayQuran_Zubri;I)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->playLOGIC(I)V

    return-void
.end method

.method static synthetic access$2600(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setGreyBackAllListItems()V

    return-void
.end method

.method static synthetic access$2700(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->mediaPlayer_Start()V

    return-void
.end method

.method static synthetic access$2800(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setPanelNormal()V

    return-void
.end method

.method static synthetic access$2900(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->mediaPlayer_Pause()V

    return-void
.end method

.method static synthetic access$300(Ling/galgaev/quran/common/PlayQuran_Zubri;)Z
    .locals 0

    .line 73
    iget-boolean p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStoppedCheckStatus:Z

    return p0
.end method

.method static synthetic access$3000(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->statePause()V

    return-void
.end method

.method static synthetic access$3100(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->findNextCounter(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$3200(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setModeIconBack()V

    return-void
.end method

.method static synthetic access$3300(Ling/galgaev/quran/common/PlayQuran_Zubri;)I
    .locals 0

    .line 73
    iget p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->counterQuantity:I

    return p0
.end method

.method static synthetic access$3302(Ling/galgaev/quran/common/PlayQuran_Zubri;I)I
    .locals 0

    .line 73
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->counterQuantity:I

    return p1
.end method

.method static synthetic access$3400(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->showSelectRange()V

    return-void
.end method

.method static synthetic access$3500(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setPanelFull()V

    return-void
.end method

.method static synthetic access$3600(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setZubriModeSequence()V

    return-void
.end method

.method static synthetic access$3700(Ling/galgaev/quran/common/PlayQuran_Zubri;Ljava/lang/String;)V
    .locals 0

    .line 73
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$3800(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->stopAction()V

    return-void
.end method

.method static synthetic access$3900(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setZubriModeCycle()V

    return-void
.end method

.method static synthetic access$400(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->checkSPowered()V

    return-void
.end method

.method static synthetic access$4000(Ling/galgaev/quran/common/PlayQuran_Zubri;)V
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setZubriModeToch()V

    return-void
.end method

.method static synthetic access$500(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/content/Context;
    .locals 0

    .line 73
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$600(Ling/galgaev/quran/common/PlayQuran_Zubri;)Ljava/util/ArrayList;
    .locals 0

    .line 73
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$700(Ling/galgaev/quran/common/PlayQuran_Zubri;)Z
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerIsPlaying()Z

    move-result p0

    return p0
.end method

.method static synthetic access$800(Ling/galgaev/quran/common/PlayQuran_Zubri;)I
    .locals 0

    .line 73
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->getCurrentPlayerPosition()I

    move-result p0

    return p0
.end method

.method static synthetic access$900(Ling/galgaev/quran/common/PlayQuran_Zubri;)Landroid/widget/SeekBar;
    .locals 0

    .line 73
    iget-object p0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaAya:Landroid/widget/SeekBar;

    return-object p0
.end method

.method private alterNativePlayerInit()V
    .locals 3

    .line 317
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x0

    const/16 v2, 0x11

    if-lt v0, v2, :cond_0

    .line 318
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    const-string v1, "audio"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/media/AudioManager;

    const-string v1, "android.media.property.OUTPUT_SAMPLE_RATE"

    .line 319
    invoke-virtual {v0, v1}, Landroid/media/AudioManager;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.media.property.OUTPUT_FRAMES_PER_BUFFER"

    .line 320
    invoke-virtual {v0, v2}, Landroid/media/AudioManager;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    if-nez v1, :cond_1

    const-string v1, "44100"

    :cond_1
    if-nez v0, :cond_2

    const-string v0, "512"

    :cond_2
    const-string v2, "Player"

    .line 325
    invoke-static {v2}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V

    .line 327
    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    invoke-direct {p0, v1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerStartAudio(II)V

    .line 330
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$2;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    .line 352
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    invoke-static {v1}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->getPWR_Pref(Landroid/content/SharedPreferences;)V

    .line 353
    new-instance v1, Ljava/lang/Thread;

    invoke-direct {v1, v0}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerThread:Ljava/lang/Thread;

    .line 354
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private changeVisualCounter(I)V
    .locals 1

    .line 1627
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0, p1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->changeVisualCounter(I)V

    return-void
.end method

.method private changeWordColor(II)V
    .locals 2

    .line 1041
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->wordsMushafVer:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_1

    const/4 v1, 0x2

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    goto :goto_1

    .line 1042
    :cond_1
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->words:[Ljava/lang/String;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    invoke-virtual {p0, v0, v1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->collectAyaSpaned([Ljava/lang/String;II)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    .line 1044
    :goto_1
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v1, p1, p2, v0}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->changeWordColor(IILandroid/text/SpannableStringBuilder;)V

    return-void
.end method

.method private checkSPowered()V
    .locals 3

    .line 375
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerUpdateStatus()V

    .line 380
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->completion()V

    .line 387
    :try_start_0
    sget-object v0, Ljava/util/concurrent/TimeUnit;->MILLISECONDS:Ljava/util/concurrent/TimeUnit;

    const-wide/16 v1, 0x32

    invoke-virtual {v0, v1, v2}, Ljava/util/concurrent/TimeUnit;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 389
    invoke-virtual {v0}, Ljava/lang/InterruptedException;->printStackTrace()V

    :goto_0
    return-void
.end method

.method private chtecKorana_DIR()V
    .locals 3

    .line 2285
    new-instance v0, Ljava/io/File;

    sget-object v1, Ling/galgaev/quran/common/PlayQuran_Zubri;->vaiQURANdir:Ljava/lang/String;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chtecKorana_adr:Ljava/lang/String;

    invoke-direct {v0, v1, v2}, Ljava/io/File;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    .line 2287
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 2288
    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-void
.end method

.method private cloneCounterList()V
    .locals 3

    .line 246
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranRecycleCounterArray:Ljava/util/ArrayList;

    .line 247
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Counter_Obj;

    .line 248
    new-instance v2, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-direct {v2}, Ling/galgaev/quran/objects/Counter_Obj;-><init>()V

    .line 249
    invoke-virtual {v1}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v1

    invoke-virtual {v2, v1}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    .line 250
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranRecycleCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-void
.end method

.method private coloringListItem(I)V
    .locals 1

    .line 1598
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0, p1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->coloringListItem(I)V

    return-void
.end method

.method private completion()V
    .locals 3

    .line 414
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prIsEOF:Z

    if-eqz v0, :cond_1

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerSTATE:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prIsPlaying:Z

    if-nez v0, :cond_1

    const-string v0, "myLogs"

    const-string v2, "\u25ba \u266a \u266b completion prIsEOF"

    .line 416
    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 419
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerSTATE:I

    .line 424
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->seekBarReset()V

    .line 426
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    sub-int/2addr v0, v1

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->odinaRazProzvushal(I)V

    .line 431
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chtecaNeMenyali:Z

    if-eqz v0, :cond_0

    .line 434
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->predvaritDownloadPotok:Ling/galgaev/quran/download/DownloadInetFile;

    if-nez v0, :cond_1

    .line 435
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->logicNextPlay()V

    goto :goto_0

    .line 449
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->logicNextPlay()V

    .line 453
    iput-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chtecaNeMenyali:Z

    :cond_1
    :goto_0
    return-void
.end method

.method private downloadAnd_PlayAYA(II)Z
    .locals 3

    .line 607
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->fileExist(II)Z

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    .line 610
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setGreyBackAllListItems()V

    .line 612
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->AyaDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    move-result-object p1

    const/4 p2, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    const/4 p2, 0x0

    .line 617
    :goto_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->killTimer()V

    if-eqz p1, :cond_1

    return v2

    :cond_1
    if-eqz p2, :cond_2

    return v2

    :cond_2
    return v1
.end method

.method private everywordTreah_Start()V
    .locals 2

    const-string v0, "thread"

    const-string v1, "mediaPlayer_Start"

    .line 920
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 922
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->audioThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 923
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 924
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->startThreadEverywordEnd()V

    return-void
.end method

.method private fileExist(II)Z
    .locals 6

    .line 1253
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/common/PlayQuran_Zubri;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->make_adress(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1257
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    const/4 v2, 0x0

    const-string v3, "myLogs"

    if-nez v1, :cond_0

    .line 1259
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v5, Ling/galgaev/quran/common/PlayQuran_Zubri;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->make_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 1260
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string p2, "\u041d\u0415\u0422\u0423 \u0444\u0430\u0439\u043b\u0430"

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    .line 1264
    :cond_0
    invoke-direct {p0, v0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->fileSizeFull(Ljava/io/File;II)Z

    move-result p1

    if-nez p1, :cond_1

    const-string p1, "\u0420\u0410\u0417\u041c\u0415\u0420 \u043d\u0435\u043f\u0440\u0430\u0432\u0438\u043b\u044c\u043d\u044b\u0439 \u0444\u0430\u0439\u043b\u0430"

    .line 1265
    invoke-static {v3, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return v2

    :cond_1
    const-string p1, "\u041a\u0430\u0447\u0430\u0442\u044c \u043d\u0435 \u0431\u0443\u0434\u0435\u043c, \u0444\u0430\u0439\u043b \u0435\u0441\u0442\u044c \u043d\u0430 SD"

    .line 1269
    invoke-static {v3, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

.method private fileSizeFull(Ljava/io/File;II)Z
    .locals 5

    .line 1276
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->fileChecker:Ling/galgaev/quran/download/MyFileChecker;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/common/PlayQuran_Zubri;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p2, p3}, Ling/galgaev/quran/common/PlayQuran_Zubri;->make_adress(II)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/download/MyFileChecker;->checkHashFile(Ljava/lang/String;)J

    move-result-wide v0

    const-wide/16 v2, -0x1

    cmp-long v4, v0, v2

    if-lez v4, :cond_0

    .line 1277
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-direct {p0, p2, p3}, Ling/galgaev/quran/common/PlayQuran_Zubri;->make_adress(II)Ljava/lang/String;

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

    .line 1507
    :goto_0
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->kolAyatov:I

    if-ge p1, v0, :cond_1

    .line 1511
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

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

.method private firstPrefLoad()V
    .locals 0

    .line 236
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPrefLoad()V

    .line 237
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->initPlayerPanel()V

    .line 238
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setZubriModeSequence()V

    .line 239
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->killMainServicePlayer()V

    .line 241
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->alterNativePlayerInit()V

    return-void
.end method

.method private getCurrentPlayerPosition()I
    .locals 1

    .line 708
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerPositionMs()I

    move-result v0

    return v0
.end method

.method private getDuration()I
    .locals 1

    .line 712
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerDurationMs()I

    move-result v0

    return v0
.end method

.method private getOneZakladkaNums(I)[I
    .locals 4

    .line 395
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->groupsList:Ljava/util/ArrayList;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->pageZakladNum:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Group;

    .line 397
    invoke-virtual {v0}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object v0

    .line 399
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x1

    sub-int/2addr p1, v2

    const/4 v3, 0x2

    if-le v1, p1, :cond_0

    .line 400
    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Child;

    .line 402
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Child;->getSuraNum()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posSura:I

    new-array v0, v3, [I

    const/4 v1, 0x0

    .line 403
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Child;->getSuraNum()I

    move-result v3

    aput v3, v0, v1

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Child;->getAyaNum()I

    move-result p1

    aput p1, v0, v2

    return-object v0

    :cond_0
    new-array p1, v3, [I

    .line 408
    fill-array-data p1, :array_0

    return-object p1

    nop

    :array_0
    .array-data 4
        -0x1
        -0x1
    .end array-data
.end method

.method private getWords(I)[Ljava/lang/String;
    .locals 3

    .line 1195
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->res:Landroid/content/res/Resources;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->resNameRoot:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posSura:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "array"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 1198
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->res:Landroid/content/res/Resources;

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getWordsTimesOneSuraFromDB()V
    .locals 3

    .line 1207
    new-instance v0, Ling/galgaev/quran/database/DB_Local_Timings;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-direct {v0, v1}, Ling/galgaev/quran/database/DB_Local_Timings;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->db:Ling/galgaev/quran/database/DB_Local_Timings;

    .line 1208
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->db:Ling/galgaev/quran/database/DB_Local_Timings;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Local_Timings;->checkAndOpen()V

    .line 1213
    :try_start_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->db:Ling/galgaev/quran/database/DB_Local_Timings;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posSura:I

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->indx_Cthec:I

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/database/DB_Local_Timings;->getTimingArray(II)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->timingMap:Ljava/util/Map;
    :try_end_0
    .catch Ljava/lang/IllegalStateException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1217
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

.method private initPlayerPanel()V
    .locals 3

    .line 1665
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "SecondMPanel"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1667
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setSecondPlayer()V

    goto :goto_0

    .line 1669
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setFirstPlayer()V

    :goto_0
    return-void
.end method

.method private isWordsChtec(I)Z
    .locals 5

    .line 947
    sget-object v0, Ling/galgaev/quran/activity/AudioDlg_Activity;->CHTECI_WORDS_INDX:[I

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_0
    if-ge v3, v1, :cond_1

    aget v4, v0, v3

    if-ne v4, p1, :cond_0

    const/4 p1, 0x1

    return p1

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method private killMainServicePlayer()V
    .locals 2

    .line 284
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    if-eqz v0, :cond_0

    const-string v0, "myLogs"

    const-string v1, "MAIN playerSD_Quran!=null"

    .line 285
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 286
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Quran:Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-virtual {v0}, Ling/galgaev/quran/service/Quran_Audio_Service;->killPlayer()V

    :cond_0
    return-void
.end method

.method private killTimer()V
    .locals 2

    .line 2107
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->firsTimer:Ljava/util/Timer;

    if-eqz v0, :cond_0

    .line 2109
    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    .line 2110
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->firsTimer:Ljava/util/Timer;

    invoke-virtual {v0}, Ljava/util/Timer;->purge()I

    const/4 v0, 0x0

    .line 2111
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->firsTimer:Ljava/util/Timer;

    const-string v0, "myLogs"

    const-string v1, "\u0422\u0430\u0439\u043c\u0435\u0440 \u0435\u0441\u0442\u044c - \u043e\u0431\u043d\u0443\u043b\u044f\u0435\u043c"

    .line 2112
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private logicNextPlay()V
    .locals 2

    .line 1417
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    if-nez v0, :cond_0

    .line 1418
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    .line 1420
    :cond_0
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->playLOGIC(I)V

    .line 1422
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "logicNextPlay posAya: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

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

    .line 2263
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_2
    if-gt p1, v2, :cond_3

    .line 2265
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_3
    if-le p1, v4, :cond_4

    .line 2267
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

    .line 2270
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_7
    if-le p2, v4, :cond_8

    .line 2272
    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v7

    goto :goto_5

    :cond_8
    if-gt p2, v2, :cond_9

    .line 2274
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 2277
    :cond_9
    :goto_5
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chtecKorana_adr:Ljava/lang/String;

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

    .line 929
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStopNextWordPotok:Z

    .line 930
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->playerPause()V

    return-void
.end method

.method private mediaPlayer_Start()V
    .locals 2

    const-string v0, "thread"

    const-string v1, "mediaPlayer_Start"

    .line 909
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 911
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->audioThread:Ljava/lang/Thread;

    if-eqz v0, :cond_0

    .line 912
    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    .line 914
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->playerStart()V

    .line 915
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->startThreadEverywordEnd()V

    return-void
.end method

.method private obnulitVseCounterArray()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1641
    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1643
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v2

    if-lez v2, :cond_0

    .line 1646
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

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

.method private obnulitVseRecycleCounterArray()V
    .locals 3

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1653
    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranRecycleCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    .line 1655
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranRecycleCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v2

    if-lez v2, :cond_0

    .line 1658
    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranRecycleCounterArray:Ljava/util/ArrayList;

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

    .line 1531
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-nez v0, :cond_0

    .line 1532
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->stopAction()V

    return-void

    .line 1537
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-lez v0, :cond_1

    const/4 v3, 0x1

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    :goto_0
    const v4, 0x1869f

    if-ge v0, v4, :cond_2

    goto :goto_1

    :cond_2
    const/4 v1, 0x0

    :goto_1
    and-int/2addr v1, v3

    if-eqz v1, :cond_3

    .line 1541
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Counter_Obj;

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    :cond_3
    if-ge v0, v4, :cond_4

    .line 1546
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->changeVisualCounter(I)V

    .line 1550
    :cond_4
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->removeColorListItem(I)V

    return-void
.end method

.method private playLOGIC(I)V
    .locals 6

    add-int/lit8 v0, p1, -0x1

    .line 1431
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "playLOGIC index "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1434
    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->kolAyatov:I

    const/4 v3, 0x0

    if-ge v0, v1, :cond_0

    .line 1435
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 1439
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

    .line 1443
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posSura:I

    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->playAYA(II)V

    goto :goto_2

    .line 1446
    :cond_1
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    const/4 v1, 0x2

    if-ne p1, v1, :cond_2

    .line 1447
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->stateStop()V

    goto :goto_2

    :cond_2
    if-eq p1, v1, :cond_7

    .line 1457
    :goto_1
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->kolAyatov:I

    if-ge v0, p1, :cond_7

    const/4 p1, 0x1

    add-int/2addr v3, p1

    .line 1461
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v1

    if-lez v1, :cond_3

    .line 1465
    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posSura:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->playAYA(II)V

    goto :goto_2

    .line 1470
    :cond_3
    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->kolAyatov:I

    if-ne v3, v1, :cond_5

    const-string v0, "playLOGIC \u043f\u0440\u043e\u0448\u0435\u043b \u0432\u0441\u0451 - \u0421\u0442\u043e\u043f \u0446\u0438\u043a\u043b"

    .line 1471
    invoke-static {v2, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1474
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    if-ne v0, p1, :cond_4

    .line 1475
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->restoreCounterList()V

    .line 1476
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri$12;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$12;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    goto :goto_2

    .line 1483
    :cond_4
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->stateStop()V

    goto :goto_2

    :cond_5
    add-int/lit8 v1, v1, -0x1

    if-ne v0, v1, :cond_6

    .line 1492
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->playLOGIC(I)V

    goto :goto_2

    :cond_6
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_7
    :goto_2
    return-void
.end method

.method private playerPause()V
    .locals 0

    .line 939
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerPlayPause()V

    return-void
.end method

.method private playerStart()V
    .locals 0

    .line 935
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerPlayPause()V

    return-void
.end method

.method private native pwrPlayerCleanup()V
.end method

.method private native pwrPlayerDurationMs()I
.end method

.method private native pwrPlayerIsPlaying()Z
.end method

.method private native pwrPlayerOnBackground()V
.end method

.method private native pwrPlayerOnForeground()V
.end method

.method private native pwrPlayerOpen(Ljava/lang/String;)V
.end method

.method private native pwrPlayerOpenOffline(Ljava/lang/String;F)V
.end method

.method private native pwrPlayerPause()V
.end method

.method private native pwrPlayerPlayPause()V
.end method

.method private native pwrPlayerPositionMs()I
.end method

.method private native pwrPlayerPositionPercent()F
.end method

.method private native pwrPlayerSeek(F)V
.end method

.method private native pwrPlayerSetPosition(DZZ)V
.end method

.method private native pwrPlayerSetTempFolder(Ljava/lang/String;)V
.end method

.method private native pwrPlayerStartAudio(II)V
.end method

.method private native pwrPlayerUpdateStatus()V
.end method

.method private refreshAllCountersUI()V
    .locals 1

    .line 1632
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->refreshAllCountersUI()V

    return-void
.end method

.method private removeColorListItem(I)V
    .locals 2

    .line 1605
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isEveryWord:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->words:[Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 1606
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->wordsMushafVer:I

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    :cond_0
    add-int/lit8 v0, p1, 0x1

    .line 1607
    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->getWords(I)[Ljava/lang/String;

    move-result-object v0

    const/4 v1, -0x1

    invoke-virtual {p0, v0, p1, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->collectAyaSpaned([Ljava/lang/String;II)Landroid/text/SpannableStringBuilder;

    move-result-object v0

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 1610
    :goto_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v1, p1, v0}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->removeColorListItem(ILandroid/text/SpannableStringBuilder;)V

    return-void
.end method

.method private resetAllListUI()V
    .locals 2

    .line 2017
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$25;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$25;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private resetModeBottoms()V
    .locals 2

    .line 2185
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btMode_Sequence:Landroid/widget/ImageView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 2186
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btMode_Cycle:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    .line 2187
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btMode_Toch:Landroid/widget/ImageView;

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    return-void
.end method

.method private resetZubriValues()V
    .locals 1

    .line 2194
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->restoredNow:Z

    if-nez v0, :cond_0

    .line 2195
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->stopAction()V

    :cond_0
    return-void
.end method

.method private restoreBottoms(I)V
    .locals 4

    .line 1989
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mHandler:Landroid/os/Handler;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$23;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri$23;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;I)V

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private restoreCounterList()V
    .locals 3

    .line 257
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    .line 259
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranRecycleCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Counter_Obj;

    .line 260
    new-instance v2, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-direct {v2}, Ling/galgaev/quran/objects/Counter_Obj;-><init>()V

    .line 261
    invoke-virtual {v1}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v1

    invoke-virtual {v2, v1}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    .line 262
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 267
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->allZakladkiPagesRepeat:Ljava/util/List;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->pageZakladNum:I

    invoke-interface {v0, v1}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 269
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->allZakladkiPagesRepeat:Ljava/util/List;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->pageZakladNum:I

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-interface {v0, v1, v2}, Ljava/util/List;->add(ILjava/lang/Object;)V

    .line 271
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$1;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private scrolLV(I)V
    .locals 1

    .line 1636
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0, p1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->scrolLV(I)V

    return-void
.end method

.method private seekBarReset()V
    .locals 2

    .line 729
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaIsVisible:Z

    if-eqz v0, :cond_0

    .line 732
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$7;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$7;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method private seekBarStart()V
    .locals 4

    .line 718
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaIsVisible:Z

    if-eqz v0, :cond_0

    .line 720
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->start_SeekBarThread:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 722
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mHandler:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->move_SeekBarThread:Ljava/lang/Runnable;

    const-wide/16 v2, 0x12c

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_0
    return-void
.end method

.method private setGreyBackAllListItems()V
    .locals 1

    .line 1621
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->setGreyBackAllListItems()V

    return-void
.end method

.method private setModeIconBack()V
    .locals 2

    .line 2200
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    if-nez v0, :cond_0

    .line 2201
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btMode_Sequence:Landroid/widget/ImageView;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btModeBackResID:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_0

    :cond_0
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1

    .line 2203
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btMode_Cycle:Landroid/widget/ImageView;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btModeBackResID:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    goto :goto_0

    :cond_1
    const/4 v1, 0x2

    if-ne v0, v1, :cond_2

    .line 2205
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btMode_Toch:Landroid/widget/ImageView;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->btModeBackResID:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setBackgroundResource(I)V

    :cond_2
    :goto_0
    return-void
.end method

.method private setPanelFull()V
    .locals 2

    .line 542
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaIsVisible:Z

    if-eqz v0, :cond_0

    .line 543
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaAya:Landroid/widget/SeekBar;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 545
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;->setPanelFull()V

    return-void
.end method

.method private setPanelHidden()V
    .locals 1

    .line 557
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;->setPanelHidden()V

    return-void
.end method

.method private setPanelNormal()V
    .locals 2

    .line 549
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaIsVisible:Z

    if-eqz v0, :cond_0

    .line 550
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaAya:Landroid/widget/SeekBar;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SeekBar;->setVisibility(I)V

    .line 552
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;->setPanelNormal()V

    .line 553
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;->hideCustAppBar()V

    return-void
.end method

.method private setZubriModeCycle()V
    .locals 2

    .line 2153
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->resetModeBottoms()V

    const-string v0, "myLogs"

    const-string v1, "setZubriModeCycle \u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418 \u041f\u041b\u0415\u0415\u0420\u0410"

    .line 2154
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 2155
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    .line 2156
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->spinQuantity:Landroid/widget/Spinner;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 2157
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->resetZubriValues()V

    .line 2159
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setModeIconBack()V

    return-void
.end method

.method private setZubriModeSequence()V
    .locals 2

    .line 2164
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->resetModeBottoms()V

    const-string v0, "myLogs"

    const-string v1, "setZubriModeSequence \u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418 \u041f\u041b\u0415\u0415\u0420\u0410"

    .line 2165
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 2166
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    .line 2168
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->spinQuantity:Landroid/widget/Spinner;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 2170
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setModeIconBack()V

    return-void
.end method

.method private setZubriModeToch()V
    .locals 2

    .line 2174
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->resetModeBottoms()V

    const-string v0, "myLogs"

    const-string v1, "setZubriModeToch \u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418 \u041f\u041b\u0415\u0415\u0420\u0410"

    .line 2175
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x2

    .line 2176
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    .line 2177
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->spinQuantity:Landroid/widget/Spinner;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setSelection(I)V

    .line 2178
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->resetZubriValues()V

    .line 2180
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setModeIconBack()V

    return-void
.end method

.method private showSelectRange()V
    .locals 1

    .line 561
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;->showDialogRange()V

    return-void
.end method

.method private showToast(Ljava/lang/String;)V
    .locals 2

    .line 2212
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$30;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri$30;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private startThreadEverywordEnd()V
    .locals 2

    const-string v0, "thread"

    const-string v1, "startThreadEverywordEnd"

    .line 954
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 956
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isEveryWord:Z

    if-eqz v0, :cond_1

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->indx_Cthec:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->isWordsChtec(I)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 959
    :cond_0
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->currentWordPositionMP:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->audioThread:Ljava/lang/Thread;

    const/4 v0, 0x0

    .line 960
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStopNextWordPotok:Z

    .line 962
    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    invoke-direct {p0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->getWords(I)[Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->words:[Ljava/lang/String;

    .line 963
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->inxWord:I

    .line 964
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->audioThread:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    :cond_1
    :goto_0
    return-void
.end method

.method private statePause()V
    .locals 2

    .line 2065
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$28;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$28;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const-string v0, "myLogs"

    const-string v1, "Bottom state: PLAY (icon Pause)"

    .line 2074
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private statePlay()V
    .locals 2

    .line 2051
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$27;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$27;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    const-string v0, "myLogs"

    const-string v1, "Bottom state: PLAY (icon Pause)"

    .line 2060
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private stopAction()V
    .locals 2

    const/4 v0, 0x1

    .line 1936
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStopNextWordPotok:Z

    .line 1937
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    const/4 v1, -0x1

    invoke-interface {v0, v1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->setPlayingAyaNow(I)V

    .line 1940
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->obnulitVseCounterArray()V

    .line 1941
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->obnulitVseRecycleCounterArray()V

    .line 1943
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->releaseMP()V

    .line 1944
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->stateStop()V

    .line 1946
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " stopAction "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1947
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->resetAllListUI()V

    return-void
.end method

.method private uvelichitCounter(I)V
    .locals 5

    .line 1557
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v0

    const v1, 0x1869f

    const/4 v2, 0x0

    if-ge v0, v1, :cond_3

    .line 1561
    iget v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->counterQuantity:I

    add-int/2addr v0, v3

    const/4 v3, 0x1

    if-ge v0, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/16 v4, 0x64

    if-le v0, v4, :cond_1

    const/4 v2, 0x1

    :cond_1
    and-int/2addr v1, v2

    if-eqz v1, :cond_2

    .line 1564
    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->counterQuantity:I

    goto :goto_1

    :cond_2
    move v2, v0

    .line 1569
    :cond_3
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v0, v2}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    .line 1571
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->changeVisualCounter(I)V

    return-void
.end method

.method private uvelichitRecycleCounter(I)V
    .locals 5

    .line 1578
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranRecycleCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v0

    const v1, 0x1869f

    const/4 v2, 0x0

    if-ge v0, v1, :cond_3

    .line 1582
    iget v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->counterQuantity:I

    add-int/2addr v0, v3

    const/4 v3, 0x1

    if-ge v0, v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    const/16 v4, 0x64

    if-le v0, v4, :cond_1

    const/4 v2, 0x1

    :cond_1
    and-int/2addr v1, v2

    if-eqz v1, :cond_2

    .line 1585
    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->counterQuantity:I

    goto :goto_1

    :cond_2
    move v2, v0

    .line 1590
    :cond_3
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranRecycleCounterArray:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {p1, v2}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    return-void
.end method


# virtual methods
.method ayaMakeUri(II)Landroid/net/Uri;
    .locals 2

    .line 2250
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v1, Ling/galgaev/quran/common/PlayQuran_Zubri;->vaiQURANdir:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->make_adress(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 2251
    new-instance p2, Ljava/io/File;

    invoke-direct {p2, p1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 2252
    invoke-static {p2}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object p1

    return-object p1
.end method

.method public collectAyaSpaned([Ljava/lang/String;II)Landroid/text/SpannableStringBuilder;
    .locals 11

    .line 1091
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v8, 0x0

    .line 1093
    :goto_0
    array-length v2, p1

    if-ge v8, v2, :cond_3

    const/4 v2, 0x0

    .line 1096
    iget v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->wordsMushafVer:I

    const/4 v4, 0x2

    if-eq v3, v4, :cond_0

    const/4 v4, 0x1

    if-ne v3, v4, :cond_1

    .line 1097
    :cond_0
    new-instance v2, Landroid/text/SpannableString;

    aget-object v3, p1, v8

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-direct {v2, v3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    :cond_1
    move-object v9, v2

    if-ne v8, p3, :cond_2

    .line 1102
    new-instance v2, Landroid/text/style/ForegroundColorSpan;

    const v3, -0xffff01

    invoke-direct {v2, v3}, Landroid/text/style/ForegroundColorSpan;-><init>(I)V

    invoke-virtual {v9}, Landroid/text/SpannableString;->length()I

    move-result v3

    const/16 v4, 0x21

    invoke-virtual {v9, v2, v1, v3, v4}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_1

    .line 1105
    :cond_2
    new-instance v10, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;

    iget v6, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->colorArabic:I

    const/4 v7, 0x0

    move-object v2, v10

    move-object v3, p0

    move v4, p2

    move v5, v8

    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/common/PlayQuran_Zubri$VaiSpan;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;IIIZ)V

    invoke-virtual {v9}, Landroid/text/SpannableString;->length()I

    move-result v2

    const/high16 v3, 0xff0000

    invoke-virtual {v9, v10, v1, v2, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 1108
    :goto_1
    invoke-virtual {v0, v9}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const-string v2, "    "

    .line 1109
    invoke-virtual {v0, v2}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    :cond_3
    return-object v0
.end method

.method public destroyPlayer()V
    .locals 3

    .line 2083
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->statePause()V

    const/4 v0, 0x1

    .line 2086
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStopNextWordPotok:Z

    .line 2090
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->obnulitVseCounterArray()V

    .line 2092
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mHandler:Landroid/os/Handler;

    iget-object v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mRunCheckStatus:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 2094
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerCleanup()V

    .line 2097
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStoppedCheckStatus:Z

    .line 2098
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->killTimer()V

    .line 2102
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "slowdownTempo"

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public getWordTime()I
    .locals 6

    const-string v0, "_"

    .line 1224
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->words:[Ljava/lang/String;

    array-length v1, v1

    iget v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->inxWord:I

    const/4 v3, -0x1

    const/4 v4, 0x1

    if-ne v1, v2, :cond_0

    .line 1225
    iput-boolean v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStopNextWordPotok:Z

    const/4 v0, 0x0

    .line 1226
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->inxWord:I

    return v3

    .line 1236
    :cond_0
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->timingMap:Ljava/util/Map;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posSura:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    invoke-virtual {v2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->inxWord:I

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

    .line 1117
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prIsPlaying:Z

    return v0
.end method

.method public karetkaVisible_ON_OFF()V
    .locals 2

    .line 2350
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaAya:Landroid/widget/SeekBar;

    iget-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaIsVisible:Z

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
    .locals 3

    .line 462
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posSura:I

    .line 463
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "listItemClicked: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 466
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_0

    .line 467
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->uvelichitCounter(I)V

    .line 468
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    const/4 v2, 0x1

    if-ne v0, v2, :cond_0

    .line 469
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->uvelichitRecycleCounter(I)V

    .line 476
    :cond_0
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    if-ne v0, v1, :cond_5

    add-int/lit8 v0, p2, 0x1

    .line 477
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    .line 481
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->numInListLAST:I

    if-eq v0, p2, :cond_1

    .line 483
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->obnulitVseCounterArray()V

    .line 486
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->refreshAllCountersUI()V

    .line 487
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->stopAction()V

    .line 488
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->uvelichitCounter(I)V

    .line 489
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->playAYA(II)V

    .line 490
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setPanelNormal()V

    goto :goto_0

    .line 495
    :cond_1
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerSTATE:I

    if-eq v0, v1, :cond_3

    .line 497
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerIsPlaying()Z

    move-result p1

    if-eqz p1, :cond_2

    .line 498
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->mediaPlayer_Pause()V

    .line 499
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->statePause()V

    goto :goto_0

    .line 503
    :cond_2
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerIsPlaying()Z

    move-result p1

    if-nez p1, :cond_4

    .line 506
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->mediaPlayer_Start()V

    .line 507
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->statePlay()V

    .line 508
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->seekBarStart()V

    goto :goto_0

    .line 513
    :cond_3
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setGreyBackAllListItems()V

    .line 515
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->uvelichitCounter(I)V

    .line 516
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->playAYA(II)V

    .line 518
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->setPanelNormal()V

    .line 521
    :cond_4
    :goto_0
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->numInListLAST:I

    :cond_5
    return-void
.end method

.method public listItemLongClicked(II)V
    .locals 2

    .line 527
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Counter_Obj;

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    .line 529
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    const/4 v1, 0x1

    if-ne p1, v1, :cond_0

    .line 530
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranRecycleCounterArray:Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {p1, v0}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    .line 532
    :cond_0
    invoke-direct {p0, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->changeVisualCounter(I)V

    .line 535
    invoke-direct {p0, v1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->findNextCounter(I)I

    move-result p1

    const/4 p2, -0x1

    if-ne p1, p2, :cond_1

    const-string p1, "myLogs"

    const-string p2, "---findNextCounter: "

    .line 536
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 537
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->stopAction()V

    :cond_1
    return-void
.end method

.method loadingPanelInit(Ljava/lang/String;)V
    .locals 2

    .line 1389
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$11;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri$11;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onCancelled()V
    .locals 2

    .line 1380
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->loading_panel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    return-void
.end method

.method public onDowloadComplite(Ljava/lang/Integer;)V
    .locals 6

    .line 1333
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->loading_panel:Landroid/widget/LinearLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const/4 v0, 0x0

    .line 1334
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->predvaritDownloadPotok:Ling/galgaev/quran/download/DownloadInetFile;

    .line 1341
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v1, 0xc8

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    const/16 v5, 0xce

    if-ne v4, v5, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    or-int/2addr v0, v4

    if-eqz v0, :cond_3

    .line 1344
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerSTATE:I

    if-eq p1, v3, :cond_8

    .line 1347
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0417\u0430\u043f\u0443\u0441\u0442\u0438\u0442\u044c \u0441\u043a\u0430\u0447\u0435\u043d\u043d\u044b\u0439 \u0444\u0430\u0439\u043b: \u0441\u0443\u0440\u0430 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posSura:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " \u0430\u044f\u0442 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1348
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerMODE:I

    if-nez p1, :cond_2

    .line 1351
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posSura:I

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->playAYA(II)V

    goto :goto_4

    .line 1353
    :cond_2
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posSura:I

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->playAYA(II)V

    goto :goto_4

    .line 1356
    :cond_3
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    const/16 v4, 0x194

    if-ne v0, v4, :cond_4

    const-string p1, "\u0422\u0430\u043a\u043e\u0433\u043e \u0410\u044f\u0442\u0430(\u0434\u0430\u043d\u043d\u043e\u0433\u043e \u0447\u0442\u0435\u0446\u0430) \u043d\u0435\u0442 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435"

    .line 1357
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->showToast(Ljava/lang/String;)V

    goto :goto_4

    .line 1361
    :cond_4
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v0

    if-eq v0, v4, :cond_5

    const/4 v0, 0x1

    goto :goto_2

    :cond_5
    const/4 v0, 0x0

    :goto_2
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-eq v4, v1, :cond_6

    const/4 v1, 0x1

    goto :goto_3

    :cond_6
    const/4 v1, 0x0

    :goto_3
    and-int/2addr v0, v1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    if-eq v1, v5, :cond_7

    const/4 v2, 0x1

    :cond_7
    and-int/2addr v0, v2

    if-eqz v0, :cond_8

    .line 1362
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041e\u0448\u0438\u0431\u043a\u0430 \u0441\u043e\u0435\u0434\u0438\u043d\u0435\u043d\u0438\u044f - "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->showToast(Ljava/lang/String;)V

    :cond_8
    :goto_4
    return-void
.end method

.method public varargs onProgress([Ljava/lang/Long;)V
    .locals 3

    .line 1370
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->myProgressBar:Landroid/widget/ProgressBar;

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

    .line 1375
    invoke-virtual {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->loadingPanelInit(Ljava/lang/String;)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 647
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerIsPlaying()Z

    move-result p1

    if-eqz p1, :cond_0

    .line 649
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->move_SeekBarThread:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_0
    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 5

    const/4 v0, 0x1

    .line 658
    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStopNextWordPotok:Z

    .line 661
    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerSTATE:I

    const/4 v2, 0x0

    if-ne v1, v0, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    iget v3, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerSTATE:I

    const/4 v4, 0x3

    if-ne v3, v4, :cond_1

    goto :goto_1

    :cond_1
    const/4 v0, 0x0

    :goto_1
    or-int/2addr v0, v1

    if-eqz v0, :cond_3

    .line 664
    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    int-to-double v0, p1

    invoke-direct {p0, v0, v1, v2, v2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerSetPosition(DZZ)V

    .line 666
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerSTATE:I

    if-ne p1, v4, :cond_2

    .line 667
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->mediaPlayer_Start()V

    goto :goto_2

    .line 669
    :cond_2
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->everywordTreah_Start()V

    .line 671
    :goto_2
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->move_SeekBarThread:Ljava/lang/Runnable;

    const-wide/16 v1, 0x64

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 672
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->statePlay()V

    :cond_3
    return-void
.end method

.method protected playAYA(II)V
    .locals 1

    const/4 v0, 0x4

    .line 751
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerSTATE:I

    .line 752
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->playAYA_superPWR(II)V

    return-void
.end method

.method protected playAYA_superPWR(II)V
    .locals 7

    .line 758
    iput p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    .line 761
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isZakladkiPlay:Z

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_0

    .line 762
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->getOneZakladkaNums(I)[I

    move-result-object p1

    .line 763
    aget p2, p1, v1

    .line 764
    aget p1, p1, v2

    move v6, p2

    move p2, p1

    move p1, v6

    .line 767
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "playAYA - "

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->ayaMakeUri(II)Landroid/net/Uri;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v3, "myLogs"

    invoke-static {v3, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 773
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->downloadAnd_PlayAYA(II)Z

    move-result v0

    if-eqz v0, :cond_1

    return-void

    .line 780
    :cond_1
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isOfflineDecode:Z

    if-eqz v0, :cond_2

    const/high16 v0, 0x3f800000    # 1.0f

    .line 781
    invoke-static {v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerSetTempo(F)V

    .line 782
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->ayaMakeUri(II)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prSlowdownTempo:F

    invoke-direct {p0, v0, v4}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerOpenOffline(Ljava/lang/String;F)V

    goto :goto_0

    .line 784
    :cond_2
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->ayaMakeUri(II)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerOpen(Ljava/lang/String;)V

    .line 785
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prSlowdownTempo:F

    invoke-static {v0}, Ling/galgaev/quran/dialog/DialogSoundPWRFX;->pwrPlayerSetTempo(F)V

    .line 790
    :goto_0
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerPlayPause()V

    .line 792
    iput-boolean v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStopNextWordPotok:Z

    .line 796
    iput v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mPlayerSTATE:I

    .line 798
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isZakladkiPlay:Z

    if-eqz v0, :cond_3

    .line 799
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->seekBarStart()V

    .line 800
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->statePlay()V

    .line 804
    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->indx_Cthec:I

    invoke-direct {p0, v4}, Ling/galgaev/quran/common/PlayQuran_Zubri;->isWordsChtec(I)Z

    move-result v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v4, " <<<<<<<<<<<<<<<<<<< \u0418\u043d\u0434\u0435\u043a\u0441 \u0447\u0442\u0435\u0446\u0430 "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->indx_Cthec:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 805
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStarDynamChtech:Z

    if-eqz v0, :cond_4

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->indx_Cthec:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->isWordsChtec(I)Z

    move-result v0

    if-eqz v0, :cond_4

    const-string v0, " <<<<<<<<<<<<<<<<<<< \u041e\u0431\u043d\u043e\u0432\u043b\u044f\u0435\u043c \u0431\u0430\u0437\u0443 \u0442\u0430\u0439\u043c\u0438\u043d\u0433\u0430 \u0441\u043b\u043e\u0432"

    .line 806
    invoke-static {v3, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 807
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->getWordsTimesOneSuraFromDB()V

    .line 809
    :cond_4
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->startThreadEverywordEnd()V

    .line 813
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v4, Ling/galgaev/quran/common/PlayQuran_Zubri$8;

    invoke-direct {v4, p0, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri$8;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;I)V

    invoke-virtual {v0, v4}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    .line 844
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isAndroidSelectChtec:Z

    if-eqz v0, :cond_5

    .line 846
    iput-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isEveryWord:Z

    .line 847
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 848
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chteci_random:[Ljava/lang/String;

    array-length v4, v4

    invoke-virtual {v0, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v0

    .line 849
    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chteci_random:[Ljava/lang/String;

    aget-object v4, v4, v0

    iput-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chtecKorana_adr:Ljava/lang/String;

    .line 850
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "???Random "

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chtecKorana_adr:Ljava/lang/String;

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 854
    :cond_5
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStarDynamChtech:Z

    if-eqz v0, :cond_6

    .line 855
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->stars_chteci:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-le v0, v2, :cond_6

    .line 859
    new-instance v4, Ljava/util/Random;

    invoke-direct {v4}, Ljava/util/Random;-><init>()V

    .line 860
    invoke-virtual {v4, v0}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    .line 863
    iget-object v5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->stars_chteci:Ljava/util/Set;

    new-array v0, v0, [Ljava/lang/String;

    invoke-interface {v5, v0}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    .line 864
    aget-object v0, v0, v4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->indx_Cthec:I

    .line 865
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chteci_values:[Ljava/lang/String;

    iget v5, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->indx_Cthec:I

    aget-object v0, v0, v5

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chtecKorana_adr:Ljava/lang/String;

    .line 866
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, "??? isStarDynamChtech "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chtecKorana_adr:Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_6
    const/4 v0, 0x0

    .line 872
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->predvaritDownloadPotok:Ling/galgaev/quran/download/DownloadInetFile;

    .line 878
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    add-int/2addr v0, v2

    invoke-direct {p0, v0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->findNextCounter(I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->nextAya:I

    .line 881
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " ---DO nextAya--- = "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->nextAya:I

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 882
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isZakladkiPlay:Z

    if-eqz v0, :cond_a

    .line 883
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->nextAya:I

    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->kolAyatov:I

    if-gt v0, v4, :cond_7

    const/4 v0, 0x1

    goto :goto_1

    :cond_7
    const/4 v0, 0x0

    :goto_1
    iget v4, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->nextAya:I

    if-lez v4, :cond_8

    const/4 v4, 0x1

    goto :goto_2

    :cond_8
    const/4 v4, 0x0

    :goto_2
    and-int/2addr v0, v4

    if-eqz v0, :cond_9

    .line 884
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->nextAya:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->getOneZakladkaNums(I)[I

    move-result-object p1

    .line 885
    aget v0, p1, v1

    .line 886
    aget p1, p1, v2

    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->nextAya:I

    move p1, v0

    goto :goto_3

    :cond_9
    const/4 v0, -0x1

    .line 887
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->nextAya:I

    .line 890
    :cond_a
    :goto_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, " ---POSLE nextAya--- = "

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->nextAya:I

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 894
    iget p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->nextAya:I

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->kolAyatov:I

    if-gt p2, v0, :cond_b

    const/4 p2, 0x1

    goto :goto_4

    :cond_b
    const/4 p2, 0x0

    :goto_4
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->nextAya:I

    if-lez v0, :cond_c

    const/4 v1, 0x1

    :cond_c
    and-int/2addr p2, v1

    if-eqz p2, :cond_d

    .line 897
    iget p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->nextAya:I

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->fileExist(II)Z

    move-result p2

    if-nez p2, :cond_d

    .line 898
    iget p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->nextAya:I

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Zubri;->AyaDownloading(II)Ling/galgaev/quran/download/DownloadInetFile;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->predvaritDownloadPotok:Ling/galgaev/quran/download/DownloadInetFile;

    :cond_d
    return-void
.end method

.method public playOneWord(III)V
    .locals 0

    return-void
.end method

.method public releaseMP()V
    .locals 0

    .line 2079
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->pwrPlayerPause()V

    return-void
.end method

.method public restoreStatePlayQuran(Landroid/content/Context;Ling/galgaev/quran/intrface/PlayerSyncUiFace;)V
    .locals 3

    .line 1958
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    .line 1960
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->allZakladkiPagesRepeat:Ljava/util/List;

    invoke-interface {p2, p1}, Ling/galgaev/quran/intrface/PlayerSyncUiFace;->restoreCounter(Ljava/util/List;)V

    .line 1962
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    move-object p2, p1

    check-cast p2, Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->adapter:Ling/galgaev/quran/intrface/PlayerSyncUiFace;

    .line 1963
    check-cast p1, Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->zzFace:Ling/galgaev/quran/intrface/PlayerZubriPanelFace;

    const/4 p1, 0x1

    .line 1966
    iput-boolean p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->restoredNow:Z

    .line 1971
    iget p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->counterQuantity:I

    .line 1972
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->initPlayerPanel()V

    .line 1975
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->isPlayingNow()Z

    move-result p2

    if-eqz p2, :cond_0

    .line 1976
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->statePlay()V

    .line 1977
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->seekBarStart()V

    .line 1979
    iget-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->mHandler:Landroid/os/Handler;

    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->postSetGreyThread:Ljava/lang/Runnable;

    const-wide/16 v1, 0xc8

    invoke-virtual {p2, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 1981
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->stateStop()V

    .line 1983
    :goto_0
    invoke-direct {p0, p1}, Ling/galgaev/quran/common/PlayQuran_Zubri;->restoreBottoms(I)V

    return-void
.end method

.method public sPrefLoad()V
    .locals 5

    const-string v0, "myLogs"

    const-string v1, "\u041e\u0411\u041d\u041e\u0412\u0418\u041b \u041d\u0410\u0421\u0422\u0420\u041e\u0419\u041a\u0418 \u041f\u041b\u0415\u0415\u0420\u0410"

    .line 2300
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2301
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "WordsTajweedChb"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2302
    sget-object v0, Ling/galgaev/quran/common/PlayQuran_Zubri;->RES_WORDS_TJVD:Ljava/lang/String;

    goto :goto_0

    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->RES_WORDS:Ljava/lang/String;

    :goto_0
    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->resNameRoot:Ljava/lang/String;

    .line 2303
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "SelectedChtecInterval"

    const-string v3, "Alafasy_128kbps"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chtecKorana_adr:Ljava/lang/String;

    .line 2304
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    const/16 v2, 0x11

    const-string v3, "Indx_Chtec_Interval"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->indx_Cthec:I

    .line 2305
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "karetkaAyaTime"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->karetkaIsVisible:Z

    .line 2306
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    const-string v3, "offlineDecode"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isOfflineDecode:Z

    .line 2307
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "ChtecaNeMenyali"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->chtecaNeMenyali:Z

    .line 2308
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Dynamic_chtec"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isAndroidSelectChtec:Z

    .line 2309
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "Sledovat_chtec"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->iSledovatZaChtec:Z

    .line 2311
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    const v3, -0xcdcdce

    const-string v4, "colorFont_arab"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->colorArabic:I

    .line 2317
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v4, "stars_interval"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->stars_chteci:Ljava/util/Set;

    .line 2318
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "StarDynamChtec"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isStarDynamChtech:Z

    .line 2321
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v4, "Choose_Quran_text"

    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 2323
    iput-boolean v2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isEveryWord:Z

    .line 2325
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_3

    .line 2326
    iput-boolean v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isEveryWord:Z

    .line 2327
    iput v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->wordsMushafVer:I

    .line 2331
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v0, 0x2

    .line 2332
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->wordsMushafVer:I

    goto :goto_1

    .line 2333
    :cond_1
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_2

    const/4 v0, 0x3

    .line 2334
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->wordsMushafVer:I

    .line 2337
    :cond_2
    :goto_1
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Razdelyat_slova_probelami"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isAddTab:Z

    .line 2338
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Clickable_Word"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isClickWord:Z

    .line 2340
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->getWordsTimesOneSuraFromDB()V

    :cond_3
    return-void
.end method

.method public setFirstPlayer()V
    .locals 1

    const v0, 0x7f0902b5

    .line 1695
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rSeek:I

    const v0, 0x7f0901e0

    .line 1696
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rPlayPause:I

    const v0, 0x7f0901eb

    .line 1697
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rStop:I

    const v0, 0x7f0901e4

    .line 1698
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rRange:I

    const v0, 0x7f0901d2

    .line 1699
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rSettings:I

    const v0, 0x7f090189

    .line 1700
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rMushaf:I

    const v0, 0x7f0901da

    .line 1701
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rSequence:I

    const v0, 0x7f0901d8

    .line 1702
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rCycle:I

    const v0, 0x7f0901dc

    .line 1703
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rToch:I

    const v0, 0x7f0902d6

    .line 1704
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rQuantity:I

    const v0, 0x7f0901ea

    .line 1705
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rFull:I

    const v0, 0x7f0901d6

    .line 1706
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rPanClose:I

    const v0, 0x7f0901e7

    .line 1707
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rRightPanel:I

    .line 1709
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->Bottoms()V

    return-void
.end method

.method public setNewCounterList(Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;)V"
        }
    .end annotation

    const/4 v0, 0x1

    .line 291
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    .line 292
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    return-void
.end method

.method public setNewGroupsZakladki(Ljava/util/ArrayList;Ljava/util/List;)V
    .locals 1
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

    .line 296
    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    .line 297
    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->groupsList:Ljava/util/ArrayList;

    .line 298
    iput-object p2, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->allZakladkiPagesRepeat:Ljava/util/List;

    return-void
.end method

.method public setNewValueTempo(F)V
    .locals 0

    .line 1125
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->prSlowdownTempo:F

    return-void
.end method

.method public setPagerPos(I)V
    .locals 1

    .line 304
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->pageZakladNum:I

    .line 305
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->groupsList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->kolAyatov:I

    .line 307
    iget-boolean v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->isZakladkiPlay:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 308
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posAya:I

    .line 309
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->allZakladkiPagesRepeat:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    iput-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    :cond_0
    return-void
.end method

.method public setRange(III)V
    .locals 1

    .line 566
    iput p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posSura:I

    .line 569
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->stopAction()V

    .line 572
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->obnulitVseCounterArray()V

    .line 574
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    if-ge p1, p3, :cond_0

    .line 576
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p3

    .line 578
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$4;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {p1, v0}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    :cond_0
    :goto_0
    if-gt p2, p3, :cond_1

    .line 590
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->quranCounterArray:Ljava/util/ArrayList;

    add-int/lit8 v0, p2, -0x1

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Counter_Obj;

    iget v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->counterQuantity:I

    invoke-virtual {p1, v0}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    .line 594
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->cloneCounterList()V

    .line 597
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->refreshAllCountersUI()V

    return-void
.end method

.method public setSecondPlayer()V
    .locals 1

    const v0, 0x7f0901ea

    .line 1676
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rFull:I

    const v0, 0x7f0901e1

    .line 1678
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rPlayPause:I

    const v0, 0x7f0901ec

    .line 1679
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rStop:I

    const v0, 0x7f0901e5

    .line 1680
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rRange:I

    const v0, 0x7f0901d3

    .line 1681
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rSettings:I

    const v0, 0x7f09018a

    .line 1682
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rMushaf:I

    const v0, 0x7f0901db

    .line 1683
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rSequence:I

    const v0, 0x7f0901d9

    .line 1684
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rCycle:I

    const v0, 0x7f0901dd

    .line 1685
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rToch:I

    const v0, 0x7f0902d7

    .line 1686
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rQuantity:I

    const v0, 0x7f0902b5

    .line 1688
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rSeek:I

    const v0, 0x7f0901d6

    .line 1689
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rPanClose:I

    const v0, 0x7f0901e7

    .line 1690
    iput v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->rRightPanel:I

    .line 1691
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->Bottoms()V

    return-void
.end method

.method public setStopPlayer()V
    .locals 0

    .line 1930
    invoke-direct {p0}, Ling/galgaev/quran/common/PlayQuran_Zubri;->stopAction()V

    return-void
.end method

.method startWordAct(II)V
    .locals 3

    .line 1167
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1168
    iget-object v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    const-class v2, Ling/galgaev/quran/activity/ShowOtherWords;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 1169
    iget v1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->posSura:I

    const-string v2, "nomerSuri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "nomerAya"

    .line 1170
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "nomerSlova"

    .line 1171
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1172
    iget-object p1, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    invoke-virtual {p1, v0}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public stateStop()V
    .locals 2

    .line 2031
    iget-object v0, p0, Ling/galgaev/quran/common/PlayQuran_Zubri;->ctx:Landroid/content/Context;

    check-cast v0, Landroid/app/Activity;

    new-instance v1, Ling/galgaev/quran/common/PlayQuran_Zubri$26;

    invoke-direct {v1, p0}, Ling/galgaev/quran/common/PlayQuran_Zubri$26;-><init>(Ling/galgaev/quran/common/PlayQuran_Zubri;)V

    invoke-virtual {v0, v1}, Landroid/app/Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method
