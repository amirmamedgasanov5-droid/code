.class public Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;
.super Landroidx/viewpager/widget/PagerAdapter;
.source "ShowOtherPageObjectAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;
    }
.end annotation


# static fields
.field public static ssilkaTochTL:Landroid/view/View$OnTouchListener;


# instance fields
.field private final DEF_BACKGROUND:Ljava/lang/String;

.field private bufShrift:Landroid/graphics/Typeface;

.field private colorArabic:I

.field private colorPerevod:I

.field private colorTafsir:I

.field private ctx:Landroid/content/Context;

.field private dgSendMail:Ling/galgaev/quran/dialog/DialogSendMail;

.field private idBackground:I

.field private idFontTL:I

.field private intervalArabic:F

.field private intervalPerevod:F

.field private intervalTafsir:F

.field private isArabVisibility:Z

.field isClosingActivity:Z

.field private isPerevodVisibility:Z

.field private isTafsirVisibility:Z

.field lastFingers_Y:F

.field private mCurView:Landroid/view/View;

.field private mInflater:Landroid/view/LayoutInflater;

.field private final mViewPager:Landroidx/viewpager/widget/ViewPager;

.field nomerSuri:I

.field nowPos:I

.field res:Landroid/content/res/Resources;

.field resInst:Ling/galgaev/quran/common/KoranResInst;

.field private rzmArabic:I

.field private rzmPerevod:I

.field private rzmTafsir:I

.field sharePagerText:Ljava/lang/StringBuilder;

.field private shriftArabic:Landroid/graphics/Typeface;

.field private shriftPerevod:Landroid/graphics/Typeface;

.field private shriftTafsir:Landroid/graphics/Typeface;

.field sp_Menu:Landroid/content/SharedPreferences;

.field private textsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field tv_SO_arab:Lcom/mta/tehreer/widget/TLabel;

.field private txtOtstup:I

.field private verMushaf:Ljava/lang/String;

.field private words:Ling/galgaev/quran/common/WordByWord;

