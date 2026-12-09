.class public Ling/galgaev/quran/find/QSearchAll;
.super Landroid/app/Activity;
.source "QSearchAll.java"

# interfaces
.implements Landroid/widget/SearchView$OnQueryTextListener;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Ling/galgaev/quran/intrface/MyAdapterClickListner;


# static fields
.field static final DOTS:Ljava/lang/String; = "..."

.field static final END_BEGIN:Ljava/lang/String; = "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<font color=\""

.field static final END_BEGIN_SMALL:Ljava/lang/String; = "\"><small><i>"

.field static final END_CLOSE_ALL:Ljava/lang/String; = " ]</small></font> <br/>"

.field static final END_D:Ljava/lang/String; = " : "

.field static final END_Z:Ljava/lang/String; = " [ "

.field static final FIND_COLOR_CLOSE:Ljava/lang/String; = "</font>"

.field static final FIND_COLOR_OPEN:Ljava/lang/String; = "<font color=\"#b8860b\">"

.field public static final FIND_IN_TEXTS_KEY:Ljava/lang/String; = "lahal_ukaz"

.field static final PROBEL:Ljava/lang/String; = " "

.field public static final SEARCH_MODEL:Ljava/lang/String; = "QSearchAll_model"

.field public static final SET_DEF_VALUES:[Ljava/lang/String;

.field static final TEXT_BR:Ljava/lang/String; = "<br/>"

.field static nEndSura:I

.field static nSrartSura:I


# instance fields
.field private adapter:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

.field allQuerysInAYA_SB:Ljava/lang/StringBuilder;

.field ayapos:I

.field chetNaidennogo:I

.field dlinaIskomogoSlova:I

.field editFindListSB:Ljava/lang/StringBuilder;

.field private findInTextSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field findProbel:I

.field findSlovoCelikom:Z

.field findSlovoSRegistr:Z

.field goToAya:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field goToSura:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field infaWhatText:Ljava/lang/String;

.field inxTxt:I

.field isArabicQuery:Z

.field isCharsNotRU:Z

.field private isMustStoppedThread:Z

.field isTxtFileProblem:Z

.field private kolGnig:I

.field myHandler:Landroid/os/Handler;

.field myRunnable:Ljava/lang/Runnable;

.field oneAYA:Ljava/lang/String;

.field preEnds:[Ljava/lang/String;

.field query:Ljava/lang/String;

.field private resInst:Ling/galgaev/quran/common/KoranResInst;

.field private rv:Landroidx/recyclerview/widget/RecyclerView;

.field sborFaindsovBuffer:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field sborFaindsovForList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private searchView:Landroid/widget/SearchView;

.field settingsIV:Landroid/widget/ImageView;

.field sobiraemElementAyaSB:Ljava/lang/StringBuilder;

.field sp_Menu:Landroid/content/SharedPreferences;

.field surapos:I

.field suri_names_perevod:[Ljava/lang/String;

.field suri_names_transcription:[Ljava/lang/String;

.field tvKolFaindov:Landroid/widget/TextView;

.field txtVer:Ljava/lang/String;

.field waitRun:Ljava/lang/Runnable;

.field сhapterNameInResourceSB:Ljava/lang/StringBuilder;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x3

    new-array v0, v0, [Ljava/lang/String;

    .line 241
    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->Q_CLEAN:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->P_KULIEV_OLD:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->T_SAADI_RU:Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    const/4 v3, 0x2

    aput-object v1, v0, v3

    sput-object v0, Ling/galgaev/quran/find/QSearchAll;->SET_DEF_VALUES:[Ljava/lang/String;

    .line 333
    sput v2, Ling/galgaev/quran/find/QSearchAll;->nSrartSura:I

    const/16 v0, 0x73

    .line 334
    sput v0, Ling/galgaev/quran/find/QSearchAll;->nEndSura:I

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 40
    invoke-direct {p0}, Landroid/app/Activity;-><init>()V

    .line 47
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->sborFaindsovForList:Ljava/util/ArrayList;

    .line 48
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->sborFaindsovBuffer:Ljava/util/LinkedList;

    .line 49
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->goToSura:Ljava/util/LinkedList;

    .line 50
    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->goToAya:Ljava/util/LinkedList;

    const/4 v0, 0x0

    .line 60
    iput-boolean v0, p0, Ling/galgaev/quran/find/QSearchAll;->isCharsNotRU:Z

    .line 66
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->сhapterNameInResourceSB:Ljava/lang/StringBuilder;

    .line 67
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->allQuerysInAYA_SB:Ljava/lang/StringBuilder;

    .line 68
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    .line 69
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->sobiraemElementAyaSB:Ljava/lang/StringBuilder;

    .line 136
    new-instance v1, Ling/galgaev/quran/find/QSearchAll$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/find/QSearchAll$2;-><init>(Ling/galgaev/quran/find/QSearchAll;)V

    iput-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->myRunnable:Ljava/lang/Runnable;

    .line 146
    new-instance v1, Ling/galgaev/quran/find/QSearchAll$3;

    invoke-direct {v1, p0}, Ling/galgaev/quran/find/QSearchAll$3;-><init>(Ling/galgaev/quran/find/QSearchAll;)V

    iput-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->waitRun:Ljava/lang/Runnable;

    .line 302
    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1}, Landroid/os/Handler;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->myHandler:Landroid/os/Handler;

    .line 336
    iput v0, p0, Ling/galgaev/quran/find/QSearchAll;->inxTxt:I

    return-void
.end method

.method public static FIND_InAllQURAN()V
    .locals 1

    const/4 v0, 0x1

    .line 199
    sput v0, Ling/galgaev/quran/find/QSearchAll;->nSrartSura:I

    const/16 v0, 0x73

    .line 200
    sput v0, Ling/galgaev/quran/find/QSearchAll;->nEndSura:I

    return-void
.end method

.method public static FIND_InOneSURA(I)V
    .locals 0

    .line 204
    sput p0, Ling/galgaev/quran/find/QSearchAll;->nSrartSura:I

    add-int/lit8 p0, p0, 0x1

    .line 205
    sput p0, Ling/galgaev/quran/find/QSearchAll;->nEndSura:I

    return-void
.end method

.method private RezimKrasimTekst(I)V
    .locals 8

    .line 472
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->sobiraemElementAyaSB:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :goto_0
    if-ltz p1, :cond_6

    .line 477
    iget-boolean v0, p0, Ling/galgaev/quran/find/QSearchAll;->isMustStoppedThread:Z

    if-eqz v0, :cond_0

    return-void

    .line 481
    :cond_0
    iget v0, p0, Ling/galgaev/quran/find/QSearchAll;->chetNaidennogo:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ling/galgaev/quran/find/QSearchAll;->chetNaidennogo:I

    .line 484
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    const-string v0, "..."

    const-string v1, " "

    const/16 v3, 0x32

    if-le p1, v3, :cond_1

    add-int/lit8 v3, p1, -0x32

    .line 496
    iget-object v4, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    iget-object v5, p0, Ling/galgaev/quran/find/QSearchAll;->oneAYA:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 499
    iget-object v3, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v3

    iput v3, p0, Ling/galgaev/quran/find/QSearchAll;->findProbel:I

    .line 502
    iget-object v3, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/find/QSearchAll;->findProbel:I

    invoke-virtual {v3, v2, v4}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 504
    iget-object v3, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2, v0}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    .line 508
    :cond_1
    iget-object v3, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/find/QSearchAll;->oneAYA:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 514
    :goto_1
    iget-object v3, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v3

    const/16 v4, 0x78

    if-le v3, v4, :cond_2

    .line 516
    iget-object v3, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->length()I

    move-result v5

    invoke-virtual {v3, v4, v5}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 519
    iget-object v3, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->lastIndexOf(Ljava/lang/String;)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/find/QSearchAll;->findProbel:I

    .line 520
    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/find/QSearchAll;->findProbel:I

    add-int/lit8 v3, v3, 0x1

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v4

    invoke-virtual {v1, v3, v4}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 523
    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 528
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_4

    .line 535
    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    const-string v3, "<font color=\"#b8860b\">"

    invoke-virtual {v1, v0, v3}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 537
    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/find/QSearchAll;->dlinaIskomogoSlova:I

    add-int/2addr v4, v0

    add-int/lit8 v4, v4, 0x16

    const-string v5, "</font>"

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 540
    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    iget-object v4, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    iget v6, p0, Ling/galgaev/quran/find/QSearchAll;->dlinaIskomogoSlova:I

    add-int/2addr v0, v6

    add-int/lit8 v0, v0, 0x1b

    invoke-virtual {v1, v4, v0}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v0

    if-lez v0, :cond_4

    const/4 v1, 0x0

    :goto_2
    if-lez v0, :cond_5

    .line 545
    iget-boolean v1, p0, Ling/galgaev/quran/find/QSearchAll;->isMustStoppedThread:Z

    if-eqz v1, :cond_3

    return-void

    .line 549
    :cond_3
    iget v1, p0, Ling/galgaev/quran/find/QSearchAll;->chetNaidennogo:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Ling/galgaev/quran/find/QSearchAll;->chetNaidennogo:I

    .line 552
    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0, v3}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 553
    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    iget v4, p0, Ling/galgaev/quran/find/QSearchAll;->dlinaIskomogoSlova:I

    add-int/2addr v4, v0

    add-int/lit8 v4, v4, 0x16

    invoke-virtual {v1, v4, v5}, Ljava/lang/StringBuilder;->insert(ILjava/lang/String;)Ljava/lang/StringBuilder;

    .line 556
    iget v1, p0, Ling/galgaev/quran/find/QSearchAll;->dlinaIskomogoSlova:I

    add-int v4, v0, v1

    add-int/lit8 v4, v4, 0x1b

    .line 559
    iget-object v6, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    iget-object v7, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, 0x1b

    invoke-virtual {v6, v7, v0}, Ljava/lang/StringBuilder;->indexOf(Ljava/lang/String;I)I

    move-result v0

    move v1, v4

    goto :goto_2

    :cond_4
    const/4 v1, 0x0

    .line 566
    :cond_5
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    const-string v3, "<br/>"

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 570
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->oneAYA:Ljava/lang/String;

    iget-object v3, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    iget v4, p0, Ling/galgaev/quran/find/QSearchAll;->dlinaIskomogoSlova:I

    add-int/2addr p1, v4

    add-int/2addr p1, v1

    invoke-virtual {v0, v3, p1}, Ljava/lang/String;->indexOf(Ljava/lang/String;I)I

    move-result p1

    .line 573
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->sobiraemElementAyaSB:Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->editFindListSB:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto/16 :goto_0

    .line 576
    :cond_6
    invoke-direct {p0}, Ling/galgaev/quran/find/QSearchAll;->colorEnd()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/find/QSearchAll;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ling/galgaev/quran/find/QSearchAll;->settings()V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/find/QSearchAll;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ling/galgaev/quran/find/QSearchAll;->poiskStart()V

    return-void
.end method

.method static synthetic access$202(Ling/galgaev/quran/find/QSearchAll;Z)Z
    .locals 0

    .line 40
    iput-boolean p1, p0, Ling/galgaev/quran/find/QSearchAll;->isMustStoppedThread:Z

    return p1
.end method

.method static synthetic access$300(Ling/galgaev/quran/find/QSearchAll;)V
    .locals 0

    .line 40
    invoke-direct {p0}, Ling/galgaev/quran/find/QSearchAll;->findInThread()V

    return-void
.end method

.method static synthetic access$400(Ling/galgaev/quran/find/QSearchAll;)I
    .locals 0

    .line 40
    iget p0, p0, Ling/galgaev/quran/find/QSearchAll;->kolGnig:I

    return p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/find/QSearchAll;)Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;
    .locals 0

    .line 40
    iget-object p0, p0, Ling/galgaev/quran/find/QSearchAll;->adapter:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

    return-object p0
.end method

.method private afterAllFind()V
    .locals 2

    .line 635
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ling/galgaev/quran/find/QSearchAll$7;

    invoke-direct {v1, p0}, Ling/galgaev/quran/find/QSearchAll$7;-><init>(Ling/galgaev/quran/find/QSearchAll;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Ling/galgaev/quran/find/QSearchAll;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private colorEnd()V
    .locals 0

    .line 629
    invoke-virtual {p0}, Ling/galgaev/quran/find/QSearchAll;->setEndColorText()V

    return-void
.end method

.method private findInThread()V
    .locals 2

    .line 132
    new-instance v0, Ljava/lang/Thread;

    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->myRunnable:Ljava/lang/Runnable;

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method

.method private find_in_One_Sura(Ljava/lang/String;I)Z
    .locals 6

    .line 399
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->allQuerysInAYA_SB:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 401
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->sborFaindsovBuffer:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    .line 405
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->сhapterNameInResourceSB:Ljava/lang/StringBuilder;

    const v1, 0x7fffffff

    invoke-virtual {v0, v2, v1}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    .line 408
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->сhapterNameInResourceSB:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 412
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v0, p1, p2}, Ling/galgaev/quran/common/KoranResInst;->getTextByNameKey(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object p1

    .line 414
    array-length p2, p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_0
    if-ge v0, p2, :cond_3

    .line 419
    iget-boolean v3, p0, Ling/galgaev/quran/find/QSearchAll;->isMustStoppedThread:Z

    if-eqz v3, :cond_0

    return v2

    :cond_0
    add-int/lit8 v3, v0, 0x1

    .line 424
    iput v3, p0, Ling/galgaev/quran/find/QSearchAll;->ayapos:I

    .line 427
    aget-object v0, p1, v0

    iput-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->oneAYA:Ljava/lang/String;

    .line 433
    iget-boolean v0, p0, Ling/galgaev/quran/find/QSearchAll;->isCharsNotRU:Z

    const/4 v4, -0x1

    if-eqz v0, :cond_1

    .line 434
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->oneAYA:Ljava/lang/String;

    iget-object v5, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v4, :cond_1

    .line 435
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->oneAYA:Ljava/lang/String;

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->oneAYA:Ljava/lang/String;

    .line 442
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->oneAYA:Ljava/lang/String;

    iget-object v5, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    invoke-virtual {v0, v5}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v5, 0x1

    if-eq v0, v4, :cond_2

    .line 450
    invoke-direct {p0, v0}, Ling/galgaev/quran/find/QSearchAll;->RezimKrasimTekst(I)V

    .line 452
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->sborFaindsovBuffer:Ljava/util/LinkedList;

    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->sobiraemElementAyaSB:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 455
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->goToSura:Ljava/util/LinkedList;

    iget v1, p0, Ling/galgaev/quran/find/QSearchAll;->surapos:I

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    .line 458
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->goToAya:Ljava/util/LinkedList;

    iget v1, p0, Ling/galgaev/quran/find/QSearchAll;->ayapos:I

    sub-int/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    const/4 v1, 0x1

    :cond_2
    move v0, v3

    goto :goto_0

    :cond_3
    return v1
.end method

.method private loadPref()V
    .locals 4

    .line 244
    invoke-static {p0}, Ling/galgaev/quran/find/QSearchAll;->prefLoadFindInText(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->findInTextSet:Ljava/util/Set;

    .line 246
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 248
    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->findInTextSet:Ljava/util/Set;

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 249
    invoke-static {v2}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object v3

    .line 251
    invoke-static {p0, v2}, Ling/galgaev/quran/dialog/DialogMushaf;->isExistDB(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 252
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 255
    :cond_1
    new-instance v1, Ling/galgaev/quran/find/QSearchAll$6;

    invoke-direct {v1, p0}, Ling/galgaev/quran/find/QSearchAll$6;-><init>(Ling/galgaev/quran/find/QSearchAll;)V

    invoke-static {v0, v1}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 261
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->findInTextSet:Ljava/util/Set;

    .line 262
    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 263
    iget-object v2, p0, Ling/galgaev/quran/find/QSearchAll;->findInTextSet:Ljava/util/Set;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v2, v1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1

    .line 266
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->findInTextSet:Ljava/util/Set;

    invoke-direct {p0, v0}, Ling/galgaev/quran/find/QSearchAll;->makePreEndByTextKey(Ljava/util/Set;)V

    .line 268
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->findInTextSet:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/find/QSearchAll;->kolGnig:I

    .line 269
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "SlovoCelikom"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/find/QSearchAll;->findSlovoCelikom:Z

    .line 270
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "UchetRigistra"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/find/QSearchAll;->findSlovoSRegistr:Z

    return-void
.end method

.method private makePreEndByTextKey(Ljava/util/Set;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 583
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    new-array v0, v0, [Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->preEnds:[Ljava/lang/String;

    .line 585
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    .line 586
    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 588
    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    .line 589
    invoke-static {v1}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object v1

    .line 590
    iget-object v2, p0, Ling/galgaev/quran/find/QSearchAll;->preEnds:[Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<font color=\""

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->color:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "\"><small><i>"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getTitle(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "</i> - "

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    aput-object v1, v2, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private poiskStart()V
    .locals 5

    .line 345
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    const-string v1, "[a-zA-Z0-9<>!@#$%^&*()_~:]+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/find/QSearchAll;->isCharsNotRU:Z

    .line 346
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    const-string v1, "\\p{InArabic}+"

    invoke-virtual {v0, v1}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/find/QSearchAll;->isArabicQuery:Z

    .line 348
    iget-boolean v0, p0, Ling/galgaev/quran/find/QSearchAll;->findSlovoCelikom:Z

    if-eqz v0, :cond_0

    .line 349
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    :cond_0
    const/4 v0, 0x0

    .line 351
    iput v0, p0, Ling/galgaev/quran/find/QSearchAll;->chetNaidennogo:I

    .line 352
    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/find/QSearchAll;->dlinaIskomogoSlova:I

    .line 354
    invoke-virtual {p0}, Ling/galgaev/quran/find/QSearchAll;->clear()V

    .line 358
    sget v1, Ling/galgaev/quran/find/QSearchAll;->nSrartSura:I

    :goto_0
    sget v2, Ling/galgaev/quran/find/QSearchAll;->nEndSura:I

    if-ge v1, v2, :cond_5

    .line 360
    iget-boolean v2, p0, Ling/galgaev/quran/find/QSearchAll;->isMustStoppedThread:Z

    if-eqz v2, :cond_1

    return-void

    .line 365
    :cond_1
    iput v1, p0, Ling/galgaev/quran/find/QSearchAll;->surapos:I

    .line 368
    iput v0, p0, Ling/galgaev/quran/find/QSearchAll;->inxTxt:I

    .line 369
    iget-object v2, p0, Ling/galgaev/quran/find/QSearchAll;->findInTextSet:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    .line 370
    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4

    .line 372
    iget-object v3, p0, Ling/galgaev/quran/find/QSearchAll;->preEnds:[Ljava/lang/String;

    iget v4, p0, Ling/galgaev/quran/find/QSearchAll;->inxTxt:I

    aget-object v3, v3, v4

    iput-object v3, p0, Ling/galgaev/quran/find/QSearchAll;->infaWhatText:Ljava/lang/String;

    add-int/lit8 v4, v4, 0x1

    .line 373
    iput v4, p0, Ling/galgaev/quran/find/QSearchAll;->inxTxt:I

    .line 375
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 376
    iput-object v3, p0, Ling/galgaev/quran/find/QSearchAll;->txtVer:Ljava/lang/String;

    .line 378
    iget-boolean v4, p0, Ling/galgaev/quran/find/QSearchAll;->isArabicQuery:Z

    if-nez v4, :cond_3

    invoke-static {v3}, Ling/galgaev/quran/dialog/DialogMushaf;->isArabicText(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_3

    goto :goto_1

    .line 383
    :cond_3
    invoke-direct {p0, v3, v1}, Ling/galgaev/quran/find/QSearchAll;->find_in_One_Sura(Ljava/lang/String;I)Z

    move-result v3

    if-eqz v3, :cond_2

    .line 385
    iget-object v3, p0, Ling/galgaev/quran/find/QSearchAll;->sborFaindsovForList:Ljava/util/ArrayList;

    iget-object v4, p0, Ling/galgaev/quran/find/QSearchAll;->sborFaindsovBuffer:Ljava/util/LinkedList;

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_1

    .line 389
    :cond_4
    invoke-direct {p0}, Ling/galgaev/quran/find/QSearchAll;->refreshRV()V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 392
    :cond_5
    invoke-direct {p0}, Ling/galgaev/quran/find/QSearchAll;->afterAllFind()V

    return-void
.end method

.method public static prefLoadFindInText(Landroid/content/Context;)Ljava/util/Set;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 275
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 276
    new-instance v0, Ljava/util/HashSet;

    sget-object v1, Ling/galgaev/quran/find/QSearchAll;->SET_DEF_VALUES:[Ljava/lang/String;

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const-string v1, "lahal_ukaz"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p0

    .line 277
    sget-object v0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, " - \u0422\u0435\u043a\u0441\u0442\u044b \u0417\u0410\u0413\u0420\u0423\u0417\u0418\u041b--------"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 279
    new-instance v0, Ljava/util/TreeSet;

    invoke-direct {v0}, Ljava/util/TreeSet;-><init>()V

    .line 280
    invoke-virtual {v0, p0}, Ljava/util/TreeSet;->addAll(Ljava/util/Collection;)Z

    return-object v0
.end method

.method public static prefSaveFindInText(Landroid/content/Context;Ljava/util/Set;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 287
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    .line 288
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string v0, "lahal_ukaz"

    .line 289
    invoke-interface {p0, v0, p1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 290
    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 291
    sget-object p0, Ling/galgaev/quran/common/Log;->MY_LOGS:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " - \u0422\u0435\u043a\u0441\u0442\u044b SAVE --------"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private refreshRV()V
    .locals 2

    .line 172
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Ling/galgaev/quran/find/QSearchAll$4;

    invoke-direct {v1, p0}, Ling/galgaev/quran/find/QSearchAll$4;-><init>(Ling/galgaev/quran/find/QSearchAll;)V

    invoke-direct {v0, v1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v0}, Ling/galgaev/quran/find/QSearchAll;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method private settings()V
    .locals 3

    .line 649
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/menu/MenuMAIN;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 650
    const-class v1, Ling/galgaev/quran/menu/MenuF_Search;

    .line 652
    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    const-string v2, ":android:show_fragment"

    .line 650
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, ":android:no_headers"

    const/4 v2, 0x1

    .line 654
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    .line 655
    invoke-virtual {p0, v0}, Ling/galgaev/quran/find/QSearchAll;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private setupSearchView()V
    .locals 2

    .line 296
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->searchView:Landroid/widget/SearchView;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/SearchView;->setIconifiedByDefault(Z)V

    .line 297
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->searchView:Landroid/widget/SearchView;

    invoke-virtual {v0, p0}, Landroid/widget/SearchView;->setOnQueryTextListener(Landroid/widget/SearchView$OnQueryTextListener;)V

    .line 298
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->searchView:Landroid/widget/SearchView;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroid/widget/SearchView;->setSubmitButtonEnabled(Z)V

    .line 299
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->searchView:Landroid/widget/SearchView;

    const-string v1, "\u0418\u0441\u043a\u0430\u0442\u044c"

    invoke-virtual {v0, v1}, Landroid/widget/SearchView;->setQueryHint(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method checkProblemFiles()V
    .locals 5

    .line 210
    invoke-static {p0}, Ling/galgaev/quran/find/QSearchAll;->prefLoadFindInText(Landroid/content/Context;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->findInTextSet:Ljava/util/Set;

    .line 212
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 214
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 217
    iget-object v2, p0, Ling/galgaev/quran/find/QSearchAll;->findInTextSet:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    .line 218
    invoke-static {v3}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object v4

    .line 220
    invoke-static {p0, v3}, Ling/galgaev/quran/dialog/DialogMushaf;->isExistDB(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_0

    .line 221
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    const/4 v3, 0x1

    .line 223
    iput-boolean v3, p0, Ling/galgaev/quran/find/QSearchAll;->isTxtFileProblem:Z

    .line 224
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 229
    :cond_1
    iget-boolean v0, p0, Ling/galgaev/quran/find/QSearchAll;->isTxtFileProblem:Z

    if-eqz v0, :cond_3

    .line 230
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    .line 231
    iget-object v2, p0, Ling/galgaev/quran/find/QSearchAll;->findInTextSet:Ljava/util/Set;

    iget-object v1, v1, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->key:Ljava/lang/String;

    invoke-interface {v2, v1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    goto :goto_1

    .line 234
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->findInTextSet:Ljava/util/Set;

    invoke-static {p0, v0}, Ling/galgaev/quran/find/QSearchAll;->prefSaveFindInText(Landroid/content/Context;Ljava/util/Set;)V

    const/4 v0, 0x0

    .line 235
    iput-boolean v0, p0, Ling/galgaev/quran/find/QSearchAll;->isTxtFileProblem:Z

    :cond_3
    return-void
.end method

.method public clear()V
    .locals 3

    .line 182
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->myHandler:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->myRunnable:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 183
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->sborFaindsovForList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    .line 184
    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->sborFaindsovForList:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    .line 185
    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->goToSura:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 186
    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->goToAya:Ljava/util/LinkedList;

    invoke-virtual {v1}, Ljava/util/LinkedList;->clear()V

    .line 188
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ling/galgaev/quran/find/QSearchAll$5;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/find/QSearchAll$5;-><init>(Ling/galgaev/quran/find/QSearchAll;I)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    invoke-virtual {p0, v1}, Ling/galgaev/quran/find/QSearchAll;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public longClick(ILandroid/view/View;)V
    .locals 0

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 79
    invoke-super {p0, p1}, Landroid/app/Activity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0065

    .line 81
    invoke-virtual {p0, p1}, Ling/galgaev/quran/find/QSearchAll;->setContentView(I)V

    const p1, 0x7f09038a

    .line 85
    invoke-virtual {p0, p1}, Ling/galgaev/quran/find/QSearchAll;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->tvKolFaindov:Landroid/widget/TextView;

    const p1, 0x7f0902a0

    .line 86
    invoke-virtual {p0, p1}, Ling/galgaev/quran/find/QSearchAll;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/SearchView;

    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->searchView:Landroid/widget/SearchView;

    const p1, 0x7f090105

    .line 87
    invoke-virtual {p0, p1}, Ling/galgaev/quran/find/QSearchAll;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->settingsIV:Landroid/widget/ImageView;

    .line 88
    iget-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->settingsIV:Landroid/widget/ImageView;

    new-instance v0, Ling/galgaev/quran/find/QSearchAll$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/find/QSearchAll$1;-><init>(Ling/galgaev/quran/find/QSearchAll;)V

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const p1, 0x7f090255

    .line 97
    invoke-virtual {p0, p1}, Ling/galgaev/quran/find/QSearchAll;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->rv:Landroidx/recyclerview/widget/RecyclerView;

    .line 98
    iget-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->rv:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 99
    new-instance p1, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->sborFaindsovForList:Ljava/util/ArrayList;

    invoke-direct {p1, p0, v0, p0}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;-><init>(Landroid/content/Context;Ljava/util/ArrayList;Ling/galgaev/quran/intrface/MyAdapterClickListner;)V

    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->adapter:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

    .line 100
    iget-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->rv:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->adapter:Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 104
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->sp_Menu:Landroid/content/SharedPreferences;

    .line 105
    invoke-virtual {p0}, Ling/galgaev/quran/find/QSearchAll;->checkProblemFiles()V

    .line 106
    invoke-direct {p0}, Ling/galgaev/quran/find/QSearchAll;->loadPref()V

    .line 108
    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->resInst:Ling/galgaev/quran/common/KoranResInst;

    .line 111
    iget-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->suri_names_transcription:[Ljava/lang/String;

    .line 113
    iget-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->suri_names_perevod:[Ljava/lang/String;

    .line 116
    invoke-virtual {p0}, Ling/galgaev/quran/find/QSearchAll;->getIntent()Landroid/content/Intent;

    move-result-object p1

    .line 118
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    const-string v1, "android.intent.action.SEARCH"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const-string v0, "query"

    .line 120
    invoke-virtual {p1, v0}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    .line 122
    iget-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->searchView:Landroid/widget/SearchView;

    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/widget/SearchView;->setQuery(Ljava/lang/CharSequence;Z)V

    .line 123
    invoke-direct {p0}, Ling/galgaev/quran/find/QSearchAll;->findInThread()V

    .line 127
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/find/QSearchAll;->setupSearchView()V

    .line 128
    iget-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x1

    .line 319
    iput-boolean v0, p0, Ling/galgaev/quran/find/QSearchAll;->isMustStoppedThread:Z

    .line 320
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->myHandler:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->waitRun:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 322
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x3

    if-le v0, v1, :cond_0

    .line 323
    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    .line 325
    iget-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->myHandler:Landroid/os/Handler;

    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->waitRun:Ljava/lang/Runnable;

    const-wide/16 v1, 0x2bc

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_0

    .line 327
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->tvKolFaindov:Landroid/widget/TextView;

    const-string v0, "\u0423\u0442\u043e\u0447\u043d\u0438\u0442\u0435 ... "

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 3

    const/4 v0, 0x1

    .line 307
    iput-boolean v0, p0, Ling/galgaev/quran/find/QSearchAll;->isMustStoppedThread:Z

    .line 308
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->myHandler:Landroid/os/Handler;

    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->waitRun:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 309
    iput-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->query:Ljava/lang/String;

    .line 310
    iget-object p1, p0, Ling/galgaev/quran/find/QSearchAll;->myHandler:Landroid/os/Handler;

    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->waitRun:Ljava/lang/Runnable;

    const-wide/16 v1, 0xc8

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 p1, 0x0

    return p1
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    .line 644
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "QSearchAll onSharedPreferenceChanged  key = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p2, "myLogs"

    invoke-static {p2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 645
    invoke-direct {p0}, Ling/galgaev/quran/find/QSearchAll;->loadPref()V

    return-void
.end method

.method setEndColorText()V
    .locals 3

    .line 607
    iget-boolean v0, p0, Ling/galgaev/quran/find/QSearchAll;->isMustStoppedThread:Z

    if-eqz v0, :cond_0

    return-void

    .line 610
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->sobiraemElementAyaSB:Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->infaWhatText:Ljava/lang/String;

    .line 616
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/find/QSearchAll;->suri_names_perevod:[Ljava/lang/String;

    iget v2, p0, Ling/galgaev/quran/find/QSearchAll;->surapos:I

    add-int/lit8 v2, v2, -0x1

    aget-object v1, v1, v2

    .line 617
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " [ "

    .line 618
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/find/QSearchAll;->surapos:I

    .line 619
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " : "

    .line 620
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/find/QSearchAll;->ayapos:I

    .line 621
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " ]</small></font> <br/>"

    .line 622
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public simpleClick(ILandroid/view/View;)V
    .locals 2

    .line 158
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 159
    const-class v0, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {p2, p0, v0}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 160
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->goToSura:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/io/Serializable;

    const-string v1, "nomerSuri"

    invoke-virtual {p2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 161
    iget-object v0, p0, Ling/galgaev/quran/find/QSearchAll;->goToAya:Ljava/util/LinkedList;

    invoke-virtual {v0, p1}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/io/Serializable;

    const-string v0, "nomerAya"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 162
    invoke-virtual {p0, p2}, Ling/galgaev/quran/find/QSearchAll;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
