.class public Ling/galgaev/quran/activity/ShowOtherWords;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "ShowOtherWords.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/activity/ShowOtherWords$VaiSpan;
    }
.end annotation


# static fields
.field static final ARRAY:Ljava/lang/String; = "array"

.field static final MP3:Ljava/lang/String; = ".mp3"

.field static final PACKAGE:Ljava/lang/String; = "ing.galgaev.quran"

.field private static final REQUEST_EXTERNAL_STORAGE_RESULT:I = 0x3

.field public static final RES_WORDS:Ljava/lang/String;

.field public static final RES_WORDS_RU:Ljava/lang/String;

.field public static final UNDERSCORE:Ljava/lang/String; = "_"

.field static final URL_START:Ljava/lang/String; = "https://www.quran.ink/oaz/words/"

.field static final URL_START_VER2:Ljava/lang/String; = "http://s757007813.onlinehome.us/audio/wbw/ver2/"


# instance fields
.field ayaWords:[Ljava/lang/String;

.field ayaWordsRU:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field db:Ling/galgaev/quran/database/DB_Doshlorg;

.field dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

.field db_corpus:Ling/galgaev/quran/database/DB_Corpus;

.field isSecondVer:Z

.field private mViewPager:Ling/galgaev/quran/saview/SaViewPager;

.field mediaPlayer:Landroid/media/MediaPlayer;

.field nmFile:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private nomerAya:I

.field private nomerSlova:I

.field private nomerSuri:I

.field page:I

.field private pageAdapter:Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;

.field pageListner:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

.field res:Landroid/content/res/Resources;

.field private sPref:Landroid/content/SharedPreferences;

.field private titleScroll:Landroid/widget/HorizontalScrollView;

.field private tv_arab_all:Landroid/widget/TextView;

.field wRoot:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 79
    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sput-object v0, Ling/galgaev/quran/activity/ShowOtherWords;->RES_WORDS:Ljava/lang/String;

    sget-object v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v0, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    sput-object v0, Ling/galgaev/quran/activity/ShowOtherWords;->RES_WORDS_RU:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 62
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const/4 v0, 0x1

    .line 379
    iput-boolean v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->isSecondVer:Z

    .line 450
    new-instance v0, Ling/galgaev/quran/activity/ShowOtherWords$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/ShowOtherWords$4;-><init>(Ling/galgaev/quran/activity/ShowOtherWords;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->pageListner:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/activity/ShowOtherWords;)I
    .locals 0

    .line 62
    iget p0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSlova:I

    return p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/activity/ShowOtherWords;)Landroid/widget/TextView;
    .locals 0

    .line 62
    iget-object p0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->tv_arab_all:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/activity/ShowOtherWords;)Landroid/widget/HorizontalScrollView;
    .locals 0

    .line 62
    iget-object p0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->titleScroll:Landroid/widget/HorizontalScrollView;

    return-object p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/activity/ShowOtherWords;I)I
    .locals 0

    .line 62
    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/ShowOtherWords;->reversePage(I)I

    move-result p0

    return p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/activity/ShowOtherWords;)Ling/galgaev/quran/saview/SaViewPager;
    .locals 0

    .line 62
    iget-object p0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    return-object p0
.end method

.method private activityWindowParams()V
    .locals 3

    .line 86
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v0

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    .line 87
    new-instance v1, Landroid/graphics/Point;

    invoke-direct {v1}, Landroid/graphics/Point;-><init>()V

    .line 88
    invoke-virtual {v0, v1}, Landroid/view/Display;->getSize(Landroid/graphics/Point;)V

    .line 89
    iget v0, v1, Landroid/graphics/Point;->x:I

    .line 93
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_0

    .line 94
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->getWindow()Landroid/view/Window;

    move-result-object v1

    const v2, 0x7f0600f4

    invoke-static {p0, v2}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/view/Window;->setNavigationBarColor(I)V

    .line 96
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->getWindow()Landroid/view/Window;

    move-result-object v1

    const/4 v2, 0x2

    invoke-virtual {v1, v2, v2}, Landroid/view/Window;->setFlags(II)V

    .line 100
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    .line 102
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->isLandScape()Z

    move-result v2

    if-eqz v2, :cond_1

    int-to-float v0, v0

    const v2, 0x3f4ccccd    # 0.8f

    goto :goto_0

    :cond_1
    int-to-float v0, v0

    const v2, 0x3f666666    # 0.9f

    :goto_0
    mul-float v0, v0, v2

    float-to-int v0, v0

    const/4 v2, -0x2

    .line 113
    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->height:I

    .line 114
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->width:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 118
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->alpha:F

    const/high16 v0, 0x3f000000    # 0.5f

    .line 120
    iput v0, v1, Landroid/view/WindowManager$LayoutParams;->dimAmount:F

    .line 123
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->getWindow()Landroid/view/Window;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    const/4 v0, 0x1

    .line 126
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOtherWords;->setFinishOnTouchOutside(Z)V

    return-void
