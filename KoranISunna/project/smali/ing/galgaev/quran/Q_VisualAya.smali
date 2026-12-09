.class public Ling/galgaev/quran/Q_VisualAya;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Q_VisualAya.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/Q_VisualAya$Content;
    }
.end annotation


# static fields
.field private static final AUDIO_RYAD_VOL:Ljava/lang/String; = "audio_back_vol"

.field static Arabic:[Ljava/lang/String; = null

.field static final BACK_SOUND_NOISE:[Ljava/lang/String;

.field static GlavniiText:[Ljava/lang/String; = null

.field static final LOG:Ljava/lang/String; = "myLogs"

.field static final PAC:Ljava/lang/String; = "ing.galgaev.quran"

.field public static final QURAN_VISUAL_PREF:Ljava/lang/String; = "pref_Quran_Visual"

.field private static final REQUEST_EXTERNAL_STORAGE_RESULT:I = 0x3

.field static RUS:[Ljava/lang/String;

.field public static final imenaFULL:[Ljava/lang/String;

.field public static final imenaSHORT:[Ljava/lang/String;


# instance fields
.field private BACK_AVI_URL:Ljava/lang/String;

.field private BACK_SOUND_URL:Ljava/lang/String;

.field private CHOOSE_FILE_REQUEST:I

.field final PREF_2LINES:Ljava/lang/String;

.field PreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

.field private RECORD_REQUEST:I

.field final TXT_BACK_NONE:Ljava/lang/String;

.field final TXT_BACK_SIMPLE_BLACK:Ljava/lang/String;

.field final TXT_BACK_STOKE:Ljava/lang/String;

.field final TXT_BACK_TRANSLUCENT:Ljava/lang/String;

.field TXT_BACK_massive:[Ljava/lang/String;

.field final VIDEO_FILE_iNET_KEY:Ljava/lang/String;

.field final VIDEO_FON_BLACK_SKY:Ljava/lang/String;

.field final VIDEO_FON_EARTH:Ljava/lang/String;

.field final VIDEO_FON_ICE:Ljava/lang/String;

.field final VIDEO_FON_LAVA:Ljava/lang/String;

.field final VIDEO_FON_MEKKA_ONLINE:Ljava/lang/String;

.field final VIDEO_FON_NONE:Ljava/lang/String;

.field final VIDEO_FON_RANDOM:Ljava/lang/String;

.field final VIDEO_FON_RES_1:Ljava/lang/String;

.field final VIDEO_FON_SKY:Ljava/lang/String;

.field final VIDEO_FON_SKYWAVES:Ljava/lang/String;

.field final VIDEO_FON_SUN:Ljava/lang/String;

.field final VIDEO_FON_USER:Ljava/lang/String;

.field final VIDEO_FON_VULKAN:Ljava/lang/String;

.field private actionBar:Landroidx/appcompat/app/ActionBar;

.field animIN:Landroid/view/animation/Animation;

.field animOUT:Landroid/view/animation/Animation;

.field private audioBackgroundValVolume:I

.field basarTxt:I

.field private bez_interval:Z

.field private cResolver:Landroid/content/ContentResolver;

.field currentTextBackground:Ljava/lang/String;

.field private disHeight:I

.field private disWidth:I

.field h:Landroid/os/Handler;

.field intervalArabic:F

.field intervalPerevod:F

.field intervalTafsir:F

.field intervalTexta:F

.field public isActivityResumed:Z

.field private isNiceReadMode:Z

.field private isVideoFonON:Z

.field private kakoiText:Ljava/lang/String;

.field kol_ayatov:[I

.field loading_panel:Landroid/widget/LinearLayout;

.field public mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field mContent:Ling/galgaev/quran/Q_VisualAya$Content;

.field private menu:Landroid/view/Menu;

.field private mpSoundBack:Landroid/media/MediaPlayer;

.field myProgressBar:Landroid/widget/ProgressBar;

.field myVideoViewCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field nazhalOdinRaz:Z

.field private needShowMenuWhenReturn:Z

.field nomerAya:I

.field nomerSuri:I

.field private perevodResName:Ljava/lang/String;

.field playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

.field public recyclerview:Landroidx/recyclerview/widget/RecyclerView;

.field rzmArabic:I

.field rzmNum:I

.field rzmPerevod:I

.field rzmTafsir:I

.field rzmTexta:I

.field private samiiPerviiPusk:Z

.field private shriftArabic:Landroid/graphics/Typeface;

.field private shriftNum:Landroid/graphics/Typeface;

.field private shriftPerevod:Landroid/graphics/Typeface;

.field private shriftTafsir:Landroid/graphics/Typeface;

.field private shriftTexta:Landroid/graphics/Typeface;

.field snamePix:[I

.field sp_Menu:Landroid/content/SharedPreferences;

.field private suraResName:Ljava/lang/String;

.field tS:Landroid/widget/TextView;

.field tvStatus:Landroid/widget/TextView;

.field private txtFon:Ljava/lang/String;

.field final videoAdrBegin:Ljava/lang/String;

.field videoArray:[I

.field private videoBackRolikVer:I

.field private videoFon:Ljava/lang/String;

.field videoPolka:[Ljava/lang/String;

.field videoView:Ling/galgaev/quran/saview/SaVideoView;

.field waitingUIrefresh:Ljava/lang/Runnable;

.field private window:Landroid/view/Window;


# direct methods
.method static constructor <clinit>()V
    .locals 7

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u041a\u043e\u0440\u0430\u043d"

    aput-object v3, v1, v2

    const/4 v3, 0x1

    const-string v4, "\u0420\u0443\u0441."

    aput-object v4, v1, v3

    const-string v4, ""

    const/4 v5, 0x2

    aput-object v4, v1, v5

    .line 129
    sput-object v1, Ling/galgaev/quran/Q_VisualAya;->imenaSHORT:[Ljava/lang/String;

    new-array v1, v0, [Ljava/lang/String;

    aput-object v4, v1, v2

    const-string v6, "\u0421\u043c\u044b\u0441\u043b\u043e\u0432\u043e\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434"

    aput-object v6, v1, v3

    aput-object v4, v1, v5

    .line 130
    sput-object v1, Ling/galgaev/quran/Q_VisualAya;->imenaFULL:[Ljava/lang/String;

    const/4 v1, 0x6

    new-array v1, v1, [Ljava/lang/String;

    const-string v4, "w_first"

    aput-object v4, v1, v2

    const-string v2, "w_bunker"

    aput-object v2, v1, v3

    const-string v2, "w_forest"

    aput-object v2, v1, v5

    const-string v2, "w_hard"

    aput-object v2, v1, v0

    const/4 v0, 0x4

    const-string v2, "w_hi"

    aput-object v2, v1, v0

    const/4 v0, 0x5

    const-string v2, "w_voi"

    aput-object v2, v1, v0

    .line 1005
    sput-object v1, Ling/galgaev/quran/Q_VisualAya;->BACK_SOUND_NOISE:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 12

    .line 102
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "https://www.quran.ink/backmv/"

    .line 126
    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->BACK_AVI_URL:Ljava/lang/String;

    const-string v0, "https://www.quran.ink/backsnd/"

    .line 127
    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->BACK_SOUND_URL:Ljava/lang/String;

    const/16 v0, 0x22b

    .line 136
    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->CHOOSE_FILE_REQUEST:I

    const/16 v0, 0x65

    .line 137
    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->RECORD_REQUEST:I

    const/4 v0, -0x1

    .line 138
    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->videoBackRolikVer:I

    const-string v0, "android.resource://ing.galgaev.quran/"

    .line 545
    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->videoAdrBegin:Ljava/lang/String;

    const/4 v0, 0x2

    new-array v1, v0, [I

    .line 546
    fill-array-data v1, :array_0

    iput-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->videoArray:[I

    const-string v1, "Random"

    .line 557
    iput-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FON_RANDOM:Ljava/lang/String;

    const-string v1, "Stop"

    .line 558
    iput-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FON_NONE:Ljava/lang/String;

    const-string v1, "local 1"

    .line 561
    iput-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FON_RES_1:Ljava/lang/String;

    const-string v2, ".ryd"

    .line 564
    iput-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FILE_iNET_KEY:Ljava/lang/String;

    const-string v2, "sky.ryd"

    .line 566
    iput-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FON_SKY:Ljava/lang/String;

    const-string v3, "cosmo_sun.ryd"

    .line 567
    iput-object v3, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FON_SUN:Ljava/lang/String;

    const-string v4, "cosmo_earth.ryd"

    .line 568
    iput-object v4, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FON_EARTH:Ljava/lang/String;

    const-string v5, "lava.ryd"

    .line 569
    iput-object v5, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FON_LAVA:Ljava/lang/String;

    const-string v6, "vulkan.ryd"

    .line 571
    iput-object v6, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FON_VULKAN:Ljava/lang/String;

    const-string v7, "blacksky.ryd"

    .line 572
    iput-object v7, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FON_BLACK_SKY:Ljava/lang/String;

    const-string v8, "icesevsiyan.ryd"

    .line 573
    iput-object v8, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FON_ICE:Ljava/lang/String;

    const-string v9, "skywaves.ryd"

    .line 574
    iput-object v9, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FON_SKYWAVES:Ljava/lang/String;

    const-string v10, "https://m.youtube.com/watch?v=U4ZZoB_AB64&itct=CA4QpDAYASITCNvTrPbkgNkCFcgKmwodm3sK0UjxmvOWw9mJ864B&client=mv-google&hl=ru&gl=KZ"

    .line 575
    iput-object v10, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FON_MEKKA_ONLINE:Ljava/lang/String;

    const-string v10, "user_select_file"

    .line 576
    iput-object v10, p0, Ling/galgaev/quran/Q_VisualAya;->VIDEO_FON_USER:Ljava/lang/String;

    const/16 v10, 0x9

    new-array v10, v10, [Ljava/lang/String;

    const/4 v11, 0x0

    aput-object v1, v10, v11

    const/4 v1, 0x1

    aput-object v2, v10, v1

    aput-object v3, v10, v0

    const/4 v2, 0x3

    aput-object v4, v10, v2

    const/4 v3, 0x4

    aput-object v5, v10, v3

    const/4 v4, 0x5

    aput-object v6, v10, v4

    const/4 v4, 0x6

    aput-object v7, v10, v4

    const/4 v4, 0x7

    aput-object v8, v10, v4

    const/16 v4, 0x8

    aput-object v9, v10, v4

    .line 578
    iput-object v10, p0, Ling/galgaev/quran/Q_VisualAya;->videoPolka:[Ljava/lang/String;

    .line 834
    new-instance v4, Ling/galgaev/quran/Q_VisualAya$4;

    invoke-direct {v4, p0}, Ling/galgaev/quran/Q_VisualAya$4;-><init>(Ling/galgaev/quran/Q_VisualAya;)V

    iput-object v4, p0, Ling/galgaev/quran/Q_VisualAya;->myVideoViewCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 845
    new-instance v4, Ling/galgaev/quran/Q_VisualAya$5;

    invoke-direct {v4, p0}, Ling/galgaev/quran/Q_VisualAya$5;-><init>(Ling/galgaev/quran/Q_VisualAya;)V

    iput-object v4, p0, Ling/galgaev/quran/Q_VisualAya;->PreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    const-string v4, "isColorBrightnessLinesOn"

    .line 983
    iput-object v4, p0, Ling/galgaev/quran/Q_VisualAya;->PREF_2LINES:Ljava/lang/String;

    const-string v4, "txt_background_none"

    .line 1397
    iput-object v4, p0, Ling/galgaev/quran/Q_VisualAya;->TXT_BACK_NONE:Ljava/lang/String;

    const-string v5, "txt_background_translucent"

    .line 1398
    iput-object v5, p0, Ling/galgaev/quran/Q_VisualAya;->TXT_BACK_TRANSLUCENT:Ljava/lang/String;

    const-string v5, "txt_background_stoke"

    .line 1399
    iput-object v5, p0, Ling/galgaev/quran/Q_VisualAya;->TXT_BACK_STOKE:Ljava/lang/String;

    const-string v5, "txt_background_simple_black"

    .line 1400
    iput-object v5, p0, Ling/galgaev/quran/Q_VisualAya;->TXT_BACK_SIMPLE_BLACK:Ljava/lang/String;

    .line 1401
    iput-object v4, p0, Ling/galgaev/quran/Q_VisualAya;->currentTextBackground:Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/String;

    aput-object v4, v3, v11

    const-string v4, "txt_background_translucent"

    aput-object v4, v3, v1

    const-string v1, "txt_background_stoke"

    aput-object v1, v3, v0

    const-string v0, "txt_background_simple_black"

    aput-object v0, v3, v2

    .line 1402
    iput-object v3, p0, Ling/galgaev/quran/Q_VisualAya;->TXT_BACK_massive:[Ljava/lang/String;

    .line 1522
    new-instance v0, Ling/galgaev/quran/Q_VisualAya$11;

    invoke-direct {v0, p0}, Ling/galgaev/quran/Q_VisualAya$11;-><init>(Ling/galgaev/quran/Q_VisualAya;)V

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->waitingUIrefresh:Ljava/lang/Runnable;

    .line 1692
    iput-boolean v11, p0, Ling/galgaev/quran/Q_VisualAya;->nazhalOdinRaz:Z

    return-void

    nop

    :array_0
    .array-data 4
        0x7f0f001b
        -0x1
    .end array-data
.end method

.method static synthetic access$100(Ling/galgaev/quran/Q_VisualAya;Ljava/lang/String;)Z
    .locals 0

    .line 102
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z

    move-result p0

    return p0
.end method

.method static synthetic access$1000(Ling/galgaev/quran/Q_VisualAya;)Landroid/graphics/Typeface;
    .locals 0

    .line 102
    iget-object p0, p0, Ling/galgaev/quran/Q_VisualAya;->shriftTexta:Landroid/graphics/Typeface;

    return-object p0
.end method

.method static synthetic access$1100(Ling/galgaev/quran/Q_VisualAya;)V
    .locals 0

    .line 102
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->removeTxtBackground()V

    return-void
.end method

.method static synthetic access$1200(Ling/galgaev/quran/Q_VisualAya;)V
    .locals 0

    .line 102
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->returnTxtBackground()V

    return-void
.end method

.method static synthetic access$1300(Ling/galgaev/quran/Q_VisualAya;)Landroidx/appcompat/app/ActionBar;
    .locals 0

    .line 102
    iget-object p0, p0, Ling/galgaev/quran/Q_VisualAya;->actionBar:Landroidx/appcompat/app/ActionBar;

    return-object p0
.end method

.method static synthetic access$1400(Ling/galgaev/quran/Q_VisualAya;)Z
    .locals 0

    .line 102
    iget-boolean p0, p0, Ling/galgaev/quran/Q_VisualAya;->samiiPerviiPusk:Z

    return p0
.end method

.method static synthetic access$1402(Ling/galgaev/quran/Q_VisualAya;Z)Z
    .locals 0

    .line 102
    iput-boolean p1, p0, Ling/galgaev/quran/Q_VisualAya;->samiiPerviiPusk:Z

    return p1
.end method

.method static synthetic access$1500(Ling/galgaev/quran/Q_VisualAya;)I
    .locals 0

    .line 102
    iget p0, p0, Ling/galgaev/quran/Q_VisualAya;->disWidth:I

    return p0
.end method

.method static synthetic access$1600(Ling/galgaev/quran/Q_VisualAya;)I
    .locals 0

    .line 102
    iget p0, p0, Ling/galgaev/quran/Q_VisualAya;->disHeight:I

    return p0
.end method

.method static synthetic access$1700(Ling/galgaev/quran/Q_VisualAya;I)V
    .locals 0

    .line 102
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya;->setBrightness(I)V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/Q_VisualAya;I)I
    .locals 0

    .line 102
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya;->getRandomInt(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/Q_VisualAya;Ljava/lang/String;)V
    .locals 0

    .line 102
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya;->startAudioBack(Ljava/lang/String;)V

    return-void
.end method

.method static synthetic access$500(Ling/galgaev/quran/Q_VisualAya;)Landroid/media/MediaPlayer;
    .locals 0

    .line 102
    iget-object p0, p0, Ling/galgaev/quran/Q_VisualAya;->mpSoundBack:Landroid/media/MediaPlayer;

    return-object p0
.end method

.method static synthetic access$602(Ling/galgaev/quran/Q_VisualAya;I)I
    .locals 0

    .line 102
    iput p1, p0, Ling/galgaev/quran/Q_VisualAya;->audioBackgroundValVolume:I

    return p1
.end method

.method private bokovayaPanel()V
    .locals 1

    const v0, 0x7f0900d7

    .line 363
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 364
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->leftPanel()V

    return-void
.end method

.method private checkPermissonsForPlay()V
    .locals 4

    .line 162
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_2

    const-string v0, "android.permission.WRITE_EXTERNAL_STORAGE"

    .line 163
    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->checkSelfPermission(Landroid/content/Context;Ljava/lang/String;)I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 166
    :cond_0
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->shouldShowRequestPermissionRationale(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_1

    .line 167
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v3, "\u0422\u0440\u0435\u0431\u0443\u0435\u0442\u0441\u044f \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u0435 \u043d\u0430 \u0437\u0430\u043f\u0438\u0441\u044c"

    invoke-static {v1, v3, v2}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/Toast;->show()V

    :cond_1
    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/String;

    aput-object v0, v1, v2

    const/4 v0, 0x3

    .line 170
    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/Q_VisualAya;->requestPermissions([Ljava/lang/String;I)V

    :cond_2
    :goto_0
    return-void
.end method

.method private downloawdingInProcess()V
    .locals 2

    .line 823
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->loading_panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    const v0, 0x7f09019e

    .line 824
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->loading_panel:Landroid/widget/LinearLayout;

    .line 825
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->loading_panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v0, 0x7f09021e

    .line 826
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->myProgressBar:Landroid/widget/ProgressBar;

    const v0, 0x7f090391

    .line 828
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->tvStatus:Landroid/widget/TextView;

    .line 829
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->tvStatus:Landroid/widget/TextView;

    const-string v1, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0430\u0435\u0442\u0441\u044f"

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_0
    return-void
.end method

.method private getClipResolution(Landroid/net/Uri;)[I
    .locals 3

    .line 778
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u043f\u0443\u0442\u044c \u043a \u043d\u043e\u0432\u043e\u043c\u0443 \u043a\u043b\u0438\u043f\u0443  \u2192 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 787
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya;->disHeight:I

    .line 788
    iget v1, p0, Ling/galgaev/quran/Q_VisualAya;->disWidth:I

    .line 791
    :try_start_0
    new-instance v2, Landroid/media/MediaMetadataRetriever;

    invoke-direct {v2}, Landroid/media/MediaMetadataRetriever;-><init>()V

    .line 794
    invoke-virtual {v2, p0, p1}, Landroid/media/MediaMetadataRetriever;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 795
    invoke-virtual {v2}, Landroid/media/MediaMetadataRetriever;->getFrameAtTime()Landroid/graphics/Bitmap;

    move-result-object p1

    .line 796
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    .line 797
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 800
    invoke-virtual {p1}, Ljava/lang/Exception;->printStackTrace()V

    :goto_0
    const/4 p1, 0x2

    new-array p1, p1, [I

    const/4 v2, 0x0

    aput v1, p1, v2

    const/4 v1, 0x1

    aput v0, p1, v1

    return-object p1
.end method

.method private getNavBarHeightSize()I
    .locals 5

    .line 417
    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0}, Landroid/graphics/Rect;-><init>()V

    .line 418
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    .line 419
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/view/View;->getWindowVisibleDisplayFrame(Landroid/graphics/Rect;)V

    .line 421
    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    .line 423
    iget v3, v2, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v4, v0, Landroid/graphics/Rect;->bottom:I

    .line 424
    iget v2, v2, Landroid/util/DisplayMetrics;->widthPixels:I

    iget v0, v0, Landroid/graphics/Rect;->right:I

    .line 426
    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_VisualAya;->hasSoftNavBar(Landroid/content/res/Resources;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "navigation_bar_height_landscape"

    const-string v2, "dimen"

    const-string v3, "android"

    .line 429
    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 431
    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result v0

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private getRandomBoolean()Z
    .locals 1

    .line 940
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 941
    invoke-virtual {v0}, Ljava/util/Random;->nextBoolean()Z

    move-result v0

    return v0
.end method

.method private getRandomInt(I)I
    .locals 1

    .line 945
    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    .line 946
    invoke-virtual {v0, p1}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    return p1
.end method

.method private isTablet(Landroid/content/Context;)Z
    .locals 1

    .line 472
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p1

    iget p1, p1, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 p1, p1, 0xf

    const/4 v0, 0x3

    if-lt p1, v0, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method private killSoundBack()V
    .locals 1

    .line 1679
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mpSoundBack:Landroid/media/MediaPlayer;

    if-eqz v0, :cond_0

    .line 1682
    :try_start_0
    invoke-virtual {v0}, Landroid/media/MediaPlayer;->reset()V

    .line 1683
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mpSoundBack:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->release()V

    const/4 v0, 0x0

    .line 1684
    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mpSoundBack:Landroid/media/MediaPlayer;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    .line 1686
    invoke-virtual {v0}, Ljava/lang/Exception;->printStackTrace()V

    :cond_0
    :goto_0
    return-void
.end method

.method private leftPanel()V
    .locals 7

    const v0, 0x7f09025f

    .line 372
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/recyclerview/widget/RecyclerView;

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    .line 373
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v1, Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v2, 0x1

    const/4 v3, 0x0

    invoke-direct {v1, p0, v2, v3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;IZ)V

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 374
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 376
    new-instance v1, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    const-string v2, "\u041e\u0441\u0442\u0430\u043b\u044c\u043d\u043e\u0435"

    invoke-direct {v1, v3, v2}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 377
    new-instance v1, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    const-string v2, "\u041d\u0430\u0441\u0442\u0440\u043e\u0438\u0442\u044c \u0428\u0440\u0438\u0444\u0442"

    const v4, 0x7f0801d6

    invoke-direct {v1, v2, v4}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 378
    new-instance v1, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    const-string v2, "\u041a\u0430\u043b\u043b\u0438\u0433\u0440\u0430\u0444\u0438\u044f"

    const v4, 0x7f0801dc

    invoke-direct {v1, v2, v4}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 379
    new-instance v1, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    const-string v2, "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0438"

    const v4, 0x7f080182

    invoke-direct {v1, v2, v4}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 382
    new-instance v1, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    const-string v2, "\u0421\u0443\u0440\u044b"

    invoke-direct {v1, v3, v2}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;-><init>(ILjava/lang/String;)V

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 383
    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v1

    :goto_0
    const/16 v2, 0x72

    if-ge v3, v2, :cond_0

    .line 385
    new-instance v2, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v5, v3, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " "

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget-object v6, v1, v3

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iget-object v6, p0, Ling/galgaev/quran/Q_VisualAya;->snamePix:[I

    aget v3, v6, v3

    invoke-direct {v2, v4, v3}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$Item;-><init>(Ljava/lang/String;I)V

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move v3, v5

    goto :goto_0

    .line 397
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->recyclerview:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v2, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    invoke-virtual {v1, v2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method

.method private listMixPlayerKill()V
    .locals 2

    .line 977
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Others:Ling/galgaev/quran/service/BonusPlayerService;

    if-eqz v0, :cond_0

    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya MAIN playerSD_common!=null"

    .line 978
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 979
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->playerSD_Others:Ling/galgaev/quran/service/BonusPlayerService;

    invoke-virtual {v0}, Ling/galgaev/quran/service/BonusPlayerService;->killServiceBonusPlayer()V

    :cond_0
    return-void
.end method

.method private perviiPuskCheck()V
    .locals 5

    .line 950
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "perviipusk3"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    .line 952
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v2, 0x1

    .line 953
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/16 v1, 0x28

    const-string v3, "sizeFont_arab"

    .line 955
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/16 v3, 0xc

    const-string v4, "sizeInterval_arab"

    .line 956
    invoke-interface {v0, v4, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v4, "sizeFont_Perevod"

    .line 957
    invoke-interface {v0, v4, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "sizeInterval_Perevod"

    .line 958
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 959
    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_16:Ljava/lang/String;

    const-string v3, "ChooseFont_Perevod"

    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v1, "lastFontPrefChoose"

    .line 960
    invoke-interface {v0, v1, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 962
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 964
    iput-boolean v2, p0, Ling/galgaev/quran/Q_VisualAya;->samiiPerviiPusk:Z

    :cond_0
    return-void
.end method

.method private polozhenieUIPaneliUpravleniyaPlayera(Landroid/widget/LinearLayout;)V
    .locals 3

    .line 403
    new-instance v0, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v1, -0x1

    const/4 v2, -0x2

    invoke-direct {v0, v1, v2}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    .line 405
    invoke-virtual {p0, p0}, Ling/galgaev/quran/Q_VisualAya;->getNavBarHeight(Landroid/content/Context;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v2, v2, v1}, Landroid/widget/FrameLayout$LayoutParams;->setMargins(IIII)V

    const/16 v1, 0x51

    .line 406
    iput v1, v0, Landroid/widget/FrameLayout$LayoutParams;->gravity:I

    .line 407
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method

.method private removeTxtBackground()V
    .locals 8

    .line 1432
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->currentTextBackground:Ljava/lang/String;

    const-string v1, "txt_background_none"

    if-eq v0, v1, :cond_0

    const v3, 0x7f0803a0

    const/16 v4, 0x3c

    const/4 v5, 0x0

    const/16 v6, 0x3c

    const/4 v7, 0x0

    move-object v2, p0

    .line 1433
    invoke-direct/range {v2 .. v7}, Ling/galgaev/quran/Q_VisualAya;->setBackTextSwitcherValues(IIIII)V

    :cond_0
    return-void
.end method

.method private returnTxtBackground()V
    .locals 2

    .line 1438
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->currentTextBackground:Ljava/lang/String;

    const-string v1, "txt_background_none"

    if-eq v0, v1, :cond_0

    .line 1439
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setBackTextSwitcher(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method private setBackTextSwitcher(Ljava/lang/String;)V
    .locals 6

    .line 1405
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->currentTextBackground:Ljava/lang/String;

    .line 1406
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x1

    sparse-switch v0, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v0, "txt_background_none"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    goto :goto_1

    :sswitch_1
    const-string v0, "txt_background_translucent"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_1

    :sswitch_2
    const-string v0, "txt_background_stoke"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x2

    goto :goto_1

    :sswitch_3
    const-string v0, "txt_background_simple_black"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_1

    :cond_0
    :goto_0
    const/4 v0, -0x1

    :goto_1
    if-eqz v0, :cond_4

    if-eq v0, v3, :cond_3

    if-eq v0, v2, :cond_2

    if-eq v0, v1, :cond_1

    goto :goto_2

    :cond_1
    const v1, 0x7f0803a1

    const/16 v2, 0x3c

    const/16 v3, 0x28

    const/16 v4, 0x3c

    const/16 v5, 0x28

    move-object v0, p0

    .line 1421
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/Q_VisualAya;->setBackTextSwitcherValues(IIIII)V

    goto :goto_2

    :cond_2
    const v1, 0x7f0803a2

    const/16 v2, 0x3c

    const/16 v3, 0x14

    const/16 v4, 0x3c

    const/16 v5, 0x14

    move-object v0, p0

    .line 1417
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/Q_VisualAya;->setBackTextSwitcherValues(IIIII)V

    goto :goto_2

    :cond_3
    const v1, 0x7f0803a3

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    move-object v0, p0

    .line 1413
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/Q_VisualAya;->setBackTextSwitcherValues(IIIII)V

    goto :goto_2

    :cond_4
    const v1, 0x7f0803a0

    const/16 v2, 0x3c

    const/4 v3, 0x0

    const/16 v4, 0x3c

    const/4 v5, 0x0

    move-object v0, p0

    .line 1409
    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/Q_VisualAya;->setBackTextSwitcherValues(IIIII)V

    .line 1428
    :goto_2
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->txtFon:Ljava/lang/String;

    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        -0x3ac2822c -> :sswitch_3
        -0x275e9c5a -> :sswitch_2
        -0x22314389 -> :sswitch_1
        -0x1a0da826 -> :sswitch_0
    .end sparse-switch
.end method

.method private setBackTextSwitcherValues(IIIII)V
    .locals 2

    .line 1444
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x10

    if-lt v0, v1, :cond_0

    .line 1445
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$Content;->lpText:Landroid/widget/RelativeLayout$LayoutParams;

    invoke-virtual {v0, p2, p3, p4, p5}, Landroid/widget/RelativeLayout$LayoutParams;->setMargins(IIII)V

    .line 1446
    iget-object p2, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object p2, p2, Ling/galgaev/quran/Q_VisualAya$Content;->mTextSwitch:Landroid/widget/TextSwitcher;

    invoke-virtual {p2, p1}, Landroid/widget/TextSwitcher;->setBackgroundResource(I)V

    :cond_0
    return-void
.end method

.method private setBrightness(I)V
    .locals 2

    .line 2724
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Q_VisualAya \u044f\u0440\u043a\u043e\u0441\u0442\u044c "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    int-to-float p1, p1

    const/high16 v1, 0x437f0000    # 255.0f

    div-float/2addr p1, v1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2731
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->window:Landroid/view/Window;

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v0

    .line 2733
    iput p1, v0, Landroid/view/WindowManager$LayoutParams;->screenBrightness:F

    .line 2735
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->window:Landroid/view/Window;

    invoke-virtual {p1, v0}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    return-void
.end method

.method private setVideoBackground(Ljava/lang/String;)Z
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 582
    iput-object v1, v0, Ling/galgaev/quran/Q_VisualAya;->videoFon:Ljava/lang/String;

    const/4 v2, 0x1

    .line 584
    iput-boolean v2, v0, Ling/galgaev/quran/Q_VisualAya;->isVideoFonON:Z

    const-string v3, "Stop"

    .line 586
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/high16 v4, -0x34000000    # -3.3554432E7f

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-eqz v3, :cond_1

    .line 587
    iget-object v1, v0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    if-eqz v1, :cond_0

    .line 589
    invoke-virtual {v1}, Ling/galgaev/quran/saview/SaVideoView;->stopPlayback()V

    .line 590
    iget-object v1, v0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Ling/galgaev/quran/saview/SaVideoView;->setVisibility(I)V

    .line 591
    iput-object v5, v0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    .line 593
    iget-object v1, v0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v1, v4, v6}, Ling/galgaev/quran/Q_VisualAya$Content;->access$000(Ling/galgaev/quran/Q_VisualAya$Content;IZ)V

    .line 594
    iput-boolean v6, v0, Ling/galgaev/quran/Q_VisualAya;->isVideoFonON:Z

    :cond_0
    return v6

    .line 602
    :cond_1
    invoke-static/range {p0 .. p0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v3

    .line 603
    iget-object v7, v0, Ling/galgaev/quran/Q_VisualAya;->BACK_AVI_URL:Ljava/lang/String;

    const-string v8, "Random"

    .line 615
    invoke-virtual {v1, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_2

    .line 616
    iget-object v1, v0, Ling/galgaev/quran/Q_VisualAya;->TXT_BACK_massive:[Ljava/lang/String;

    array-length v8, v1

    invoke-direct {v0, v8}, Ling/galgaev/quran/Q_VisualAya;->getRandomInt(I)I

    move-result v8

    aget-object v1, v1, v8

    invoke-direct {v0, v1}, Ling/galgaev/quran/Q_VisualAya;->setBackTextSwitcher(Ljava/lang/String;)V

    .line 617
    iget-object v1, v0, Ling/galgaev/quran/Q_VisualAya;->videoPolka:[Ljava/lang/String;

    array-length v8, v1

    invoke-direct {v0, v8}, Ling/galgaev/quran/Q_VisualAya;->getRandomInt(I)I

    move-result v8

    aget-object v1, v1, v8

    :cond_2
    const-string v8, ".ryd"

    .line 620
    invoke-virtual {v1, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_f

    const-string v9, "cosmo_sun.ryd"

    .line 622
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_3

    .line 623
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 624
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto/16 :goto_0

    :cond_3
    const-string v9, "cosmo_earth.ryd"

    .line 625
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_4

    .line 626
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 627
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto/16 :goto_0

    :cond_4
    const-string v9, "sky.ryd"

    .line 628
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_5

    .line 629
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 630
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto/16 :goto_0

    :cond_5
    const-string v9, "lava.ryd"

    .line 631
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    .line 632
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 633
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto/16 :goto_0

    :cond_6
    const-string v9, "vulkan.ryd"

    .line 634
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_7

    .line 635
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 636
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto/16 :goto_0

    :cond_7
    const-string v9, "blacksky.ryd"

    .line 642
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_8

    .line 643
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 644
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v0, Ling/galgaev/quran/Q_VisualAya;->BACK_AVI_URL:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    :cond_8
    const-string v9, "icesevsiyan.ryd"

    .line 645
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_9

    .line 646
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 647
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v0, Ling/galgaev/quran/Q_VisualAya;->BACK_AVI_URL:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    goto :goto_0

    :cond_9
    const-string v9, "skywaves.ryd"

    .line 648
    invoke-virtual {v1, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a

    .line 649
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 650
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v10, v0, Ling/galgaev/quran/Q_VisualAya;->BACK_AVI_URL:Ljava/lang/String;

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 654
    :cond_a
    :goto_0
    new-instance v9, Ljava/io/File;

    invoke-direct {v9, v3}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 655
    new-instance v10, Ling/galgaev/quran/download/MyFileChecker;

    invoke-direct {v10, v0}, Ling/galgaev/quran/download/MyFileChecker;-><init>(Landroid/content/Context;)V

    .line 658
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v11

    xor-int/2addr v11, v2

    invoke-virtual {v10, v3}, Ling/galgaev/quran/download/MyFileChecker;->checkHashFile(Ljava/lang/String;)J

    move-result-wide v12

    const-wide/16 v14, -0x1

    cmp-long v16, v12, v14

    if-lez v16, :cond_b

    const/4 v12, 0x1

    goto :goto_1

    :cond_b
    const/4 v12, 0x0

    :goto_1
    or-int/2addr v11, v12

    if-eqz v11, :cond_e

    .line 660
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_c

    .line 661
    invoke-virtual {v10, v3}, Ling/galgaev/quran/download/MyFileChecker;->deleteDatafromPref_FileRecovered(Ljava/lang/String;)V

    .line 663
    :cond_c
    iget-boolean v2, v0, Ling/galgaev/quran/Q_VisualAya;->isNiceReadMode:Z

    if-eqz v2, :cond_d

    return v6

    :cond_d
    const-string v2, "myLogs"

    const-string v4, " Q_VisualAya \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c  "

    .line 667
    invoke-static {v2, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 673
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v4, "\u0424\u0430\u0439\u043b \u043e\u0442\u0441\u0443\u0442\u0441\u0442\u0432\u0443\u0435\u0442"

    .line 674
    invoke-virtual {v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    const-string v4, "\u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c \u0432\u0438\u0434\u0435\u043e\u0440\u044f\u0434?"

    .line 675
    invoke-virtual {v2, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    const v4, 0x7f1001ee

    new-instance v5, Ling/galgaev/quran/Q_VisualAya$3;

    invoke-direct {v5, v0, v3, v1, v7}, Ling/galgaev/quran/Q_VisualAya$3;-><init>(Ling/galgaev/quran/Q_VisualAya;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 676
    invoke-virtual {v2, v4, v5}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x7f1000bd

    new-instance v3, Ling/galgaev/quran/Q_VisualAya$2;

    invoke-direct {v3, v0}, Ling/galgaev/quran/Q_VisualAya$2;-><init>(Ling/galgaev/quran/Q_VisualAya;)V

    .line 710
    invoke-virtual {v1, v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    const v2, 0x1080027

    .line 716
    invoke-virtual {v1, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setIcon(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v1

    .line 717
    invoke-virtual {v1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return v6

    .line 723
    :cond_e
    invoke-virtual {v9}, Ljava/io/File;->exists()Z

    move-result v3

    if-eqz v3, :cond_11

    .line 724
    invoke-static {v9}, Landroid/net/Uri;->fromFile(Ljava/io/File;)Landroid/net/Uri;

    move-result-object v3

    move-object v5, v3

    goto :goto_2

    :cond_f
    const-string v3, "local 1"

    .line 729
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_10

    .line 730
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "android.resource://ing.galgaev.quran/"

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v0, Ling/galgaev/quran/Q_VisualAya;->videoArray:[I

    aget v5, v5, v6

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 731
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    goto :goto_2

    :cond_10
    const-string v3, "https://m.youtube.com/watch?v=U4ZZoB_AB64&itct=CA4QpDAYASITCNvTrPbkgNkCFcgKmwodm3sK0UjxmvOWw9mJ864B&client=mv-google&hl=ru&gl=KZ"

    .line 733
    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_11

    .line 734
    new-instance v3, Landroid/widget/MediaController;

    invoke-direct {v3, v0}, Landroid/widget/MediaController;-><init>(Landroid/content/Context;)V

    .line 735
    iget-object v5, v0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    invoke-virtual {v3, v5}, Landroid/widget/MediaController;->setAnchorView(Landroid/view/View;)V

    const-string v5, "https://manifest.googlevideo.com/api/manifest/hls_variant/expire/1517375619/go/1/id/U4ZZoB_AB64.1/maudio/1/playlist_type/DVR/ipbits/0/sparams/ei%2Cgcr%2Cgo%2Chfr%2Cid%2Cip%2Cipbits%2Citag%2Cmaudio%2Cplaylist_type%2Cratebypass%2Crequiressl%2Csource%2Ctx%2Ctxs%2Cexpire/source/yt_live_broadcast/txs/9474456%2C9474457%2C9474458%2C9474459%2C9474460%2C9474461%2C9474462%2C9474463/itag/0/ratebypass/yes/keepalive/yes/dover/10/requiressl/yes/key/yt6/ip/37.150.146.120/tx/9474456/ei/IvxwWvPXOYPUdeTSuPgH/hfr/1/signature/5ACCEC5FB21407D2E6BCB8B40FFE73D372F6BE62.8ADDC08673EE7BFE6D28988E2AC76E9E20FED4BE/gcr/kz/file/index.m3u8"

    .line 736
    invoke-static {v5}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v5

    .line 737
    iget-object v7, v0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    invoke-virtual {v7, v3}, Ling/galgaev/quran/saview/SaVideoView;->setMediaController(Landroid/widget/MediaController;)V

    .line 742
    :cond_11
    :goto_2
    invoke-direct {v0, v5}, Ling/galgaev/quran/Q_VisualAya;->getClipResolution(Landroid/net/Uri;)[I

    move-result-object v3

    .line 744
    iget-object v7, v0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    if-nez v7, :cond_12

    const v7, 0x7f0903b7

    .line 745
    invoke-virtual {v0, v7}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v7

    check-cast v7, Ling/galgaev/quran/saview/SaVideoView;

    iput-object v7, v0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    .line 747
    :cond_12
    iget-object v7, v0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    invoke-virtual {v7, v3}, Ling/galgaev/quran/saview/SaVideoView;->setClipResolution([I)V

    .line 750
    iget-object v3, v0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    invoke-virtual {v3, v6}, Ling/galgaev/quran/saview/SaVideoView;->setVisibility(I)V

    .line 752
    iget-object v3, v0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    invoke-virtual {v3, v5}, Ling/galgaev/quran/saview/SaVideoView;->setVideoURI(Landroid/net/Uri;)V

    .line 757
    iget-object v3, v0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    iget-object v5, v0, Ling/galgaev/quran/Q_VisualAya;->myVideoViewCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v3, v5}, Ling/galgaev/quran/saview/SaVideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 760
    invoke-virtual {v1, v8}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_13

    .line 761
    iget-object v1, v0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    iget-object v3, v0, Ling/galgaev/quran/Q_VisualAya;->PreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    invoke-virtual {v1, v3}, Ling/galgaev/quran/saview/SaVideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    goto :goto_3

    .line 766
    :cond_13
    iget-object v1, v0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    invoke-virtual {v1}, Ling/galgaev/quran/saview/SaVideoView;->start()V

    .line 771
    :goto_3
    iget-object v1, v0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v1, v4, v2}, Ling/galgaev/quran/Q_VisualAya$Content;->access$000(Ling/galgaev/quran/Q_VisualAya$Content;IZ)V

    return v2
.end method

.method private shareAudio()V
    .locals 4

    .line 1452
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->getAyaUri()Landroid/net/Uri;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 1456
    invoke-virtual {v0}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1457
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v2

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v2

    iget v3, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    add-int/lit8 v3, v3, -0x1

    aget-object v2, v2, v3

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " : "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {v2}, Ling/galgaev/quran/common/PlayQuran_Visual;->getImyaChteca()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1460
    new-instance v2, Landroid/content/Intent;

    const-string v3, "android.intent.action.SEND"

    invoke-direct {v2, v3}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v3, "audio/*"

    .line 1461
    invoke-virtual {v2, v3}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const-string v3, "android.intent.extra.STREAM"

    .line 1462
    invoke-virtual {v2, v3, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string v0, "android.intent.extra.TEXT"

    .line 1463
    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1465
    new-instance v0, Landroid/os/StrictMode$VmPolicy$Builder;

    invoke-direct {v0}, Landroid/os/StrictMode$VmPolicy$Builder;-><init>()V

    .line 1466
    invoke-virtual {v0}, Landroid/os/StrictMode$VmPolicy$Builder;->build()Landroid/os/StrictMode$VmPolicy;

    move-result-object v0

    invoke-static {v0}, Landroid/os/StrictMode;->setVmPolicy(Landroid/os/StrictMode$VmPolicy;)V

    .line 1468
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f - \u0410\u0443\u0434\u0438\u043e \u041a\u043e\u0440\u0430\u043d "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {v1}, Ling/galgaev/quran/common/PlayQuran_Visual;->getPlayingAya()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 1479
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0410\u044f\u0442 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " (\u0430\u0443\u0434\u0438\u043e) \u044d\u0442\u043e\u0433\u043e \u0447\u0442\u0435\u0446\u0430 \u043d\u0435\u0442 \u043d\u0430 SD"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    .line 1480
    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    :goto_0
    return-void
.end method

.method private sharePic()V
    .locals 5

    .line 1488
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v0}, Ling/galgaev/quran/Q_VisualAya$Content;->access$700(Ling/galgaev/quran/Q_VisualAya$Content;)Z

    move-result v0

    const/4 v1, 0x1

    xor-int/2addr v0, v1

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v2}, Ling/galgaev/quran/Q_VisualAya$Content;->access$800(Ling/galgaev/quran/Q_VisualAya$Content;)Z

    move-result v2

    xor-int/2addr v2, v1

    and-int/2addr v0, v2

    if-eqz v0, :cond_0

    .line 1489
    new-instance v0, Landroid/widget/TextView;

    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getBaseContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {v0, v2}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->tS:Landroid/widget/TextView;

    .line 1493
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->tS:Landroid/widget/TextView;

    const v2, -0xf0f10

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextColor(I)V

    .line 1494
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->tS:Landroid/widget/TextView;

    const/high16 v2, 0x41600000    # 14.0f

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setTextSize(F)V

    .line 1495
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->tS:Landroid/widget/TextView;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v3

    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    sub-int/2addr v4, v1

    aget-object v3, v3, v4

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " : "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 1497
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_15:Ljava/lang/String;

    invoke-static {v0, v2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    .line 1498
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->tS:Landroid/widget/TextView;

    invoke-virtual {v2, v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 1500
    new-instance v0, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v1, -0x2

    invoke-direct {v0, v1, v1}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v1, 0xb

    .line 1503
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0xc

    .line 1504
    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    const/16 v1, 0x78

    .line 1505
    iput v1, v0, Landroid/widget/RelativeLayout$LayoutParams;->rightMargin:I

    .line 1515
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v1, v1, Ling/galgaev/quran/Q_VisualAya$Content;->relLayoutText:Landroid/widget/RelativeLayout;

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->tS:Landroid/widget/TextView;

    invoke-virtual {v1, v2, v0}, Landroid/widget/RelativeLayout;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    .line 1519
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v0, v0, Ling/galgaev/quran/Q_VisualAya$Content;->relLayoutText:Landroid/widget/RelativeLayout;

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->waitingUIrefresh:Ljava/lang/Runnable;

    const-wide/16 v2, 0xc8

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/RelativeLayout;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private startAudioBack(Ljava/lang/String;)V
    .locals 6

    .line 1009
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "backSound/"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".mp3"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1012
    new-instance v3, Ljava/io/File;

    invoke-direct {v3, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1013
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v3

    if-nez v3, :cond_1

    .line 1015
    new-instance v3, Ljava/io/File;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {p0}, Ling/galgaev/quran/common/VaiFolder;->getPath_vaiQuran(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v3, v1}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 1016
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_0

    .line 1017
    invoke-virtual {v3}, Ljava/io/File;->mkdir()Z

    :cond_0
    const-string v1, "myLogs"

    const-string v3, " Q_VisualAya \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u0422\u042c  "

    .line 1019
    invoke-static {v1, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1021
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/Q_VisualAya;->BACK_SOUND_URL:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 1025
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v2, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    const-string v3, "\u0424\u0430\u0439\u043b \u043e\u0442\u0441\u0443\u0442\u0441\u0442\u0432\u0443\u0435\u0442"

    .line 1026
    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    const-string v3, "\u0417\u0430\u0433\u0440\u0443\u0437\u0438\u0442\u044c?"

    .line 1027
    invoke-virtual {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object v2

    const v3, 0x7f1001ee

    new-instance v4, Ling/galgaev/quran/Q_VisualAya$7;

    invoke-direct {v4, p0, v0, p1, v1}, Ling/galgaev/quran/Q_VisualAya$7;-><init>(Ling/galgaev/quran/Q_VisualAya;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 1028
    invoke-virtual {v2, v3, v4}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x7f1000bd

    new-instance v1, Ling/galgaev/quran/Q_VisualAya$6;

    invoke-direct {v1, p0}, Ling/galgaev/quran/Q_VisualAya$6;-><init>(Ling/galgaev/quran/Q_VisualAya;)V

    .line 1062
    invoke-virtual {p1, v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    const v0, 0x1080027

    .line 1068
    invoke-virtual {p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setIcon(I)Landroidx/appcompat/app/AlertDialog$Builder;

    move-result-object p1

    .line 1069
    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void

    .line 1076
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->killSoundBack()V

    .line 1078
    new-instance p1, Landroid/media/MediaPlayer;

    invoke-direct {p1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->mpSoundBack:Landroid/media/MediaPlayer;

    .line 1080
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->mpSoundBack:Landroid/media/MediaPlayer;

    const/4 v1, 0x3

    invoke-virtual {p1, v1}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    .line 1082
    :try_start_0
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->mpSoundBack:Landroid/media/MediaPlayer;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-virtual {p1, p0, v0}, Landroid/media/MediaPlayer;->setDataSource(Landroid/content/Context;Landroid/net/Uri;)V

    .line 1083
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->mpSoundBack:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->prepare()V

    .line 1084
    iget p1, p0, Ling/galgaev/quran/Q_VisualAya;->audioBackgroundValVolume:I

    int-to-float p1, p1

    const/high16 v0, 0x42c80000    # 100.0f

    div-float/2addr p1, v0

    .line 1085
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mpSoundBack:Landroid/media/MediaPlayer;

    invoke-virtual {v0, p1, p1}, Landroid/media/MediaPlayer;->setVolume(FF)V

    .line 1086
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->mpSoundBack:Landroid/media/MediaPlayer;

    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 1087
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->mpSoundBack:Landroid/media/MediaPlayer;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setLooping(Z)V

    .line 1088
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->mpSoundBack:Landroid/media/MediaPlayer;

    new-instance v0, Ling/galgaev/quran/Q_VisualAya$8;

    invoke-direct {v0, p0}, Ling/galgaev/quran/Q_VisualAya$8;-><init>(Ling/galgaev/quran/Q_VisualAya;)V

    invoke-virtual {p1, v0}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception p1

    .line 1096
    invoke-virtual {p1}, Ljava/io/IOException;->printStackTrace()V

    .line 1097
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->killSoundBack()V

    :goto_0
    return-void
.end method


# virtual methods
.method public ShowDialog()V
    .locals 3

    .line 1104
    new-instance v0, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-direct {v0, p0}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 1105
    new-instance v1, Landroid/widget/SeekBar;

    invoke-direct {v1, p0}, Landroid/widget/SeekBar;-><init>(Landroid/content/Context;)V

    const/16 v2, 0x64

    .line 1106
    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setMax(I)V

    .line 1107
    iget v2, p0, Ling/galgaev/quran/Q_VisualAya;->audioBackgroundValVolume:I

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setProgress(I)V

    const v2, 0x10800a4

    .line 1110
    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setIcon(I)Landroidx/appcompat/app/AlertDialog$Builder;

    const-string v2, "\u0423\u0440\u043e\u0432\u0435\u043d\u044c \u0433\u0440\u043e\u043c\u043a\u043e\u0441\u0442\u0438"

    .line 1111
    invoke-virtual {v0, v2}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1112
    invoke-virtual {v0, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setView(Landroid/view/View;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1115
    new-instance v2, Ling/galgaev/quran/Q_VisualAya$9;

    invoke-direct {v2, p0}, Ling/galgaev/quran/Q_VisualAya$9;-><init>(Ling/galgaev/quran/Q_VisualAya;)V

    invoke-virtual {v1, v2}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    .line 1145
    new-instance v1, Ling/galgaev/quran/Q_VisualAya$10;

    invoke-direct {v1, p0}, Ling/galgaev/quran/Q_VisualAya$10;-><init>(Ling/galgaev/quran/Q_VisualAya;)V

    const-string v2, "OK"

    invoke-virtual {v0, v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 1151
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    .line 1152
    invoke-virtual {v0}, Landroidx/appcompat/app/AlertDialog$Builder;->show()Landroidx/appcompat/app/AlertDialog;

    return-void
.end method

.method public changeVisaulAya(II)V
    .locals 3

    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya changeVisaulAya"

    .line 1573
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1574
    iput p1, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    .line 1575
    iput p2, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    .line 1577
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getSuraFromResourcesToString()V

    .line 1578
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->kakoiTextVibran_RU_AR()V

    .line 1580
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iget p2, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    iget v0, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->kol_ayatov:[I

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {p1, p2, v0, v1, v2}, Ling/galgaev/quran/Q_VisualAya$Content;->setData(II[ILing/galgaev/quran/common/PlayQuran_Visual;)V

    return-void
.end method

.method public clickedPause()V
    .locals 0

    return-void
.end method

.method public clickedPlay()V
    .locals 2

    .line 1722
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya$Content;->clickedPlay()V

    .line 1723
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_VisualAya$Content;->setNavVisibility(Z)V

    return-void
.end method

.method public getNavBarHeight(Landroid/content/Context;)I
    .locals 6

    .line 451
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->hasSoftKeys()Z

    move-result v0

    if-eqz v0, :cond_3

    .line 453
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    .line 455
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v1

    iget v1, v1, Landroid/content/res/Configuration;->orientation:I

    .line 457
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya;->isTablet(Landroid/content/Context;)Z

    move-result p1

    const-string v2, "android"

    const-string v3, "dimen"

    const-string v4, "navigation_bar_height"

    const/4 v5, 0x1

    if-eqz p1, :cond_1

    if-ne v1, v5, :cond_0

    goto :goto_0

    :cond_0
    const-string v4, "navigation_bar_height_landscape"

    .line 458
    :goto_0
    invoke-virtual {v0, v4, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    goto :goto_2

    :cond_1
    if-ne v1, v5, :cond_2

    goto :goto_1

    :cond_2
    const-string v4, "navigation_bar_width"

    .line 460
    :goto_1
    invoke-virtual {v0, v4, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    :goto_2
    if-lez p1, :cond_3

    .line 464
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p1

    return p1

    :cond_3
    const/4 p1, 0x0

    return p1
.end method

.method getSuraFromResourcesToString()V
    .locals 6

    .line 2823
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->suraResName:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ing.galgaev.quran"

    const-string v3, "array"

    invoke-virtual {v0, v1, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 2824
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ling/galgaev/quran/Q_VisualAya;->perevodResName:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4, v3, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    .line 2827
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ling/galgaev/quran/Q_VisualAya;->RUS:[Ljava/lang/String;

    .line 2828
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ling/galgaev/quran/Q_VisualAya;->Arabic:[Ljava/lang/String;

    return-void
.end method

.method public hasSoftKeys()Z
    .locals 6

    .line 485
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/16 v3, 0x11

    if-lt v0, v3, :cond_1

    .line 486
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 488
    new-instance v3, Landroid/util/DisplayMetrics;

    invoke-direct {v3}, Landroid/util/DisplayMetrics;-><init>()V

    .line 489
    invoke-virtual {v0, v3}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    .line 491
    iget v4, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 492
    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 494
    new-instance v5, Landroid/util/DisplayMetrics;

    invoke-direct {v5}, Landroid/util/DisplayMetrics;-><init>()V

    .line 495
    invoke-virtual {v0, v5}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 497
    iget v0, v5, Landroid/util/DisplayMetrics;->heightPixels:I

    .line 498
    iget v5, v5, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v3, v5

    if-gtz v3, :cond_2

    sub-int/2addr v4, v0

    if-lez v4, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    goto :goto_0

    .line 502
    :cond_1
    invoke-static {p0}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewConfiguration;->hasPermanentMenuKey()Z

    move-result v0

    const/4 v3, 0x4

    .line 503
    invoke-static {v3}, Landroid/view/KeyCharacterMap;->deviceHasKey(I)Z

    move-result v3

    if-nez v0, :cond_0

    if-nez v3, :cond_0

    :cond_2
    :goto_0
    return v1
.end method

.method public hasSoftNavBar(Landroid/content/res/Resources;)Z
    .locals 3

    const-string v0, "config_showNavigationBar"

    const-string v1, "bool"

    const-string v2, "android"

    .line 478
    invoke-virtual {p1, v0, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_0

    .line 479
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p1

    if-eqz p1, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public hideUi()V
    .locals 1

    .line 2847
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya$Content;->hideSystemUi()V

    return-void
.end method

.method kakoiTextVibran_RU_AR()V
    .locals 2

    .line 2764
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->kakoiText:Ljava/lang/String;

    const-string v1, "ChooseFont_Arab"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 2765
    sget-object v0, Ling/galgaev/quran/Q_VisualAya;->Arabic:[Ljava/lang/String;

    sput-object v0, Ling/galgaev/quran/Q_VisualAya;->GlavniiText:[Ljava/lang/String;

    .line 2766
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya;->rzmArabic:I

    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->rzmTexta:I

    .line 2767
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->shriftArabic:Landroid/graphics/Typeface;

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->shriftTexta:Landroid/graphics/Typeface;

    .line 2768
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya;->intervalArabic:F

    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->intervalTexta:F

    goto :goto_0

    .line 2772
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->kakoiText:Ljava/lang/String;

    const-string v1, "ChooseFont_Perevod"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 2773
    sget-object v0, Ling/galgaev/quran/Q_VisualAya;->RUS:[Ljava/lang/String;

    sput-object v0, Ling/galgaev/quran/Q_VisualAya;->GlavniiText:[Ljava/lang/String;

    .line 2774
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya;->rzmPerevod:I

    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->rzmTexta:I

    .line 2775
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->shriftPerevod:Landroid/graphics/Typeface;

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->shriftTexta:Landroid/graphics/Typeface;

    .line 2776
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya;->intervalPerevod:F

    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->intervalTexta:F

    :cond_1
    :goto_0
    return-void
.end method

.method loadingPanelInit(Ljava/lang/String;)V
    .locals 2

    .line 812
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->loading_panel:Landroid/widget/LinearLayout;

    if-nez v0, :cond_0

    const v0, 0x7f09019e

    .line 813
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->loading_panel:Landroid/widget/LinearLayout;

    const v0, 0x7f09021e

    .line 814
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->myProgressBar:Landroid/widget/ProgressBar;

    const v0, 0x7f090391

    .line 815
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->tvStatus:Landroid/widget/TextView;

    .line 817
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->loading_panel:Landroid/widget/LinearLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 818
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->tvStatus:Landroid/widget/TextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 819
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->myProgressBar:Landroid/widget/ProgressBar;

    invoke-virtual {p1, v1}, Landroid/widget/ProgressBar;->setProgress(I)V

    return-void
.end method

.method public newAyaPlayer(I)V
    .locals 1

    .line 1736
    iput p1, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    .line 1737
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/Q_VisualAya$Content;->newAyaPos(I)V

    return-void
.end method

.method public niceReadVideoClipInit()V
    .locals 2

    .line 549
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya;->videoBackRolikVer:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_0

    return-void

    :cond_0
    if-nez v0, :cond_1

    const-string v0, "Random"

    .line 552
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z

    :cond_1
    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 5

    .line 512
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    .line 514
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya;->CHOOSE_FILE_REQUEST:I

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-ne p1, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const/4 v3, -0x1

    if-ne p2, v3, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    :goto_1
    and-int/2addr v0, v4

    if-eqz v0, :cond_3

    .line 516
    invoke-virtual {p3}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v0

    .line 519
    iget-object v4, p0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    if-nez v4, :cond_2

    const v4, 0x7f0903b7

    .line 520
    invoke-virtual {p0, v4}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Ling/galgaev/quran/saview/SaVideoView;

    iput-object v4, p0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    .line 522
    :cond_2
    iget-object v4, p0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    invoke-virtual {v4, v2}, Ling/galgaev/quran/saview/SaVideoView;->setVisibility(I)V

    .line 523
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->getClipResolution(Landroid/net/Uri;)[I

    move-result-object v4

    invoke-virtual {v2, v4}, Ling/galgaev/quran/saview/SaVideoView;->setClipResolution([I)V

    .line 525
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    invoke-virtual {v2, v0}, Ling/galgaev/quran/saview/SaVideoView;->setVideoURI(Landroid/net/Uri;)V

    .line 526
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->myVideoViewCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {v0, v2}, Ling/galgaev/quran/saview/SaVideoView;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    .line 527
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->videoView:Ling/galgaev/quran/saview/SaVideoView;

    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->PreparedListener:Landroid/media/MediaPlayer$OnPreparedListener;

    invoke-virtual {v0, v2}, Ling/galgaev/quran/saview/SaVideoView;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 529
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    const/high16 v2, -0x34000000    # -3.3554432E7f

    invoke-static {v0, v2, v1}, Ling/galgaev/quran/Q_VisualAya$Content;->access$000(Ling/galgaev/quran/Q_VisualAya$Content;IZ)V

    .line 534
    :cond_3
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya;->RECORD_REQUEST:I

    if-ne p1, v0, :cond_4

    if-ne p2, v3, :cond_4

    .line 535
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_4

    .line 536
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {v0, p1, p2, p3}, Ling/galgaev/quran/common/PlayQuran_Visual;->startScreenRecord(IILandroid/content/Intent;)V

    :cond_4
    return-void
.end method

.method public onBackPressed()V
    .locals 4

    .line 1698
    iget-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya;->nazhalOdinRaz:Z

    if-eqz v0, :cond_0

    .line 1700
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    const/4 v1, 0x0

    iput-object v1, v0, Ling/galgaev/quran/MyApp;->visualAya:Ling/galgaev/quran/Q_VisualAya;

    .line 1701
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 1705
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya;->nazhalOdinRaz:Z

    .line 1707
    new-instance v0, Landroid/os/Handler;

    invoke-direct {v0}, Landroid/os/Handler;-><init>()V

    new-instance v1, Ling/galgaev/quran/Q_VisualAya$12;

    invoke-direct {v1, p0}, Ling/galgaev/quran/Q_VisualAya$12;-><init>(Ling/galgaev/quran/Q_VisualAya;)V

    const-wide/16 v2, 0x7d0

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 1716
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v0}, Ling/galgaev/quran/Q_VisualAya$Content;->access$900(Ling/galgaev/quran/Q_VisualAya$Content;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 1717
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya$Content;->hideSystemUi()V

    :cond_1
    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 12

    .line 182
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 189
    sget-object p1, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->SNAME_WHITE_ADR:[I

    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->snamePix:[I

    .line 191
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/MyApp;

    iput-object p0, p1, Ling/galgaev/quran/MyApp;->visualAya:Ling/galgaev/quran/Q_VisualAya;

    const/16 p1, 0x9

    .line 192
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_VisualAya;->supportRequestWindowFeature(I)Z

    .line 196
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x80

    invoke-virtual {p1, v0}, Landroid/view/Window;->addFlags(I)V

    .line 198
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    .line 199
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, 0x7f06002f

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 202
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getSupportActionBar()Landroidx/appcompat/app/ActionBar;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->actionBar:Landroidx/appcompat/app/ActionBar;

    .line 204
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->actionBar:Landroidx/appcompat/app/ActionBar;

    new-instance v0, Landroid/graphics/drawable/ColorDrawable;

    const-string v1, "#80000000"

    invoke-static {v1}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v1

    invoke-direct {v0, v1}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    .line 205
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->actionBar:Landroidx/appcompat/app/ActionBar;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    const p1, 0x7f0c00d6

    .line 210
    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_VisualAya;->setContentView(I)V

    .line 217
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->cResolver:Landroid/content/ContentResolver;

    .line 220
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getWindow()Landroid/view/Window;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->window:Landroid/view/Window;

    .line 222
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    .line 223
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 224
    invoke-virtual {p1, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 225
    iget p1, v1, Landroid/graphics/Point;->x:I

    iput p1, p0, Ling/galgaev/quran/Q_VisualAya;->disWidth:I

    .line 226
    iget p1, v1, Landroid/graphics/Point;->y:I

    iput p1, p0, Ling/galgaev/quran/Q_VisualAya;->disHeight:I

    .line 228
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Q_VisualAya disWidth  "

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/Q_VisualAya;->disWidth:I

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "myLogs"

    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 229
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Q_VisualAya disHeight  "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/Q_VisualAya;->disHeight:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x0

    const-string v1, "pref_Quran_Visual"

    .line 241
    invoke-virtual {p0, v1, p1}, Ling/galgaev/quran/Q_VisualAya;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    .line 242
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->perviiPuskCheck()V

    .line 243
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    const v1, 0x7f01000c

    .line 245
    invoke-static {p0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->animIN:Landroid/view/animation/Animation;

    const v1, 0x7f01000d

    .line 246
    invoke-static {p0, v1}, Landroid/view/animation/AnimationUtils;->loadAnimation(Landroid/content/Context;I)Landroid/view/animation/Animation;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->animOUT:Landroid/view/animation/Animation;

    .line 258
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "nomerSuri"

    .line 259
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    const-string v2, "nomerAya"

    .line 260
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    const/4 v2, -0x1

    const-string v3, "nomerAyaEND"

    .line 262
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v8

    const-string v3, "chtecQurana"

    .line 263
    invoke-virtual {v1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    const-string v3, "rolikBackVer"

    .line 264
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/Q_VisualAya;->videoBackRolikVer:I

    .line 266
    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getKol_aya_v_surah()[I

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->kol_ayatov:[I

    .line 273
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->zagruz()V

    .line 274
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getSuraFromResourcesToString()V

    .line 275
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->kakoiTextVibran_RU_AR()V

    .line 276
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->checkPermissonsForPlay()V

    const v1, 0x7f09019f

    .line 281
    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    const v3, 0x7f0902b7

    .line 283
    invoke-virtual {p0, v3}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/SeekBar;

    const v4, 0x7f090362

    .line 284
    invoke-virtual {p0, v4}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    const v5, 0x7f0901a0

    .line 285
    invoke-virtual {p0, v5}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v5

    move-object v11, v5

    check-cast v11, Landroid/widget/LinearLayout;

    const v5, 0x7f0900c0

    .line 288
    invoke-virtual {p0, v5}, Ling/galgaev/quran/Q_VisualAya;->findViewById(I)Landroid/view/View;

    move-result-object v5

    check-cast v5, Ling/galgaev/quran/Q_VisualAya$Content;

    iput-object v5, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    .line 291
    iget-object v5, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    if-ne v8, v2, :cond_1

    const/4 v6, 0x0

    goto :goto_0

    :cond_1
    const/4 v6, 0x1

    :goto_0
    invoke-virtual {v5, v1, v3, v4, v6}, Ling/galgaev/quran/Q_VisualAya$Content;->init(Landroid/widget/LinearLayout;Landroid/widget/SeekBar;Landroid/widget/TextView;Z)V

    .line 292
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->bokovayaPanel()V

    .line 295
    iget-object v4, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    if-nez v4, :cond_3

    if-ne v8, v2, :cond_2

    .line 299
    iget p1, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    add-int/2addr p1, v0

    iput p1, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    .line 300
    new-instance p1, Ling/galgaev/quran/common/PlayQuran_Visual;

    iget v0, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    iget v2, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    iget-object v3, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-direct {p1, p0, v0, v2, v3}, Ling/galgaev/quran/common/PlayQuran_Visual;-><init>(Landroid/content/Context;IILing/galgaev/quran/Q_VisualAya$Content;)V

    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    .line 303
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->txtFon:Ljava/lang/String;

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya;->setBackTextSwitcher(Ljava/lang/String;)V

    .line 304
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->videoFon:Ljava/lang/String;

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z

    goto :goto_1

    .line 308
    :cond_2
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya;->isNiceReadMode:Z

    .line 309
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->actionBar:Landroidx/appcompat/app/ActionBar;

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/ActionBar;->setDisplayHomeAsUpEnabled(Z)V

    .line 310
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->niceReadVideoClipInit()V

    .line 314
    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->h:Landroid/os/Handler;

    .line 316
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->h:Landroid/os/Handler;

    new-instance v0, Ling/galgaev/quran/Q_VisualAya$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/Q_VisualAya$1;-><init>(Ling/galgaev/quran/Q_VisualAya;)V

    const-wide/16 v4, 0x1f4

    invoke-virtual {p1, v0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 326
    new-instance p1, Ling/galgaev/quran/common/PlayQuran_Visual;

    iget v6, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    iget v7, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    iget-object v10, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    move-object v4, p1

    move-object v5, p0

    invoke-direct/range {v4 .. v10}, Ling/galgaev/quran/common/PlayQuran_Visual;-><init>(Landroid/content/Context;IIILjava/lang/String;Ling/galgaev/quran/Q_VisualAya$Content;)V

    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    const/16 p1, 0x8

    .line 328
    invoke-virtual {v11, p1}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 329
    invoke-virtual {v3, p1}, Landroid/widget/SeekBar;->setVisibility(I)V

    const/16 p1, 0xc8

    .line 332
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_VisualAya;->setBrightness(I)V

    .line 338
    :cond_3
    :goto_1
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iget v0, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    iget v2, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    iget-object v3, p0, Ling/galgaev/quran/Q_VisualAya;->kol_ayatov:[I

    iget-object v4, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {p1, v0, v2, v3, v4}, Ling/galgaev/quran/Q_VisualAya$Content;->setData(II[ILing/galgaev/quran/common/PlayQuran_Visual;)V

    .line 342
    iget p1, p0, Ling/galgaev/quran/Q_VisualAya;->basarTxt:I

    invoke-static {p1}, Landroid/graphics/Color;->red(I)I

    move-result p1

    .line 343
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya;->basarTxt:I

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v0

    .line 344
    iget v2, p0, Ling/galgaev/quran/Q_VisualAya;->basarTxt:I

    invoke-static {v2}, Landroid/graphics/Color;->blue(I)I

    move-result v2

    const/4 v3, 0x3

    new-array v3, v3, [F

    .line 347
    invoke-static {p1, v0, v2, v3}, Landroid/graphics/Color;->RGBToHSV(III[F)V

    .line 349
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iput-object v3, p1, Ling/galgaev/quran/Q_VisualAya$Content;->hsvColor:[F

    .line 354
    invoke-direct {p0, v1}, Ling/galgaev/quran/Q_VisualAya;->polozhenieUIPaneliUpravleniyaPlayera(Landroid/widget/LinearLayout;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 4

    .line 989
    iput-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->menu:Landroid/view/Menu;

    .line 990
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0014

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const v0, 0x7f090160

    .line 993
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 995
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "isColorBrightnessLinesOn"

    const/4 v3, 0x1

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 996
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 997
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    if-eqz v0, :cond_0

    .line 998
    iput-boolean v1, v0, Ling/galgaev/quran/Q_VisualAya$Content;->isTextUIChangesON:Z

    .line 1001
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method protected onDestroy()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya onDestroy()"

    .line 1670
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1671
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->destroyPlayer()V

    const-string v0, "pref_Quran_Visual"

    const/4 v1, 0x0

    .line 1672
    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/Q_VisualAya;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 1674
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->killSoundBack()V

    .line 1675
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method protected onNewIntent(Landroid/content/Intent;)V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, " Q_VisualAya onNewIntent(Intent intent) "

    .line 1613
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    const-string v1, "nomerSuri"

    .line 1615
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "nomerAya"

    const/4 v3, 0x0

    .line 1616
    invoke-virtual {p1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    add-int/2addr v2, v0

    .line 1617
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_Visual;->resumePlayerSD(II)V

    .line 1619
    invoke-virtual {p0, v1, v2}, Ling/galgaev/quran/Q_VisualAya;->changeVisaulAya(II)V

    .line 1620
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onNewIntent(Landroid/content/Intent;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .line 1158
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1159
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const/4 v2, 0x1

    sparse-switch v1, :sswitch_data_0

    packed-switch v1, :pswitch_data_0

    packed-switch v1, :pswitch_data_1

    packed-switch v1, :pswitch_data_2

    packed-switch v1, :pswitch_data_3

    packed-switch v1, :pswitch_data_4

    packed-switch v1, :pswitch_data_5

    goto/16 :goto_1

    :pswitch_0
    const-string v0, "vulkan.ryd"

    .line 1258
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto/16 :goto_1

    :pswitch_1
    const-string v0, "skywaves.ryd"

    .line 1263
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto/16 :goto_1

    :pswitch_2
    const-string v0, "sky.ryd"

    .line 1238
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto/16 :goto_1

    :pswitch_3
    const-string v0, "lava.ryd"

    .line 1253
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto/16 :goto_1

    :pswitch_4
    const-string v0, "icesevsiyan.ryd"

    .line 1271
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto/16 :goto_1

    :pswitch_5
    const-string v0, "cosmo_sun.ryd"

    .line 1243
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto/16 :goto_1

    :pswitch_6
    const-string v0, "cosmo_earth.ryd"

    .line 1248
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto/16 :goto_1

    :pswitch_7
    const-string v0, "blacksky.ryd"

    .line 1267
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto/16 :goto_1

    :pswitch_8
    const-string v0, "Stop"

    .line 1223
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto/16 :goto_1

    :pswitch_9
    const-string v0, "local 1"

    .line 1228
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setVideoBackground(Ljava/lang/String;)Z

    move-result v0

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    goto/16 :goto_1

    .line 1279
    :pswitch_a
    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.GET_CONTENT"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "android.intent.category.OPENABLE"

    .line 1280
    invoke-virtual {v0, v1}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "video/*"

    .line 1281
    invoke-virtual {v0, v1}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    .line 1282
    iget v1, p0, Ling/galgaev/quran/Q_VisualAya;->CHOOSE_FILE_REQUEST:I

    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/Q_VisualAya;->startActivityForResult(Landroid/content/Intent;I)V

    goto/16 :goto_1

    .line 1319
    :pswitch_b
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "isColorBrightnessLinesOn"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v2

    .line 1320
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iput-boolean v0, v2, Ling/galgaev/quran/Q_VisualAya$Content;->isTextUIChangesON:Z

    .line 1321
    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 1322
    iget-object v2, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    .line 1323
    invoke-interface {v2, v1, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 1324
    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1327
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0426\u0432\u0435\u0442 \u0438 \u0418\u043d\u0442\u0435\u043d\u0441\u0438\u0432\u043d\u043e\u0441\u0442\u044c <BR>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    if-eqz v0, :cond_0

    const-string v0, "<b>\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u044b"

    goto :goto_0

    :cond_0
    const-string v0, "<b>\u041e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u044b"

    :goto_0
    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->showVaiToast(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 1332
    :pswitch_c
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1334
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-object v1, v1, Ling/galgaev/quran/Q_VisualAya$Content;->hsvColor:[F

    invoke-static {v1}, Landroid/graphics/Color;->HSVToColor([F)I

    move-result v1

    const-string v2, "colorFont_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1336
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->videoFon:Ljava/lang/String;

    const-string v2, "video_back"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1337
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->txtFon:Ljava/lang/String;

    const-string v2, "txt_back"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 1338
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "\u0421\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u044b \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u041f\u043e \u0423\u043c\u043e\u043b\u0447\u0430\u043d\u0438\u044e"

    .line 1339
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->showVaiToast(Ljava/lang/String;)V

    goto/16 :goto_1

    :pswitch_d
    const-string v0, "txt_background_translucent"

    .line 1292
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setBackTextSwitcher(Ljava/lang/String;)V

    goto/16 :goto_1

    :pswitch_e
    const-string v0, "txt_background_stoke"

    .line 1296
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setBackTextSwitcher(Ljava/lang/String;)V

    goto/16 :goto_1

    :pswitch_f
    const-string v0, "txt_background_simple_black"

    .line 1300
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setBackTextSwitcher(Ljava/lang/String;)V

    goto/16 :goto_1

    :pswitch_10
    const-string v0, "txt_background_none"

    .line 1288
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->setBackTextSwitcher(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 1182
    :pswitch_11
    sget-object v0, Ling/galgaev/quran/Q_VisualAya;->BACK_SOUND_NOISE:[Ljava/lang/String;

    const/4 v1, 0x5

    aget-object v0, v0, v1

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->startAudioBack(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 1179
    :pswitch_12
    sget-object v0, Ling/galgaev/quran/Q_VisualAya;->BACK_SOUND_NOISE:[Ljava/lang/String;

    const/4 v1, 0x4

    aget-object v0, v0, v1

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->startAudioBack(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 1176
    :pswitch_13
    sget-object v0, Ling/galgaev/quran/Q_VisualAya;->BACK_SOUND_NOISE:[Ljava/lang/String;

    const/4 v1, 0x3

    aget-object v0, v0, v1

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->startAudioBack(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 1173
    :pswitch_14
    sget-object v0, Ling/galgaev/quran/Q_VisualAya;->BACK_SOUND_NOISE:[Ljava/lang/String;

    const/4 v1, 0x2

    aget-object v0, v0, v1

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->startAudioBack(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 1170
    :pswitch_15
    sget-object v0, Ling/galgaev/quran/Q_VisualAya;->BACK_SOUND_NOISE:[Ljava/lang/String;

    aget-object v0, v0, v2

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->startAudioBack(Ljava/lang/String;)V

    goto/16 :goto_1

    .line 1167
    :pswitch_16
    sget-object v0, Ling/galgaev/quran/Q_VisualAya;->BACK_SOUND_NOISE:[Ljava/lang/String;

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->startAudioBack(Ljava/lang/String;)V

    goto :goto_1

    .line 1164
    :pswitch_17
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->killSoundBack()V

    goto :goto_1

    .line 1350
    :pswitch_18
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->showHelp()V

    goto :goto_1

    .line 1195
    :pswitch_19
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->sharePic()V

    goto :goto_1

    .line 1354
    :pswitch_1a
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->finish()V

    goto :goto_1

    .line 1305
    :pswitch_1b
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-boolean v1, v0, Ling/galgaev/quran/Q_VisualAya$Content;->isDynColor:Z

    xor-int/2addr v1, v2

    iput-boolean v1, v0, Ling/galgaev/quran/Q_VisualAya$Content;->isDynColor:Z

    .line 1306
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-boolean v0, v0, Ling/galgaev/quran/Q_VisualAya$Content;->isDynColor:Z

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 1308
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iget-boolean v0, v0, Ling/galgaev/quran/Q_VisualAya$Content;->isDynColor:Z

    if-eqz v0, :cond_1

    .line 1310
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    const v1, 0x3e4ccccd    # 0.2f

    invoke-static {v0, v1}, Ling/galgaev/quran/Q_VisualAya$Content;->access$302(Ling/galgaev/quran/Q_VisualAya$Content;F)F

    .line 1313
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    const/16 v1, 0x168

    invoke-direct {p0, v1}, Ling/galgaev/quran/Q_VisualAya;->getRandomInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_VisualAya$Content;->changeTextColorRealTime(I)V

    goto :goto_1

    .line 1161
    :sswitch_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->ShowDialog()V

    goto :goto_1

    .line 1199
    :sswitch_1
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->shareAudio()V

    goto :goto_1

    .line 1217
    :sswitch_2
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->startChangePrefText()V

    goto :goto_1

    .line 1345
    :sswitch_3
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    const v1, 0x800003

    invoke-virtual {v0, v1}, Landroidx/drawerlayout/widget/DrawerLayout;->openDrawer(I)V

    goto :goto_1

    .line 1187
    :sswitch_4
    const-class v1, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 1188
    iget v1, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    const-string v3, "nomerSuri"

    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1189
    iget v1, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    sub-int/2addr v1, v2

    const-string v2, "nomerAya"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1190
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->startActivity(Landroid/content/Intent;)V

    .line 1359
    :goto_1
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    :sswitch_data_0
    .sparse-switch
        0x102002c -> :sswitch_4
        0x7f090132 -> :sswitch_3
        0x7f090141 -> :sswitch_2
        0x7f090146 -> :sswitch_1
        0x7f09014f -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x7f09012a
        :pswitch_1b
        :pswitch_1a
    .end packed-switch

    :pswitch_data_1
    .packed-switch 0x7f090149
        :pswitch_19
        :pswitch_18
    .end packed-switch

    :pswitch_data_2
    .packed-switch 0x7f090151
        :pswitch_17
        :pswitch_16
        :pswitch_15
        :pswitch_14
        :pswitch_13
        :pswitch_12
        :pswitch_11
    .end packed-switch

    :pswitch_data_3
    .packed-switch 0x7f09015a
        :pswitch_10
        :pswitch_f
        :pswitch_e
        :pswitch_d
    .end packed-switch

    :pswitch_data_4
    .packed-switch 0x7f09015f
        :pswitch_c
        :pswitch_b
    .end packed-switch

    :pswitch_data_5
    .packed-switch 0x7f090165
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onPause()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya onPause()"

    .line 1649
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1650
    iget v0, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    iget v1, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/Q_VisualAya;->saveLastSuraAyaNum(II)V

    .line 1651
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    .line 151
    aget p2, p3, p1

    if-nez p2, :cond_0

    goto :goto_0

    .line 154
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "\u041d\u0435\u0442 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u044f \u043d\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0444\u0430\u0439\u043b\u0430, \u0410\u0443\u0434\u0438\u043e \u043d\u0435 \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u043e"

    invoke-static {p2, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 157
    :cond_1
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    :goto_0
    return-void
.end method

.method protected onRestart()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya onRestart()"

    .line 1656
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1658
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onRestart()V

    return-void
.end method

.method protected onResume()V
    .locals 3

    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya onResume()"

    .line 1632
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x1

    .line 1633
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya;->isActivityResumed:Z

    .line 1634
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->listMixPlayerKill()V

    .line 1635
    iget-boolean v1, p0, Ling/galgaev/quran/Q_VisualAya;->needShowMenuWhenReturn:Z

    if-eqz v1, :cond_0

    .line 1636
    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/Q_VisualAya$Content;->setNavVisibility(Z)V

    const/4 v0, 0x0

    .line 1637
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya;->needShowMenuWhenReturn:Z

    .line 1641
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    iget v1, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    iget v2, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/common/PlayQuran_Visual;->resumePlayerSD(II)V

    .line 1643
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iput-object p0, v0, Ling/galgaev/quran/MyApp;->visualAya:Ling/galgaev/quran/Q_VisualAya;

    .line 1644
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    .line 2740
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Q_VisualAya \u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u043f\u043e\u043c\u0435\u043d\u044f\u043b\u0438\u0441\u044c "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "lastSura"

    .line 2742
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    const-string v0, "lastAya"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr p1, v0

    const-string v0, "audio_back_vol"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    or-int/2addr p1, p2

    if-eqz p1, :cond_0

    return-void

    .line 2745
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->zagruz()V

    .line 2754
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {p1}, Ling/galgaev/quran/Q_VisualAya$Content;->access$700(Ling/galgaev/quran/Q_VisualAya$Content;)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    iget-object p2, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {p2}, Ling/galgaev/quran/Q_VisualAya$Content;->access$800(Ling/galgaev/quran/Q_VisualAya$Content;)Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    and-int/2addr p1, p2

    if-eqz p1, :cond_1

    .line 2755
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->kakoiTextVibran_RU_AR()V

    .line 2756
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-virtual {p1}, Ling/galgaev/quran/Q_VisualAya$Content;->textLanguageChanged()V

    .line 2758
    iget-object p1, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-virtual {p1}, Ling/galgaev/quran/Q_VisualAya$Content;->changeTextPref()V

    :cond_1
    return-void
.end method

.method protected onStart()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya onStart()"

    .line 1626
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1627
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya onStop()"

    .line 1663
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 1664
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya;->isActivityResumed:Z

    .line 1665
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onStop()V

    return-void
.end method

.method public perehodSura(II)V
    .locals 1

    .line 1604
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_Visual;->isPlaying()Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1605
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->playerSD:Ling/galgaev/quran/common/PlayQuran_Visual;

    invoke-virtual {v0, p1, p2}, Ling/galgaev/quran/common/PlayQuran_Visual;->setNewPOSITION(II)V

    .line 1607
    :cond_0
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/Q_VisualAya;->changeVisaulAya(II)V

    return-void
.end method

.method public playerEnd()V
    .locals 1

    .line 1731
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya$Content;->playerEnd()V

    return-void
.end method

.method public randomDynColorTextPrefer()V
    .locals 3

    .line 915
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->getRandomBoolean()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 920
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->menu:Landroid/view/Menu;

    const v1, 0x7f09012a

    invoke-interface {v0, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_0

    .line 922
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 925
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    iput-boolean v1, v0, Ling/galgaev/quran/Q_VisualAya$Content;->isDynColor:Z

    const/4 v1, 0x4

    .line 929
    invoke-direct {p0, v1}, Ling/galgaev/quran/Q_VisualAya;->getRandomInt(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v1, v2

    const v2, 0x3e4ccccd    # 0.2f

    add-float/2addr v1, v2

    invoke-static {v0, v1}, Ling/galgaev/quran/Q_VisualAya$Content;->access$302(Ling/galgaev/quran/Q_VisualAya$Content;F)F

    .line 932
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    const/16 v1, 0x168

    invoke-direct {p0, v1}, Ling/galgaev/quran/Q_VisualAya;->getRandomInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_VisualAya$Content;->changeTextColorRealTime(I)V

    :cond_1
    return-void
.end method

.method saveLastSuraAyaNum(II)V
    .locals 2

    .line 1584
    iget-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya;->isNiceReadMode:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya saveSuraAyaNum"

    .line 1587
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1591
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "lastSura"

    .line 1592
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v1, "lastAya"

    .line 1593
    invoke-interface {v0, v1, p2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1595
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1597
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    invoke-interface {p2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "last_QuranMode"

    const-string v1, "pref_Quran_Visual"

    .line 1598
    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p2

    const-string v0, "lastSuraInQuranMode"

    .line 1599
    invoke-interface {p2, v0, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public showHelp()V
    .locals 2

    const/4 v0, 0x1

    .line 2836
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya;->needShowMenuWhenReturn:Z

    .line 2838
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 2839
    const-class v1, Ling/galgaev/quran/activity/HelpVisual;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 2840
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->startActivity(Landroid/content/Intent;)V

    .line 2841
    invoke-virtual {p0}, Ling/galgaev/quran/Q_VisualAya;->hideUi()V

    return-void
.end method

.method showVaiToast(Ljava/lang/String;)V
    .locals 6

    .line 1394
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    const/16 v3, 0x50

    const/16 v4, 0x96

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    return-void
.end method

.method public startBookmarks()V
    .locals 3

    .line 1364
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1365
    const-class v1, Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 1366
    iget v1, p0, Ling/galgaev/quran/Q_VisualAya;->nomerSuri:I

    const-string v2, "nomerSuri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1367
    iget v1, p0, Ling/galgaev/quran/Q_VisualAya;->nomerAya:I

    const-string v2, "nomerAya"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 1368
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public startCaligraph()V
    .locals 1

    .line 1389
    invoke-direct {p0}, Ling/galgaev/quran/Q_VisualAya;->removeTxtBackground()V

    .line 1390
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya$Content;->animCalligraphyDemo()V

    return-void
.end method

.method public startChangePrefText()V
    .locals 3

    .line 1372
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v0}, Ling/galgaev/quran/Q_VisualAya$Content;->access$700(Ling/galgaev/quran/Q_VisualAya$Content;)Z

    move-result v0

    iget-object v1, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-static {v1}, Ling/galgaev/quran/Q_VisualAya$Content;->access$800(Ling/galgaev/quran/Q_VisualAya$Content;)Z

    move-result v1

    or-int/2addr v0, v1

    if-eqz v0, :cond_0

    const/4 v0, 0x0

    const-string v1, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0434\u043b\u044f \u0442\u0435\u043a\u0441\u0442\u0430"

    .line 1374
    invoke-static {p0, v1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Toast;->show()V

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    .line 1377
    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya;->needShowMenuWhenReturn:Z

    .line 1378
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 1379
    const-class v1, Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "otKogoPrishel"

    const-string v2, "pref_Quran_Visual"

    .line 1380
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 1381
    sget-object v1, Ling/galgaev/quran/Q_VisualAya;->imenaSHORT:[Ljava/lang/String;

    const-string v2, "imenaShort"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 1382
    sget-object v1, Ling/galgaev/quran/Q_VisualAya;->imenaFULL:[Ljava/lang/String;

    const-string v2, "imenaFull"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 1383
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_VisualAya;->startActivity(Landroid/content/Intent;)V

    .line 1384
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->mContent:Ling/galgaev/quran/Q_VisualAya$Content;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_VisualAya$Content;->hideSystemUi()V

    :goto_0
    return-void
.end method

.method zagruz()V
    .locals 5

    const-string v0, "myLogs"

    const-string v1, "Q_VisualAya zagruz()"

    .line 2783
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 2785
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "ChooseFont_Perevod"

    const-string v2, "lastFontPrefChoose"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->kakoiText:Ljava/lang/String;

    .line 2786
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_SIMPLE_EXCH:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v3, "Choose_Quran_text"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->suraResName:Ljava/lang/String;

    .line 2787
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v3, "Choose_Perevod"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->perevodResName:Ljava/lang/String;

    .line 2788
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "Bez_intervalnoe_chtenie"

    const/4 v3, 0x0

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/Q_VisualAya;->bez_interval:Z

    .line 2790
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const/16 v2, 0x28

    const-string v3, "sizeFont_arab"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->rzmArabic:I

    .line 2791
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "sizeFont_Perevod"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->rzmPerevod:I

    .line 2793
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "sizeFont_Numerator"

    const/16 v3, 0x1e

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->rzmNum:I

    .line 2795
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "colorFont_arab"

    const v3, -0xf0005

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->basarTxt:I

    .line 2796
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "video_back"

    const-string v3, "Stop"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->videoFon:Ljava/lang/String;

    .line 2797
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "txt_back"

    const-string v3, "txt_background_none"

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->txtFon:Ljava/lang/String;

    .line 2799
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "audio_back_vol"

    const/16 v3, 0xf

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->audioBackgroundValVolume:I

    .line 2805
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "sizeInterval_arab"

    const/16 v3, 0xc

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v2, 0x41200000    # 10.0f

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->intervalArabic:F

    .line 2806
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "sizeInterval_Perevod"

    const/16 v4, 0xd

    invoke-interface {v0, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v2

    iput v0, p0, Ling/galgaev/quran/Q_VisualAya;->intervalPerevod:F

    .line 2809
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    const-string v3, "ChooseFont_Arab"

    invoke-static {p0, v0, v3, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->shriftArabic:Landroid/graphics/Typeface;

    .line 2810
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    invoke-static {p0, v0, v1, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->shriftPerevod:Landroid/graphics/Typeface;

    .line 2812
    iget-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->sp_Menu:Landroid/content/SharedPreferences;

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->FONT_KEY_NUMERATOR:Ljava/lang/String;

    invoke-static {p0, v0, v1, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_VisualAya;->shriftNum:Landroid/graphics/Typeface;

    return-void
.end method
