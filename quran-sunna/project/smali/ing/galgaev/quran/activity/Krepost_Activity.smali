.class public Ling/galgaev/quran/activity/Krepost_Activity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Krepost_Activity.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;
.implements Landroid/view/View$OnClickListener;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# static fields
.field static final BROADCAST_ACTION:Ljava/lang/String; = "ing.galgaev.quran.common.PlayBonusAudio"

.field public static final BR_RESULT:Ljava/lang/String; = "result"

.field public static final BR_STATUS:Ljava/lang/String; = "status"

.field private static final IC_SHOW_STARS_OFF:I = 0x7f0801f7

.field private static final IC_SHOW_STARS_ON:I = 0x7f0801f8

.field private static final KEY_SAVE_PAGE_NUM:Ljava/lang/String; = "start_page_pos"

.field public static final KREPOST:Ljava/lang/String; = "pref_Krepost"

.field public static final imenaFULL:[Ljava/lang/String;

.field public static final imenaSHORT:[Ljava/lang/String;


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field private appBarLayout:Lcom/google/android/material/appbar/AppBarLayout;

.field bound:Z

.field br:Landroid/content/BroadcastReceiver;

.field private bt_Salhash:Landroid/widget/Button;

.field chetkiCount:I

.field private chetkiCountState:I

.field chetkiPage:[I

.field private coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field curentPagePos:I

.field private disHeight:I

.field private disWidth:I

.field private fabs:Ling/galgaev/quran/common/FABS_Common;

.field fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

.field intentBind:Landroid/content/Intent;

.field private isAudioOn:Z

.field private isBottomEnable:Z

.field private isChetkiVisible:Z

.field private isMoving:Z

.field isMovingDetectCount:I

.field isPlayerAlive:Z

.field private isSalhashON:Z

.field isShowOnlyFavorite:Z

.field private isShowPlayerPanel:Z

.field private ivPlay:Landroid/widget/ImageView;

.field private ivPlayerKill:Landroid/widget/ImageView;

.field private ivRepeat:Landroid/widget/ImageView;

.field private krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

.field private loadingPanel:Landroid/widget/LinearLayout;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private menu:Landroid/view/Menu;

.field menuSalhash:Landroid/view/MenuItem;

.field playerPanel:Landroid/widget/RelativeLayout;

.field private playerSeekBar:Landroid/widget/SeekBar;

.field playerService:Ling/galgaev/quran/service/BonusPlayerService;

.field private progressDownloadBar:Landroid/widget/ProgressBar;

.field propuskTochChangeFontSize:I

.field sConn:Landroid/content/ServiceConnection;

.field sPref:Landroid/content/SharedPreferences;

.field shareAzkarBuild:Ljava/lang/StringBuilder;

.field starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

.field start_X:F

.field start_Y:F

.field private toolbar:Landroidx/appcompat/widget/Toolbar;

.field vibrator:Landroid/os/Vibrator;

.field x:F

.field y:F


# direct methods
.method static constructor <clinit>()V
    .locals 6

    const/4 v0, 0x3

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const-string v3, "\u0410\u0440\u0430\u0431."

    aput-object v3, v1, v2

    const/4 v3, 0x1

    const-string v4, "\u0420\u0443\u0441."

    aput-object v4, v1, v3

    const/4 v4, 0x2

    const-string v5, "\u0422\u0440\u0430\u043d\u0441\u043b."

    aput-object v5, v1, v4

    .line 73
    sput-object v1, Ling/galgaev/quran/activity/Krepost_Activity;->imenaSHORT:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0410\u0440\u0430\u0431\u0441\u043a\u0438\u0439"

    aput-object v1, v0, v2

    const-string v1, "\u041f\u0435\u0440\u0435\u0432\u043e\u0434"

    aput-object v1, v0, v3

    const-string v1, "\u0422\u0440\u0430\u043d\u0441\u043b\u0438\u0442\u0435\u0440\u0430\u0301\u0446\u0438\u044f"

    aput-object v1, v0, v4

    .line 74
    sput-object v0, Ling/galgaev/quran/activity/Krepost_Activity;->imenaFULL:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 61
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "myLogs"

    .line 65
    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 82
    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isPlayerAlive:Z

    const/4 v1, 0x1

    .line 306
    iput-boolean v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isBottomEnable:Z

    .line 882
    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->bound:Z

    return-void
.end method

.method private Broadcast_Connection()V
    .locals 2

    .line 921
    new-instance v0, Ling/galgaev/quran/activity/Krepost_Activity$8;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Krepost_Activity$8;-><init>(Ling/galgaev/quran/activity/Krepost_Activity;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->br:Landroid/content/BroadcastReceiver;

    .line 988
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "ing.galgaev.quran.common.PlayBonusAudio"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 990
    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/activity/Krepost_Activity;)Z
    .locals 0

    .line 61
    iget-boolean p0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isMoving:Z

    return p0
.end method

.method static synthetic access$002(Ling/galgaev/quran/activity/Krepost_Activity;Z)Z
    .locals 0

    .line 61
    iput-boolean p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isMoving:Z

    return p1
.end method

.method static synthetic access$100(Ling/galgaev/quran/activity/Krepost_Activity;)I
    .locals 0

    .line 61
    iget p0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->disHeight:I

    return p0
.end method

.method static synthetic access$1002(Ling/galgaev/quran/activity/Krepost_Activity;Z)Z
    .locals 0

    .line 61
    iput-boolean p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isBottomEnable:Z

    return p1
.end method

.method static synthetic access$1100(Ling/galgaev/quran/activity/Krepost_Activity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 61
    iget-object p0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->loadingPanel:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$1200(Ling/galgaev/quran/activity/Krepost_Activity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 61
    iget-object p0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->progressDownloadBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$1300(Ling/galgaev/quran/activity/Krepost_Activity;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->statePause()V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/activity/Krepost_Activity;)I
    .locals 0

    .line 61
    iget p0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->disWidth:I

    return p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/activity/Krepost_Activity;)Landroid/widget/Button;
    .locals 0

    .line 61
    iget-object p0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->bt_Salhash:Landroid/widget/Button;

    return-object p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/activity/Krepost_Activity;)Landroidx/viewpager/widget/ViewPager;
    .locals 0

    .line 61
    iget-object p0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/activity/Krepost_Activity;)Landroid/widget/ImageView;
    .locals 0

    .line 61
    iget-object p0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->ivRepeat:Landroid/widget/ImageView;

    return-object p0
.end method

.method static synthetic access$600(Ling/galgaev/quran/activity/Krepost_Activity;)Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;
    .locals 0

    .line 61
    iget-object p0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    return-object p0
.end method

.method static synthetic access$700(Ling/galgaev/quran/activity/Krepost_Activity;I)V
    .locals 0

    .line 61
    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Krepost_Activity;->salhashLogic(I)V

    return-void
.end method

.method static synthetic access$800(Ling/galgaev/quran/activity/Krepost_Activity;)V
    .locals 0

    .line 61
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->statePlay()V

    return-void
.end method

.method static synthetic access$900(Ling/galgaev/quran/activity/Krepost_Activity;)Landroid/widget/SeekBar;
    .locals 0

    .line 61
    iget-object p0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->playerSeekBar:Landroid/widget/SeekBar;

    return-object p0
.end method

.method private bindServicePlayer()V
    .locals 3

    .line 889
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ing.galgaev.quran.service.BonusPlayerService"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->intentBind:Landroid/content/Intent;

    .line 891
    new-instance v0, Ling/galgaev/quran/activity/Krepost_Activity$7;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Krepost_Activity$7;-><init>(Ling/galgaev/quran/activity/Krepost_Activity;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sConn:Landroid/content/ServiceConnection;

    .line 909
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/service/BonusPlayerService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 910
    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sConn:Landroid/content/ServiceConnection;

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/activity/Krepost_Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method private crutimDownActions()V
    .locals 1

    .line 1128
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    invoke-virtual {v0}, Ling/galgaev/quran/common/FABS_Common;->scrollShow()V

    return-void
.end method

.method private crutimUpActions()V
    .locals 1

    .line 1122
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    invoke-virtual {v0}, Ling/galgaev/quran/common/FABS_Common;->scrollClose()V

    return-void
.end method

.method private fontSizeChange(F)V
    .locals 1

    .line 1132
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->fontSizeTwoFingers(F)V

    return-void
.end method

.method private hideChetki()V
    .locals 2

    .line 441
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isChetkiVisible:Z

    if-eqz v0, :cond_0

    .line 442
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->bt_Salhash:Landroid/widget/Button;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    const/4 v0, 0x0

    .line 443
    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isChetkiVisible:Z

    :cond_0
    return-void
.end method

.method private perviiPuskCheck()V
    .locals 4

    .line 102
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "perviipusk"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    .line 104
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v3, 0x1

    .line 105
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "fon_listmix"

    const-string v3, "back_36"

    .line 107
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "nightRead"

    .line 108
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 109
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-void
.end method

.method private playerPanel()V
    .locals 2

    const v0, 0x7f090218

    .line 310
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->playerPanel:Landroid/widget/RelativeLayout;

    .line 311
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->playerPanel:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    const v0, 0x7f09019e

    .line 313
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->loadingPanel:Landroid/widget/LinearLayout;

    const v0, 0x7f09021e

    .line 315
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->progressDownloadBar:Landroid/widget/ProgressBar;

    const v0, 0x7f0902ae

    .line 317
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->playerSeekBar:Landroid/widget/SeekBar;

    .line 320
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->playerSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f09017a

    .line 325
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->ivPlay:Landroid/widget/ImageView;

    const v0, 0x7f09017c

    .line 326
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->ivRepeat:Landroid/widget/ImageView;

    const v0, 0x7f090177

    .line 327
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->ivPlayerKill:Landroid/widget/ImageView;

    .line 329
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->ivPlayerKill:Landroid/widget/ImageView;

    new-instance v1, Ling/galgaev/quran/activity/Krepost_Activity$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/Krepost_Activity$2;-><init>(Ling/galgaev/quran/activity/Krepost_Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 340
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->ivPlay:Landroid/widget/ImageView;

    new-instance v1, Ling/galgaev/quran/activity/Krepost_Activity$3;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/Krepost_Activity$3;-><init>(Ling/galgaev/quran/activity/Krepost_Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 347
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->ivRepeat:Landroid/widget/ImageView;

    new-instance v1, Ling/galgaev/quran/activity/Krepost_Activity$4;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/Krepost_Activity$4;-><init>(Ling/galgaev/quran/activity/Krepost_Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private refreshAdapterData()V
    .locals 2

    .line 649
    new-instance v0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    iget-boolean v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    invoke-direct {v0, p0, v1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;-><init>(Landroid/content/Context;Z)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    .line 650
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 653
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    if-nez v0, :cond_0

    .line 654
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->curentPagePos:I

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    :cond_0
    return-void
.end method

.method private salhashButtonInit()V
    .locals 2

    const v0, 0x7f090064

    .line 231
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Button;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->bt_Salhash:Landroid/widget/Button;

    .line 232
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->bt_Salhash:Landroid/widget/Button;

    new-instance v1, Ling/galgaev/quran/activity/Krepost_Activity$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/Krepost_Activity$1;-><init>(Ling/galgaev/quran/activity/Krepost_Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-void
.end method

.method private salhashLogic(I)V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "salhashLogic"

    .line 413
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 414
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isSalhashON:Z

    if-nez v0, :cond_0

    return-void

    .line 417
    :cond_0
    iget v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiCountState:I

    const/4 v1, -0x1

    if-lez v0, :cond_1

    .line 418
    iput v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiCount:I

    .line 419
    iput v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiCountState:I

    goto :goto_0

    .line 421
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiPage:[I

    aget p1, v0, p1

    iput p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiCount:I

    .line 423
    :goto_0
    iget p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiCount:I

    if-ne p1, v1, :cond_2

    .line 424
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->hideChetki()V

    goto :goto_1

    .line 426
    :cond_2
    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Krepost_Activity;->showChetki(I)V

    :goto_1
    return-void
.end method

.method private savePagerPosition(I)V
    .locals 2

    .line 801
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    if-eqz v0, :cond_0

    return-void

    .line 804
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "start_page_pos"

    .line 805
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 806
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private setBarNight(Z)V
    .locals 1

    if-eqz p1, :cond_0

    .line 225
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    .line 226
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, 0x7f060029

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_0
    return-void
.end method

.method private setupStandartPager()V
    .locals 3

    .line 373
    new-instance v0, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    iget-boolean v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    invoke-direct {v0, p0, v1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;-><init>(Landroid/content/Context;Z)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    const v0, 0x7f0900be

    .line 374
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 377
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 378
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->curentPagePos:I

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 379
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Lcom/ToxicBakery/viewpager/transforms/RotateUpTransformer;

    invoke-direct {v1}, Lcom/ToxicBakery/viewpager/transforms/RotateUpTransformer;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Landroidx/viewpager/widget/ViewPager;->setPageTransformer(ZLandroidx/viewpager/widget/ViewPager$PageTransformer;)V

    .line 388
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ling/galgaev/quran/activity/Krepost_Activity$6;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/Krepost_Activity$6;-><init>(Ling/galgaev/quran/activity/Krepost_Activity;)V

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method private shareAskar()V
    .locals 3

    .line 659
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "myPage"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 661
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->shareAzkarBuild:Ljava/lang/StringBuilder;

    .line 662
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->getShareTextFromPager(Landroid/view/ViewGroup;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const-string v2, "\u25e2"

    .line 663
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u25b2"

    .line 664
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "\u0410\u0437\u043a\u0430\u0440"

    const-string v2, "\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f - \u0410\u0437\u043a\u0430\u0440"

    .line 665
    invoke-static {p0, v1, v0, v2}, Ling/galgaev/quran/common/SharingCommon;->share(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private showChetki(I)V
    .locals 2

    .line 433
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isChetkiVisible:Z

    if-nez v0, :cond_0

    .line 434
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->bt_Salhash:Landroid/widget/Button;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    const/4 v0, 0x1

    .line 435
    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isChetkiVisible:Z

    .line 437
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->bt_Salhash:Landroid/widget/Button;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private snackBarShow(Landroid/view/View;)V
    .locals 2

    const-string v0, "Message is deleted"

    const/4 v1, 0x0

    .line 359
    invoke-static {p1, v0, v1}, Lcom/google/android/material/snackbar/Snackbar;->make(Landroid/view/View;Ljava/lang/CharSequence;I)Lcom/google/android/material/snackbar/Snackbar;

    move-result-object p1

    new-instance v0, Ling/galgaev/quran/activity/Krepost_Activity$5;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Krepost_Activity$5;-><init>(Ling/galgaev/quran/activity/Krepost_Activity;)V

    const-string v1, "UNDO"

    .line 360
    invoke-virtual {p1, v1, v0}, Lcom/google/android/material/snackbar/Snackbar;->setAction(Ljava/lang/CharSequence;Landroid/view/View$OnClickListener;)Lcom/google/android/material/snackbar/Snackbar;

    move-result-object p1

    .line 368
    invoke-virtual {p1}, Lcom/google/android/material/snackbar/Snackbar;->show()V

    return-void
.end method

.method private statePause()V
    .locals 2

    .line 996
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->ivPlay:Landroid/widget/ImageView;

    const v1, 0x1080024

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private statePlay()V
    .locals 2

    .line 1002
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowPlayerPanel:Z

    if-eqz v0, :cond_0

    .line 1003
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->ivPlay:Landroid/widget/ImageView;

    const v1, 0x1080023

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 1004
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->playerPanel:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    :cond_0
    const/4 v0, 0x1

    .line 1007
    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isPlayerAlive:Z

    .line 1009
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->bound:Z

    if-nez v0, :cond_1

    .line 1010
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->bindServicePlayer()V

    :cond_1
    return-void
.end method

.method private unBindService()V
    .locals 1

    .line 1020
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->bound:Z

    if-nez v0, :cond_0

    return-void

    .line 1023
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sConn:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->unbindService(Landroid/content/ServiceConnection;)V

    const/4 v0, 0x0

    .line 1024
    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->bound:Z

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 1040
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->y:F

    .line 1041
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->x:F

    .line 1042
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 1043
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_5

    .line 1047
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v1, p1}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    if-eqz v0, :cond_4

    if-eq v0, v3, :cond_3

    if-eq v0, v2, :cond_0

    goto/16 :goto_0

    .line 1062
    :cond_0
    iget p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->start_Y:F

    iget v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->y:F

    iget v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->start_X:F

    iget v5, p0, Ling/galgaev/quran/activity/Krepost_Activity;->x:F

    invoke-static {p1, v0, v1, v5}, Ling/galgaev/quran/common/FingerDirection;->get(FFFF)Ling/galgaev/quran/common/FingerDirection;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 1067
    sget-object v0, Ling/galgaev/quran/activity/Krepost_Activity$9;->$SwitchMap$ing$galgaev$quran$common$FingerDirection:[I

    invoke-virtual {p1}, Ling/galgaev/quran/common/FingerDirection;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/high16 v0, 0x42480000    # 50.0f

    if-eq p1, v3, :cond_1

    if-eq p1, v2, :cond_2

    goto :goto_0

    .line 1070
    :cond_1
    iget p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->start_Y:F

    sub-float/2addr p1, v0

    iget v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->y:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_2

    .line 1071
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->crutimUpActions()V

    .line 1074
    :cond_2
    iget p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->start_Y:F

    add-float/2addr p1, v0

    iget v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->y:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_8

    .line 1075
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->crutimDownActions()V

    goto :goto_0

    .line 1084
    :cond_3
    iput v4, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isMovingDetectCount:I

    goto :goto_0

    .line 1056
    :cond_4
    iget p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->y:F

    iput p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->start_Y:F

    .line 1057
    iget p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->x:F

    iput p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->start_X:F

    goto :goto_0

    :cond_5
    if-ne v1, v2, :cond_8

    .line 1090
    iget v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isMovingDetectCount:I

    add-int/2addr v1, v3

    iput v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isMovingDetectCount:I

    const/16 v5, 0x17

    if-ge v1, v5, :cond_6

    return v4

    .line 1093
    :cond_6
    iget v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->propuskTochChangeFontSize:I

    add-int/2addr v1, v3

    iput v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->propuskTochChangeFontSize:I

    .line 1094
    iget v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->propuskTochChangeFontSize:I

    if-le v1, v3, :cond_7

    .line 1095
    iput v4, p0, Ling/galgaev/quran/activity/Krepost_Activity;->propuskTochChangeFontSize:I

    return v4

    :cond_7
    and-int/lit8 v1, v0, 0x8

    .line 1100
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    if-ne v0, v2, :cond_8

    const/4 v0, -0x1

    if-eq v1, v0, :cond_8

    .line 1108
    :try_start_1
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v0, p1

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->fontSizeChange(F)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    const-string p1, "myLogs"

    const-string v0, ", IllegalArgumentException"

    .line 1111
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_0
    return v4
.end method

.method public getShareTextFromPager(Landroid/view/ViewGroup;)Ljava/lang/String;
    .locals 6

    .line 672
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_3

    .line 675
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 676
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_1

    .line 679
    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getId()I

    move-result v3

    const v4, 0x7f0903c3

    const-string v5, "\n \n"

    if-ne v3, v4, :cond_0

    .line 681
    invoke-virtual {v2}, Landroid/widget/TextView;->getVisibility()I

    move-result v3

    if-nez v3, :cond_2

    .line 682
    iget-object v3, p0, Ling/galgaev/quran/activity/Krepost_Activity;->shareAzkarBuild:Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/String;->toUpperCase()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 685
    :cond_0
    iget-object v3, p0, Ling/galgaev/quran/activity/Krepost_Activity;->shareAzkarBuild:Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 688
    :cond_1
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_2

    .line 689
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Ling/galgaev/quran/activity/Krepost_Activity;->getShareTextFromPager(Landroid/view/ViewGroup;)Ljava/lang/String;

    :cond_2
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 693
    :cond_3
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->shareAzkarBuild:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public killPlayer()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Names_Activity - unBindService K I L L play"

    .line 1014
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1015
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->unBindService()V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 747
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->killPlayer()V

    .line 748
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 821
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 858
    :pswitch_0
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->shareAskar()V

    goto :goto_0

    .line 853
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {p1}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    goto :goto_0

    .line 829
    :pswitch_2
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    .line 832
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    if-eqz v0, :cond_0

    .line 833
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarCorrectedNum(I)I

    move-result v0

    const/4 v1, -0x1

    if-ne v0, v1, :cond_1

    const/4 p1, 0x0

    .line 835
    iput-boolean p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    .line 836
    new-instance p1, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    invoke-direct {p1, p0, v0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;-><init>(Landroid/content/Context;Z)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    .line 837
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    goto :goto_0

    :cond_0
    move v0, p1

    .line 842
    :cond_1
    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/common/PrefStarsCommon;->addOrRemoveStar(I)V

    .line 844
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    if-eqz v0, :cond_2

    .line 845
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->refreshAdapterData()V

    .line 846
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    :cond_2
    :goto_0
    return-void

    :pswitch_data_0
    .packed-switch 0x7f0900e7
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 4

    .line 115
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 117
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 119
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    const-string v0, "vibrator"

    .line 126
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Vibrator;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->vibrator:Landroid/os/Vibrator;

    const v0, 0x7f0c0078

    .line 128
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->setContentView(I)V

    const v0, 0x7f090003

    .line 131
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    const v0, 0x7f090045

    .line 132
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/appbar/AppBarLayout;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->appBarLayout:Lcom/google/android/material/appbar/AppBarLayout;

    const v0, 0x7f090329

    .line 135
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 136
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    if-eqz p1, :cond_1

    const-string v0, "OnlyStars"

    .line 157
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 158
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    :cond_0
    const-string v0, "SalhashCount"

    .line 160
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 161
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiCountState:I

    .line 162
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "chetkiCount chetkiCount chetkiCount chetkiCount chetkiCount     "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiCount:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 166
    :cond_1
    new-instance p1, Ling/galgaev/quran/common/FABS_Common;

    invoke-direct {p1, p0}, Ling/galgaev/quran/common/FABS_Common;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    .line 168
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->salhashButtonInit()V

    .line 172
    new-instance p1, Ling/galgaev/quran/common/ThemeFontsConfig;

    const-string v0, "pref_Krepost"

    invoke-direct {p1, p0, v0}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    const/4 p1, 0x0

    .line 174
    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/activity/Krepost_Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    .line 176
    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "nightRead"

    invoke-interface {v1, v2, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    .line 177
    invoke-direct {p0, v1}, Ling/galgaev/quran/activity/Krepost_Activity;->setBarNight(Z)V

    .line 179
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->perviiPuskCheck()V

    .line 180
    new-instance v1, Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-direct {v1, p0, v0}, Ling/galgaev/quran/common/PrefStarsCommon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

    .line 182
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "salhashON"

    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isSalhashON:Z

    .line 183
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "audioON"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isAudioOn:Z

    .line 184
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "mediaPanelON"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowPlayerPanel:Z

    .line 186
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "fon_listmix"

    const-string v2, "back_9"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 187
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "drawable"

    const-string v3, "ing.galgaev.quran"

    invoke-virtual {v1, v0, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 188
    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v1, v0}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setBackgroundResource(I)V

    .line 190
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "page"

    .line 191
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->curentPagePos:I

    .line 194
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0335f9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiPage:[I

    .line 197
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->bt_Salhash:Landroid/widget/Button;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/widget/Button;->setVisibility(I)V

    .line 198
    iput-boolean p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isChetkiVisible:Z

    .line 202
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->setupStandartPager()V

    .line 205
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 206
    iget p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->curentPagePos:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Krepost_Activity;->savePagerPosition(I)V

    .line 208
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->playerPanel()V

    .line 209
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->bindServicePlayer()V

    .line 210
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->Broadcast_Connection()V

    .line 213
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object p1

    invoke-interface {p1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p1

    .line 214
    new-instance v0, Landroid/graphics/Point;

    invoke-direct {v0}, Landroid/graphics/Point;-><init>()V

    .line 215
    invoke-virtual {p1, v0}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 216
    iget p1, v0, Landroid/graphics/Point;->x:I

    iput p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->disWidth:I

    .line 217
    iget p1, v0, Landroid/graphics/Point;->y:I

    iput p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->disHeight:I

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 3

    .line 453
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0006

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const v0, 0x7f090140

    .line 455
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 456
    iget-boolean v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    const v1, 0x7f09013a

    .line 458
    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->menuSalhash:Landroid/view/MenuItem;

    .line 459
    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->menuSalhash:Landroid/view/MenuItem;

    iget-boolean v2, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isSalhashON:Z

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    const v1, 0x7f090139

    .line 461
    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    .line 462
    iget-boolean v2, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowPlayerPanel:Z

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    const v1, 0x7f090138

    .line 465
    invoke-interface {p1, v1}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v1

    .line 466
    iget-boolean v2, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isAudioOn:Z

    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 468
    iget-boolean v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    if-eqz v1, :cond_0

    const v1, 0x7f0801f8

    .line 469
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 471
    :cond_0
    iput-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->menu:Landroid/view/Menu;

    .line 473
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method protected onDestroy()V
    .locals 1

    .line 791
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 793
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->unBindService()V

    .line 795
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public onOffsetChanged(Lcom/google/android/material/appbar/AppBarLayout;I)V
    .locals 0

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 8

    .line 483
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const-string v1, "pref_Krepost"

    const-string v2, "otKogoPrishel"

    const/16 v3, 0x96

    const-string v4, "AudioPackNum"

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/4 v7, 0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_2

    .line 537
    :sswitch_0
    invoke-static {p0}, Ling/galgaev/quran/common/SharingCommon;->shareAPP(Landroid/content/Context;)V

    goto/16 :goto_2

    .line 625
    :sswitch_1
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 626
    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    iget-object v2, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v2

    invoke-virtual {v1, v2}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->makeTitle(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "title"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "reminder_format"

    .line 627
    invoke-virtual {v0, v1, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 628
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "link"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 629
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_2

    .line 543
    :sswitch_2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 544
    const-class v3, Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 545
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 546
    sget-object v1, Ling/galgaev/quran/activity/Krepost_Activity;->imenaSHORT:[Ljava/lang/String;

    const-string v2, "imenaShort"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 547
    sget-object v1, Ling/galgaev/quran/activity/Krepost_Activity;->imenaFULL:[Ljava/lang/String;

    const-string v2, "imenaFull"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 548
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_2

    .line 578
    :sswitch_3
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    if-nez v0, :cond_0

    .line 579
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->savePagerPosition(I)V

    .line 584
    :cond_0
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    xor-int/2addr v0, v7

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    .line 586
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    const v1, 0x7f0801f7

    if-eqz v0, :cond_2

    .line 588
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {v0, v6}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarCorrectedNum(I)I

    move-result v0

    const/4 v2, -0x1

    const/16 v4, 0x30

    if-ne v0, v2, :cond_1

    .line 590
    iput-boolean v6, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    .line 591
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    const-string v2, "\u0423 \u0432\u0430\u0441 \u043d\u0435\u0442 \u0417\u0430\u043a\u043b\u0430\u0434\u043e\u043a"

    invoke-direct {v0, p0, v2, v4, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 592
    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    goto :goto_0

    .line 595
    :cond_1
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    const-string v1, "\u0422\u043e\u043b\u044c\u043a\u043e \u0438\u0437\u0431\u0440\u0430\u043d\u043d\u044b\u0435 \u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0438"

    invoke-direct {v0, p0, v1, v4, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    const v0, 0x7f0801f8

    .line 596
    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    goto :goto_0

    .line 600
    :cond_2
    invoke-interface {p1, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 603
    :goto_0
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 605
    invoke-direct {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->refreshAdapterData()V

    goto/16 :goto_2

    .line 554
    :sswitch_4
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "nightRead"

    invoke-interface {v0, v3, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    .line 555
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {v0}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    .line 558
    :cond_3
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 559
    const-class v3, Ling/galgaev/quran/activity/PrefFastBack;

    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 560
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 562
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_2

    .line 509
    :sswitch_5
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "salhashON"

    invoke-interface {v0, v1, v6}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v7

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isSalhashON:Z

    .line 510
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isSalhashON:Z

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 512
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v2, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isSalhashON:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 514
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->bt_Salhash:Landroid/widget/Button;

    invoke-virtual {v0, v5}, Landroid/widget/Button;->setVisibility(I)V

    .line 515
    iput-boolean v6, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isChetkiVisible:Z

    .line 516
    iget v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->curentPagePos:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->salhashLogic(I)V

    goto/16 :goto_2

    .line 530
    :sswitch_6
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "mediaPanelON"

    invoke-interface {v0, v1, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v7

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowPlayerPanel:Z

    .line 531
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowPlayerPanel:Z

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 532
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v2, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowPlayerPanel:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 533
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->playerPanel:Landroid/widget/RelativeLayout;

    iget-boolean v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowPlayerPanel:Z

    if-eqz v1, :cond_4

    goto :goto_1

    :cond_4
    const/16 v5, 0x8

    :goto_1
    invoke-virtual {v0, v5}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    goto/16 :goto_2

    .line 522
    :sswitch_7
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v1, "audioON"

    invoke-interface {v0, v1, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v7

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isAudioOn:Z

    .line 523
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isAudioOn:Z

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 524
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v2, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isAudioOn:Z

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    goto :goto_2

    .line 567
    :sswitch_8
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 568
    const-class v1, Ling/galgaev/quran/download/Frag_box_Download;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "openFrag"

    .line 569
    invoke-virtual {v0, v1, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 570
    iget-object v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v1, v4, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    const-string v2, "version"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 571
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_2

    .line 487
    :sswitch_9
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->bound:Z

    if-eqz v0, :cond_5

    const-string v0, "myLogs"

    const-string v1, "Krepost_Activity  bound service item_change_audio_pack!!"

    .line 488
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 489
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/service/BonusPlayerService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "PLAYER_DO"

    const-string v2, "stop"

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    .line 490
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->killPlayer()V

    .line 493
    :cond_5
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0, v4, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-ne v0, v7, :cond_6

    const/4 v7, 0x2

    .line 499
    :cond_6
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 500
    invoke-interface {v0, v4, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 501
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 502
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->zagruz()V

    .line 504
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0427\u0442\u0435\u0446 "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const/16 v2, 0x50

    invoke-direct {v0, p0, v1, v2, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    .line 644
    :goto_2
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f090121 -> :sswitch_9
        0x7f090129 -> :sswitch_8
        0x7f090138 -> :sswitch_7
        0x7f090139 -> :sswitch_6
        0x7f09013a -> :sswitch_5
        0x7f09013f -> :sswitch_4
        0x7f090140 -> :sswitch_3
        0x7f090141 -> :sswitch_2
        0x7f090144 -> :sswitch_1
        0x7f090148 -> :sswitch_0
    .end sparse-switch
.end method

.method protected onPause()V
    .locals 1

    .line 778
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 780
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->appBarLayout:Lcom/google/android/material/appbar/AppBarLayout;

    invoke-virtual {v0, p0}, Lcom/google/android/material/appbar/AppBarLayout;->removeOnOffsetChangedListener(Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;)V

    .line 783
    iget v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->curentPagePos:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->savePagerPosition(I)V

    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 0

    .line 752
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .locals 1

    .line 759
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    .line 761
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->appBarLayout:Lcom/google/android/material/appbar/AppBarLayout;

    invoke-virtual {v0, p0}, Lcom/google/android/material/appbar/AppBarLayout;->addOnOffsetChangedListener(Lcom/google/android/material/appbar/AppBarLayout$OnOffsetChangedListener;)V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 3

    const-string v0, "myLogs"

    const-string v1, "onSaveInstanceState"

    .line 768
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 769
    iget-boolean v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->isShowOnlyFavorite:Z

    const-string v2, "OnlyStars"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->putBoolean(Ljava/lang/String;Z)V

    .line 770
    iget v1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiCount:I

    const-string v2, "SalhashCount"

    invoke-virtual {p1, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 771
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "chetkiCount chetkiCount chetkiCount chetkiCount onSaveInstanceState     "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/activity/Krepost_Activity;->chetkiCount:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 773
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 5

    const-string v0, "start_page_pos"

    .line 699
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const-string v0, "colorFont_"

    .line 702
    invoke-virtual {p2, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    const-string v1, "myLogs"

    if-eqz v0, :cond_1

    .line 703
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0418\u0437\u043c\u0435\u043d\u0438\u043b\u0438 \u0446\u0432\u0435\u0442  key = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 704
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->changeVISIBILITY()V

    .line 705
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;->notifyDataSetChanged()V

    return-void

    :cond_1
    const-string v0, "fon_listmix"

    .line 709
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "back_9"

    .line 710
    invoke-interface {p1, v0, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 711
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Krepost_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    const-string v3, "drawable"

    const-string v4, "ing.galgaev.quran"

    invoke-virtual {v2, v0, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 712
    iget-object v2, p0, Ling/galgaev/quran/activity/Krepost_Activity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v2, v0}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setBackgroundResource(I)V

    :cond_2
    const-string v0, "nightRead"

    .line 715
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    const/4 v3, 0x0

    if-eqz v2, :cond_3

    .line 716
    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_3

    const/4 v0, 0x1

    .line 718
    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Krepost_Activity;->setBarNight(Z)V

    :cond_3
    const-string v0, "Group_Loading"

    .line 722
    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_4

    return-void

    .line 726
    :cond_4
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Krepost onSharedPreferenceChanged  key = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 735
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-interface {p1}, Ling/galgaev/quran/intrface/MyPageInterface;->changeVISIBILITY()V

    .line 737
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    .line 738
    iget-object p2, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->krepostAdapter:Ling/galgaev/quran/adapters/KrepostPageObjectAdapter;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 739
    iget-object p2, p0, Ling/galgaev/quran/activity/Krepost_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p2, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 871
    iget-object p1, p0, Ling/galgaev/quran/activity/Krepost_Activity;->playerService:Ling/galgaev/quran/service/BonusPlayerService;

    invoke-virtual {p1}, Ling/galgaev/quran/service/BonusPlayerService;->audioPosStartChange()V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 876
    iget-object v0, p0, Ling/galgaev/quran/activity/Krepost_Activity;->playerService:Ling/galgaev/quran/service/BonusPlayerService;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-virtual {v0, p1}, Ling/galgaev/quran/service/BonusPlayerService;->setNewAudioPos(I)V

    const-string p1, "myLogs"

    const-string v0, "onStopTrackingTouch"

    .line 877
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