.field private words_box:Landroid/widget/LinearLayout;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 328
    new-instance v0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$1;

    invoke-direct {v0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$1;-><init>()V

    sput-object v0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ssilkaTochTL:Landroid/view/View$OnTouchListener;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;I)V
    .locals 4

    .line 76
    invoke-direct {p0}, Landroidx/viewpager/widget/PagerAdapter;-><init>()V

    const-string v0, "back_25"

    .line 65
    iput-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->DEF_BACKGROUND:Ljava/lang/String;

    .line 474
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sharePagerText:Ljava/lang/StringBuilder;

    .line 77
    iput-object p1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ctx:Landroid/content/Context;

    .line 78
    iput p2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->nomerSuri:I

    const-string p1, "myLogs"

    const-string p2, "\u0421\u043e\u0437\u0434\u0430\u043d ObjectAdapter"

    .line 80
    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 82
    iget-object p2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {p2}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    .line 84
    iget-object p2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->res:Landroid/content/res/Resources;

    .line 86
    iget-object p2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ctx:Landroid/content/Context;

    const-string v0, "shower_pref"

    const/4 v1, 0x0

    invoke-virtual {p2, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    .line 87
    iget-object p2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ctx:Landroid/content/Context;

    const-string v0, "layout_inflater"

    invoke-virtual {p2, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    iput-object p2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 89
    new-instance p2, Ling/galgaev/quran/common/WordByWord;

    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    iget v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->nomerSuri:I

    invoke-direct {p2, v0, v1, v2, v3}, Ling/galgaev/quran/common/WordByWord;-><init>(Landroid/content/Context;Landroid/content/SharedPreferences;Landroid/view/LayoutInflater;I)V

    iput-object p2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->words:Ling/galgaev/quran/common/WordByWord;

    .line 90
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sPrefLoad()V

    .line 92
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u041a\u043e\u043b\u043b\u0438\u0447\u0435\u0441\u0442\u0432\u043e \u043a\u043b\u044e\u0447\u0435\u043d\u043d\u044b\u0445 \u0422\u0435\u043a\u0441\u0442\u043e\u0432 "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->textsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->textsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 94
    new-instance p1, Ling/galgaev/quran/dialog/DialogSendMail;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogSendMail;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->dgSendMail:Ling/galgaev/quran/dialog/DialogSendMail;

    .line 96
    iget-object p1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ctx:Landroid/content/Context;

    check-cast p1, Landroid/app/Activity;

    const p2, 0x7f090272

    invoke-virtual {p1, p2}, Landroid/app/Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Landroid/content/Context;
    .locals 0

    .line 46
    iget-object p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ctx:Landroid/content/Context;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->isPerevodVisibility:Z

    return p0
.end method

.method static synthetic access$1000(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Landroid/graphics/Typeface;
    .locals 0

    .line 46
    iget-object p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->shriftArabic:Landroid/graphics/Typeface;

    return-object p0
.end method

.method static synthetic access$1100(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Landroid/graphics/Typeface;
    .locals 0

    .line 46
    iget-object p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->shriftTafsir:Landroid/graphics/Typeface;

    return-object p0
.end method

.method static synthetic access$1200(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;Ljava/lang/String;I)[Ljava/lang/String;
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->getResName(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$1300(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Landroid/view/LayoutInflater;
    .locals 0

    .line 46
    iget-object p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    return-object p0
.end method

.method static synthetic access$1500(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;Ljava/lang/String;Ljava/lang/String;I)V
    .locals 0

    .line 46
    invoke-direct {p0, p1, p2, p3}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sendMail(Ljava/lang/String;Ljava/lang/String;I)V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)I
    .locals 0

    .line 46
    iget p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmPerevod:I

    return p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)I
    .locals 0

    .line 46
    iget p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->colorPerevod:I

    return p0
.end method

.method static synthetic access$400(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)F
    .locals 0

    .line 46
    iget p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->intervalPerevod:F

    return p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Landroid/graphics/Typeface;
    .locals 0

    .line 46
    iget-object p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    return-object p0
.end method

.method static synthetic access$600(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)Z
    .locals 0

    .line 46
    iget-boolean p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->isTafsirVisibility:Z

    return p0
.end method

.method static synthetic access$700(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)I
    .locals 0

    .line 46
    iget p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmTafsir:I

    return p0
.end method

.method static synthetic access$800(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)I
    .locals 0

    .line 46
    iget p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->colorTafsir:I

    return p0
.end method

.method static synthetic access$900(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;)F
    .locals 0

    .line 46
    iget p0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->intervalTafsir:F

    return p0
.end method

.method private checkDB_files()V
    .locals 4

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 418
    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->textsList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v0, v2, :cond_1

    .line 420
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->textsList:Ljava/util/ArrayList;

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 422
    iget-object v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ctx:Landroid/content/Context;

    invoke-static {v3, v2}, Ling/galgaev/quran/dialog/DialogMushaf;->isExistDB(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_0

    .line 424
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->textsList:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    :cond_0
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_1
    if-eqz v1, :cond_2

    .line 430
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->textsList:Ljava/util/ArrayList;

    const-string v1, ";"

    invoke-static {v1, v0}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    .line 431
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "Text_On_arr"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_2
    return-void
.end method

.method private getEmptySura(Ljava/lang/String;I)[Ljava/lang/String;
    .locals 2

    .line 106
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0420\u0435\u0441\u0443\u0440\u0441 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 107
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v0, p1, p2}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getResName(Ljava/lang/String;I)[Ljava/lang/String;
    .locals 2

    .line 100
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0420\u0435\u0441\u0443\u0440\u0441 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 101
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v0, p1, p2}, Ling/galgaev/quran/common/KoranResInst;->getOneSuraTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private getShareTextFromVisiblePage(Landroid/view/ViewGroup;)Ljava/lang/String;
    .locals 7

    .line 482
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    .line 485
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 486
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_2

    .line 489
    invoke-virtual {v2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_0

    .line 490
    sget-object v4, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_NEW:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v4, v4, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    goto :goto_1

    :cond_0
    const-string v4, "\n \n \n"

    if-eqz v3, :cond_1

    .line 492
    sget-object v5, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_ADEL:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v5, v5, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    .line 493
    iget-object v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sharePagerText:Ljava/lang/StringBuilder;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v4, "#"

    const-string v6, ""

    invoke-virtual {v2, v4, v6}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 495
    :cond_1
    iget-object v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sharePagerText:Ljava/lang/StringBuilder;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    check-cast v2, Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 498
    :cond_2
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_3

    .line 500
    check-cast v2, Landroid/view/ViewGroup;

    invoke-direct {p0, v2}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->getShareTextFromVisiblePage(Landroid/view/ViewGroup;)Ljava/lang/String;

    :cond_3
    :goto_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 503
    :cond_4
    iget-object p1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sharePagerText:Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private sendMail(Ljava/lang/String;Ljava/lang/String;I)V
    .locals 2

    .line 316
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "mail_to"

    .line 317
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "cntxt"

    .line 318
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 319
    iget p1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->nomerSuri:I

    const-string p2, "send_comment_sura"

    invoke-virtual {v0, p2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    add-int/lit8 p3, p3, 0x1

    const-string p1, "send_comment_ayah"

    .line 320
    invoke-virtual {v0, p1, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 321
    iget-object p1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->dgSendMail:Ling/galgaev/quran/dialog/DialogSendMail;

    invoke-virtual {p1, v0}, Ling/galgaev/quran/dialog/DialogSendMail;->setArguments(Landroid/os/Bundle;)V

    .line 323
    iget-object p1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->dgSendMail:Ling/galgaev/quran/dialog/DialogSendMail;

    iget-object p2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ctx:Landroid/content/Context;

    check-cast p2, Landroidx/appcompat/app/AppCompatActivity;

    invoke-virtual {p2}, Landroidx/appcompat/app/AppCompatActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    const-string p3, "dgSendMail"

    invoke-virtual {p1, p2, p3}, Ling/galgaev/quran/dialog/DialogSendMail;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method private setLinLayMargins(Landroid/widget/LinearLayout;I)V
    .locals 2

    .line 194
    invoke-virtual {p1}, Landroid/widget/LinearLayout;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup$MarginLayoutParams;

    const/4 v1, 0x0

    .line 195
    invoke-virtual {v0, p2, v1, p2, v1}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    .line 196
    invoke-virtual {p1, v0}, Landroid/widget/LinearLayout;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    return-void
.end method


# virtual methods
.method public destroyItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 136
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    check-cast p3, Landroidx/core/widget/NestedScrollView;

    invoke-virtual {p1, p3}, Landroidx/viewpager/widget/ViewPager;->removeView(Landroid/view/View;)V

    return-void
.end method

.method public fontSizeTwoFingers(F)V
    .locals 2

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_0

    const/high16 v0, -0x40800000    # -1.0f

    mul-float p1, p1, v0

    .line 453
    :cond_0
    iget v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->lastFingers_Y:F

    cmpl-float v0, v0, p1

    if-lez v0, :cond_1

    iget v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmPerevod:I

    const/4 v1, 0x6

    if-le v0, v1, :cond_1

    .line 454
    iget v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v0, v0, -0x1

    .line 455
    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmPerevod:I

    .line 456
    iget v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmTafsir:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmTafsir:I

    .line 458
    :cond_1
    iget v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->lastFingers_Y:F

    cmpg-float v0, v0, p1

    if-gez v0, :cond_2

    iget v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmPerevod:I

    const/16 v1, 0x32

    if-ge v0, v1, :cond_2

    .line 459
    iget v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmArabic:I

    add-int/lit8 v0, v0, 0x1

    .line 460
    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmPerevod:I

    .line 461
    iget v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmTafsir:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmTafsir:I

    .line 464
    :cond_2
    iput p1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->lastFingers_Y:F

    .line 466
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->setTextSizeInVisble3Pages()V

    return-void
.end method

.method public getCount()I
    .locals 2

    .line 119
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getKol_aya_v_surah()[I

    move-result-object v0

    iget v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->nomerSuri:I

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    return v0
.end method

.method public getItemPosition(Ljava/lang/Object;)I
    .locals 0

    .line 131
    invoke-super {p0, p1}, Landroidx/viewpager/widget/PagerAdapter;->getItemPosition(Ljava/lang/Object;)I

    move-result p1

    return p1
.end method

.method public getShareText()Ljava/lang/String;
    .locals 1

    .line 477
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->getViewGroupTextContainer()Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    invoke-direct {p0, v0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->getShareTextFromVisiblePage(Landroid/view/ViewGroup;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public getViewGroupTextContainer()Landroid/view/View;
    .locals 2

    .line 470
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->mCurView:Landroid/view/View;

    const v1, 0x7f0902c1

    invoke-virtual {v0, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;
    .locals 7

    .line 149
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->mInflater:Landroid/view/LayoutInflater;

    const/4 v1, 0x0

    const v2, 0x7f0c00f0

    invoke-virtual {v0, v2, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v0

    .line 150
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "show_other_numpage"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    const v2, 0x7f090372

    .line 155
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Lcom/mta/tehreer/widget/TLabel;

    iput-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->tv_SO_arab:Lcom/mta/tehreer/widget/TLabel;

    .line 156
    iget-boolean v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->isArabVisibility:Z

    if-eqz v2, :cond_0

    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->verMushaf:Ljava/lang/String;

    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->QW_WORDS_TRANS:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    .line 158
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->tv_SO_arab:Lcom/mta/tehreer/widget/TLabel;

    iget v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->idFontTL:I

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-static {v3}, Lcom/mta/tehreer/graphics/TypefaceManager;->getTypeface(Ljava/lang/Object;)Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V

    .line 159
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->tv_SO_arab:Lcom/mta/tehreer/widget/TLabel;

    iget v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmArabic:I

    int-to-float v3, v3

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setTextSize(F)V

    .line 161
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->tv_SO_arab:Lcom/mta/tehreer/widget/TLabel;

    iget v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->intervalArabic:F

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setExtraLineSpacing(F)V

    .line 162
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->tv_SO_arab:Lcom/mta/tehreer/widget/TLabel;

    sget-object v3, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ssilkaTochTL:Landroid/view/View$OnTouchListener;

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    .line 164
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->tv_SO_arab:Lcom/mta/tehreer/widget/TLabel;

    iget-object v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->words:Ling/galgaev/quran/common/WordByWord;

    add-int/lit8 v4, p2, 0x1

    invoke-virtual {v3, v4}, Ling/galgaev/quran/common/WordByWord;->getCollectedText(I)Landroid/text/SpannableStringBuilder;

    move-result-object v3

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setSpanned(Landroid/text/Spanned;)V

    .line 166
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->tv_SO_arab:Lcom/mta/tehreer/widget/TLabel;

    iget v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->colorArabic:I

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setTextColor(I)V

    goto :goto_0

    .line 168
    :cond_0
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->tv_SO_arab:Lcom/mta/tehreer/widget/TLabel;

    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Lcom/mta/tehreer/widget/TLabel;->setVisibility(I)V

    :goto_0
    const v2, 0x7f09010c

    .line 172
    invoke-virtual {v0, v2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/LinearLayout;

    .line 173
    iget v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->txtOtstup:I

    invoke-direct {p0, v2, v3}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->setLinLayMargins(Landroid/widget/LinearLayout;I)V

    const/4 v3, 0x0

    .line 184
    :goto_1
    iget-object v4, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->textsList:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    if-ge v3, v4, :cond_1

    .line 185
    iget-object v4, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->textsList:Ljava/util/ArrayList;

    invoke-virtual {v4, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 186
    new-instance v5, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;

    invoke-direct {v5, p0, v2, p2, v3}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;-><init>(Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;Landroid/widget/LinearLayout;II)V

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/String;

    aput-object v4, v6, v1

    invoke-virtual {v5, v6}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter$ReadTextAsync;->execute([Ljava/lang/Object;)Landroid/os/AsyncTask;

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 188
    :cond_1
    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addView(Landroid/view/View;)V

    return-object v0
.end method

.method public isViewFromObject(Landroid/view/View;Ljava/lang/Object;)Z
    .locals 0

    .line 141
    check-cast p2, Landroidx/core/widget/NestedScrollView;

    if-ne p1, p2, :cond_0

    const/4 p1, 0x1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    return p1
.end method

.method public notifyDataSetChanged()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "ShowOtherPageObjectAdapter notifyDataSetChanged"

    .line 124
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 125
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sPrefLoad()V

    .line 126
    invoke-super {p0}, Landroidx/viewpager/widget/PagerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public resizeTVs(Landroid/view/ViewGroup;)V
    .locals 6

    .line 525
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_4

    .line 529
    invoke-virtual {p1, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v2

    .line 531
    instance-of v3, v2, Landroid/widget/TextView;

    if-eqz v3, :cond_2

    .line 533
    check-cast v2, Landroid/widget/TextView;

    .line 536
    invoke-virtual {v2}, Landroid/widget/TextView;->getId()I

    move-result v3

    const v4, 0x7f090372

    const/16 v5, 0xf

    if-eq v3, v4, :cond_1

    const v4, 0x7f090374

    if-eq v3, v4, :cond_0

    const/16 v3, 0xf

    goto :goto_1

    .line 543
    :cond_0
    iget v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmPerevod:I

    goto :goto_1

    .line 539
    :cond_1
    iget v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmArabic:I

    :goto_1
    if-eq v3, v5, :cond_3

    int-to-float v3, v3

    .line 551
    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setTextSize(F)V

    goto :goto_2

    .line 553
    :cond_2
    instance-of v3, v2, Landroid/view/ViewGroup;

    if-eqz v3, :cond_3

    .line 554
    check-cast v2, Landroid/view/ViewGroup;

    invoke-virtual {p0, v2}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    :cond_3
    :goto_2
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_4
    return-void
.end method

.method sPrefLoad()V
    .locals 5

    const-string v0, "myLogs"

    const-string v1, "Text_On_arr"

    .line 364
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->words:Ling/galgaev/quran/common/WordByWord;

    invoke-virtual {v2}, Ling/galgaev/quran/common/WordByWord;->zagruz()V

    .line 366
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    sget-object v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_UTHMAN_TJVD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v3, v3, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const-string v4, "Choose_Quran_text"

    invoke-interface {v2, v4, v3}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->verMushaf:Ljava/lang/String;

    .line 369
    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "indent_text_group"

    const/4 v4, 0x0

    invoke-interface {v2, v3, v4}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->txtOtstup:I

    .line 371
    sget-object v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_NEW:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v2, v2, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    .line 374
    :try_start_0
    iget-object v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    sget-object v4, Ling/galgaev/quran/dialog/DialogMushaf;->MULTI_TEXTS_DEF:Ljava/lang/String;

    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_0
    .catch Ljava/lang/ClassCastException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    const-string v3, "!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!!! \u041e\u0411\u041d\u041e\u0412\u0418\u041b \u0422\u0415\u041a\u0421\u0422\u042b"

    .line 377
    invoke-static {v0, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 378
    iget-object v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v3}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    sget-object v4, Ling/galgaev/quran/dialog/DialogMushaf;->MULTI_TEXTS_DEF:Ljava/lang/String;

    invoke-interface {v3, v1, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 381
    :goto_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->textsList:Ljava/util/ArrayList;

    .line 383
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_0

    .line 384
    new-instance v1, Ljava/util/ArrayList;

    const-string v3, ";"

    invoke-virtual {v2, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->textsList:Ljava/util/ArrayList;

    .line 387
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->checkDB_files()V

    .line 389
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v2, 0x1

    const-string v3, "ArabVisibilityChb"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->isArabVisibility:Z

    .line 390
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "PerevodVisibilityChb"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->isPerevodVisibility:Z

    .line 391
    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "TransVisibilityChb"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->isTafsirVisibility:Z

    .line 393
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0422\u0415\u041a\u0421\u0422\u042b "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->textsList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 395
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const/16 v1, 0xf

    const-string v2, "sizeFont_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmPerevod:I

    .line 396
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const/16 v1, 0x10

    const-string v2, "sizeFont_Tafsir"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmTafsir:I

    .line 398
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v1, -0x1

    const-string v2, "colorFont_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->colorArabic:I

    .line 399
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "colorFont_Perevod"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->colorPerevod:I

    .line 400
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v2, "colorFont_Tafsir"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->colorTafsir:I

    .line 402
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const/16 v1, 0xc

    const-string v2, "sizeInterval_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x41200000    # 10.0f

    div-float/2addr v0, v1

    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->intervalArabic:F

    .line 403
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const/16 v2, 0xa

    const-string v3, "sizeInterval_Perevod"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->intervalPerevod:F

    .line 404
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "sizeInterval_Tafsir"

    invoke-interface {v0, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr v0, v1

    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->intervalTafsir:F

    .line 408
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const/16 v1, 0x1b

    const-string v2, "sizeFont_arab"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmArabic:I

    .line 409
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ctx:Landroid/content/Context;

    iget v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmArabic:I

    invoke-static {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->convertSpToPixels(Landroid/content/Context;I)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->rzmArabic:I

    .line 410
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->resInst:Ling/galgaev/quran/common/KoranResInst;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_8:Ljava/lang/String;

    const-string v3, "ChooseFont_Arab"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/common/KoranResInst;->getTahrirFontID(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->idFontTL:I

    .line 411
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    const-string v3, "ChooseFont_Perevod"

    invoke-static {v0, v1, v3, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->shriftPerevod:Landroid/graphics/Typeface;

    .line 412
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->ctx:Landroid/content/Context;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "ChooseFont_Tafsir"

    invoke-static {v0, v1, v3, v2}, Ling/galgaev/quran/menu/MenuF_Fonts;->changeShrift(Landroid/content/Context;Landroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->shriftTafsir:Landroid/graphics/Typeface;

    return-void
.end method

.method public setPrimaryItem(Landroid/view/ViewGroup;ILjava/lang/Object;)V
    .locals 0

    .line 441
    check-cast p3, Landroid/view/View;

    iput-object p3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->mCurView:Landroid/view/View;

    .line 442
    iput p2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->nowPos:I

    return-void
.end method

.method public setTextSizeInVisble3Pages()V
    .locals 4

    .line 510
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->mCurView:Landroid/view/View;

    check-cast v0, Landroid/view/ViewGroup;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    .line 513
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "show_other_numpage"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->nowPos:I

    add-int/lit8 v3, v3, -0x1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_0

    .line 515
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    .line 517
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->nowPos:I

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->findViewWithTag(Ljava/lang/Object;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/view/ViewGroup;

    if-eqz v0, :cond_1

    .line 519
    invoke-virtual {p0, v0}, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->resizeTVs(Landroid/view/ViewGroup;)V

    :cond_1
    return-void
.end method

.method public stopReadingData()V
    .locals 1

    const/4 v0, 0x1

    .line 201
    iput-boolean v0, p0, Ling/galgaev/quran/adapters/ShowOtherPageObjectAdapter;->isClosingActivity:Z

    return-void
.end method
