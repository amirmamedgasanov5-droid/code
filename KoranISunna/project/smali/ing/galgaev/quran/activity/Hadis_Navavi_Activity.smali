.class public Ling/galgaev/quran/activity/Hadis_Navavi_Activity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Hadis_Navavi_Activity.java"

# interfaces
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;
.implements Landroid/view/View$OnClickListener;


# static fields
.field static final BROADCAST_ACTION:Ljava/lang/String; = "ing.galgaev.quran.common.PlayBonusAudio"

.field public static final BR_RESULT:Ljava/lang/String; = "result"

.field public static final BR_STATUS:Ljava/lang/String; = "status"

.field public static final HADISI:Ljava/lang/String; = "pref_SorokHadisov"

.field private static final KEY_SAVE_PAGE_NUM:Ljava/lang/String; = "start_page_pos"

.field public static final imenaFULL:[Ljava/lang/String;

.field public static final imenaSHORT:[Ljava/lang/String;

.field static isPlayerStarted:Z


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field adr40HadisovContent:[I

.field bound:Z

.field br:Landroid/content/BroadcastReceiver;

.field curentPagePos:I

.field private fabs:Ling/galgaev/quran/common/FABS_Common;

.field private fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

.field intentBind:Landroid/content/Intent;

.field private isBottomEnable:Z

.field isMovingDetectCount:I

.field private ivPlay:Landroid/widget/ImageView;

.field private ivPlayerKill:Landroid/widget/ImageView;

.field private ivRepeat:Landroid/widget/ImageView;

.field private loadingPanel:Landroid/widget/LinearLayout;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field private pageAdapter:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

.field playerPanel:Landroid/widget/RelativeLayout;

.field private playerSeekBar:Landroid/widget/SeekBar;

.field playerService:Ling/galgaev/quran/service/BonusPlayerService;

.field private progressDownloadBar:Landroid/widget/ProgressBar;

.field propuskTochChangeFontSize:I

.field private rl_main:Landroid/widget/RelativeLayout;

.field sConn:Landroid/content/ServiceConnection;

.field sPref:Landroid/content/SharedPreferences;

.field shareHadisBuild:Ljava/lang/StringBuilder;

.field starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

.field start_X:F

.field start_Y:F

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

    const-string v4, ""

    const/4 v5, 0x2

    aput-object v4, v1, v5

    .line 54
    sput-object v1, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->imenaSHORT:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0410\u0440\u0430\u0431\u0441\u043a\u0438\u0439"

    aput-object v1, v0, v2

    const-string v1, "\u041f\u0435\u0440\u0435\u0432\u043e\u0434"

    aput-object v1, v0, v3

    aput-object v4, v0, v5

    .line 55
    sput-object v0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->imenaFULL:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 46
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "myLogs"

    .line 48
    iput-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x0

    .line 391
    iput-boolean v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->bound:Z

    const/4 v0, 0x1

    .line 447
    iput-boolean v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->isBottomEnable:Z

    const/16 v0, 0x2a

    new-array v0, v0, [I

    .line 537
    fill-array-data v0, :array_0

    iput-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->adr40HadisovContent:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f033503
        0x7f03350e
        0x7f033519
        0x7f033524
        0x7f033528
        0x7f033529
        0x7f03352a
        0x7f03352b
        0x7f03352c
        0x7f033504
        0x7f033505
        0x7f033506
        0x7f033507
        0x7f033508
        0x7f033509
        0x7f03350a
        0x7f03350b
        0x7f03350c
        0x7f03350d
        0x7f03350f
        0x7f033510
        0x7f033511
        0x7f033512
        0x7f033513
        0x7f033514
        0x7f033515
        0x7f033516
        0x7f033517
        0x7f033518
        0x7f03351a
        0x7f03351b
        0x7f03351c
        0x7f03351d
        0x7f03351e
        0x7f03351f
        0x7f033520
        0x7f033521
        0x7f033522
        0x7f033523
        0x7f033525
        0x7f033526
        0x7f033527
    .end array-data
.end method

.method private Broadcast_Connection()V
    .locals 2

    .line 452
    new-instance v0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$6;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$6;-><init>(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->br:Landroid/content/BroadcastReceiver;

    .line 520
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "ing.galgaev.quran.common.PlayBonusAudio"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 522
    iget-object v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)Landroidx/viewpager/widget/ViewPager;
    .locals 0

    .line 46
    iget-object p0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;
    .locals 0

    .line 46
    iget-object p0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->pageAdapter:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->statePlay()V

    return-void
.end method

.method static synthetic access$300(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)Landroid/widget/SeekBar;
    .locals 0

    .line 46
    iget-object p0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->playerSeekBar:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$402(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;Z)Z
    .locals 0

    .line 46
    iput-boolean p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->isBottomEnable:Z

    return p1
.end method

.method static synthetic access$500(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 46
    iget-object p0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->loadingPanel:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$600(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 46
    iget-object p0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->progressDownloadBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$700(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)V
    .locals 0

    .line 46
    invoke-direct {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->statePause()V

    return-void
.end method

.method static synthetic access$800(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)Landroid/widget/ImageView;
    .locals 0

    .line 46
    iget-object p0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->ivRepeat:Landroid/widget/ImageView;

    return-object p0
.end method

.method private bindServicePlayer()V
    .locals 3

    .line 398
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ing.galgaev.quran.service.BonusPlayerService"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->intentBind:Landroid/content/Intent;

    .line 400
    new-instance v0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$5;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$5;-><init>(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->sConn:Landroid/content/ServiceConnection;

    .line 417
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/service/BonusPlayerService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 418
    iget-object v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->sConn:Landroid/content/ServiceConnection;

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method private crutimDownActions()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "\u0438\u0434\u0435\u043c Down - \u043b\u0438\u0441\u0442\u0430\u0435\u043c \u0432\u043d\u0438\u0437 "

    .line 691
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 692
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    invoke-virtual {v0}, Ling/galgaev/quran/common/FABS_Common;->scrollShow()V

    return-void
.end method

.method private crutimUpActions()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "\u0438\u0434\u0435\u043c UP - \u043b\u0438\u0441\u0442\u0430\u0435\u043c \u0432\u0432\u0435\u0440\u0445  "

    .line 685
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 686
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    invoke-virtual {v0}, Ling/galgaev/quran/common/FABS_Common;->scrollClose()V

    return-void
.end method

.method private fontSizeChange(F)V
    .locals 1

    .line 696
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->pageAdapter:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->fontSizeTwoFingers(F)V

    return-void
.end method

.method private perviiPuskCheck()V
    .locals 4

    .line 84
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "perviipusk"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    .line 86
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v3, 0x1

    .line 87
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "fon_listmix"

    const-string v3, "back_30"

    .line 89
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const-string v2, "nightRead"

    .line 90
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 91
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method private playetPanel()V
    .locals 2

    const v0, 0x7f090218

    .line 167
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/RelativeLayout;

    iput-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->playerPanel:Landroid/widget/RelativeLayout;

    .line 168
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->playerPanel:Landroid/widget/RelativeLayout;

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    const v0, 0x7f09019e

    .line 170
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/LinearLayout;

    iput-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->loadingPanel:Landroid/widget/LinearLayout;

    const v0, 0x7f09021e

    .line 172
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ProgressBar;

    iput-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->progressDownloadBar:Landroid/widget/ProgressBar;

    const v0, 0x7f0902ae

    .line 174
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/SeekBar;

    iput-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->playerSeekBar:Landroid/widget/SeekBar;

    .line 177
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->playerSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {v0, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const v0, 0x7f09017a

    .line 182
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->ivPlay:Landroid/widget/ImageView;

    const v0, 0x7f09017c

    .line 183
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->ivRepeat:Landroid/widget/ImageView;

    const v0, 0x7f090177

    .line 184
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->ivPlayerKill:Landroid/widget/ImageView;

    .line 186
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->ivPlayerKill:Landroid/widget/ImageView;

    new-instance v1, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$2;-><init>(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 194
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->ivPlay:Landroid/widget/ImageView;

    new-instance v1, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$3;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$3;-><init>(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 201
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->ivRepeat:Landroid/widget/ImageView;

    new-instance v1, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$4;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$4;-><init>(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method private savePagerPosition(I)V
    .locals 2

    .line 378
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "start_page_pos"

    .line 379
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 380
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method private sddReminder(I)V
    .locals 3

    .line 311
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "title"

    const-string v2, "\u0425\u0430\u0434\u0438\u0441"

    .line 312
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "reminder_format"

    const/4 v2, 0x3

    .line 313
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 314
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "link"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 315
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private statePause()V
    .locals 2

    .line 527
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->ivPlay:Landroid/widget/ImageView;

    const v1, 0x1080024

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private statePlay()V
    .locals 2

    .line 532
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->ivPlay:Landroid/widget/ImageView;

    const v1, 0x1080023

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 533
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->playerPanel:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method

.method private unBindService()V
    .locals 2

    const/4 v0, 0x0

    .line 431
    sput-boolean v0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->isPlayerStarted:Z

    .line 432
    iget-boolean v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->bound:Z

    if-nez v1, :cond_0

    return-void

    .line 433
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->sConn:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 434
    iput-boolean v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->bound:Z

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 608
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->y:F

    .line 609
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->x:F

    .line 610
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 611
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eq v1, v2, :cond_5

    .line 614
    iget-object v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->rl_main:Landroid/widget/RelativeLayout;

    invoke-virtual {v1, p1}, Landroid/widget/RelativeLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z

    if-eqz v0, :cond_4

    if-eq v0, v4, :cond_3

    if-eq v0, v2, :cond_0

    goto/16 :goto_0

    .line 626
    :cond_0
    iget p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->start_Y:F

    iget v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->y:F

    iget v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->start_X:F

    iget v5, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->x:F

    invoke-static {p1, v0, v1, v5}, Ling/galgaev/quran/common/FingerDirection;->get(FFFF)Ling/galgaev/quran/common/FingerDirection;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 631
    sget-object v0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$7;->$SwitchMap$ing$galgaev$quran$common$FingerDirection:[I

    invoke-virtual {p1}, Ling/galgaev/quran/common/FingerDirection;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/high16 v0, 0x42480000    # 50.0f

    if-eq p1, v4, :cond_1

    if-eq p1, v2, :cond_2

    goto :goto_0

    .line 634
    :cond_1
    iget p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->start_Y:F

    sub-float/2addr p1, v0

    iget v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->y:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_2

    .line 635
    invoke-direct {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->crutimUpActions()V

    .line 638
    :cond_2
    iget p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->start_Y:F

    add-float/2addr p1, v0

    iget v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->y:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_8

    .line 639
    invoke-direct {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->crutimDownActions()V

    goto :goto_0

    .line 648
    :cond_3
    iput v3, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->isMovingDetectCount:I

    goto :goto_0

    .line 620
    :cond_4
    iget p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->y:F

    iput p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->start_Y:F

    .line 621
    iget p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->x:F

    iput p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->start_X:F

    goto :goto_0

    :cond_5
    if-ne v1, v2, :cond_8

    .line 654
    iget v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->isMovingDetectCount:I

    add-int/2addr v1, v4

    iput v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->isMovingDetectCount:I

    const/16 v5, 0x17

    if-ge v1, v5, :cond_6

    return v3

    .line 657
    :cond_6
    iget v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->propuskTochChangeFontSize:I

    add-int/2addr v1, v4

    iput v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->propuskTochChangeFontSize:I

    .line 658
    iget v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->propuskTochChangeFontSize:I

    if-le v1, v4, :cond_7

    .line 659
    iput v3, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->propuskTochChangeFontSize:I

    return v3

    :cond_7
    and-int/lit8 v1, v0, 0x8

    .line 664
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    if-ne v0, v2, :cond_8

    const/4 v0, -0x1

    if-eq v1, v0, :cond_8

    .line 672
    :try_start_0
    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v0, p1

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->fontSizeChange(F)V
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string p1, "myLogs"

    const-string v0, ", IllegalArgumentException"

    .line 675
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_0
    return v3
.end method

.method public getTextFromPager(Landroid/view/ViewGroup;)Ljava/lang/String;
    .locals 5

    .line 293
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_2

    .line 296
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 297
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_0

    .line 299
    iget-object v3, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->shareHadisBuild:Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\n \n"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 302
    :cond_0
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_1

    .line 303
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->getTextFromPager(Landroid/view/ViewGroup;)Ljava/lang/String;

    :cond_1
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 307
    :cond_2
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->shareHadisBuild:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public killPlayer()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Hadis_Activity - K I L L play"

    .line 424
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 425
    sput-boolean v0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->isPlayerStarted:Z

    .line 426
    invoke-direct {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->unBindService()V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 386
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->killPlayer()V

    .line 387
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 4

    .line 66
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 76
    :pswitch_0
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->pageAdapter:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    const/4 v0, 0x1

    new-array v1, v0, [I

    const/4 v2, 0x0

    iget-object v3, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v3}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v3

    add-int/2addr v3, v0

    aput v3, v1, v2

    invoke-virtual {p1, v1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->playNewPos([I)V

    goto :goto_0

    .line 72
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {p1}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    goto :goto_0

    .line 68
    :pswitch_2
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-virtual {p1, v0}, Ling/galgaev/quran/common/PrefStarsCommon;->addOrRemoveStar(I)V

    :goto_0
    return-void

    nop

    :pswitch_data_0
    .packed-switch 0x7f0900e7
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 97
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 99
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 102
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    const/16 v0, 0x500

    invoke-virtual {p1, v0}, Landroid/view/View;->setSystemUiVisibility(I)V

    .line 105
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v0, 0x0

    const/16 v1, 0x15

    if-lt p1, v1, :cond_0

    .line 106
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/Window;->setStatusBarColor(I)V

    :cond_0
    const p1, 0x7f0c0069

    .line 109
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->setContentView(I)V

    const p1, 0x7f09026f

    .line 111
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->rl_main:Landroid/widget/RelativeLayout;

    const-string p1, "pref_SorokHadisov"

    .line 113
    invoke-virtual {p0, p1, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->sPref:Landroid/content/SharedPreferences;

    .line 114
    invoke-direct {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->perviiPuskCheck()V

    .line 115
    new-instance v1, Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/common/PrefStarsCommon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

    .line 116
    new-instance v1, Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    .line 117
    new-instance p1, Ling/galgaev/quran/common/FABS_Common;

    invoke-direct {p1, p0}, Ling/galgaev/quran/common/FABS_Common;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    .line 119
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v1, "page"

    .line 120
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->curentPagePos:I

    .line 122
    new-instance p1, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->adr40HadisovContent:[I

    invoke-direct {p1, p0, v0}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;-><init>(Landroid/content/Context;[I)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->pageAdapter:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    const p1, 0x7f0900be

    .line 124
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 125
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->pageAdapter:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 128
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->curentPagePos:I

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 133
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity$1;-><init>(Ling/galgaev/quran/activity/Hadis_Navavi_Activity;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 155
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    const/4 v0, 0x1

    new-instance v1, Lcom/ToxicBakery/viewpager/transforms/TabletTransformer;

    invoke-direct {v1}, Lcom/ToxicBakery/viewpager/transforms/TabletTransformer;-><init>()V

    invoke-virtual {p1, v0, v1}, Landroidx/viewpager/widget/ViewPager;->setPageTransformer(ZLandroidx/viewpager/widget/ViewPager$PageTransformer;)V

    .line 156
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 158
    iget p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->curentPagePos:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->savePagerPosition(I)V

    .line 160
    invoke-direct {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->playetPanel()V

    .line 161
    invoke-direct {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->bindServicePlayer()V

    .line 162
    invoke-direct {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->Broadcast_Connection()V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 214
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0005

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 216
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method protected onDestroy()V
    .locals 0

    .line 369
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 371
    invoke-direct {p0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->unBindService()V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .line 224
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const-string v1, "pref_SorokHadisov"

    const-string v2, "otKogoPrishel"

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    .line 255
    :sswitch_0
    invoke-static {p0}, Ling/galgaev/quran/common/SharingCommon;->shareAPP(Landroid/content/Context;)V

    goto/16 :goto_0

    .line 238
    :sswitch_1
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "myPage"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    .line 246
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->shareHadisBuild:Ljava/lang/StringBuilder;

    .line 247
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->getTextFromPager(Landroid/view/ViewGroup;)Ljava/lang/String;

    move-result-object v0

    const-string v1, ""

    const-string v2, "\u25e2"

    .line 248
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u25b2"

    .line 249
    invoke-virtual {v0, v2, v1}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "40 \u0425\u0430\u0434\u0438\u0441\u043e\u0432 \u0410\u043d-\u041d\u0430\u0432\u0430\u0432\u0438"

    const-string v2, "\u0425\u0430\u0434\u0438\u0441"

    .line 250
    invoke-static {p0, v1, v0, v2}, Ling/galgaev/quran/common/SharingCommon;->share(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "myLogs"

    .line 251
    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_0

    .line 261
    :sswitch_2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 262
    const-class v3, Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 263
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 264
    sget-object v1, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->imenaSHORT:[Ljava/lang/String;

    const-string v2, "imenaShort"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 265
    sget-object v1, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->imenaFULL:[Ljava/lang/String;

    const-string v2, "imenaFull"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 266
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 276
    :sswitch_3
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 277
    const-class v3, Ling/galgaev/quran/activity/PrefFastBack;

    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 278
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 279
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 233
    :sswitch_4
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

    iget-object v1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/common/PrefStarsCommon;->addOrRemoveStar(I)V

    goto :goto_0

    .line 228
    :sswitch_5
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->sddReminder(I)V

    .line 287
    :goto_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f09011c -> :sswitch_5
        0x7f09011e -> :sswitch_4
        0x7f09013f -> :sswitch_3
        0x7f090141 -> :sswitch_2
        0x7f090147 -> :sswitch_1
        0x7f090148 -> :sswitch_0
    .end sparse-switch
.end method

.method protected onPause()V
    .locals 1

    .line 363
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 364
    iget v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->curentPagePos:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->savePagerPosition(I)V

    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    return-void
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 0

    .line 338
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 345
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 1

    .line 354
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string p1, "myLogs"

    const-string v0, "onSaveInstanceState"

    .line 355
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    .line 320
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Krepost onSharedPreferenceChanged  key = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "start_page_pos"

    .line 322
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 326
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->pageAdapter:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;->changeVISIBILITY()V

    .line 328
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->pageAdapter:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    if-eqz p1, :cond_1

    .line 329
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    .line 330
    iget-object p2, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->pageAdapter:Ling/galgaev/quran/adapters/HadisNavaviPageObjectAdapter;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 331
    iget-object p2, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p2, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    :cond_1
    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 593
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;->playerService:Ling/galgaev/quran/service/BonusPlayerService;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-virtual {v0, p1}, Ling/galgaev/quran/service/BonusPlayerService;->setNewAudioPos(I)V

    return-void
.end method
