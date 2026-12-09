.class public Ling/galgaev/quran/activity/Hadis_Zubri_Activity;
.super Landroidx/fragment/app/FragmentActivity;
.source "Hadis_Zubri_Activity.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/activity/Hadis_Zubri_Activity$MyFragmentPagerAdapter;
    }
.end annotation


# static fields
.field static final PAGE_COUNT:I = 0x2a


# instance fields
.field adrsHadisNaizustContent:[I

.field nomerPage:I

.field pager:Landroidx/viewpager/widget/ViewPager;

.field pagerAdapter:Landroidx/viewpager/widget/PagerAdapter;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 19
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    const/16 v0, 0x2a

    new-array v0, v0, [I

    .line 92
    fill-array-data v0, :array_0

    iput-object v0, p0, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->adrsHadisNaizustContent:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f0334d8
        0x7f0334e3
        0x7f0334ee
        0x7f0334f9
        0x7f0334fd
        0x7f0334fe
        0x7f0334ff
        0x7f033500
        0x7f033501
        0x7f0334d9
        0x7f0334da
        0x7f0334db
        0x7f0334dc
        0x7f0334dd
        0x7f0334de
        0x7f0334df
        0x7f0334e0
        0x7f0334e1
        0x7f0334e2
        0x7f0334e4
        0x7f0334e5
        0x7f0334e6
        0x7f0334e7
        0x7f0334e8
        0x7f0334e9
        0x7f0334ea
        0x7f0334eb
        0x7f0334ec
        0x7f0334ed
        0x7f0334ef
        0x7f0334f0
        0x7f0334f1
        0x7f0334f2
        0x7f0334f3
        0x7f0334f4
        0x7f0334f5
        0x7f0334f6
        0x7f0334f7
        0x7f0334f8
        0x7f0334fa
        0x7f0334fb
        0x7f0334fc
    .end array-data
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 28
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c002f

    .line 29
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->setContentView(I)V

    .line 31
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 35
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "page"

    const/4 v1, 0x0

    .line 36
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->nomerPage:I

    const p1, 0x7f0900be

    .line 38
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/viewpager/widget/ViewPager;

    iput-object p1, p0, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    .line 39
    new-instance p1, Ling/galgaev/quran/activity/Hadis_Zubri_Activity$MyFragmentPagerAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-direct {p1, p0, v0}, Ling/galgaev/quran/activity/Hadis_Zubri_Activity$MyFragmentPagerAdapter;-><init>(Ling/galgaev/quran/activity/Hadis_Zubri_Activity;Landroidx/fragment/app/FragmentManager;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->pagerAdapter:Landroidx/viewpager/widget/PagerAdapter;

    .line 40
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->pagerAdapter:Landroidx/viewpager/widget/PagerAdapter;

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 42
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    new-instance v0, Ling/galgaev/quran/activity/Hadis_Zubri_Activity$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/Hadis_Zubri_Activity$1;-><init>(Ling/galgaev/quran/activity/Hadis_Zubri_Activity;)V

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->addOnPageChangeListener(Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;)V

    .line 59
    iget-object p1, p0, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->pager:Landroidx/viewpager/widget/ViewPager;

    iget v0, p0, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->nomerPage:I

    invoke-virtual {p1, v0}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method
