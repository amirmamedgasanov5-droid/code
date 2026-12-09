.class public Ling/galgaev/quran/First_SlidingTabs_Fragment;
.super Landroidx/fragment/app/Fragment;
.source "First_SlidingTabs_Fragment.java"


# instance fields
.field private curentPagePos:I

.field private mSlidingTabLayout:Lcom/example/android/common/view/SlidingTabLayout;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;

.field sp_Menu:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 19
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/First_SlidingTabs_Fragment;)I
    .locals 0

    .line 19
    iget p0, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->curentPagePos:I

    return p0
.end method

.method static synthetic access$002(Ling/galgaev/quran/First_SlidingTabs_Fragment;I)I
    .locals 0

    .line 19
    iput p1, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->curentPagePos:I

    return p1
.end method

.method private mySlidingTabs(Landroid/view/View;Landroidx/viewpager/widget/ViewPager;)V
    .locals 1

    const v0, 0x7f0902c2

    .line 98
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/example/android/common/view/SlidingTabLayout;

    iput-object p1, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->mSlidingTabLayout:Lcom/example/android/common/view/SlidingTabLayout;

    .line 100
    iget-object p1, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->mSlidingTabLayout:Lcom/example/android/common/view/SlidingTabLayout;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lcom/example/android/common/view/SlidingTabLayout;->setDistributeEvenly(Z)V

    .line 101
    iget-object p1, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->mSlidingTabLayout:Lcom/example/android/common/view/SlidingTabLayout;

    invoke-virtual {p1, p2}, Lcom/example/android/common/view/SlidingTabLayout;->setViewPager(Landroidx/viewpager/widget/ViewPager;)V

    return-void
.end method

.method private slushaemPager(Landroidx/viewpager/widget/ViewPager;)V
    .locals 1

    .line 134
    iget-object p1, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Ling/galgaev/quran/First_SlidingTabs_Fragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/First_SlidingTabs_Fragment$1;-><init>(Ling/galgaev/quran/First_SlidingTabs_Fragment;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0024

    const/4 v0, 0x0

    .line 48
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onDestroy()V
    .locals 3

    .line 212
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 214
    iget-object v0, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 215
    iget v1, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->curentPagePos:I

    const-string v2, "start_page_pos"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 216
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    const-string v0, "myLogs"

    const-string v1, "onDestroy First_SlidingTabsFragment"

    .line 218
    invoke-static {v0, v1}, Lcom/example/android/common/logger/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2

    .line 68
    invoke-virtual {p0}, Ling/galgaev/quran/First_SlidingTabs_Fragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->sp_Menu:Landroid/content/SharedPreferences;

    .line 69
    iget-object p2, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v0, "start_page_pos"

    const/4 v1, 0x0

    invoke-interface {p2, v0, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->curentPagePos:I

    const p2, 0x7f0903bd

    .line 72
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/viewpager/widget/ViewPager;

    iput-object p2, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 75
    iget-object p2, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz p2, :cond_0

    .line 77
    new-instance v0, Ling/galgaev/quran/adapters/TabsPagerAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/First_SlidingTabs_Fragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-direct {v0, v1}, Ling/galgaev/quran/adapters/TabsPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 79
    iget-object p2, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-direct {p0, p2}, Ling/galgaev/quran/First_SlidingTabs_Fragment;->slushaemPager(Landroidx/viewpager/widget/ViewPager;)V

    .line 84
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-direct {p0, p1, p2}, Ling/galgaev/quran/First_SlidingTabs_Fragment;->mySlidingTabs(Landroid/view/View;Landroidx/viewpager/widget/ViewPager;)V

    .line 87
    iget-object p1, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    if-eqz p1, :cond_1

    .line 88
    iget p2, p0, Ling/galgaev/quran/First_SlidingTabs_Fragment;->curentPagePos:I

    invoke-virtual {p1, p2}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    :cond_1
    return-void
.end method
