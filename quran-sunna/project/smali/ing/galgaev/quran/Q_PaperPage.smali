.class public Ling/galgaev/quran/Q_PaperPage;
.super Landroidx/fragment/app/FragmentActivity;
.source "Q_PaperPage.java"

# interfaces
.implements Landroidx/loader/app/LoaderManager$LoaderCallbacks;
.implements Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Landroidx/appcompat/widget/SearchView$OnQueryTextListener;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/Q_PaperPage$Content;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/fragment/app/FragmentActivity;",
        "Landroidx/loader/app/LoaderManager$LoaderCallbacks<",
        "Landroid/database/Cursor;",
        ">;",
        "Ling/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;",
        "Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;",
        "Landroidx/appcompat/widget/SearchView$OnQueryTextListener;"
    }
.end annotation


# static fields
.field public static final LAST_PAPPER_QURAN:Ljava/lang/String; = "lastPagePos"

.field public static final OPEN_PAGE_QURAN:Ljava/lang/String; = "openNumOfPage"

.field public static final PAPPER_QURAN_MUSHAF_KEY:Ljava/lang/String; = "mushaf_ver"

.field public static final PAPPER_QURAN_PREF:Ljava/lang/String; = "pref_QuranPapper"


# instance fields
.field act:Landroid/app/Activity;

.field actionBar:Landroid/app/ActionBar;

.field br:Landroid/content/BroadcastReceiver;

.field private dialogMushafSelect:Ling/galgaev/quran/dialog/DialogPapperMushaf;

.field private digQPage:Ling/galgaev/quran/common/UtilsQPage;

.field dlgSaveStar:Landroid/app/DialogFragment;

