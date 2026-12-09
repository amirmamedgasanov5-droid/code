.class public Ling/galgaev/quran/activity/FragBox_vPager_Books$MyAdapter;
.super Landroidx/fragment/app/FragmentPagerAdapter;
.source "FragBox_vPager_Books.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/FragBox_vPager_Books;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "MyAdapter"
.end annotation


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Landroidx/fragment/app/FragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    const/4 v0, 0x6

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 1

    if-eqz p1, :cond_5

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v0, 0x2

    if-eq p1, v0, :cond_3

    const/4 v0, 0x3

    if-eq p1, v0, :cond_2

    const/4 v0, 0x4

    if-eq p1, v0, :cond_1

    const/4 v0, 0x5

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 88
    :cond_0
    new-instance p1, Ling/galgaev/quran/fragments/NiceReadListFragment;

    invoke-direct {p1}, Ling/galgaev/quran/fragments/NiceReadListFragment;-><init>()V

    return-object p1

    .line 86
    :cond_1
    new-instance p1, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    invoke-direct {p1}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;-><init>()V

    return-object p1

    .line 84
    :cond_2
    new-instance p1, Ling/galgaev/quran/tab_frags/NamesFragment;

    invoke-direct {p1}, Ling/galgaev/quran/tab_frags/NamesFragment;-><init>()V

    return-object p1

    .line 82
    :cond_3
    new-instance p1, Ling/galgaev/quran/tab_frags/KrepostChooser;

    invoke-direct {p1}, Ling/galgaev/quran/tab_frags/KrepostChooser;-><init>()V

    return-object p1

    .line 80
    :cond_4
    new-instance p1, Ling/galgaev/quran/fragments/StarsQuranFragment;

    invoke-direct {p1}, Ling/galgaev/quran/fragments/StarsQuranFragment;-><init>()V

    return-object p1

    :cond_5
    const p1, 0x7f0333e6

    .line 78
    invoke-static {p1}, Ling/galgaev/quran/fragments/CommonListExtFragment;->newInstance(I)Ling/galgaev/quran/fragments/CommonListExtFragment;

    move-result-object p1

    return-object p1
.end method