.end method

.method private bookmarkShow()V
    .locals 3

    .line 440
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 441
    const-class v1, Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 442
    iget v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    const-string v2, "nomerSuri"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 443
    iget v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerAya:I

    add-int/lit8 v1, v1, 0x1

    const-string v2, "nomerAya"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 444
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOtherWords;->startActivity(Landroid/content/Intent;)V

    .line 446
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->finish()V

    return-void
.end method

.method private openDB()V
    .locals 4

    .line 475
    new-instance v0, Ling/galgaev/quran/database/DB_Doshlorg;

    invoke-direct {v0, p0}, Ling/galgaev/quran/database/DB_Doshlorg;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->db:Ling/galgaev/quran/database/DB_Doshlorg;

    .line 476
    new-instance v0, Ling/galgaev/quran/database/DB_Local_Timings;

    invoke-direct {v0, p0}, Ling/galgaev/quran/database/DB_Local_Timings;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

    .line 477
    new-instance v0, Ling/galgaev/quran/database/DB_Corpus;

    invoke-direct {v0, p0}, Ling/galgaev/quran/database/DB_Corpus;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->db_corpus:Ling/galgaev/quran/database/DB_Corpus;

    .line 479
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->db:Ling/galgaev/quran/database/DB_Doshlorg;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Doshlorg;->checkAndOpen()V

    .line 480
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Local_Timings;->checkAndOpen()V

    .line 481
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->db_corpus:Ling/galgaev/quran/database/DB_Corpus;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Corpus;->checkAndOpen()V

    .line 484
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

    iget v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    const-string v2, "doshoz"

    const-string v3, "dosha"

    invoke-virtual {v0, v1, v2, v3}, Ling/galgaev/quran/database/DB_Local_Timings;->getDoshSuraArray(ILjava/lang/String;Ljava/lang/String;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nmFile:Ljava/util/Map;

    return-void
.end method

.method private reversePage(I)I
    .locals 1

    .line 284
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->ayaWords:[Ljava/lang/String;

    array-length v0, v0

    sub-int/2addr p1, v0

    mul-int/lit8 p1, p1, -0x1

    add-int/lit8 p1, p1, -0x1

    return p1
.end method

.method private setAyaNum(I)V
    .locals 3

    .line 361
    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v0

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getKol_aya_v_surah()[I

    move-result-object v0

    iget v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    aget v0, v0, v1

    if-gt p1, v0, :cond_0

    if-lt p1, v2, :cond_0

    .line 364
    iput p1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerAya:I

    const/4 p1, 0x0

    .line 365
    iput p1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSlova:I

    .line 366
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->setContentWords()V

    :cond_0
    return-void
.end method

.method private setContentWords()V
    .locals 10

    .line 223
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

    iget v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    iget v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerAya:I

    const-string v3, "doshgaski"

    const-string v4, "g1askhe"

    invoke-virtual {v0, v1, v2, v3, v4}, Ling/galgaev/quran/database/DB_Local_Timings;->getDoshSuraAyaArray(IILjava/lang/String;Ljava/lang/String;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->ayaWordsRU:Ljava/util/List;

    .line 225
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0414\u043b\u0438\u043d\u043d\u0430 \u0440\u0443\u0441 \u0441\u043b\u043e\u0432 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->ayaWordsRU:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 227
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->res:Landroid/content/res/Resources;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    sget-object v2, Ling/galgaev/quran/activity/ShowOtherWords;->RES_WORDS:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerAya:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "array"

    const-string v3, "ing.galgaev.quran"

    invoke-virtual {v0, v1, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    .line 228
    iget-object v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->res:Landroid/content/res/Resources;

    invoke-virtual {v1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->ayaWords:[Ljava/lang/String;

    .line 232
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->db_corpus:Ling/galgaev/quran/database/DB_Corpus;

    iget v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    iget v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerAya:I

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/database/DB_Corpus;->getGrammarAyaArray(II)Ljava/util/List;

    move-result-object v9

    .line 234
    new-instance v0, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;

    iget-object v5, p0, Ling/galgaev/quran/activity/ShowOtherWords;->ayaWords:[Ljava/lang/String;

    iget-object v6, p0, Ling/galgaev/quran/activity/ShowOtherWords;->ayaWordsRU:Ljava/util/List;

    iget-object v7, p0, Ling/galgaev/quran/activity/ShowOtherWords;->db:Ling/galgaev/quran/database/DB_Doshlorg;

    iget-object v8, p0, Ling/galgaev/quran/activity/ShowOtherWords;->db_corpus:Ling/galgaev/quran/database/DB_Corpus;

    move-object v3, v0

    move-object v4, p0

    invoke-direct/range {v3 .. v9}, Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;-><init>(Landroid/content/Context;[Ljava/lang/String;Ljava/util/List;Ling/galgaev/quran/database/DB_Doshlorg;Ling/galgaev/quran/database/DB_Corpus;Ljava/util/List;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->pageAdapter:Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;

    .line 236
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    iget-object v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->pageAdapter:Ling/galgaev/quran/adapters/ShowWordsPageObjAdapter;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/saview/SaViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 237
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    iget v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSlova:I

    invoke-direct {p0, v1}, Ling/galgaev/quran/activity/ShowOtherWords;->reversePage(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/saview/SaViewPager;->setCurrentItem(I)V

    .line 239
    iget v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSlova:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/ShowOtherWords;->reversePage(I)I

    move-result v0

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOtherWords;->setTitleAyaText(I)V

    .line 241
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->titleScroll:Landroid/widget/HorizontalScrollView;

    new-instance v1, Ling/galgaev/quran/activity/ShowOtherWords$1;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/ShowOtherWords$1;-><init>(Ling/galgaev/quran/activity/ShowOtherWords;)V

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/widget/HorizontalScrollView;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method private startMediaPlayer()V
    .locals 6

    const-string v0, "myLogs"

    .line 383
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    const-string v2, "connectivity"

    invoke-virtual {v1, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/net/ConnectivityManager;

    .line 384
    invoke-virtual {v1}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 387
    invoke-virtual {v1}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v1

    if-eqz v1, :cond_1

    .line 388
    iget-object v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mediaPlayer:Landroid/media/MediaPlayer;

    if-nez v1, :cond_2

    .line 390
    new-instance v1, Landroid/media/MediaPlayer;

    invoke-direct {v1}, Landroid/media/MediaPlayer;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mediaPlayer:Landroid/media/MediaPlayer;

    .line 394
    :try_start_0
    iget-boolean v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->isSecondVer:Z
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    const-string v2, "_"

    if-eqz v1, :cond_0

    .line 395
    :try_start_1
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "http://s757007813.onlinehome.us/audio/wbw/ver2/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerAya:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    invoke-virtual {v3}, Ling/galgaev/quran/saview/SaViewPager;->getCurrentItem()I

    move-result v3

    invoke-direct {p0, v3}, Ling/galgaev/quran/activity/ShowOtherWords;->reversePage(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_0

    .line 397
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "https://www.quran.ink/oaz/words/"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nmFile:Ljava/util/Map;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget v5, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerAya:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    invoke-virtual {v5}, Ling/galgaev/quran/saview/SaViewPager;->getCurrentItem()I

    move-result v5

    add-int/lit8 v5, v5, -0x1

    invoke-direct {p0, v5}, Ling/galgaev/quran/activity/ShowOtherWords;->reversePage(I)I

    move-result v5

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 399
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    iget v4, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerAya:I

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    invoke-virtual {v2}, Ling/galgaev/quran/saview/SaViewPager;->getCurrentItem()I

    move-result v2

    invoke-direct {p0, v2}, Ling/galgaev/quran/activity/ShowOtherWords;->reversePage(I)I

    move-result v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 403
    iget-object v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ".mp3"

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Landroid/media/MediaPlayer;->setDataSource(Ljava/lang/String;)V

    .line 405
    iget-object v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mediaPlayer:Landroid/media/MediaPlayer;

    const/4 v2, 0x3

    invoke-virtual {v1, v2}, Landroid/media/MediaPlayer;->setAudioStreamType(I)V

    const-string v1, "prepareAsync"

    .line 406
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 407
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance v1, Ling/galgaev/quran/activity/ShowOtherWords$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/ShowOtherWords$2;-><init>(Ling/galgaev/quran/activity/ShowOtherWords;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnPreparedListener(Landroid/media/MediaPlayer$OnPreparedListener;)V

    .line 413
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mediaPlayer:Landroid/media/MediaPlayer;

    invoke-virtual {v0}, Landroid/media/MediaPlayer;->prepareAsync()V

    .line 414
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mediaPlayer:Landroid/media/MediaPlayer;

    new-instance v1, Ling/galgaev/quran/activity/ShowOtherWords$3;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/ShowOtherWords$3;-><init>(Ling/galgaev/quran/activity/ShowOtherWords;)V

    invoke-virtual {v0, v1}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0

    goto :goto_1

    :catch_0
    move-exception v0

    .line 426
    invoke-virtual {v0}, Ljava/io/IOException;->printStackTrace()V

    const/4 v0, 0x0

    .line 427
    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mediaPlayer:Landroid/media/MediaPlayer;

    goto :goto_1

    .line 433
    :cond_1
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    const/16 v1, 0x50

    const/16 v2, 0x64

    const-string v3, "\u0412\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0418\u043d\u0442\u0435\u0440\u043d\u0435\u0442"

    invoke-direct {v0, p0, v3, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    :cond_2
    :goto_1
    return-void
.end method


# virtual methods
.method public collectAyaSpan(I)Landroid/text/SpannableStringBuilder;
    .locals 7

    .line 259
    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/ShowOtherWords;->reversePage(I)I

    move-result p1

    .line 261
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-direct {v0}, Landroid/text/SpannableStringBuilder;-><init>()V

    const/4 v1, 0x0

    const/4 v2, 0x0

    .line 263
    :goto_0
    iget-object v3, p0, Ling/galgaev/quran/activity/ShowOtherWords;->ayaWords:[Ljava/lang/String;

    array-length v4, v3

    if-ge v2, v4, :cond_1

    .line 265
    new-instance v4, Landroid/text/SpannableString;

    aget-object v3, v3, v2

    invoke-direct {v4, v3}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    const/16 v3, 0x21

    if-ne v2, p1, :cond_0

    .line 268
    new-instance v5, Ling/galgaev/quran/activity/ShowOtherWords$VaiSpan;

    const v6, -0xff0100

    invoke-direct {v5, p0, v2, v6}, Ling/galgaev/quran/activity/ShowOtherWords$VaiSpan;-><init>(Ling/galgaev/quran/activity/ShowOtherWords;II)V

    iget-object v6, p0, Ling/galgaev/quran/activity/ShowOtherWords;->ayaWords:[Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v4, v5, v1, v6, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    goto :goto_1

    .line 271
    :cond_0
    new-instance v5, Ling/galgaev/quran/activity/ShowOtherWords$VaiSpan;

    const/4 v6, -0x1

    invoke-direct {v5, p0, v2, v6}, Ling/galgaev/quran/activity/ShowOtherWords$VaiSpan;-><init>(Ling/galgaev/quran/activity/ShowOtherWords;II)V

    iget-object v6, p0, Ling/galgaev/quran/activity/ShowOtherWords;->ayaWords:[Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-virtual {v6}, Ljava/lang/String;->length()I

    move-result v6

    invoke-virtual {v4, v5, v1, v6, v3}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 275
    :goto_1
    invoke-virtual {v0, v4}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    const-string v3, " "

    .line 276
    invoke-virtual {v0, v3}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method public isLandScape()Z
    .locals 3

    const-string v0, "window"

    .line 135
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOtherWords;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/WindowManager;

    invoke-interface {v0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/Display;->getRotation()I

    move-result v0

    const/4 v1, 0x1

    if-eq v0, v1, :cond_0

    const/4 v2, 0x3

    if-eq v0, v2, :cond_0

    const/4 v0, 0x0

    return v0

    :cond_0
    return v1
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 335
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    invoke-virtual {v0}, Ling/galgaev/quran/saview/SaViewPager;->getCurrentItem()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->page:I

    .line 336
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const/4 v0, 0x1

    sparse-switch p1, :sswitch_data_0

    goto :goto_0

    .line 339
    :sswitch_0
    iput-boolean v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->isSecondVer:Z

    .line 340
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->startMediaPlayer()V

    goto :goto_0

    :sswitch_1
    const/4 p1, 0x0

    .line 344
    iput-boolean p1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->isSecondVer:Z

    .line 345
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->startMediaPlayer()V

    goto :goto_0

    .line 349
    :sswitch_2
    iget p1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerAya:I

    sub-int/2addr p1, v0

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/ShowOtherWords;->setAyaNum(I)V

    goto :goto_0

    .line 354
    :sswitch_3
    iget p1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerAya:I

    add-int/2addr p1, v0

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/ShowOtherWords;->setAyaNum(I)V

    :goto_0
    return-void

    :sswitch_data_0
    .sparse-switch
        0x7f09004b -> :sswitch_3
        0x7f09004c -> :sswitch_2
        0x7f0901df -> :sswitch_1
        0x7f0901e2 -> :sswitch_0
    .end sparse-switch
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    const-string v0, "myLogs"

    .line 154
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 156
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOtherWords;->requestWindowFeature(I)Z

    .line 159
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->activityWindowParams()V

    const v1, 0x7f0c00f5

    .line 161
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/ShowOtherWords;->setContentView(I)V

    .line 164
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "nomerSuri"

    .line 166
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    const-string v2, "nomerAya"

    .line 167
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerAya:I

    const-string v2, "nomerSlova"

    .line 168
    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSlova:I

    .line 171
    :try_start_0
    invoke-virtual {v1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    const-string v3, "sura"

    invoke-virtual {v2, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    .line 172
    invoke-virtual {v1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v2

    const-string v3, "aya"

    invoke-virtual {v2, v3}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerAya:I

    .line 173
    invoke-virtual {v1}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object v1

    const-string v2, "kalyam"

    invoke-virtual {v1, v2}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSlova:I
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v1

    .line 175
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041e\u0448\u0438\u0431\u043a\u0430: intent.getData().getQueryParameter  - NullPointerException "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/NullPointerException;->getMessage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 179
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "nomerSuri "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " nomerAya  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerAya:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " nomerSlova "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSlova:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 181
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->openDB()V

    const v0, 0x7f090102

    .line 183
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOtherWords;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/HorizontalScrollView;

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->titleScroll:Landroid/widget/HorizontalScrollView;

    const v0, 0x7f090371

    .line 185
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOtherWords;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->tv_arab_all:Landroid/widget/TextView;

    .line 186
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->tv_arab_all:Landroid/widget/TextView;

    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    const-string v2, "fonts/Quran_1.ttf"

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 187
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->tv_arab_all:Landroid/widget/TextView;

    invoke-static {}, Landroid/text/method/LinkMovementMethod;->getInstance()Landroid/text/method/MovementMethod;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMovementMethod(Landroid/text/method/MovementMethod;)V

    .line 191
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->res:Landroid/content/res/Resources;

    const v0, 0x7f090272

    .line 193
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOtherWords;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/saview/SaViewPager;

    iput-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    .line 195
    invoke-direct {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->setContentWords()V

    .line 197
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    new-instance v1, Lcom/ToxicBakery/viewpager/transforms/BackgroundToForegroundTransformer;

    invoke-direct {v1}, Lcom/ToxicBakery/viewpager/transforms/BackgroundToForegroundTransformer;-><init>()V

    invoke-virtual {v0, p1, v1}, Ling/galgaev/quran/saview/SaViewPager;->setPageTransformer(ZLandroidx/viewpager/widget/ViewPager$PageTransformer;)V

    .line 198
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->mViewPager:Ling/galgaev/quran/saview/SaViewPager;

    iget-object v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->pageListner:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/saview/SaViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    const v0, 0x7f0901df

    .line 203
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOtherWords;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09004c

    .line 204
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOtherWords;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f09004b

    .line 205
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOtherWords;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f0901e2

    .line 207
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/ShowOtherWords;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    .line 210
    iget v1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    const/4 v2, 0x0

    if-ne v1, p1, :cond_0

    const/4 v1, 0x1

    goto :goto_1

    :cond_0
    const/4 v1, 0x0

    :goto_1
    iget v3, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    const/16 v4, 0x5e

    if-ne v3, v4, :cond_1

    const/4 v3, 0x1

    goto :goto_2

    :cond_1
    const/4 v3, 0x0

    :goto_2
    or-int/2addr v1, v3

    iget v3, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    const/16 v4, 0x5f

    if-ne v3, v4, :cond_2

    const/4 v3, 0x1

    goto :goto_3

    :cond_2
    const/4 v3, 0x0

    :goto_3
    or-int/2addr v1, v3

    iget v3, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    const/16 v4, 0x61

    if-ne v3, v4, :cond_3

    const/4 v3, 0x1

    goto :goto_4

    :cond_3
    const/4 v3, 0x0

    :goto_4
    or-int/2addr v1, v3

    iget v3, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    const/16 v4, 0x67

    if-lt v3, v4, :cond_4

    goto :goto_5

    :cond_4
    const/4 p1, 0x0

    :goto_5
    or-int/2addr p1, v1

    if-eqz p1, :cond_5

    iget p1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->nomerSuri:I

    const/16 v1, 0x68

    if-eq p1, v1, :cond_5

    .line 211
    invoke-virtual {v0, p0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_6

    :cond_5
    const/16 p1, 0x8

    .line 213
    invoke-virtual {v0, p1}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 216
    :goto_6
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->getPackageName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "_preferences"

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1, v2}, Ling/galgaev/quran/activity/ShowOtherWords;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->sPref:Landroid/content/SharedPreferences;

    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 493
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->dbWords:Ling/galgaev/quran/database/DB_Local_Timings;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Local_Timings;->close()V

    .line 494
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->db:Ling/galgaev/quran/database/DB_Doshlorg;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Doshlorg;->close()V

    .line 495
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->db_corpus:Ling/galgaev/quran/database/DB_Corpus;

    invoke-virtual {v0}, Ling/galgaev/quran/database/DB_Corpus;->close()V

    .line 496
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    return-void
.end method

.method public onRequestPermissionsResult(I[Ljava/lang/String;[I)V
    .locals 1

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    const/4 p1, 0x0

    .line 322
    aget p2, p3, p1

    if-nez p2, :cond_0

    .line 323
    iget p1, p0, Ling/galgaev/quran/activity/ShowOtherWords;->page:I

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOtherWords;->play(I)V

    goto :goto_0

    .line 325
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->getApplicationContext()Landroid/content/Context;

    move-result-object p2

    const-string p3, "\u041d\u0435\u0442 \u0440\u0430\u0437\u0440\u0435\u0448\u0435\u043d\u0438\u044f \u043d\u0430 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u0435 \u0444\u0430\u0439\u043b\u0430, \u0410\u0443\u0434\u0438\u043e \u043d\u0435 \u043c\u043e\u0436\u0435\u0442 \u0431\u044b\u0442\u044c \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u043e"

    invoke-static {p2, p3, p1}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    goto :goto_0

    .line 328
    :cond_1
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onRequestPermissionsResult(I[Ljava/lang/String;[I)V

    :goto_0
    return-void
.end method

.method play(I)V
    .locals 1

    .line 309
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    if-eqz v0, :cond_0

    .line 310
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ling/galgaev/quran/Q_ListMiX;->playAudio(I)V

    .line 312
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/ShowOtherWords;->finish()V

    return-void
.end method

.method setTitleAyaText(I)V
    .locals 1

    .line 254
    iget-object v0, p0, Ling/galgaev/quran/activity/ShowOtherWords;->tv_arab_all:Landroid/widget/TextView;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/ShowOtherWords;->collectAyaSpan(I)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method
