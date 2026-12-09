.class public Ling/galgaev/quran/adapters/TabsPagerAdapter;
.super Landroidx/fragment/app/FragmentPagerAdapter;
.source "TabsPagerAdapter.java"


# instance fields
.field private names:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .locals 2

    .line 18
    invoke-direct {p0, p1}, Landroidx/fragment/app/FragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    const/4 p1, 0x4

    new-array p1, p1, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "\u041a\u043e\u0440\u0430\u043d"

    aput-object v1, p1, v0

    const/4 v0, 0x1

    const-string v1, "\u0410\u0437\u043a\u0430\u0440\u044b"

    aput-object v1, p1, v0

    const/4 v0, 0x2

    const-string v1, "\u0418\u043c\u0435\u043d\u0430"

    aput-object v1, p1, v0

    const/4 v0, 0x3

    const-string v1, "\u0425\u0430\u0434\u0438\u0441"

    aput-object v1, p1, v0

    .line 16
    iput-object p1, p0, Ling/galgaev/quran/adapters/TabsPagerAdapter;->names:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    const/4 v0, 0x4

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 1

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_2

    const/4 v0, 0x2

    if-eq p1, v0, :cond_1

    const/4 v0, 0x3

    if-eq p1, v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 45
    :cond_0
    new-instance p1, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    invoke-direct {p1}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;-><init>()V

    return-object p1

    .line 42
    :cond_1
    new-instance p1, Ling/galgaev/quran/tab_frags/NamesFragment;

    invoke-direct {p1}, Ling/galgaev/quran/tab_frags/NamesFragment;-><init>()V

    return-object p1

    .line 39
    :cond_2
    new-instance p1, Ling/galgaev/quran/tab_frags/KrepostChooser;

    invoke-direct {p1}, Ling/galgaev/quran/tab_frags/KrepostChooser;-><init>()V

    return-object p1

    .line 36
    :cond_3
    new-instance p1, Ling/galgaev/quran/tab_frags/QuranFragment;

    invoke-direct {p1}, Ling/galgaev/quran/tab_frags/QuranFragment;-><init>()V

    return-object p1
.end method

.method public getPageTitle(I)Ljava/lang/CharSequence;
    .locals 1

    .line 23
    iget-object v0, p0, Ling/galgaev/quran/adapters/TabsPagerAdapter;->names:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method
