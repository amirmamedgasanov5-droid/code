.class public Ling/galgaev/quran/activity/FragBox_vPager_Books;
.super Landroidx/fragment/app/FragmentActivity;
.source "FragBox_vPager_Books.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/activity/FragBox_vPager_Books$MyAdapter;
    }
.end annotation


# instance fields
.field private mAdapter:Ling/galgaev/quran/activity/FragBox_vPager_Books$MyAdapter;

.field private mPager:Landroidx/viewpager/widget/ViewPager;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 22
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 29
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c002f

    .line 30
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/FragBox_vPager_Books;->setContentView(I)V

    .line 33
    invoke-virtual {p0}, Ling/galgaev/quran/activity/FragBox_vPager_Books;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 40
    invoke-virtual {p0}, Ling/galgaev/quran/activity/FragBox_vPager_Books;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const-string v0, "openFragment"

    const/4 v1, 0x0

    .line 41
    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    .line 44
    new-instance v0, Ling/galgaev/quran/activity/FragBox_vPager_Books$MyAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/activity/FragBox_vPager_Books;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-direct {v0, v1}, Ling/galgaev/quran/activity/FragBox_vPager_Books$MyAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/FragBox_vPager_Books;->mAdapter:Ling/galgaev/quran/activity/FragBox_vPager_Books$MyAdapter;

    const v0, 0x7f0900be

    .line 46
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/FragBox_vPager_Books;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/viewpager/widget/ViewPager;

    iput-object v0, p0, Ling/galgaev/quran/activity/FragBox_vPager_Books;->mPager:Landroidx/viewpager/widget/ViewPager;

    .line 47
    iget-object v0, p0, Ling/galgaev/quran/activity/FragBox_vPager_Books;->mPager:Landroidx/viewpager/widget/ViewPager;

    iget-object v1, p0, Ling/galgaev/quran/activity/FragBox_vPager_Books;->mAdapter:Ling/galgaev/quran/activity/FragBox_vPager_Books$MyAdapter;

    invoke-virtual {v0, v1}, Landroidx/viewpager/widget/ViewPager;->setAdapter(Landroidx/viewpager/widget/PagerAdapter;)V

    .line 48
    iget-object v0, p0, Ling/galgaev/quran/activity/FragBox_vPager_Books;->mPager:Landroidx/viewpager/widget/ViewPager;

    invoke-virtual {v0, p1}, Landroidx/viewpager/widget/ViewPager;->setCurrentItem(I)V

    return-void
.end method
