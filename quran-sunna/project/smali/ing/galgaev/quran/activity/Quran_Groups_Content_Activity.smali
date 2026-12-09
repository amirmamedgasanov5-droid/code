.class public Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Quran_Groups_Content_Activity.java"

# interfaces
.implements Ling/galgaev/quran/dialog/DialogChooseRange$OnRangeSelectedListener;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Ling/galgaev/quran/intrface/BookmarksTransDataInterface;
.implements Ling/galgaev/quran/intrface/PlayerZubriPanelFace;
.implements Ling/galgaev/quran/intrface/PlayerSyncUiFace;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;
    }
.end annotation


# static fields
.field static final ALL_ONE_PAGE:I = 0x2

.field static final GROUP_ONE_PAGE:I = 0x1

.field public static final PLAYER_TURN_O_:Ljava/lang/String; = "Zakladki_Player"

.field public static final QURAN_GROUPS:Ljava/lang/String; = "pref_qGroups"

.field static final SURA_ONE_PAGE:I = 0x3

.field static final imenaFULL:[Ljava/lang/String;

.field static final imenaSHORT:[Ljava/lang/String;

.field public static isDbBookmarksEdited:Z


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field final REQUEST_DBEDIT_ACTIVITY:I

.field private adapterPager:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;

.field allPagesRepeatCounts:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;>;"
        }
    .end annotation
.end field

.field private appBarLayout:Lcom/google/android/material/appbar/AppBarLayout;

.field private bottomSheetLayout:Landroid/widget/LinearLayout;

.field private coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field private counterLIST:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;"
        }
    .end annotation
.end field

.field curentFragment:Ling/galgaev/quran/fragments/QuranGroupsListFragment;

.field dlgGoTo:Landroidx/fragment/app/DialogFragment;

.field dlgMushaf:Landroidx/fragment/app/DialogFragment;

.field dlgRange:Landroidx/fragment/app/DialogFragment;

.field private fragManager:Landroidx/fragment/app/FragmentManager;

.field private groupsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;"
        }
    .end annotation
.end field

.field isChangePrefUI:Z

.field private isPlayerON:Z

.field private mBottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

.field private mTitle:Landroid/widget/TextView;

.field private nomerListElement:I

.field private nomerPage:I

.field private pageListner:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

.field private page_Mode:I

.field private pager:Landroidx/viewpager/widget/ViewPager;

.field private player:Ling/galgaev/quran/intrface/PlayerZubriFace;

.field sPref:Landroid/content/SharedPreferences;

.field private sorting_type:I

.field sp_Menu:Landroid/content/SharedPreferences;

