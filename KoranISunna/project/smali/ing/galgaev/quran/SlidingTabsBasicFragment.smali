.class public Ling/galgaev/quran/SlidingTabsBasicFragment;
.super Landroidx/fragment/app/Fragment;
.source "SlidingTabsBasicFragment.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/SlidingTabsBasicFragment$SamplePagerAdapter;
    }
.end annotation


# static fields
.field static final LOG_TAG:Ljava/lang/String; = "SlidingTabsBasicFragment"


# instance fields
.field private mSlidingTabLayout:Lcom/example/android/common/view/SlidingTabLayout;

.field private mViewPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c010a

    const/4 v0, 0x0

    .line 51
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 1

    const p2, 0x7f0903bd

    .line 66
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/viewpager/widget/ViewPager;

    iput-object p2, p0, Ling/galgaev/quran/SlidingTabsBasicFragment;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    .line 67
    iget-object p2, p0, Ling/galgaev/quran/SlidingTabsBasicFragment;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Ling/galgaev/quran/SlidingTabsBasicFragment$SamplePagerAdapter;

    invoke-direct {v0, p0}, Ling/galgaev/quran/SlidingTabsBasicFragment$SamplePagerAdapter;-><init>(Ling/galgaev/quran/SlidingTabsBasicFragment;)V

    invoke-virtual {p2, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    const p2, 0x7f0902c2

    .line 71
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/example/android/common/view/SlidingTabLayout;

    iput-object p1, p0, Ling/galgaev/quran/SlidingTabsBasicFragment;->mSlidingTabLayout:Lcom/example/android/common/view/SlidingTabLayout;

    .line 72
    iget-object p1, p0, Ling/galgaev/quran/SlidingTabsBasicFragment;->mSlidingTabLayout:Lcom/example/android/common/view/SlidingTabLayout;

    iget-object p2, p0, Ling/galgaev/quran/SlidingTabsBasicFragment;->mViewPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {p1, p2}, Lcom/example/android/common/view/SlidingTabLayout;->setViewPager(Landroidx/viewpager/widget/ViewPager;)V

    return-void
.end method
