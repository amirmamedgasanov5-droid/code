.class public Ling/galgaev/quran/activity/Names_Activity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Names_Activity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Landroid/widget/SeekBar$OnSeekBarChangeListener;


# static fields
.field static final BROADCAST_ACTION:Ljava/lang/String; = "ing.galgaev.quran.common.PlayBonusAudio"

.field public static final BR_RESULT:Ljava/lang/String; = "result"

.field public static final BR_STATUS:Ljava/lang/String; = "status"

.field private static final KEY_SAVE_PAGE_NUM:Ljava/lang/String; = "start_page_pos"

.field static final MP3:Ljava/lang/String; = ".mp3"

.field public static final NAMES:Ljava/lang/String; = "pref_Names"

.field static final adrBegin:Ljava/lang/String; = "https://www.quran.ink/mp3/imena_sharh/sharh/"

.field public static final imenaFULL:[Ljava/lang/String;

.field public static final imenaSHORT:[Ljava/lang/String;

.field static isPlayerStarted:Z


# instance fields
.field private appBarLayout:Lcom/google/android/material/appbar/AppBarLayout;

.field bound:Z

.field br:Landroid/content/BroadcastReceiver;

.field count:[Ljava/lang/String;

.field curentPagePos:I

.field private drawer_layout:Landroidx/drawerlayout/widget/DrawerLayout;

.field private fabs:Ling/galgaev/quran/common/FABS_Common;

.field private fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

.field inetADR:[Ljava/lang/String;

.field intentBind:Landroid/content/Intent;

.field private isBottomEnable:Z

.field isMovingDetectCount:I

.field isPlayerAlive:Z

.field private ivPlay:Landroid/widget/ImageView;

.field private ivPlayerKill:Landroid/widget/ImageView;

.field private ivRepeat:Landroid/widget/ImageView;

.field private loadingPanel:Landroid/widget/LinearLayout;

.field mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field names:[Ljava/lang/String;

.field private namesAdapter:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;

.field namesArabic:[Ljava/lang/String;

.field namesInOnePage_resid:[I

.field namesRussia:[Ljava/lang/String;

.field namesTrascript:[Ljava/lang/String;

.field playNowPage:I

.field playerPanel:Landroid/widget/RelativeLayout;

.field private playerSeekBar:Landroid/widget/SeekBar;

.field playerService:Ling/galgaev/quran/service/BonusPlayerService;

.field private progressDownloadBar:Landroid/widget/ProgressBar;

.field propuskTochChangeFontSize:I

.field rank:[Ljava/lang/String;

.field sConn:Landroid/content/ServiceConnection;

.field private sPref:Landroid/content/SharedPreferences;

.field starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

.field start_X:F

.field start_Y:F

.field toggle:Landroidx/appcompat/app/ActionBarDrawerToggle;

.field private toolbar:Landroidx/appcompat/widget/Toolbar;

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

    .line 64
    sput-object v1, Ling/galgaev/quran/activity/Names_Activity;->imenaSHORT:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u0410\u0440\u0430\u0431\u0441\u043a\u0438\u0439"

    aput-object v1, v0, v2

    const-string v1, "\u041f\u0435\u0440\u0435\u0432\u043e\u0434"

    aput-object v1, v0, v3

    aput-object v4, v0, v5

    .line 65
    sput-object v0, Ling/galgaev/quran/activity/Names_Activity;->imenaFULL:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 4

    .line 53
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x0

    .line 68
    iput-boolean v0, p0, Ling/galgaev/quran/activity/Names_Activity;->isPlayerAlive:Z

    const/4 v1, 0x1

    .line 85
    iput-boolean v1, p0, Ling/galgaev/quran/activity/Names_Activity;->isBottomEnable:Z

    const/16 v2, 0x41

    new-array v3, v2, [I

    .line 519
    fill-array-data v3, :array_0

    iput-object v3, p0, Ling/galgaev/quran/activity/Names_Activity;->namesInOnePage_resid:[I

    .line 568
    iput-boolean v0, p0, Ling/galgaev/quran/activity/Names_Activity;->bound:Z

    new-array v2, v2, [Ljava/lang/String;

    const-string v3, "1-4.mp3"

    aput-object v3, v2, v0

    const-string v0, "5-7.mp3"

    aput-object v0, v2, v1

    const/4 v0, 0x2

    const-string v1, "8.mp3"

    aput-object v1, v2, v0

    const/4 v0, 0x3

    const-string v1, "9.mp3"

    aput-object v1, v2, v0

    const/4 v0, 0x4

    const-string v1, "10.mp3"

    aput-object v1, v2, v0

    const/4 v0, 0x5

    const-string v1, "11.mp3"

    aput-object v1, v2, v0

    const/4 v0, 0x6

    const-string v1, "12.mp3"

    aput-object v1, v2, v0

    const/4 v0, 0x7

    const-string v1, "13-14.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x8

    const-string v1, "15.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x9

    const-string v1, "16-21.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0xa

    const-string v1, "22.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0xb

    const-string v1, "23.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0xc

    const-string v1, "24.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0xd

    const-string v1, "25-27.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0xe

    const-string v1, "28.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0xf

    const-string v1, "29.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x10

    const-string v1, "30.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x11

    const-string v1, "31.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x12

    const-string v1, "32.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x13

    const-string v1, "33.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x14

    const-string v1, "34.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x15

    const-string v1, "35.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x16

    const-string v1, "36-37.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x17

    const-string v1, "38-39.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x18

    const-string v1, "40-41.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x19

    const-string v1, "42.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x1a

    const-string v1, "43.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x1b

    const-string v1, "44.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x1c

    const-string v1, "45.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x1d

    const-string v1, "46-47.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x1e

    const-string v1, "48-49.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x1f

    const-string v1, "50-54.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x20

    const-string v1, "55.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x21

    const-string v1, "56-57.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x22

    const-string v1, "58-59.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x23

    const-string v1, "60.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x24

    const-string v1, "61.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x25

    const-string v1, "62.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x26

    const-string v1, "63-65.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x27

    const-string v1, "66-67.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x28

    const-string v1, "68.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x29

    const-string v1, "69-72.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x2a

    const-string v1, "73.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x2b

    const-string v1, "74.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x2c

    const-string v1, "75.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x2d

    const-string v1, "76.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x2e

    const-string v1, "77.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x2f

    const-string v1, "78.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x30

    const-string v1, "79.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x31

    const-string v1, "80.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x32

    const-string v1, "81.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x33

    const-string v1, "82.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x34

    const-string v1, "83.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x35

    const-string v1, "84.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x36

    const-string v1, "85.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x37

    const-string v1, "86-87.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x38

    const-string v1, "88.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x39

    const-string v1, "89-91.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x3a

    const-string v1, "92-93.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x3b

    const-string v1, "94.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x3c

    const-string v1, "95.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x3d

    const-string v1, "96.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x3e

    const-string v1, "97.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x3f

    const-string v1, "98.mp3"

    aput-object v1, v2, v0

    const/16 v0, 0x40

    const-string v1, "99.mp3"

    aput-object v1, v2, v0

    .line 654
    iput-object v2, p0, Ling/galgaev/quran/activity/Names_Activity;->inetADR:[Ljava/lang/String;

    return-void

    nop

    :array_0
    .array-data 4
        0x7f033971
        0x7f03397c
        0x7f033987
        0x7f033992
        0x7f03399d
        0x7f0339a8
        0x7f0339af
        0x7f0339b0
        0x7f0339b1
        0x7f033972
        0x7f033973
        0x7f033974
        0x7f033975
        0x7f033976
        0x7f033977
        0x7f033978
        0x7f033979
        0x7f03397a
        0x7f03397b
        0x7f03397d
        0x7f03397e
        0x7f03397f
        0x7f033980
        0x7f033981
        0x7f033982
        0x7f033983
        0x7f033984
        0x7f033985
        0x7f033986
        0x7f033988
        0x7f033989
        0x7f03398a
        0x7f03398b
        0x7f03398c
        0x7f03398d
        0x7f03398e
        0x7f03398f
        0x7f033990
        0x7f033991
        0x7f033993
        0x7f033994
        0x7f033995
        0x7f033996
        0x7f033997
        0x7f033998
        0x7f033999
        0x7f03399a
        0x7f03399b
        0x7f03399c
        0x7f03399e
        0x7f03399f
        0x7f0339a0
        0x7f0339a1
        0x7f0339a2
        0x7f0339a3
        0x7f0339a4
        0x7f0339a5
        0x7f0339a6
        0x7f0339a7
        0x7f0339a9
        0x7f0339aa
        0x7f0339ab
        0x7f0339ac
        0x7f0339ad
        0x7f0339ae
    .end array-data
.end method

.method private Broadcast_Connection()V
    .locals 2

    .line 430
    new-instance v0, Ling/galgaev/quran/activity/Names_Activity$6;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Names_Activity$6;-><init>(Ling/galgaev/quran/activity/Names_Activity;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->br:Landroid/content/BroadcastReceiver;

    .line 495
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "ing.galgaev.quran.common.PlayBonusAudio"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 497
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/activity/Names_Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/activity/Names_Activity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ling/galgaev/quran/activity/Names_Activity;->actionPlayButtom()V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/activity/Names_Activity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ling/galgaev/quran/activity/Names_Activity;->statePlay()V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/activity/Names_Activity;)Landroid/widget/SeekBar;
    .locals 0

    .line 53
    iget-object p0, p0, Ling/galgaev/quran/activity/Names_Activity;->playerSeekBar:Landroid/widget/SeekBar;

    return-object p0
.end method

.method static synthetic access$302(Ling/galgaev/quran/activity/Names_Activity;Z)Z
    .locals 0

    .line 53
    iput-boolean p1, p0, Ling/galgaev/quran/activity/Names_Activity;->isBottomEnable:Z

    return p1
.end method

.method static synthetic access$400(Ling/galgaev/quran/activity/Names_Activity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 53
    iget-object p0, p0, Ling/galgaev/quran/activity/Names_Activity;->loadingPanel:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/activity/Names_Activity;)Landroid/widget/ProgressBar;
    .locals 0

    .line 53
    iget-object p0, p0, Ling/galgaev/quran/activity/Names_Activity;->progressDownloadBar:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method static synthetic access$600(Ling/galgaev/quran/activity/Names_Activity;)V
    .locals 0

    .line 53
    invoke-direct {p0}, Ling/galgaev/quran/activity/Names_Activity;->statePause()V

    return-void
.end method

.method static synthetic access$700(Ling/galgaev/quran/activity/Names_Activity;)Landroid/widget/ImageView;
    .locals 0

    .line 53
    iget-object p0, p0, Ling/galgaev/quran/activity/Names_Activity;->ivRepeat:Landroid/widget/ImageView;

    return-object p0
.end method

.method private actionPlayButtom()V
    .locals 3

    const/4 v0, 0x2

    new-array v0, v0, [I

    .line 514
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    const/4 v1, 0x1

    aput v2, v0, v1

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Names_Activity;->playNewPos([I)V

    .line 515
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->playerPanel:Landroid/widget/RelativeLayout;

    invoke-virtual {v0, v2}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    return-void
.end method

.method private bindServicePlayer()V
    .locals 3

    .line 575
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ing.galgaev.quran.service.BonusPlayerService"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->intentBind:Landroid/content/Intent;

    .line 577
    new-instance v0, Ling/galgaev/quran/activity/Names_Activity$7;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Names_Activity$7;-><init>(Ling/galgaev/quran/activity/Names_Activity;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->sConn:Landroid/content/ServiceConnection;

    .line 594
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/service/BonusPlayerService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 595
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity;->sConn:Landroid/content/ServiceConnection;

    const/4 v2, 0x0

    invoke-virtual {p0, v0, v1, v2}, Ling/galgaev/quran/activity/Names_Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method private bokovayaPanel()V
    .locals 8

    const v0, 0x7f0900d7

    .line 243
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Names_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    .line 246
    new-instance v0, Ling/galgaev/quran/activity/Names_Activity$4;

    iget-object v4, p0, Ling/galgaev/quran/activity/Names_Activity;->mBokovoiLayout:Landroidx/drawerlayout/widget/DrawerLayout;

    iget-object v5, p0, Ling/galgaev/quran/activity/Names_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    const v6, 0x7f1000fa

    const v7, 0x7f1000f9

    move-object v1, v0

    move-object v2, p0

    move-object v3, p0

    invoke-direct/range {v1 .. v7}, Ling/galgaev/quran/activity/Names_Activity$4;-><init>(Ling/galgaev/quran/activity/Names_Activity;Landroid/app/Activity;Landroidx/drawerlayout/widget/DrawerLayout;Landroidx/appcompat/widget/Toolbar;II)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->toggle:Landroidx/appcompat/app/ActionBarDrawerToggle;

    .line 260
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->toggle:Landroidx/appcompat/app/ActionBarDrawerToggle;

    invoke-virtual {v0}, Landroidx/appcompat/app/ActionBarDrawerToggle;->syncState()V

    return-void
.end method

.method private crutimDownActions()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "\u0438\u0434\u0435\u043c Down - \u043b\u0438\u0441\u0442\u0430\u0435\u043c \u0432\u043d\u0438\u0437 "

    .line 770
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 771
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    invoke-virtual {v0}, Ling/galgaev/quran/common/FABS_Common;->scrollShow()V

    return-void
.end method

.method private crutimUpActions()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "\u0438\u0434\u0435\u043c UP - \u043b\u0438\u0441\u0442\u0430\u0435\u043c \u0432\u0432\u0435\u0440\u0445  "

    .line 764
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 765
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    invoke-virtual {v0}, Ling/galgaev/quran/common/FABS_Common;->scrollClose()V

    return-void
.end method

.method private fontSizeChange(F)V
    .locals 1

    .line 775
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->namesAdapter:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->fontSizeTwoFingers(F)V

    return-void
.end method

.method private perviiPuskCheck()V
    .locals 4

    .line 94
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "perviipusk"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    .line 96
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v3, 0x1

    .line 97
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "fon_listmix"

    const-string v3, "back_8"

    .line 99
    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/16 v2, 0xf

    const-string v3, "indent_text_group"

    .line 100
    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const-string v2, "nightRead"

    .line 101
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 102
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method private savePagerPosition(I)V
    .locals 2

    .line 417
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "start_page_pos"

    .line 418
    invoke-interface {v0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 419
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private sddReminder(I)V
    .locals 3

    .line 361
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/activity/ReminderAdd_One_Activity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "title"

    const-string v2, "\u0418\u043c\u0435\u043d\u0430 \u0410\u043b\u043b\u0430\u0445\u0430"

    .line 362
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "reminder_format"

    const/4 v2, 0x2

    .line 363
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 364
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "link"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 365
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Names_Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private slushaemPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 1

    .line 267
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Ling/galgaev/quran/activity/Names_Activity$5;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Names_Activity$5;-><init>(Ling/galgaev/quran/activity/Names_Activity;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method private statePause()V
    .locals 2

    .line 502
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->ivPlay:Landroid/widget/ImageView;

    const v1, 0x1080024

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-void
.end method

.method private statePlay()V
    .locals 2

    .line 507
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->ivPlay:Landroid/widget/ImageView;

    const v1, 0x1080023

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 508
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->playerPanel:Landroid/widget/RelativeLayout;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    const/4 v0, 0x1

    .line 509
    iput-boolean v0, p0, Ling/galgaev/quran/activity/Names_Activity;->isPlayerAlive:Z

    return-void
.end method

.method private unBindService()V
    .locals 2

    const/4 v0, 0x0

    .line 647
    sput-boolean v0, Ling/galgaev/quran/activity/Names_Activity;->isPlayerStarted:Z

    .line 648
    iget-boolean v1, p0, Ling/galgaev/quran/activity/Names_Activity;->bound:Z

    if-nez v1, :cond_0

    return-void

    .line 649
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity;->sConn:Landroid/content/ServiceConnection;

    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/Names_Activity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 650
    iput-boolean v0, p0, Ling/galgaev/quran/activity/Names_Activity;->bound:Z

    return-void
.end method


# virtual methods
.method public dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 6

    .line 684
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Names_Activity;->y:F

    .line 685
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/Names_Activity;->x:F

    .line 686
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    .line 687
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getPointerCount()I

    move-result v1

    const/4 v2, 0x2

    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eq v1, v2, :cond_5

    .line 691
    :try_start_0
    iget-object v1, p0, Ling/galgaev/quran/activity/Names_Activity;->drawer_layout:Landroidx/drawerlayout/widget/DrawerLayout;

    invoke-virtual {v1, p1}, Landroidx/drawerlayout/widget/DrawerLayout;->dispatchTouchEvent(Landroid/view/MotionEvent;)Z
    :try_end_0
    .catch Ljava/lang/IllegalArgumentException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    if-eqz v0, :cond_4

    if-eq v0, v3, :cond_3

    if-eq v0, v2, :cond_0

    goto/16 :goto_0

    .line 704
    :cond_0
    iget p1, p0, Ling/galgaev/quran/activity/Names_Activity;->start_Y:F

    iget v0, p0, Ling/galgaev/quran/activity/Names_Activity;->y:F

    iget v1, p0, Ling/galgaev/quran/activity/Names_Activity;->start_X:F

    iget v5, p0, Ling/galgaev/quran/activity/Names_Activity;->x:F

    invoke-static {p1, v0, v1, v5}, Ling/galgaev/quran/common/FingerDirection;->get(FFFF)Ling/galgaev/quran/common/FingerDirection;

    move-result-object p1

    if-eqz p1, :cond_8

    .line 709
    sget-object v0, Ling/galgaev/quran/activity/Names_Activity$8;->$SwitchMap$ing$galgaev$quran$common$FingerDirection:[I

    invoke-virtual {p1}, Ling/galgaev/quran/common/FingerDirection;->ordinal()I

    move-result p1

    aget p1, v0, p1

    const/high16 v0, 0x42480000    # 50.0f

    if-eq p1, v3, :cond_1

    if-eq p1, v2, :cond_2

    goto :goto_0

    .line 712
    :cond_1
    iget p1, p0, Ling/galgaev/quran/activity/Names_Activity;->start_Y:F

    sub-float/2addr p1, v0

    iget v1, p0, Ling/galgaev/quran/activity/Names_Activity;->y:F

    cmpl-float p1, p1, v1

    if-lez p1, :cond_2

    .line 713
    invoke-direct {p0}, Ling/galgaev/quran/activity/Names_Activity;->crutimUpActions()V

    .line 716
    :cond_2
    iget p1, p0, Ling/galgaev/quran/activity/Names_Activity;->start_Y:F

    add-float/2addr p1, v0

    iget v0, p0, Ling/galgaev/quran/activity/Names_Activity;->y:F

    cmpg-float p1, p1, v0

    if-gez p1, :cond_8

    .line 717
    invoke-direct {p0}, Ling/galgaev/quran/activity/Names_Activity;->crutimDownActions()V

    goto :goto_0

    .line 726
    :cond_3
    iput v4, p0, Ling/galgaev/quran/activity/Names_Activity;->isMovingDetectCount:I

    goto :goto_0

    .line 698
    :cond_4
    iget p1, p0, Ling/galgaev/quran/activity/Names_Activity;->y:F

    iput p1, p0, Ling/galgaev/quran/activity/Names_Activity;->start_Y:F

    .line 699
    iget p1, p0, Ling/galgaev/quran/activity/Names_Activity;->x:F

    iput p1, p0, Ling/galgaev/quran/activity/Names_Activity;->start_X:F

    goto :goto_0

    :cond_5
    if-ne v1, v2, :cond_8

    .line 732
    iget v1, p0, Ling/galgaev/quran/activity/Names_Activity;->isMovingDetectCount:I

    add-int/2addr v1, v3

    iput v1, p0, Ling/galgaev/quran/activity/Names_Activity;->isMovingDetectCount:I

    const/16 v5, 0x17

    if-ge v1, v5, :cond_6

    return v4

    .line 735
    :cond_6
    iget v1, p0, Ling/galgaev/quran/activity/Names_Activity;->propuskTochChangeFontSize:I

    add-int/2addr v1, v3

    iput v1, p0, Ling/galgaev/quran/activity/Names_Activity;->propuskTochChangeFontSize:I

    .line 736
    iget v1, p0, Ling/galgaev/quran/activity/Names_Activity;->propuskTochChangeFontSize:I

    if-le v1, v3, :cond_7

    .line 737
    iput v4, p0, Ling/galgaev/quran/activity/Names_Activity;->propuskTochChangeFontSize:I

    return v4

    :cond_7
    and-int/lit8 v1, v0, 0x8

    .line 742
    invoke-virtual {p1, v1}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v1

    if-ne v0, v2, :cond_8

    const/4 v0, -0x1

    if-eq v1, v0, :cond_8

    .line 750
    :try_start_1
    invoke-virtual {p1, v4}, Landroid/view/MotionEvent;->getY(I)F

    move-result v0

    invoke-virtual {p1, v3}, Landroid/view/MotionEvent;->getY(I)F

    move-result p1

    sub-float/2addr v0, p1

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Names_Activity;->fontSizeChange(F)V
    :try_end_1
    .catch Ljava/lang/IllegalArgumentException; {:try_start_1 .. :try_end_1} :catch_1

    goto :goto_0

    :catch_1
    const-string p1, "myLogs"

    const-string v0, ", IllegalArgumentException"

    .line 753
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8
    :goto_0
    return v4
.end method

.method public killPlayer()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "Names_Activity - K I L L play"

    .line 640
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    .line 641
    sput-boolean v0, Ling/galgaev/quran/activity/Names_Activity;->isPlayerStarted:Z

    .line 642
    invoke-direct {p0}, Ling/galgaev/quran/activity/Names_Activity;->unBindService()V

    return-void
.end method

.method public onBackPressed()V
    .locals 0

    .line 371
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Names_Activity;->killPlayer()V

    .line 372
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 658
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    packed-switch p1, :pswitch_data_0

    goto :goto_0

    .line 668
    :pswitch_0
    invoke-direct {p0}, Ling/galgaev/quran/activity/Names_Activity;->actionPlayButtom()V

    goto :goto_0

    .line 664
    :pswitch_1
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-virtual {p1}, Ling/galgaev/quran/common/ThemeFontsConfig;->dayNightSwitch()V

    goto :goto_0

    .line 660
    :pswitch_2
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-virtual {p1, v0}, Ling/galgaev/quran/common/PrefStarsCommon;->addOrRemoveStar(I)V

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
    .locals 6

    .line 108
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    .line 110
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    .line 111
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Names_Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const v0, 0x7f06001c

    invoke-static {p0, v0}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v0

    invoke-virtual {p1, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_0
    const p1, 0x7f0c0097

    .line 121
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->setContentView(I)V

    const p1, 0x7f0900d7

    .line 124
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/drawerlayout/widget/DrawerLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->drawer_layout:Landroidx/drawerlayout/widget/DrawerLayout;

    const p1, 0x7f090045

    .line 125
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/material/appbar/AppBarLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->appBarLayout:Lcom/google/android/material/appbar/AppBarLayout;

    const p1, 0x7f090329

    .line 127
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/Toolbar;

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 128
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    const/4 p1, 0x0

    const-string v0, "pref_Names"

    .line 139
    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/activity/Names_Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Names_Activity;->sPref:Landroid/content/SharedPreferences;

    .line 140
    invoke-direct {p0}, Ling/galgaev/quran/activity/Names_Activity;->perviiPuskCheck()V

    .line 142
    new-instance v1, Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-direct {v1, p0, v0}, Ling/galgaev/quran/common/PrefStarsCommon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, Ling/galgaev/quran/activity/Names_Activity;->starsConf:Ling/galgaev/quran/common/PrefStarsCommon;

    .line 144
    new-instance v1, Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-direct {v1, p0, v0}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v1, p0, Ling/galgaev/quran/activity/Names_Activity;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    .line 146
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Names_Activity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "page"

    .line 148
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/Names_Activity;->curentPagePos:I

    .line 150
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Names_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0339b2

    .line 151
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->namesArabic:[Ljava/lang/String;

    const v0, 0x7f0339b3

    .line 152
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->namesRussia:[Ljava/lang/String;

    const v0, 0x7f0339b4

    .line 153
    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->namesTrascript:[Ljava/lang/String;

    .line 156
    new-instance p1, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;

    iget-object v2, p0, Ling/galgaev/quran/activity/Names_Activity;->namesInOnePage_resid:[I

    iget-object v3, p0, Ling/galgaev/quran/activity/Names_Activity;->namesArabic:[Ljava/lang/String;

    iget-object v4, p0, Ling/galgaev/quran/activity/Names_Activity;->namesRussia:[Ljava/lang/String;

    iget-object v5, p0, Ling/galgaev/quran/activity/Names_Activity;->namesTrascript:[Ljava/lang/String;

    move-object v0, p1

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;-><init>(Landroid/content/Context;[I[Ljava/lang/String;[Ljava/lang/String;[Ljava/lang/String;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->namesAdapter:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;

    const p1, 0x7f0900be

    .line 158
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 159
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->namesAdapter:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 160
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget v0, p0, Ling/galgaev/quran/activity/Names_Activity;->curentPagePos:I

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 162
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->slushaemPager(Landroidx/viewpager/widget/ViewPager;)V

    .line 164
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 166
    iget p1, p0, Ling/galgaev/quran/activity/Names_Activity;->curentPagePos:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->savePagerPosition(I)V

    const p1, 0x7f090218

    .line 169
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/RelativeLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->playerPanel:Landroid/widget/RelativeLayout;

    .line 170
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->playerPanel:Landroid/widget/RelativeLayout;

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/widget/RelativeLayout;->setVisibility(I)V

    const p1, 0x7f09019e

    .line 172
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->loadingPanel:Landroid/widget/LinearLayout;

    const p1, 0x7f09021e

    .line 174
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ProgressBar;

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->progressDownloadBar:Landroid/widget/ProgressBar;

    const p1, 0x7f0902ae

    .line 176
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SeekBar;

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->playerSeekBar:Landroid/widget/SeekBar;

    .line 179
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->playerSeekBar:Landroid/widget/SeekBar;

    invoke-virtual {p1, p0}, Landroid/widget/SeekBar;->setOnSeekBarChangeListener(Landroid/widget/SeekBar$OnSeekBarChangeListener;)V

    const p1, 0x7f09017a

    .line 184
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->ivPlay:Landroid/widget/ImageView;

    const p1, 0x7f09017c

    .line 185
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->ivRepeat:Landroid/widget/ImageView;

    const p1, 0x7f090177

    .line 186
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->ivPlayerKill:Landroid/widget/ImageView;

    .line 188
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->ivPlayerKill:Landroid/widget/ImageView;

    new-instance v0, Ling/galgaev/quran/activity/Names_Activity$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Names_Activity$1;-><init>(Ling/galgaev/quran/activity/Names_Activity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 196
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->ivPlay:Landroid/widget/ImageView;

    new-instance v0, Ling/galgaev/quran/activity/Names_Activity$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Names_Activity$2;-><init>(Ling/galgaev/quran/activity/Names_Activity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 203
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->ivRepeat:Landroid/widget/ImageView;

    new-instance v0, Ling/galgaev/quran/activity/Names_Activity$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Names_Activity$3;-><init>(Ling/galgaev/quran/activity/Names_Activity;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 212
    new-instance p1, Ling/galgaev/quran/common/FABS_Common;

    invoke-direct {p1, p0}, Ling/galgaev/quran/common/FABS_Common;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->fabs:Ling/galgaev/quran/common/FABS_Common;

    .line 215
    invoke-direct {p0}, Ling/galgaev/quran/activity/Names_Activity;->bindServicePlayer()V

    .line 216
    invoke-direct {p0}, Ling/galgaev/quran/activity/Names_Activity;->Broadcast_Connection()V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 300
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Names_Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0011

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 302
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method protected onDestroy()V
    .locals 1

    .line 377
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    .line 379
    invoke-direct {p0}, Ling/galgaev/quran/activity/Names_Activity;->unBindService()V

    .line 381
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Names_Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .line 309
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 311
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const-string v2, "pref_Names"

    const-string v3, "otKogoPrishel"

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    .line 319
    :sswitch_0
    invoke-static {p0}, Ling/galgaev/quran/common/SharingCommon;->shareAPP(Landroid/content/Context;)V

    goto :goto_0

    .line 324
    :sswitch_1
    const-class v1, Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 325
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 326
    sget-object v1, Ling/galgaev/quran/activity/Names_Activity;->imenaSHORT:[Ljava/lang/String;

    const-string v2, "imenaShort"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 327
    sget-object v1, Ling/galgaev/quran/activity/Names_Activity;->imenaFULL:[Ljava/lang/String;

    const-string v2, "imenaFull"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 328
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Names_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 333
    :sswitch_2
    const-class v1, Ling/galgaev/quran/activity/PrefFastBack;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 334
    invoke-virtual {v0, v3, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 335
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Names_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 348
    :sswitch_3
    const-class v1, Ling/galgaev/quran/activity/Common_Page_Activity;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const/4 v1, 0x0

    const-string v2, "page"

    .line 349
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const v1, 0x7f034013

    const-string v2, "glavi"

    .line 350
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const v1, 0x7f034015

    const-string v2, "id_res_names"

    .line 351
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 353
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Names_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 340
    :sswitch_4
    const-class v1, Ling/galgaev/quran/download/Frag_box_Download;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const/4 v1, 0x4

    const-string v2, "openFrag"

    .line 341
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 v1, 0x3

    const-string v2, "version"

    .line 342
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 343
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Names_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 315
    :sswitch_5
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Names_Activity;->sddReminder(I)V

    .line 357
    :goto_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f09011c -> :sswitch_5
        0x7f090127 -> :sswitch_4
        0x7f090136 -> :sswitch_3
        0x7f09013f -> :sswitch_2
        0x7f090141 -> :sswitch_1
        0x7f090148 -> :sswitch_0
    .end sparse-switch
.end method

.method protected onPause()V
    .locals 1

    .line 408
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onPause()V

    .line 412
    iget v0, p0, Ling/galgaev/quran/activity/Names_Activity;->curentPagePos:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Names_Activity;->savePagerPosition(I)V

    return-void
.end method

.method public onProgressChanged(Landroid/widget/SeekBar;IZ)V
    .locals 0

    return-void
.end method

.method protected onResume()V
    .locals 0

    .line 401
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    .line 386
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Names onSharedPreferenceChanged  key = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "start_page_pos"

    .line 388
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    return-void

    .line 391
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->namesAdapter:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->changeVISIBILITY()V

    .line 393
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result p1

    .line 394
    iget-object p2, p0, Ling/galgaev/quran/activity/Names_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->namesAdapter:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 395
    iget-object p2, p0, Ling/galgaev/quran/activity/Names_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p2, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method

.method public onStartTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 0

    .line 559
    iget-object p1, p0, Ling/galgaev/quran/activity/Names_Activity;->playerService:Ling/galgaev/quran/service/BonusPlayerService;

    invoke-virtual {p1}, Ling/galgaev/quran/service/BonusPlayerService;->audioPosStartChange()V

    return-void
.end method

.method public onStopTrackingTouch(Landroid/widget/SeekBar;)V
    .locals 1

    .line 564
    iget-object v0, p0, Ling/galgaev/quran/activity/Names_Activity;->playerService:Ling/galgaev/quran/service/BonusPlayerService;

    invoke-virtual {p1}, Landroid/widget/SeekBar;->getProgress()I

    move-result p1

    invoke-virtual {v0, p1}, Ling/galgaev/quran/service/BonusPlayerService;->setNewAudioPos(I)V

    return-void
.end method

.method public playNewPos([I)V
    .locals 5

    .line 603
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Names_Activity;->isBottomEnable:Z

    if-nez v0, :cond_0

    .line 604
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    const/16 v0, 0x50

    const/16 v1, 0x96

    const-string v2, "\u0418\u0434\u0435\u0442 \u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430"

    invoke-direct {p1, p0, v2, v0, v1}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 612
    sput-boolean v0, Ling/galgaev/quran/activity/Names_Activity;->isPlayerStarted:Z

    const/4 v0, 0x0

    .line 614
    aget v0, p1, v0

    .line 618
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v2, v0, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ".mp3"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 619
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://www.quran.ink/mp3/imena_sharh/sharh/"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/activity/Names_Activity;->inetADR:[Ljava/lang/String;

    aget-object v0, v3, v0

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 620
    iget-object v2, p0, Ling/galgaev/quran/activity/Names_Activity;->namesAdapter:Ling/galgaev/quran/adapters/NamesPageObjectAdapter;

    iget-object v3, p0, Ling/galgaev/quran/activity/Names_Activity;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v3}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v3

    invoke-virtual {v2, v3}, Ling/galgaev/quran/adapters/NamesPageObjectAdapter;->getPageNames(I)Ljava/lang/String;

    move-result-object v2

    .line 623
    new-instance v3, Landroid/content/Intent;

    const-class v4, Ling/galgaev/quran/service/BonusPlayerService;

    invoke-direct {v3, p0, v4}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v4, "posData"

    invoke-virtual {v3, v4, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[I)Landroid/content/Intent;

    move-result-object p1

    const-string v3, "Names/sharh"

    const-string v4, "localPath"

    invoke-virtual {p1, v4, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v3, "fileName"

    invoke-virtual {p1, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v1, "inetURL"

    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "title"

    const-string v1, "\u0418\u043c\u0435\u043d\u0430 \u0410\u043b\u043b\u0430\u0445\u0430"

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const-string v0, "summary"

    invoke-virtual {p1, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    .line 624
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Names_Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    return-void
.end method