.field private toolbar:Landroidx/appcompat/widget/Toolbar;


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

    const-string v5, "\u0422\u0430\u0444\u0441\u0438\u0440"

    aput-object v5, v1, v4

    .line 69
    sput-object v1, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->imenaSHORT:[Ljava/lang/String;

    new-array v0, v0, [Ljava/lang/String;

    const-string v1, "\u041a\u043e\u0440\u0430\u043d"

    aput-object v1, v0, v2

    const-string v1, "\u0421\u043c\u044b\u0441\u043b\u043e\u0432\u043e\u0439 \u043f\u0435\u0440\u0435\u0432\u043e\u0434"

    aput-object v1, v0, v3

    const-string v1, "\u0422\u043e\u043b\u043a\u043e\u0432\u0430\u043d\u0438\u0435"

    aput-object v1, v0, v4

    .line 70
    sput-object v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->imenaFULL:[Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .locals 1

    .line 57
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    const-string v0, "myLogs"

    .line 60
    iput-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x1

    .line 61
    iput v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->page_Mode:I

    .line 249
    new-instance v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$1;-><init>(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->pageListner:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    const/16 v0, 0x1f4

    .line 324
    iput v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->REQUEST_DBEDIT_ACTIVITY:I

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)Ljava/util/ArrayList;
    .locals 0

    .line 57
    iget-object p0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)Landroid/widget/TextView;
    .locals 0

    .line 57
    iget-object p0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->mTitle:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;I)Ling/galgaev/quran/fragments/QuranGroupsListFragment;
    .locals 0

    .line 57
    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getCurrentFragment(I)Ling/galgaev/quran/fragments/QuranGroupsListFragment;

    move-result-object p0

    return-object p0
.end method

.method static synthetic access$302(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;I)I
    .locals 0

    .line 57
    iput p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    return p1
.end method

.method static synthetic access$400(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)Ling/galgaev/quran/intrface/PlayerZubriFace;
    .locals 0

    .line 57
    iget-object p0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    return-object p0
.end method

.method static synthetic access$500(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;
    .locals 0

    .line 57
    iget-object p0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->adapterPager:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;

    return-object p0
.end method

.method static synthetic access$600(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)I
    .locals 0

    .line 57
    iget p0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerListElement:I

    return p0
.end method

.method static synthetic access$700(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)I
    .locals 0

    .line 57
    iget p0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->page_Mode:I

    return p0
.end method

.method private createGroupsListFromDB(Z)V
    .locals 2

    .line 812
    new-instance v0, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-direct {v0, p0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;-><init>(Landroid/content/Context;)V

    .line 813
    new-instance v1, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;

    invoke-direct {v1, p0, v0, p1}, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;-><init>(Landroid/content/Context;Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;Z)V

    .line 815
    iget p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sorting_type:I

    invoke-virtual {v1, p1}, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->sozdaemGruppj(I)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    .line 816
    invoke-virtual {v0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->closeDB()V

    return-void
.end method

.method private createRepeatAudioList()V
    .locals 6

    .line 300
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->allPagesRepeatCounts:Ljava/util/List;

    const/4 v0, 0x0

    const/4 v1, 0x0

    .line 303
    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_2

    .line 306
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->counterLIST:Ljava/util/ArrayList;

    .line 307
    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_1
    if-ge v3, v2, :cond_1

    .line 310
    new-instance v4, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-direct {v4}, Ling/galgaev/quran/objects/Counter_Obj;-><init>()V

    .line 312
    iget-boolean v5, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isPlayerON:Z

    if-eqz v5, :cond_0

    iget v5, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    if-ne v1, v5, :cond_0

    const/4 v5, 0x1

    .line 313
    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Counter_Obj;->setCounter(I)V

    .line 315
    :cond_0
    iget-object v5, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->counterLIST:Ljava/util/ArrayList;

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 318
    :cond_1
    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->allPagesRepeatCounts:Ljava/util/List;

    iget-object v3, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->counterLIST:Ljava/util/ArrayList;

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return-void
.end method

.method private editDB(I)V
    .locals 5

    .line 373
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    iget v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Child;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Stars_Child;->getSuraNum()I

    move-result v0

    .line 374
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    iget v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Stars_Child;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Stars_Child;->getAyaNum()I

    move-result v1

    .line 375
    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    iget v3, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/Stars_Group;->getId()I

    move-result v2

    .line 376
    iget-object v3, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    iget v4, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {v3}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object v3

    invoke-interface {v3, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Child;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Child;->getId()I

    move-result p1

    .line 379
    new-instance v3, Landroid/content/Intent;

    invoke-direct {v3}, Landroid/content/Intent;-><init>()V

    .line 380
    const-class v4, Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    invoke-virtual {v3, p0, v4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v4, "nomerSuri"

    .line 381
    invoke-virtual {v3, v4, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v0, "nomerAya"

    .line 382
    invoke-virtual {v3, v0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v0, "group_ID"

    .line 384
    invoke-virtual {v3, v0, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v0, "child_ID"

    .line 385
    invoke-virtual {v3, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "isBookmarkStation"

    const/4 v0, 0x1

    .line 388
    invoke-virtual {v3, p1, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/16 p1, 0x1f4

    .line 389
    invoke-virtual {p0, v3, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private getCurrentFragment(I)Ling/galgaev/quran/fragments/QuranGroupsListFragment;
    .locals 5

    .line 738
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0}, Landroidx/viewpager/widget/ViewPager;->getAdapter()Landroidx/viewpager/widget/PagerAdapter;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentStatePagerAdapter;

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-gez p1, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    .line 740
    :goto_0
    invoke-virtual {v0}, Landroidx/fragment/app/FragmentStatePagerAdapter;->getCount()I

    move-result v4

    sub-int/2addr v4, v2

    if-le p1, v4, :cond_1

    const/4 v1, 0x1

    :cond_1
    or-int/2addr v1, v3

    if-eqz v1, :cond_2

    const/4 p1, 0x0

    return-object p1

    .line 743
    :cond_2
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, v1, p1}, Landroidx/fragment/app/FragmentStatePagerAdapter;->instantiateItem(Landroid/view/ViewGroup;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/fragments/QuranGroupsListFragment;

    return-object p1
.end method

.method private killZubriPlayer()V
    .locals 2

    .line 287
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    if-eqz v0, :cond_0

    .line 288
    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriFace;->destroyPlayer()V

    const/4 v0, 0x0

    .line 289
    iput-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    .line 290
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getApplication()Landroid/app/Application;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/MyApp;

    iput-object v0, v1, Ling/galgaev/quran/MyApp;->player_Zubri:Ling/galgaev/quran/intrface/PlayerZubriFace;

    :cond_0
    return-void
.end method

.method private perviiPuskCheck()V
    .locals 4

    .line 100
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "perviiPuskZakladki"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    if-nez v0, :cond_0

    .line 102
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "TransVisibilityChb"

    .line 103
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v3, "Bez_intervalnoe_chtenie"

    .line 106
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v3, "PerevodVisibilityChb"

    .line 107
    invoke-interface {v0, v3, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 108
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    const-string v1, "SelectedChtecInterval"

    const-string v2, "Alafasy_128kbps"

    .line 111
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    const/16 v1, 0x11

    const-string v2, "Indx_Chtec_Interval"

    .line 112
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 115
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-void
.end method

.method private playerInit()V
    .locals 7

    .line 239
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->player_Zubri:Ling/galgaev/quran/intrface/PlayerZubriFace;

    if-nez v0, :cond_0

    .line 240
    new-instance v0, Ling/galgaev/quran/common/PlayQuran_Zubri;

    iget-object v4, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    iget v5, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    iget-object v6, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->allPagesRepeatCounts:Ljava/util/List;

    move-object v1, v0

    move-object v2, p0

    move-object v3, p0

    invoke-direct/range {v1 .. v6}, Ling/galgaev/quran/common/PlayQuran_Zubri;-><init>(Landroidx/appcompat/app/AppCompatActivity;Ling/galgaev/quran/intrface/PlayerSyncUiFace;Ljava/util/ArrayList;ILjava/util/List;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    .line 241
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    iput-object v1, v0, Ling/galgaev/quran/MyApp;->player_Zubri:Ling/galgaev/quran/intrface/PlayerZubriFace;

    goto :goto_0

    .line 244
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getApplication()Landroid/app/Application;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/MyApp;

    iget-object v0, v0, Ling/galgaev/quran/MyApp;->player_Zubri:Ling/galgaev/quran/intrface/PlayerZubriFace;

    iput-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    .line 245
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    invoke-interface {v0, p0, p0}, Ling/galgaev/quran/intrface/PlayerZubriFace;->restoreStatePlayQuran(Landroid/content/Context;Ling/galgaev/quran/intrface/PlayerSyncUiFace;)V

    :goto_0
    return-void
.end method

.method private refreshFrag(I)V
    .locals 3

    .line 765
    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getCurrentFragment(I)Ling/galgaev/quran/fragments/QuranGroupsListFragment;

    move-result-object v0

    if-eqz v0, :cond_1

    .line 769
    iget-boolean v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isChangePrefUI:Z

    if-eqz v1, :cond_0

    .line 770
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-static {p0, p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->zagruzPref(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 776
    invoke-virtual {v0}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->refresh_CURRENT_Page()V

    goto :goto_0

    .line 779
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Stars_Group;

    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->allPagesRepeatCounts:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {v0, v1, p1}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->refreshContent(Ling/galgaev/quran/objects/Stars_Group;Ljava/util/ArrayList;)V

    :cond_1
    :goto_0
    return-void
.end method

.method private restartPager()V
    .locals 2

    .line 729
    new-instance v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;

    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    invoke-direct {v0, p0, v1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;-><init>(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;Landroidx/fragment/app/FragmentManager;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->adapterPager:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;

    .line 730
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->adapterPager:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 731
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    iget v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method


# virtual methods
.method public changeVisualCounter(I)V
    .locals 1

    .line 513
    new-instance v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$3;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$3;-><init>(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;I)V

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public changeWordColor(IILandroid/text/SpannableStringBuilder;)V
    .locals 0

    return-void
.end method

.method public coloringListItem(I)V
    .locals 0

    return-void
.end method

.method public editDBaction(I)V
    .locals 0

    .line 368
    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->editDB(I)V

    return-void
.end method

.method public hideCustAppBar()V
    .locals 0

    return-void
.end method

.method public longToch(I)V
    .locals 2

    .line 348
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isPlayerON:Z

    if-eqz v0, :cond_0

    .line 349
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    const/4 v1, 0x1

    invoke-interface {v0, v1, p1}, Ling/galgaev/quran/intrface/PlayerZubriFace;->listItemLongClicked(II)V

    goto :goto_0

    .line 351
    :cond_0
    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->editDB(I)V

    :goto_0
    return-void
.end method

.method public notifyDataSetChanged()V
    .locals 1

    .line 483
    new-instance v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$2;-><init>(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)V

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method protected onActivityResult(IILandroid/content/Intent;)V
    .locals 1

    .line 825
    invoke-super {p0, p1, p2, p3}, Landroidx/appcompat/app/AppCompatActivity;->onActivityResult(IILandroid/content/Intent;)V

    const-string p3, "myLogs"

    const-string v0, "Quran_Groups_Content_Activity onActivityResult "

    .line 826
    invoke-static {p3, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_1

    const/16 p2, 0x1f4

    if-eq p1, p2, :cond_0

    goto :goto_0

    :cond_0
    const-string p1, "Quran_Groups_Content_Activity \u0411\u0410\u0417\u0410 \u0420\u0415\u0414\u0410\u041a\u0422\u0418\u0420\u041e\u0412\u0410\u041b\u0410\u0421\u042c"

    .line 833
    invoke-static {p3, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 p1, 0x1

    .line 835
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->setCHAGESfromDB(Z)V

    :cond_1
    :goto_0
    return-void
.end method

.method public onBackPressed()V
    .locals 1

    .line 870
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->killZubriPlayer()V

    const/4 v0, 0x0

    .line 871
    iput-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->adapterPager:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;

    .line 872
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onBackPressed()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 122
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0c00c6

    .line 123
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->setContentView(I)V

    .line 126
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 128
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    const/4 v0, 0x0

    .line 132
    sput-boolean v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isDbBookmarksEdited:Z

    const v1, 0x7f090003

    .line 134
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iput-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    const v1, 0x7f090045

    .line 135
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Lcom/google/android/material/appbar/AppBarLayout;

    iput-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->appBarLayout:Lcom/google/android/material/appbar/AppBarLayout;

    const v1, 0x7f090329

    .line 136
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroidx/appcompat/widget/Toolbar;

    iput-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 137
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    const v2, 0x7f09032b

    invoke-virtual {v1, v2}, Landroidx/appcompat/widget/Toolbar;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/TextView;

    iput-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->mTitle:Landroid/widget/TextView;

    .line 138
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    .line 141
    new-instance v1, Ling/galgaev/quran/dialog/DialogChooseRange;

    invoke-direct {v1}, Ling/galgaev/quran/dialog/DialogChooseRange;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->dlgRange:Landroidx/fragment/app/DialogFragment;

    .line 142
    new-instance v1, Ling/galgaev/quran/dialog/DialogMushaf;

    invoke-direct {v1}, Ling/galgaev/quran/dialog/DialogMushaf;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->dlgMushaf:Landroidx/fragment/app/DialogFragment;

    .line 143
    new-instance v1, Ling/galgaev/quran/dialog/DialogGoTo;

    invoke-direct {v1}, Ling/galgaev/quran/dialog/DialogGoTo;-><init>()V

    iput-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->dlgGoTo:Landroidx/fragment/app/DialogFragment;

    .line 146
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v1

    sget-object v2, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_13:Ljava/lang/String;

    invoke-static {v1, v2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v1

    .line 147
    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->mTitle:Landroid/widget/TextView;

    const/4 v3, 0x1

    invoke-virtual {v2, v1, v3}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 150
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const-string v2, "nPage"

    .line 153
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    const-string v2, "nListElement"

    .line 154
    invoke-virtual {v1, v2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerListElement:I

    const-string v2, "nSortingType"

    const/4 v4, 0x2

    .line 155
    invoke-virtual {v1, v2, v4}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sorting_type:I

    if-nez p1, :cond_0

    const-string v2, "contentData"

    .line 159
    invoke-virtual {v1, v2}, Landroid/content/Intent;->getParcelableArrayListExtra(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    goto :goto_0

    .line 161
    :cond_0
    invoke-direct {p0, v3}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->createGroupsListFromDB(Z)V

    .line 164
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Quran_Groups_Content_Activity \u041a\u041e\u041b\u0418\u0427\u0415\u0421\u0422\u0412\u041e \u0421\u0422\u0420\u0410\u041d\u0418\u0426 =  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string v1, "pref_qGroups"

    .line 166
    invoke-virtual {p0, v1, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sPref:Landroid/content/SharedPreferences;

    .line 168
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sp_Menu:Landroid/content/SharedPreferences;

    .line 170
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->perviiPuskCheck()V

    .line 171
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v2, "Zakladki_Player"

    invoke-interface {v1, v2, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isPlayerON:Z

    if-nez p1, :cond_1

    .line 174
    iget-boolean p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isPlayerON:Z

    if-eqz p1, :cond_1

    .line 175
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/MyApp;

    iget-object p1, p1, Ling/galgaev/quran/MyApp;->player_Zubri:Ling/galgaev/quran/intrface/PlayerZubriFace;

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    .line 176
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->killZubriPlayer()V

    .line 179
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->createRepeatAudioList()V

    .line 181
    iget-boolean p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isPlayerON:Z

    if-eqz p1, :cond_2

    .line 182
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->playerInit()V

    :cond_2
    const p1, 0x7f0900be

    .line 184
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    .line 185
    new-instance p1, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;

    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    invoke-direct {p1, p0, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;-><init>(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;Landroidx/fragment/app/FragmentManager;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->adapterPager:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;

    .line 186
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->adapterPager:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 187
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    iget v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    .line 191
    :try_start_0
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->mTitle:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    iget v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Stars_Group;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V
    :try_end_0
    .catch Ljava/lang/IndexOutOfBoundsException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move-exception p1

    .line 193
    invoke-virtual {p1}, Ljava/lang/IndexOutOfBoundsException;->printStackTrace()V

    .line 194
    iget p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    sub-int/2addr p1, v3

    iput p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    .line 195
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->mTitle:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    iget v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Stars_Group;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 204
    :goto_1
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sPref:Landroid/content/SharedPreferences;

    const-string v0, "fon_listmix"

    const-string v1, "back_24"

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 205
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 206
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v0, p1}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setBackgroundResource(I)V

    .line 209
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 213
    sput-boolean v3, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->isFirstStart:Z

    .line 216
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-static {p0, p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->zagruzPref(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 219
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->pageListner:Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    const p1, 0x7f090050

    .line 226
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->bottomSheetLayout:Landroid/widget/LinearLayout;

    .line 228
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->bottomSheetLayout:Landroid/widget/LinearLayout;

    invoke-static {p1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->from(Landroid/view/View;)Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->mBottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    .line 230
    iget-boolean p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isPlayerON:Z

    if-eqz p1, :cond_3

    .line 231
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->setPanelFull()V

    goto :goto_2

    .line 233
    :cond_3
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->setPanelHidden()V

    :goto_2
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;)Z
    .locals 2

    .line 606
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object v0

    const v1, 0x7f0d0004

    invoke-virtual {v0, v1, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const v0, 0x7f090139

    .line 609
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 610
    iget-boolean v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isPlayerON:Z

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 612
    iget-boolean v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isPlayerON:Z

    if-eqz v1, :cond_0

    const v1, 0x7f08016e

    .line 613
    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 616
    :cond_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreateOptionsMenu(Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method

.method protected onDestroy()V
    .locals 2

    .line 878
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onDestroy()V

    const-string v0, "myLogs"

    const-string v1, "Quran_Groups_Content_Activity onDestroy"

    .line 879
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 880
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0, p0}, Landroid/content/SharedPreferences;->unregisterOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .line 624
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const-string v1, "pref_qGroups"

    const-string v2, "otKogoPrishel"

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    .line 631
    :sswitch_0
    invoke-static {p0}, Ling/galgaev/quran/common/SharingCommon;->shareAPP(Landroid/content/Context;)V

    goto :goto_0

    .line 637
    :sswitch_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 638
    const-class v3, Ling/galgaev/quran/activity/PrefFastFonts;

    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 639
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 640
    sget-object v1, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->imenaSHORT:[Ljava/lang/String;

    const-string v2, "imenaShort"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 641
    sget-object v1, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->imenaFULL:[Ljava/lang/String;

    const-string v2, "imenaFull"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    .line 642
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 648
    :sswitch_2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 649
    const-class v3, Ling/galgaev/quran/activity/PrefFastBack;

    invoke-virtual {v0, p0, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 650
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 652
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 656
    :sswitch_3
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "Zakladki_Player"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isPlayerON:Z

    .line 657
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isPlayerON:Z

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 659
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-boolean v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isPlayerON:Z

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 661
    iget-boolean v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isPlayerON:Z

    if-eqz v0, :cond_0

    const v0, 0x7f08016e

    .line 662
    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 663
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->setPanelFull()V

    .line 664
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->createRepeatAudioList()V

    .line 665
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->playerInit()V

    .line 667
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->restartPager()V

    goto :goto_0

    :cond_0
    const v0, 0x7f08016f

    .line 669
    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    .line 670
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->setPanelHidden()V

    .line 671
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->killZubriPlayer()V

    .line 678
    :goto_0
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    :sswitch_data_0
    .sparse-switch
        0x7f090139 -> :sswitch_3
        0x7f09013f -> :sswitch_2
        0x7f090141 -> :sswitch_1
        0x7f090148 -> :sswitch_0
    .end sparse-switch
.end method

.method public onResume()V
    .locals 2

    .line 886
    invoke-super {p0}, Landroidx/appcompat/app/AppCompatActivity;->onResume()V

    const-string v0, "myLogs"

    const-string v1, "Quran_Groups_Content_Activity onResume"

    .line 887
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 889
    sget-boolean v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isDbBookmarksEdited:Z

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    .line 890
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->setCHAGESfromDB(Z)V

    .line 894
    :cond_0
    iget v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    invoke-direct {p0, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getCurrentFragment(I)Ling/galgaev/quran/fragments/QuranGroupsListFragment;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->curentFragment:Ling/galgaev/quran/fragments/QuranGroupsListFragment;

    return-void
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 3

    const-string v0, "fon_listmix"

    .line 846
    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    const-string v1, "back_24"

    .line 847
    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 848
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "drawable"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 849
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    invoke-virtual {v0, p1}, Landroidx/coordinatorlayout/widget/CoordinatorLayout;->setBackgroundResource(I)V

    :cond_0
    const-string p1, "slowdownTempo"

    .line 851
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 852
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sPref:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    invoke-interface {v0, p2, v1}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p2

    invoke-interface {p1, p2}, Ling/galgaev/quran/intrface/PlayerZubriFace;->setNewValueTempo(F)V

    return-void

    .line 856
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    if-eqz p1, :cond_2

    .line 857
    invoke-interface {p1}, Ling/galgaev/quran/intrface/PlayerZubriFace;->sPrefLoad()V

    .line 859
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    invoke-interface {p1}, Ling/galgaev/quran/intrface/PlayerZubriFace;->karetkaVisible_ON_OFF()V

    :cond_2
    const/4 p1, 0x1

    .line 864
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->refresh_FStatePAdapter(Z)V

    return-void
.end method

.method public rangeSelected(III)V
    .locals 1

    .line 560
    iget-object p3, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    const/4 v0, 0x1

    invoke-interface {p3, v0, p1, p2}, Ling/galgaev/quran/intrface/PlayerZubriFace;->setRange(III)V

    return-void
.end method

.method public refreshAllCountersUI()V
    .locals 1

    .line 525
    new-instance v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$4;-><init>(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)V

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public refreshFragment()V
    .locals 3

    .line 685
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-static {p0, v0}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->zagruzPref(Landroid/content/Context;Landroid/content/SharedPreferences;)V

    .line 687
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "android:switcher:2131296446:"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v2}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->findFragmentByTag(Ljava/lang/String;)Landroidx/fragment/app/Fragment;

    move-result-object v0

    .line 689
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v1}, Landroidx/viewpager/widget/ViewPager;->getCurrentItem()I

    move-result v1

    if-nez v1, :cond_0

    if-eqz v0, :cond_0

    .line 690
    check-cast v0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;

    iget-object v0, v0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->adapter:Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method refresh_FStatePAdapter(Z)V
    .locals 1

    .line 751
    iput-boolean p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isChangePrefUI:Z

    .line 753
    iget p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    add-int/lit8 v0, p1, -0x1

    if-ltz v0, :cond_0

    add-int/lit8 p1, p1, -0x1

    .line 754
    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->refreshFrag(I)V

    .line 756
    :cond_0
    iget p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    add-int/lit8 p1, p1, 0x1

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->refreshFrag(I)V

    .line 758
    iget p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->refreshFrag(I)V

    const/4 p1, 0x0

    .line 760
    iput-boolean p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isChangePrefUI:Z

    return-void
.end method

.method public removeColorListItem(ILandroid/text/SpannableStringBuilder;)V
    .locals 0

    return-void
.end method

.method public resetAllListUI()V
    .locals 0

    return-void
.end method

.method public restoreCounter(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "*>;)V"
        }
    .end annotation

    .line 471
    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->allPagesRepeatCounts:Ljava/util/List;

    return-void
.end method

.method public scrolLV(I)V
    .locals 1

    .line 539
    new-instance v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$5;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$5;-><init>(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;I)V

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method setCHAGESfromDB(Z)V
    .locals 3

    .line 787
    invoke-direct {p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->createGroupsListFromDB(Z)V

    .line 788
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->createRepeatAudioList()V

    .line 791
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    if-eqz v0, :cond_0

    .line 793
    invoke-interface {v0}, Ling/galgaev/quran/intrface/PlayerZubriFace;->setStopPlayer()V

    .line 794
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->allPagesRepeatCounts:Ljava/util/List;

    invoke-interface {v0, v1, v2}, Ling/galgaev/quran/intrface/PlayerZubriFace;->setNewGroupsZakladki(Ljava/util/ArrayList;Ljava/util/List;)V

    .line 796
    invoke-direct {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->restartPager()V

    :cond_0
    const/4 v0, 0x0

    .line 801
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->refresh_FStatePAdapter(Z)V

    if-eqz p1, :cond_1

    .line 804
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->adapterPager:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;->notifyDataSetChanged()V

    .line 807
    :cond_1
    sput-boolean v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isDbBookmarksEdited:Z

    return-void
.end method

.method public setGreyBackAllListItems()V
    .locals 0

    return-void
.end method

.method public setPanelFull()V
    .locals 2

    .line 400
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->mBottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    if-eqz v0, :cond_0

    const/4 v1, 0x3

    .line 401
    invoke-virtual {v0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V

    :cond_0
    return-void
.end method

.method public setPanelHidden()V
    .locals 2

    .line 406
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->mBottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    const/4 v1, 0x5

    invoke-virtual {v0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V

    return-void
.end method

.method public setPanelNormal()V
    .locals 2

    .line 395
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->mBottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->setState(I)V

    return-void
.end method

.method public setPanel_Down()V
    .locals 2

    .line 411
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->mBottomSheetBehavior:Lcom/google/android/material/bottomsheet/BottomSheetBehavior;

    invoke-virtual {v0}, Lcom/google/android/material/bottomsheet/BottomSheetBehavior;->getState()I

    move-result v0

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    .line 412
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->setPanelNormal()V

    goto :goto_0

    .line 414
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->setPanelHidden()V

    :goto_0
    return-void
.end method

.method public setPlayingAyaNow(I)V
    .locals 0

    return-void
.end method

.method public setWordIndx(II)V
    .locals 0

    return-void
.end method

.method public showChteciMenu()V
    .locals 3

    .line 460
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 461
    const-class v1, Ling/galgaev/quran/activity/AudioDlg_Activity;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "otKogoPrishel"

    const-string v2, "pref_qGroups"

    .line 462
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 463
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public showDialogMushaf(Ljava/lang/String;)V
    .locals 0

    const-string p1, "\u0422\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u0440\u0435\u0436\u0438\u043c\u0430 \"\u0417\u0430\u0443\u0447\u0438\u0442\u044c\""

    .line 434
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method public showDialogRange()V
    .locals 3

    .line 424
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 425
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    iget v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    const-string v2, "all_lenght"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 426
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->dlgRange:Landroidx/fragment/app/DialogFragment;

    invoke-virtual {v1, v0}, Landroidx/fragment/app/DialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 427
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->dlgRange:Landroidx/fragment/app/DialogFragment;

    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->fragManager:Landroidx/fragment/app/FragmentManager;

    const-string v2, "dlgRange"

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method public showPowerFXdialog()V
    .locals 3

    .line 452
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 453
    const-class v1, Ling/galgaev/quran/dialog/DialogSoundPWRFX;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "otKogoPrishel"

    const-string v2, "pref_qGroups"

    .line 454
    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    .line 455
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public showRightPanel()V
    .locals 0

    return-void
.end method

.method public showToast(Ljava/lang/String;)V
    .locals 3

    .line 899
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    const/16 v1, 0x11

    const/16 v2, 0x64

    invoke-direct {v0, p0, p1, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method

.method public simleToch(II)V
    .locals 3

    .line 329
    iget-boolean p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isPlayerON:Z

    const/4 v0, 0x1

    if-eqz p1, :cond_0

    .line 330
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->player:Ling/galgaev/quran/intrface/PlayerZubriFace;

    invoke-interface {p1, v0, p2}, Ling/galgaev/quran/intrface/PlayerZubriFace;->listItemClicked(II)V

    goto :goto_0

    .line 333
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    iget v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object p1

    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Child;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Child;->getSuraNum()I

    move-result p1

    .line 334
    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->groupsList:Ljava/util/ArrayList;

    iget v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->nomerPage:I

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/objects/Stars_Child;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/Stars_Child;->getAyaNum()I

    move-result p2

    .line 336
    new-instance v1, Landroid/os/Bundle;

    invoke-direct {v1}, Landroid/os/Bundle;-><init>()V

    const-string v2, "SuraNumber"

    .line 337
    invoke-virtual {v1, v2, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    sub-int/2addr p2, v0

    const-string p1, "AyaNumber"

    .line 338
    invoke-virtual {v1, p1, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 339
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->dlgGoTo:Landroidx/fragment/app/DialogFragment;

    invoke-virtual {p1, v1}, Landroidx/fragment/app/DialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 340
    iget-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->dlgGoTo:Landroidx/fragment/app/DialogFragment;

    invoke-virtual {p0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    const-string v0, "dlgGoTo"

    invoke-virtual {p1, p2, v0}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method public wordBoxClear()V
    .locals 0

    return-void
.end method