.field firstSurAyaNumInPage:[Ljava/lang/String;

.field fragManager:Landroidx/fragment/app/FragmentManager;

.field frameTitle:Landroid/widget/FrameLayout;

.field heightDisplay:I

.field hsibLast:Ljava/lang/String;

.field intentBind:Landroid/content/Intent;

.field isBoundPlayService:Z

.field isSwitchedChtec:Z

.field kol_ayatov_mushaf6:[I

.field lastPageNumber:I

.field lastScrollPos:I

.field mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

.field private menuItemPlay:Landroid/view/MenuItem;

.field private menuItemStar:Landroid/view/MenuItem;

.field private nomerAya:I

.field private nomerSuri:I

.field nums:[I

.field numsStr:[Ljava/lang/String;

.field openFirstPage:I

.field private openNumOfPage:I

.field pAya:I

.field pSura:I

.field page:I

.field private pageAdapter:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

.field pageNumLast:I

.field private playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

.field res:Landroid/content/res/Resources;

.field reversePageNum:I

.field private sConn:Landroid/content/ServiceConnection;

.field sPref:Landroid/content/SharedPreferences;

.field private starsPages:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field surNames:[Ljava/lang/String;

.field titleCentre:Landroid/widget/TextView;

.field titleLeft:Landroid/widget/TextView;

.field titleRight:Landroid/widget/TextView;

.field widthDispaly:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 72
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    const/4 v0, -0x1

    .line 243
    iput v0, p0, Ling/galgaev/quran/Q_PaperPage;->lastPageNumber:I

    const/4 v0, 0x0

    .line 369
    iput-boolean v0, p0, Ling/galgaev/quran/Q_PaperPage;->isBoundPlayService:Z

    .line 383
    new-instance v0, Ling/galgaev/quran/Q_PaperPage$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/Q_PaperPage$1;-><init>(Ling/galgaev/quran/Q_PaperPage;)V

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->sConn:Landroid/content/ServiceConnection;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/Q_PaperPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Ling/galgaev/quran/Q_PaperPage;->broadcast_Connection()V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/Q_PaperPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Ling/galgaev/quran/Q_PaperPage;->state_PLAY()V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/Q_PaperPage;)V
    .locals 0

    .line 72
    invoke-direct {p0}, Ling/galgaev/quran/Q_PaperPage;->state_PAUSE()V

    return-void
.end method

.method static synthetic access$300(Ling/galgaev/quran/Q_PaperPage;I)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_PaperPage;->setInfoTitleText(I)V

    return-void
.end method

.method static synthetic access$400(Ling/galgaev/quran/Q_PaperPage;I)V
    .locals 0

    .line 72
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_PaperPage;->setStarIcon(I)V

    return-void
.end method

.method static synthetic access$500(Ling/galgaev/quran/Q_PaperPage;)Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;
    .locals 0

    .line 72
    iget-object p0, p0, Ling/galgaev/quran/Q_PaperPage;->pageAdapter:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    return-object p0
.end method

.method private broadcast_Connection()V
    .locals 3

    .line 438
    new-instance v0, Ling/galgaev/quran/Q_PaperPage$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/Q_PaperPage$2;-><init>(Ling/galgaev/quran/Q_PaperPage;)V

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->br:Landroid/content/BroadcastReceiver;

    .line 529
    new-instance v0, Landroid/content/IntentFilter;

    const-string v1, "ing.galgaev.quran.service.Quran_Audio_Service_BROADCAST"

    invoke-direct {v0, v1}, Landroid/content/IntentFilter;-><init>(Ljava/lang/String;)V

    .line 531
    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->act:Landroid/app/Activity;

    iget-object v2, p0, Ling/galgaev/quran/Q_PaperPage;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {v1, v2, v0}, Landroid/app/Activity;->registerReceiver(Landroid/content/BroadcastReceiver;Landroid/content/IntentFilter;)Landroid/content/Intent;

    return-void
.end method

.method private getPageNumFromRes()V
    .locals 3

    .line 683
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->digQPage:Ling/galgaev/quran/common/UtilsQPage;

    iget v1, p0, Ling/galgaev/quran/Q_PaperPage;->nomerSuri:I

    iget v2, p0, Ling/galgaev/quran/Q_PaperPage;->nomerAya:I

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/common/UtilsQPage;->getPageNumBySuraAya(II)I

    move-result v0

    .line 684
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->reverseNumPager(I)I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ling/galgaev/quran/Q_PaperPage;->reversePageNum:I

    .line 686
    iget v0, p0, Ling/galgaev/quran/Q_PaperPage;->reversePageNum:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->setOpenPage(I)V

    return-void
.end method

.method private isStarPage(Ljava/lang/String;)Z
    .locals 1

    .line 1003
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->starsPages:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method private openPage()V
    .locals 4

    .line 603
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const/4 v1, -0x1

    const-string v2, "openNumOfPage"

    .line 605
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/Q_PaperPage;->openNumOfPage:I

    .line 606
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "openNumOfPage "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/Q_PaperPage;->openNumOfPage:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "myLogs"

    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 608
    iget v2, p0, Ling/galgaev/quran/Q_PaperPage;->openNumOfPage:I

    if-eq v2, v1, :cond_0

    .line 609
    invoke-direct {p0, v2}, Ling/galgaev/quran/Q_PaperPage;->setOpenPage(I)V

    goto :goto_0

    .line 611
    :cond_0
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->openPageBySuraAyaNum(Landroid/content/Intent;)V

    .line 614
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    new-instance v1, Ling/galgaev/quran/Q_PaperPage$3;

    invoke-direct {v1, p0}, Ling/galgaev/quran/Q_PaperPage$3;-><init>(Ling/galgaev/quran/Q_PaperPage;)V

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_PaperPage$Content;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method

.method private openPageBySuraAyaNum(Landroid/content/Intent;)V
    .locals 2

    const/4 v0, 0x1

    const-string v1, "nomerSuri"

    .line 667
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/Q_PaperPage;->nomerSuri:I

    const-string v1, "nomerAya"

    .line 668
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/Q_PaperPage;->nomerAya:I

    .line 670
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "----\u041e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u043c \u043f\u043e \u0421\u0443\u0440\u0430 \u0410\u044f "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/Q_PaperPage;->nomerSuri:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " : "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/Q_PaperPage;->nomerAya:I

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 678
    invoke-direct {p0}, Ling/galgaev/quran/Q_PaperPage;->getPageNumFromRes()V

    return-void
.end method

.method private refreshPageAdapter()V
    .locals 3

    .line 1036
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_PaperPage$Content;->getCurrentItem()I

    move-result v0

    .line 1037
    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->pageAdapter:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-virtual {v1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->kill_PrepareForGarbageCollector()V

    .line 1038
    new-instance v1, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-direct {v1, p0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->pageAdapter:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    .line 1039
    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    iget-object v2, p0, Ling/galgaev/quran/Q_PaperPage;->pageAdapter:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-virtual {v1, v2}, Ling/galgaev/quran/Q_PaperPage$Content;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 1040
    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v1, v0}, Ling/galgaev/quran/Q_PaperPage$Content;->setCurrentItem(I)V

    return-void
.end method

.method private restoreDefMushaf_Audio()V
    .locals 3

    .line 425
    iget-boolean v0, p0, Ling/galgaev/quran/Q_PaperPage;->isSwitchedChtec:Z

    if-eqz v0, :cond_0

    const-string v0, "myLogs"

    const-string v1, "restoreChtec() from mushaf 6 "

    .line 426
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    const-string v1, "audio_nastr"

    .line 427
    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/Q_PaperPage;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "Qiraat"

    .line 428
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 429
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method private setInfoTitleText(I)V
    .locals 4

    .line 657
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->actionBar:Landroid/app/ActionBar;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0441\u0442\u0440."

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v2, p1, 0x1

    invoke-virtual {p0, v2}, Ling/galgaev/quran/Q_PaperPage;->reverseNumPager(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setTitle(Ljava/lang/CharSequence;)V

    .line 658
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->actionBar:Landroid/app/ActionBar;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0414\u0436\u0443\u0437 "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2}, Ling/galgaev/quran/Q_PaperPage;->reverseNumPager(I)I

    move-result v3

    invoke-virtual {p0, v3}, Ling/galgaev/quran/Q_PaperPage;->getJuzFromPage(I)I

    move-result v3

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setSubtitle(Ljava/lang/CharSequence;)V

    .line 660
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->titleRight:Landroid/widget/TextView;

    add-int/lit8 p1, p1, 0x2

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_PaperPage;->reverseNumPager(I)I

    move-result p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_PaperPage;->displayMarkerPopup(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 661
    iget-object p1, p0, Ling/galgaev/quran/Q_PaperPage;->titleLeft:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->digQPage:Ling/galgaev/quran/common/UtilsQPage;

    invoke-virtual {p0, v2}, Ling/galgaev/quran/Q_PaperPage;->reverseNumPager(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/common/UtilsQPage;->getStartEndAyaOnePage(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method private setMushaf_6_Audio()V
    .locals 4

    .line 413
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "mushaf_ver"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    const/4 v2, 0x6

    if-ne v0, v2, :cond_0

    const-string v0, "myLogs"

    const-string v3, "setMushaf_6_chtece() "

    .line 415
    invoke-static {v0, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 416
    iput-boolean v1, p0, Ling/galgaev/quran/Q_PaperPage;->isSwitchedChtec:Z

    const/4 v0, 0x0

    const-string v1, "audio_nastr"

    .line 417
    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/Q_PaperPage;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "Qiraat"

    .line 418
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 419
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_0
    return-void
.end method

.method private setOpenPage(I)V
    .locals 2

    .line 647
    iput p1, p0, Ling/galgaev/quran/Q_PaperPage;->openFirstPage:I

    .line 648
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/Q_PaperPage$Content;->setCurrentItem(I)V

    .line 649
    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_PaperPage;->setInfoTitleText(I)V

    .line 650
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041e\u0442\u043a\u0440\u044b\u0432\u0430\u0435\u043c \u0441\u0440\u0430\u0437\u0443 \u043f\u043e \u043d\u043e\u043c\u0435\u0440\u0443 \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u044b "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private setPlayerNewState(I)V
    .locals 3

    .line 862
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->act:Landroid/app/Activity;

    const-class v2, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "MP_NEW_STATE"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object p1

    .line 863
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_0

    .line 864
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->act:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_0

    .line 865
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->act:Landroid/app/Activity;

    invoke-virtual {v0, p1}, Landroid/app/Activity;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :goto_0
    return-void
.end method

.method private setStarIcon(I)V
    .locals 3

    .line 1024
    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->isStarPage(Ljava/lang/String;)Z

    move-result v0

    .line 1025
    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->menuItemStar:Landroid/view/MenuItem;

    if-eqz v1, :cond_1

    if-eqz v0, :cond_0

    const v2, 0x7f08015a

    .line 1027
    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    goto :goto_0

    :cond_0
    const v2, 0x7f080151

    .line 1029
    invoke-interface {v1, v2}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 1031
    :cond_1
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Z)Ljava/lang/StringBuilder;

    const-string v0, "  \u0437\u0430\u043a\u043b\u0430\u0434\u043a\u0430  "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method private showToastShort(Ljava/lang/String;)V
    .locals 6

    .line 1049
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    const/16 v3, 0x50

    const/16 v4, 0x14

    const/4 v5, 0x0

    move-object v1, p0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    return-void
.end method

.method private state_PAUSE()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "ListMix state_PAUSE"

    .line 549
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 556
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->menuItemStatePlay()V

    return-void
.end method

.method private state_PLAY()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "ListMix state_PLAY"

    .line 535
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 544
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->menuItemStatePause()V

    return-void
.end method

.method private switchStars(Ljava/lang/String;)V
    .locals 2

    .line 1007
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->starsPages:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 1008
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->starsPages:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    const-string v0, "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0430 \u0423\u0434\u0430\u043b\u0435\u043d\u0430"

    .line 1009
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->showToastShort(Ljava/lang/String;)V

    goto :goto_0

    .line 1011
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->starsPages:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const-string v0, "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0430 \u0414\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u0430"

    .line 1012
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->showToastShort(Ljava/lang/String;)V

    .line 1015
    :goto_0
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_PaperPage;->setStarIcon(I)V

    .line 1017
    iget-object p1, p0, Ling/galgaev/quran/Q_PaperPage;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 1018
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->starsPages:Ljava/util/Set;

    const-string v1, "Star_"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 1019
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method


# virtual methods
.method public audioBottom_Next(I)V
    .locals 0

    return-void
.end method

.method public audioBottom_Previous(I)V
    .locals 0

    const/4 p1, 0x0

    .line 598
    iput p1, p0, Ling/galgaev/quran/Q_PaperPage;->lastScrollPos:I

    return-void
.end method

.method public audioError(I)V
    .locals 0

    return-void
.end method

.method public audioNextStep(III)V
    .locals 0

    .line 578
    invoke-virtual {p0, p1, p2, p3}, Ling/galgaev/quran/Q_PaperPage;->getRectAndPlayNext(III)V

    return-void
.end method

.method public audioStop(II)V
    .locals 0

    return-void
.end method

.method public bindServicePlayer()V
    .locals 4

    const-string v0, "myLogs"

    const-string v1, "ListMiX Player !!!!!!bindServicePlayer \u041f\u0420\u041e\u0412\u0415\u0420\u041a\u0410"

    .line 374
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 376
    new-instance v0, Landroid/content/Intent;

    const-string v1, "ing.galgaev.quran.service.Quran_Audio_Service"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->intentBind:Landroid/content/Intent;

    .line 378
    new-instance v0, Landroid/content/Intent;

    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->act:Landroid/app/Activity;

    const-class v2, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {v0, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    .line 379
    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->act:Landroid/app/Activity;

    iget-object v2, p0, Ling/galgaev/quran/Q_PaperPage;->sConn:Landroid/content/ServiceConnection;

    const/4 v3, 0x0

    invoke-virtual {v1, v0, v2, v3}, Landroid/app/Activity;->bindService(Landroid/content/Intent;Landroid/content/ServiceConnection;I)Z

    return-void
.end method

.method public displayMarkerPopup(I)Ljava/lang/String;
    .locals 6

    .line 1134
    sget-object v0, Ling/galgaev/quran/common/UtilsQPage;->PAGE_RUB:[I

    aget v0, v0, p1

    const/4 v1, -0x1

    if-ne v0, v1, :cond_2

    .line 1136
    iget v1, p0, Ling/galgaev/quran/Q_PaperPage;->pageNumLast:I

    if-le p1, v1, :cond_0

    .line 1137
    iget-object p1, p0, Ling/galgaev/quran/Q_PaperPage;->hsibLast:Ljava/lang/String;

    return-object p1

    :cond_0
    if-ge p1, v1, :cond_1

    const-string p1, ""

    return-object p1

    .line 1141
    :cond_1
    iput p1, p0, Ling/galgaev/quran/Q_PaperPage;->pageNumLast:I

    .line 1145
    :cond_2
    div-int/lit8 v1, v0, 0x4

    const/4 v2, 0x1

    add-int/2addr v1, v2

    .line 1146
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    .line 1148
    rem-int/lit8 v4, v0, 0x8

    const/4 v5, 0x2

    if-nez v4, :cond_3

    const-string v0, "\u0414\u0436\u0443\u0437 "

    .line 1149
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    div-int/2addr v1, v5

    add-int/2addr v1, v2

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    const-string v4, "\u0425\u0438\u0437\u0431 "

    .line 1151
    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 1152
    rem-int/lit8 v0, v0, 0x4

    if-ne v0, v2, :cond_4

    const-string v0, "  \u00bc"

    .line 1154
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_4
    if-ne v0, v5, :cond_5

    const-string v0, "  \u00bd"

    .line 1156
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_5
    const/4 v1, 0x3

    if-ne v0, v1, :cond_6

    const-string v0, "  \u00be"

    .line 1158
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 1162
    :cond_6
    :goto_0
    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 1163
    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->hsibLast:Ljava/lang/String;

    .line 1164
    iput p1, p0, Ling/galgaev/quran/Q_PaperPage;->pageNumLast:I

    .line 1165
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->showToastShort(Ljava/lang/String;)V

    return-object v0
.end method

.method public getActivity(Landroid/content/Context;)Landroid/app/Activity;
    .locals 2

    const/4 v0, 0x0

    if-nez p1, :cond_0

    return-object v0

    .line 270
    :cond_0
    instance-of v1, p1, Landroid/content/ContextWrapper;

    if-eqz v1, :cond_2

    .line 271
    instance-of v0, p1, Landroid/app/Activity;

    if-eqz v0, :cond_1

    .line 272
    check-cast p1, Landroid/app/Activity;

    return-object p1

    .line 274
    :cond_1
    check-cast p1, Landroid/content/ContextWrapper;

    invoke-virtual {p1}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_PaperPage;->getActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    return-object p1

    :cond_2
    return-object v0
.end method

.method public getJuzFromPage(I)I
    .locals 2

    add-int/lit8 p1, p1, -0x2

    .line 1124
    div-int/lit8 p1, p1, 0x14

    const/4 v0, 0x1

    add-int/2addr p1, v0

    const/16 v1, 0x1e

    if-le p1, v1, :cond_0

    const/16 p1, 0x1e

    goto :goto_0

    :cond_0
    if-ge p1, v0, :cond_1

    const/4 p1, 0x1

    :cond_1
    :goto_0
    return p1
.end method

.method public getRectAndPlay()V
    .locals 5

    .line 838
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->res:Landroid/content/res/Resources;

    const v1, 0x7f033a1b

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->firstSurAyaNumInPage:[Ljava/lang/String;

    .line 839
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->firstSurAyaNumInPage:[Ljava/lang/String;

    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v1}, Ling/galgaev/quran/Q_PaperPage$Content;->getCurrentItem()I

    move-result v1

    rsub-int v1, v1, 0x25c

    const/4 v2, 0x1

    sub-int/2addr v1, v2

    aget-object v0, v0, v1

    const-string v1, ","

    invoke-virtual {v0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->numsStr:[Ljava/lang/String;

    .line 840
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->numsStr:[Ljava/lang/String;

    array-length v0, v0

    new-array v0, v0, [I

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->nums:[I

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 841
    :goto_0
    iget-object v3, p0, Ling/galgaev/quran/Q_PaperPage;->numsStr:[Ljava/lang/String;

    array-length v4, v3

    if-ge v1, v4, :cond_0

    .line 842
    iget-object v4, p0, Ling/galgaev/quran/Q_PaperPage;->nums:[I

    aget-object v3, v3, v1

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    aput v3, v4, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 844
    :cond_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/Q_PaperPage;->nums:[I

    aget v3, v3, v0

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " = "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, p0, Ling/galgaev/quran/Q_PaperPage;->nums:[I

    aget v3, v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "myLogs"

    invoke-static {v3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 845
    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v1}, Ling/galgaev/quran/Q_PaperPage$Content;->getCurrentItem()I

    move-result v1

    rsub-int v1, v1, 0x25c

    sub-int/2addr v1, v2

    iput v1, p0, Ling/galgaev/quran/Q_PaperPage;->page:I

    .line 846
    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->nums:[I

    aget v0, v1, v0

    iput v0, p0, Ling/galgaev/quran/Q_PaperPage;->pSura:I

    .line 847
    aget v0, v1, v2

    iput v0, p0, Ling/galgaev/quran/Q_PaperPage;->pAya:I

    .line 849
    invoke-direct {p0}, Ling/galgaev/quran/Q_PaperPage;->refreshPageAdapter()V

    .line 851
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->pageAdapter:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    iget v1, p0, Ling/galgaev/quran/Q_PaperPage;->page:I

    iget v2, p0, Ling/galgaev/quran/Q_PaperPage;->pSura:I

    iget v3, p0, Ling/galgaev/quran/Q_PaperPage;->pAya:I

    invoke-virtual {v0, v1, v2, v3}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->playingNow(III)[Landroid/graphics/RectF;

    .line 852
    new-instance v0, Landroid/content/Intent;

    const-class v1, Ling/galgaev/quran/service/Quran_Audio_Service;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/16 v1, 0x64

    const-string v2, "MP_NEW_STATE"

    .line 853
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    iget v1, p0, Ling/galgaev/quran/Q_PaperPage;->pSura:I

    const-string v2, "posSura"

    .line 854
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    iget v1, p0, Ling/galgaev/quran/Q_PaperPage;->pAya:I

    const-string v2, "posAya"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "otKogoPrishel"

    const-string v2, "audio_nastr"

    .line 855
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    .line 856
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_1

    .line 857
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;

    goto :goto_1

    .line 858
    :cond_1
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->startService(Landroid/content/Intent;)Landroid/content/ComponentName;

    :goto_1
    return-void
.end method

.method public getRectAndPlayNext(III)V
    .locals 3

    .line 783
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->pageAdapter:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->selectAudioAya(I)V

    .line 785
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->pageAdapter:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-virtual {v0, p1, p2, p3}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->playingNow(III)[Landroid/graphics/RectF;

    move-result-object p1

    .line 786
    new-instance p2, Landroid/graphics/Path;

    invoke-direct {p2}, Landroid/graphics/Path;-><init>()V

    .line 787
    invoke-virtual {p2}, Landroid/graphics/Path;->reset()V

    const/4 p3, 0x0

    .line 789
    :goto_0
    array-length v0, p1

    if-ge p3, v0, :cond_2

    .line 790
    aget-object v0, p1, p3

    iget v0, v0, Landroid/graphics/RectF;->top:F

    const/4 v1, 0x0

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    aget-object v0, p1, p3

    iget v0, v0, Landroid/graphics/RectF;->left:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    aget-object v0, p1, p3

    iget v0, v0, Landroid/graphics/RectF;->right:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    aget-object v0, p1, p3

    iget v0, v0, Landroid/graphics/RectF;->bottom:F

    cmpl-float v0, v0, v1

    if-nez v0, :cond_0

    goto :goto_1

    .line 793
    :cond_0
    new-instance v0, Landroid/graphics/Path;

    invoke-direct {v0}, Landroid/graphics/Path;-><init>()V

    .line 794
    invoke-virtual {v0}, Landroid/graphics/Path;->reset()V

    .line 795
    aget-object v1, p1, p3

    sget-object v2, Landroid/graphics/Path$Direction;->CCW:Landroid/graphics/Path$Direction;

    invoke-virtual {v0, v1, v2}, Landroid/graphics/Path;->addRect(Landroid/graphics/RectF;Landroid/graphics/Path$Direction;)V

    .line 796
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x15

    if-lt v1, v2, :cond_1

    .line 797
    sget-object v1, Landroid/graphics/Path$Op;->UNION:Landroid/graphics/Path$Op;

    invoke-virtual {p2, v0, v1}, Landroid/graphics/Path;->op(Landroid/graphics/Path;Landroid/graphics/Path$Op;)Z

    goto :goto_1

    .line 799
    :cond_1
    invoke-virtual {p2, v0}, Landroid/graphics/Path;->addPath(Landroid/graphics/Path;)V

    :goto_1
    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 803
    :cond_2
    new-instance p1, Landroid/graphics/RectF;

    invoke-direct {p1}, Landroid/graphics/RectF;-><init>()V

    const/4 p3, 0x1

    .line 804
    invoke-virtual {p2, p1, p3}, Landroid/graphics/Path;->computeBounds(Landroid/graphics/RectF;Z)V

    .line 805
    new-instance p2, Landroid/graphics/Rect;

    iget p3, p1, Landroid/graphics/RectF;->left:F

    float-to-int p3, p3

    iget v0, p1, Landroid/graphics/RectF;->top:F

    float-to-int v0, v0

    iget v1, p1, Landroid/graphics/RectF;->right:F

    float-to-int v1, v1

    iget v2, p1, Landroid/graphics/RectF;->bottom:F

    float-to-int v2, v2

    invoke-direct {p2, p3, v0, v1, v2}, Landroid/graphics/Rect;-><init>(IIII)V

    .line 806
    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    iget v0, p1, Landroid/graphics/RectF;->left:F

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    const-string v0, " : "

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/graphics/RectF;->top:F

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p1, Landroid/graphics/RectF;->right:F

    invoke-virtual {p3, v1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {p3, p1}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string p3, "myLogs"

    invoke-static {p3, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 814
    iget p1, p2, Landroid/graphics/Rect;->top:I

    add-int/lit8 p1, p1, -0x64

    invoke-virtual {p0, p1}, Ling/galgaev/quran/Q_PaperPage;->smoothScrollTo(I)V

    return-void
.end method

.method public menuItemStatePause()V
    .locals 2

    .line 741
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->menuItemPlay:Landroid/view/MenuItem;

    const v1, 0x7f080153

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    return-void
.end method

.method public menuItemStatePlay()V
    .locals 2

    .line 745
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->menuItemPlay:Landroid/view/MenuItem;

    const v1, 0x7f080154

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 285
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    .line 298
    invoke-virtual {p0, p0}, Ling/galgaev/quran/Q_PaperPage;->getActivity(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->act:Landroid/app/Activity;

    .line 299
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->bindServicePlayer()V

    .line 300
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0335e7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->kol_ayatov_mushaf6:[I

    .line 304
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Landroid/view/Window;->requestFeature(I)Z

    .line 305
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x80

    invoke-virtual {v0, v1}, Landroid/view/Window;->addFlags(I)V

    .line 307
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_0

    .line 308
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->getWindow()Landroid/view/Window;

    move-result-object v0

    const v1, 0x7f06002f

    invoke-static {p0, v1}, Landroidx/core/content/ContextCompat;->getColor(Landroid/content/Context;I)I

    move-result v1

    invoke-virtual {v0, v1}, Landroid/view/Window;->setNavigationBarColor(I)V

    :cond_0
    const v0, 0x7f0c00d1

    .line 312
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->setContentView(I)V

    .line 315
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->getActionBar()Landroid/app/ActionBar;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->actionBar:Landroid/app/ActionBar;

    .line 319
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->actionBar:Landroid/app/ActionBar;

    new-instance v1, Landroid/graphics/drawable/ColorDrawable;

    const-string v2, "#80000000"

    invoke-static {v2}, Landroid/graphics/Color;->parseColor(Ljava/lang/String;)I

    move-result v2

    invoke-direct {v1, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v0, v1}, Landroid/app/ActionBar;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    const v0, 0x7f0900f3

    .line 321
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->frameTitle:Landroid/widget/FrameLayout;

    const v0, 0x7f090323

    .line 322
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->titleLeft:Landroid/widget/TextView;

    const v0, 0x7f090325

    .line 323
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->titleRight:Landroid/widget/TextView;

    const v0, 0x7f0900c0

    .line 327
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/Q_PaperPage$Content;

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    .line 328
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    new-instance v1, Lcom/ToxicBakery/viewpager/transforms/StackTransformer;

    invoke-direct {v1}, Lcom/ToxicBakery/viewpager/transforms/StackTransformer;-><init>()V

    const/4 v2, 0x1

    invoke-virtual {v0, v2, v1}, Ling/galgaev/quran/Q_PaperPage$Content;->setPageTransformer(ZLandroidx/viewpager/widget/ViewPager$PageTransformer;)V

    .line 329
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->frameTitle:Landroid/widget/FrameLayout;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/Q_PaperPage$Content;->init(Landroid/widget/FrameLayout;)V

    .line 330
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->res:Landroid/content/res/Resources;

    .line 331
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-direct {v0, p0, v2, v2, p0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;-><init>(Landroid/app/Activity;IILing/galgaev/quran/common/PlayQuran_ListMiX$AudioLink;)V

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    .line 333
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033368

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->surNames:[Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "pref_QuranPapper"

    .line 345
    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/Q_PaperPage;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->sPref:Landroid/content/SharedPreferences;

    .line 347
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->sPref:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v2, "Star_"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->starsPages:Ljava/util/Set;

    .line 348
    new-instance v0, Ling/galgaev/quran/common/UtilsQPage;

    invoke-direct {v0, p0}, Ling/galgaev/quran/common/UtilsQPage;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->digQPage:Ling/galgaev/quran/common/UtilsQPage;

    if-eqz p1, :cond_1

    const-string v0, "pageNumber"

    .line 351
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->containsKey(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 352
    invoke-virtual {p1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/Q_PaperPage;->lastPageNumber:I

    .line 355
    :cond_1
    new-instance p1, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-direct {p1, p0}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/Q_PaperPage;->pageAdapter:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    .line 357
    iget-object p1, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->pageAdapter:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    invoke-virtual {p1, v0}, Ling/galgaev/quran/Q_PaperPage$Content;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 359
    invoke-direct {p0}, Ling/galgaev/quran/Q_PaperPage;->openPage()V

    .line 361
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/Q_PaperPage;->fragManager:Landroidx/fragment/app/FragmentManager;

    .line 362
    new-instance p1, Ling/galgaev/quran/dialog/DialogAddStarOldForPage;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogAddStarOldForPage;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/Q_PaperPage;->dlgSaveStar:Landroid/app/DialogFragment;

    .line 364
    new-instance p1, Ling/galgaev/quran/dialog/DialogPapperMushaf;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogPapperMushaf;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/Q_PaperPage;->dialogMushafSelect:Ling/galgaev/quran/dialog/DialogPapperMushaf;

    .line 366
    iget-object p1, p0, Ling/galgaev/quran/Q_PaperPage;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method public onCreateLoader(ILandroid/os/Bundle;)Landroidx/loader/content/Loader;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Landroid/os/Bundle;",
            ")",
            "Landroidx/loader/content/Loader<",
            "Landroid/database/Cursor;",
            ">;"
        }
    .end annotation

    const/4 p1, 0x0

    return-object p1
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 7

    .line 752
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "mushaf_ver"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 754
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v2

    const v3, 0x7f0d0013

    invoke-virtual {v2, v3, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const-string v2, "myLogs"

    const-string v3, " \u0418\u041d\u0418\u0410\u0426\u0418\u0410\u041b\u0418\u0417\u0410\u0426\u0418\u042f \u041c\u0415\u041d\u042e"

    .line 756
    invoke-static {v2, v3}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const v2, 0x7f090120

    .line 757
    invoke-interface {p1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v2

    iput-object v2, p0, Ling/galgaev/quran/Q_PaperPage;->menuItemStar:Landroid/view/MenuItem;

    .line 758
    iget v2, p0, Ling/galgaev/quran/Q_PaperPage;->openFirstPage:I

    invoke-direct {p0, v2}, Ling/galgaev/quran/Q_PaperPage;->setStarIcon(I)V

    const v2, 0x7f09013b

    .line 760
    invoke-interface {p1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v3

    iput-object v3, p0, Ling/galgaev/quran/Q_PaperPage;->menuItemPlay:Landroid/view/MenuItem;

    const v3, 0x7f09013c

    const v4, 0x7f09013d

    const/4 v5, 0x0

    if-eq v0, v1, :cond_1

    const/4 v6, 0x6

    if-ne v0, v6, :cond_0

    goto :goto_0

    .line 766
    :cond_0
    invoke-interface {p1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v5}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 767
    invoke-interface {p1, v4}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v5}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    .line 768
    invoke-interface {p1, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v5}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    goto :goto_1

    .line 762
    :cond_1
    :goto_0
    invoke-interface {p1, v2}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    move-result-object v0

    const/4 v2, 0x2

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 763
    invoke-interface {p1, v4}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setShowAsAction(I)V

    .line 764
    invoke-interface {p1, v3}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    move-result-object v0

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setShowAsAction(I)V

    :goto_1
    const v0, 0x7f090137

    .line 771
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 772
    iget-object v2, p0, Ling/galgaev/quran/Q_PaperPage;->sPref:Landroid/content/SharedPreferences;

    const-string v3, "night_mode"

    invoke-interface {v2, v3, v5}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v2

    invoke-interface {v0, v2}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 775
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    return v1
.end method

.method protected onDestroy()V
    .locals 1

    .line 262
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onDestroy()V

    .line 263
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->playerHelper:Ling/galgaev/quran/common/PlayQuran_ListMiX;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PlayQuran_ListMiX;->unBindService()V

    .line 264
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->unBindService()V

    return-void
.end method

.method public onLoadFinished(Landroidx/loader/content/Loader;Landroid/database/Cursor;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/loader/content/Loader<",
            "Landroid/database/Cursor;",
            ">;",
            "Landroid/database/Cursor;",
            ")V"
        }
    .end annotation

    return-void
.end method

.method public bridge synthetic onLoadFinished(Landroidx/loader/content/Loader;Ljava/lang/Object;)V
    .locals 0

    .line 72
    check-cast p2, Landroid/database/Cursor;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/Q_PaperPage;->onLoadFinished(Landroidx/loader/content/Loader;Landroid/database/Cursor;)V

    return-void
.end method

.method public onLoaderReset(Landroidx/loader/content/Loader;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroidx/loader/content/Loader<",
            "Landroid/database/Cursor;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 8

    .line 873
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "mushaf_ver"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 875
    new-instance v2, Landroid/content/Intent;

    invoke-direct {v2}, Landroid/content/Intent;-><init>()V

    .line 876
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v3

    const-string v4, "pref_QuranPapper"

    const-string v5, "otKogoPrishel"

    const/4 v6, 0x4

    const/4 v7, 0x0

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_3

    .line 964
    :sswitch_0
    const-class v0, Ling/galgaev/quran/activity/Frag_One_Box;

    invoke-virtual {v2, p0, v0}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v0, "fragShow"

    const-string v1, "oldStarsModelFrag"

    .line 965
    invoke-virtual {v2, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 966
    invoke-virtual {p0, v2}, Ling/galgaev/quran/Q_PaperPage;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_3

    .line 978
    :sswitch_1
    const-class v0, Ling/galgaev/quran/activity/Quran_Text_Page_Activity;

    invoke-virtual {v2, p0, v0}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 979
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_PaperPage$Content;->getCurrentItem()I

    move-result v0

    const-string v1, "page"

    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 981
    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 982
    invoke-virtual {p0, v2}, Ling/galgaev/quran/Q_PaperPage;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_3

    .line 937
    :sswitch_2
    invoke-static {p0}, Ling/galgaev/quran/common/SharingCommon;->shareAPP(Landroid/content/Context;)V

    goto/16 :goto_3

    :sswitch_3
    const/4 v3, 0x2

    if-ne v0, v3, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-ne v0, v6, :cond_1

    const/4 v6, 0x1

    goto :goto_1

    :cond_1
    const/4 v6, 0x0

    :goto_1
    or-int/2addr v3, v6

    const/4 v6, 0x6

    if-ne v0, v6, :cond_2

    goto :goto_2

    :cond_2
    const/4 v1, 0x0

    :goto_2
    or-int v0, v3, v1

    if-eqz v0, :cond_3

    const-string v0, "\u0424\u043e\u043d \u043d\u0435 \u0434\u043b\u044f \u044d\u0442\u043e\u0433\u043e \u041c\u0443\u0441\u0445\u0430\u0444\u0430"

    .line 928
    invoke-virtual {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->showToast(Ljava/lang/String;)V

    goto/16 :goto_3

    .line 930
    :cond_3
    const-class v0, Ling/galgaev/quran/activity/PrefFastBack;

    invoke-virtual {v2, p0, v0}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 931
    invoke-virtual {v2, v5, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 932
    invoke-virtual {p0, v2}, Ling/galgaev/quran/Q_PaperPage;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_3

    :sswitch_4
    const/4 v0, 0x5

    .line 879
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->setPlayerNewState(I)V

    goto/16 :goto_3

    .line 883
    :sswitch_5
    invoke-direct {p0, v6}, Ling/galgaev/quran/Q_PaperPage;->setPlayerNewState(I)V

    goto/16 :goto_3

    .line 887
    :sswitch_6
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_PaperPage$Content;->getCurrentItem()I

    move-result v0

    rsub-int v0, v0, 0x25c

    sub-int/2addr v0, v1

    .line 888
    iget v1, p0, Ling/galgaev/quran/Q_PaperPage;->page:I

    if-eq v0, v1, :cond_4

    .line 889
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->getRectAndPlay()V

    goto/16 :goto_3

    .line 891
    :cond_4
    iget-boolean v0, p0, Ling/galgaev/quran/Q_PaperPage;->isBoundPlayService:Z

    if-eqz v0, :cond_5

    const/4 v0, 0x7

    .line 892
    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->setPlayerNewState(I)V

    goto :goto_3

    .line 894
    :cond_5
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->getRectAndPlay()V

    goto :goto_3

    .line 900
    :sswitch_7
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "night_mode"

    invoke-interface {v0, v2, v7}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/2addr v0, v1

    .line 901
    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 902
    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 903
    invoke-direct {p0}, Ling/galgaev/quran/Q_PaperPage;->refreshPageAdapter()V

    goto :goto_3

    .line 990
    :sswitch_8
    const-class v1, Ling/galgaev/quran/download/Frag_box_Download;

    invoke-virtual {v2, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const/4 v1, 0x3

    const-string v3, "openFrag"

    .line 991
    invoke-virtual {v2, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "mushaf"

    .line 992
    invoke-virtual {v2, v1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 993
    invoke-virtual {p0, v2}, Ling/galgaev/quran/Q_PaperPage;->startActivity(Landroid/content/Intent;)V

    goto :goto_3

    .line 915
    :sswitch_9
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->dialogMushafSelect:Ling/galgaev/quran/dialog/DialogPapperMushaf;

    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->fragManager:Landroidx/fragment/app/FragmentManager;

    const-string v2, "dialogMushafSelect"

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/dialog/DialogPapperMushaf;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    .line 917
    invoke-direct {p0}, Ling/galgaev/quran/Q_PaperPage;->refreshPageAdapter()V

    goto :goto_3

    .line 943
    :sswitch_a
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_PaperPage$Content;->getCurrentItem()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/Q_PaperPage;->switchStars(Ljava/lang/String;)V

    goto :goto_3

    .line 955
    :sswitch_b
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 956
    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v1}, Ling/galgaev/quran/Q_PaperPage$Content;->getCurrentItem()I

    move-result v1

    const-string v2, "QuranPageNumber"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 957
    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->dlgSaveStar:Landroid/app/DialogFragment;

    invoke-virtual {v1, v0}, Landroid/app/DialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 958
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->dlgSaveStar:Landroid/app/DialogFragment;

    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object v1

    const-string v2, "dlgSaveStar"

    invoke-virtual {v0, v1, v2}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    .line 998
    :goto_3
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f09011e -> :sswitch_b
        0x7f090120 -> :sswitch_a
        0x7f090122 -> :sswitch_9
        0x7f090128 -> :sswitch_8
        0x7f090137 -> :sswitch_7
        0x7f09013b -> :sswitch_6
        0x7f09013c -> :sswitch_5
        0x7f09013d -> :sswitch_4
        0x7f09013f -> :sswitch_3
        0x7f090148 -> :sswitch_2
        0x7f09014b -> :sswitch_1
        0x7f090159 -> :sswitch_0
    .end sparse-switch
.end method

.method protected onPause()V
    .locals 0

    .line 1083
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onPause()V

    .line 1084
    invoke-direct {p0}, Ling/galgaev/quran/Q_PaperPage;->restoreDefMushaf_Audio()V

    .line 1085
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->saveLastPagePos()V

    return-void
.end method

.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 2

    .line 1072
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Searching for: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "..."

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/4 v0, 0x0

    invoke-static {p0, p1, v0}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Toast;->show()V

    const/4 p1, 0x1

    return p1
.end method

.method protected onRestoreInstanceState(Landroid/os/Bundle;)V
    .locals 0

    .line 1053
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onRestoreInstanceState(Landroid/os/Bundle;)V

    return-void
.end method

.method protected onResume()V
    .locals 2

    .line 1090
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onResume()V

    .line 1091
    invoke-direct {p0}, Ling/galgaev/quran/Q_PaperPage;->setMushaf_6_Audio()V

    const-string v0, "myLogs"

    const-string v1, "Q_PaperPage onResume() "

    .line 1092
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method protected onSaveInstanceState(Landroid/os/Bundle;)V
    .locals 2

    .line 1062
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v0}, Ling/galgaev/quran/Q_PaperPage$Content;->getCurrentItem()I

    move-result v0

    const-string v1, "pageNumber"

    invoke-virtual {p1, v1, v0}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 1063
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onSaveInstanceState(Landroid/os/Bundle;)V

    const-string p1, "myLogs"

    const-string v0, "onSaveInstanceState"

    .line 1064
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 1

    .line 718
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "PappegrPage onSharedPreferenceChanged  key = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "Star_"

    .line 720
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 721
    iget-object p2, p0, Ling/galgaev/quran/Q_PaperPage;->sPref:Landroid/content/SharedPreferences;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-interface {p2, p1, v0}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/Q_PaperPage;->starsPages:Ljava/util/Set;

    .line 722
    iget-object p1, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {p1}, Ling/galgaev/quran/Q_PaperPage$Content;->getCurrentItem()I

    move-result p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/Q_PaperPage;->setStarIcon(I)V

    return-void

    :cond_0
    const-string p1, "mushaf_ver"

    .line 726
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 727
    invoke-virtual {p0}, Ling/galgaev/quran/Q_PaperPage;->invalidateOptionsMenu()V

    .line 728
    invoke-direct {p0}, Ling/galgaev/quran/Q_PaperPage;->refreshPageAdapter()V

    .line 729
    invoke-direct {p0}, Ling/galgaev/quran/Q_PaperPage;->setMushaf_6_Audio()V

    return-void

    .line 733
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/Q_PaperPage;->pageAdapter:Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Ling/galgaev/quran/adapters/PapperAyaPageObjectAdapter;->ChangeBackViewPagerLogic(I)V

    return-void
.end method

.method protected onStart()V
    .locals 0

    .line 252
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onStart()V

    return-void
.end method

.method protected onStop()V
    .locals 0

    .line 257
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onStop()V

    return-void
.end method

.method reverseNumPager(I)I
    .locals 0

    add-int/lit16 p1, p1, -0x25d

    mul-int/lit8 p1, p1, -0x1

    return p1
.end method

.method saveLastPagePos()V
    .locals 6

    .line 1102
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->digQPage:Ling/galgaev/quran/common/UtilsQPage;

    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v1}, Ling/galgaev/quran/Q_PaperPage$Content;->getCurrentItem()I

    move-result v1

    const/4 v2, 0x1

    add-int/2addr v1, v2

    invoke-virtual {p0, v1}, Ling/galgaev/quran/Q_PaperPage;->reverseNumPager(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/common/UtilsQPage;->getSuraNumFromNumPage(I)[I

    move-result-object v0

    .line 1104
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "*Q_PaperPage saveSuraAyaNum "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v3, 0x0

    aget v4, v0, v3

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " : "

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v4, v0, v2

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v4, "myLogs"

    invoke-static {v4, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 1107
    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 1108
    iget-object v4, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    invoke-virtual {v4}, Ling/galgaev/quran/Q_PaperPage$Content;->getCurrentItem()I

    move-result v4

    const-string v5, "lastPagePos"

    invoke-interface {v1, v5, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1109
    aget v4, v0, v3

    const-string v5, "lastSura"

    invoke-interface {v1, v5, v4}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1110
    aget v2, v0, v2

    const-string v4, "lastAya"

    invoke-interface {v1, v4, v2}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 1112
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 1115
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    const-string v2, "last_QuranMode"

    const-string v4, "pref_QuranPapper"

    .line 1116
    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    aget v0, v0, v3

    const-string v2, "lastSuraInQuranMode"

    .line 1117
    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 1119
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method public showToast(Ljava/lang/String;)V
    .locals 3

    .line 1045
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    const/16 v1, 0x30

    const/16 v2, 0x64

    invoke-direct {v0, p0, p1, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method

.method public smoothScrollTo(I)V
    .locals 4

    .line 820
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->mViewPager:Ling/galgaev/quran/Q_PaperPage$Content;

    new-instance v1, Ling/galgaev/quran/Q_PaperPage$4;

    invoke-direct {v1, p0, p1}, Ling/galgaev/quran/Q_PaperPage$4;-><init>(Ling/galgaev/quran/Q_PaperPage;I)V

    const-wide/16 v2, 0x64

    invoke-virtual {v0, v1, v2, v3}, Ling/galgaev/quran/Q_PaperPage$Content;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public unBindService()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "ListMiX unBindService()"

    .line 562
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 563
    iget-boolean v1, p0, Ling/galgaev/quran/Q_PaperPage;->isBoundPlayService:Z

    if-nez v1, :cond_0

    return-void

    :cond_0
    const-string v1, "ListMiX unBindService() \u041f\u0420\u041e\u0428\u0415\u041b \u0411\u0423\u0414\u0415\u0422 \u041e\u0422\u041a\u041b\u042e\u0427\u0410\u0422\u042c"

    .line 566
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 568
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->act:Landroid/app/Activity;

    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->sConn:Landroid/content/ServiceConnection;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->unbindService(Landroid/content/ServiceConnection;)V

    .line 570
    iget-object v0, p0, Ling/galgaev/quran/Q_PaperPage;->act:Landroid/app/Activity;

    iget-object v1, p0, Ling/galgaev/quran/Q_PaperPage;->br:Landroid/content/BroadcastReceiver;

    invoke-virtual {v0, v1}, Landroid/app/Activity;->unregisterReceiver(Landroid/content/BroadcastReceiver;)V

    const/4 v0, 0x0

    .line 572
    iput-boolean v0, p0, Ling/galgaev/quran/Q_PaperPage;->isBoundPlayService:Z

    return-void
.end method
