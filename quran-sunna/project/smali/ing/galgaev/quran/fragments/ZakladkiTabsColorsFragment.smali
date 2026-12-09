.class public Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;
.super Landroidx/fragment/app/Fragment;
.source "ZakladkiTabsColorsFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$SampleFragmentPagerAdapter;
    }
.end annotation


# static fields
.field static final LOG_TAG:Ljava/lang/String; = "SlidingTabsColorsFragment"


# instance fields
.field private mSlidingTabLayoutMyMiX:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

.field private mTabs:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/ColorPagerItem;",
            ">;"
        }
    .end annotation
.end field

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 50
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;)Ljava/util/List;
    .locals 0

    .line 30
    iget-object p0, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    return-object p0
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 5

    .line 54
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 69
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    if-nez p1, :cond_0

    .line 74
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    new-instance v0, Ling/galgaev/quran/objects/ColorPagerItem;

    const v1, -0xff8000

    const/high16 v2, 0x33000000

    const-string v3, "\u0421\u0442\u0440."

    invoke-direct {v0, v3, v1, v2}, Ling/galgaev/quran/objects/ColorPagerItem;-><init>(Ljava/lang/CharSequence;II)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 75
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    new-instance v0, Ling/galgaev/quran/objects/ColorPagerItem;

    const v1, -0xff4b4c

    const-string v3, "\u0414\u0436\u0443\u0437"

    invoke-direct {v0, v3, v1, v2}, Ling/galgaev/quran/objects/ColorPagerItem;-><init>(Ljava/lang/CharSequence;II)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 78
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    new-instance v0, Ling/galgaev/quran/objects/ColorPagerItem;

    const/16 v1, -0x3400

    const-string v3, "\u0421\u0443\u0434\u0436\u0443\u0434"

    invoke-direct {v0, v3, v1, v2}, Ling/galgaev/quran/objects/ColorPagerItem;-><init>(Ljava/lang/CharSequence;II)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 81
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    new-instance v0, Ling/galgaev/quran/objects/ColorPagerItem;

    const v1, -0x602c00

    const-string v3, "\u0414\u0443\u0430"

    invoke-direct {v0, v3, v1, v2}, Ling/galgaev/quran/objects/ColorPagerItem;-><init>(Ljava/lang/CharSequence;II)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 84
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    new-instance v0, Ling/galgaev/quran/objects/ColorPagerItem;

    const/4 v1, -0x1

    const-string v3, "\u0422\u0430\u0443\u0445\u0438\u0434"

    invoke-direct {v0, v3, v1, v2}, Ling/galgaev/quran/objects/ColorPagerItem;-><init>(Ljava/lang/CharSequence;II)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 85
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    new-instance v0, Ling/galgaev/quran/objects/ColorPagerItem;

    const/16 v1, -0x2900

    const-string v3, "\u0428\u0430\u0445\u0430\u0434\u0430"

    invoke-direct {v0, v3, v1, v2}, Ling/galgaev/quran/objects/ColorPagerItem;-><init>(Ljava/lang/CharSequence;II)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 87
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    new-instance v0, Ling/galgaev/quran/objects/ColorPagerItem;

    const/high16 v1, -0x10000

    const-string v3, "\u0428\u0438\u0440\u043a"

    invoke-direct {v0, v3, v1, v2}, Ling/galgaev/quran/objects/ColorPagerItem;-><init>(Ljava/lang/CharSequence;II)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 88
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    new-instance v0, Ling/galgaev/quran/objects/ColorPagerItem;

    const v1, -0xff0001

    const-string v3, "\u0420\u0430\u0441\u043a\u0440\u044b\u0442\u0438\u0435 \u0433\u0440\u0443\u0434\u0438"

    invoke-direct {v0, v3, v1, v2}, Ling/galgaev/quran/objects/ColorPagerItem;-><init>(Ljava/lang/CharSequence;II)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 89
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    new-instance v0, Ling/galgaev/quran/objects/ColorPagerItem;

    const v3, -0xff01

    const-string v4, "\u0421\u0438\u0440\u0430"

    invoke-direct {v0, v4, v3, v2}, Ling/galgaev/quran/objects/ColorPagerItem;-><init>(Ljava/lang/CharSequence;II)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 90
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    new-instance v0, Ling/galgaev/quran/objects/ColorPagerItem;

    const-string v3, "\u041e\u0441\u043d\u043e\u0432\u044b"

    invoke-direct {v0, v3, v1, v2}, Ling/galgaev/quran/objects/ColorPagerItem;-><init>(Ljava/lang/CharSequence;II)V

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    const/4 p1, 0x1

    .line 93
    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->setHasOptionsMenu(Z)V

    :cond_0
    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 0

    .line 155
    invoke-interface {p1}, Landroid/view/Menu;->clear()V

    .line 156
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0109

    const/4 v0, 0x0

    .line 104
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2

    const p2, 0x7f0903bd

    .line 125
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/viewpager/widget/ViewPager;

    iput-object p2, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 126
    iget-object p2, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$SampleFragmentPagerAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-direct {v0, p0, v1}, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$SampleFragmentPagerAdapter;-><init>(Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;Landroidx/fragment/app/FragmentManager;)V

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    const p2, 0x7f0902c2

    .line 131
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    iput-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mSlidingTabLayoutMyMiX:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    .line 132
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mSlidingTabLayoutMyMiX:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    iget-object p2, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, p2}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->setViewPager(Landroidx/viewpager/widget/ViewPager;)V

    .line 137
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mSlidingTabLayoutMyMiX:Lcom/example/android/common/view/SlidingTabLayoutMyMiX;

    new-instance p2, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$1;

    invoke-direct {p2, p0}, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment$1;-><init>(Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;)V

    invoke-virtual {p1, p2}, Lcom/example/android/common/view/SlidingTabLayoutMyMiX;->setCustomTabColorizer(Lcom/example/android/common/view/SlidingTabLayoutMyMiX$TabColorizer;)V

    .line 150
    iget-object p1, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    iget-object p2, p0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;->mTabs:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {p1, p2}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method
