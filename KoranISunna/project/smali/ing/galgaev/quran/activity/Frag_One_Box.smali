.class public Ling/galgaev/quran/activity/Frag_One_Box;
.super Landroidx/appcompat/app/AppCompatActivity;
.source "Frag_One_Box.java"


# static fields
.field private static final MAIN_PAGE:Ljava/lang/String; = "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0438"


# instance fields
.field private appBarLayout:Lcom/google/android/material/appbar/AppBarLayout;

.field private coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

.field fTrans:Landroidx/fragment/app/FragmentTransaction;

.field private mDrawerLayout:Landroidx/drawerlayout/widget/DrawerLayout;

.field private otKogoPrishol:Ljava/lang/String;

.field private toolbar:Landroidx/appcompat/widget/Toolbar;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroidx/appcompat/app/AppCompatActivity;-><init>()V

    return-void
.end method

.method private openSelectText()V
    .locals 3

    .line 84
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    .line 85
    iget-object v1, p0, Ling/galgaev/quran/activity/Frag_One_Box;->otKogoPrishol:Ljava/lang/String;

    const-string v2, "otKogoPrishel"

    invoke-virtual {v0, v2, v1}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 90
    new-instance v1, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;

    invoke-direct {v1}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;-><init>()V

    .line 91
    invoke-virtual {v1, v0}, Ling/galgaev/quran/dialog/DialogChooseTextAndDownload;->setArguments(Landroid/os/Bundle;)V

    .line 93
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    .line 94
    iget-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    const v2, 0x7f0900f4

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 95
    iget-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private showFrag_1()V
    .locals 3

    .line 99
    new-instance v0, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;

    invoke-direct {v0}, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;-><init>()V

    .line 101
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    .line 102
    iget-object v1, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    const v2, 0x7f0900f4

    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 107
    iget-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private showFrag_2()V
    .locals 3

    .line 111
    new-instance v0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;

    invoke-direct {v0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;-><init>()V

    .line 113
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    .line 114
    iget-object v1, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    const v2, 0x7f0900f4

    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 119
    iget-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private showFrag_Find()V
    .locals 3

    .line 135
    new-instance v0, Ling/galgaev/quran/find/FindFrag;

    invoke-direct {v0}, Ling/galgaev/quran/find/FindFrag;-><init>()V

    .line 136
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    .line 137
    iget-object v1, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    const v2, 0x7f0900f4

    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 138
    iget-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method

.method private showFrag_OldStars()V
    .locals 3

    .line 126
    new-instance v0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;

    invoke-direct {v0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;-><init>()V

    .line 127
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    .line 128
    iget-object v1, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    const v2, 0x7f0900f4

    invoke-virtual {v1, v2, v0}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 129
    iget-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 3

    .line 37
    invoke-super {p0, p1}, Landroidx/appcompat/app/AppCompatActivity;->onCreate(Landroid/os/Bundle;)V

    const v0, 0x7f0c0067

    .line 38
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Frag_One_Box;->setContentView(I)V

    .line 41
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box;->getWindow()Landroid/view/Window;

    move-result-object v0

    const/16 v1, 0x400

    invoke-virtual {v0, v1, v1}, Landroid/view/Window;->setFlags(II)V

    .line 44
    invoke-virtual {p0}, Ling/galgaev/quran/activity/Frag_One_Box;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "fragShow"

    .line 45
    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "otKogoPrishel"

    .line 46
    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box;->otKogoPrishol:Ljava/lang/String;

    const v0, 0x7f090003

    .line 50
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Frag_One_Box;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    iput-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box;->coordinLay:Landroidx/coordinatorlayout/widget/CoordinatorLayout;

    const v0, 0x7f090045

    .line 51
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Frag_One_Box;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Lcom/google/android/material/appbar/AppBarLayout;

    iput-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box;->appBarLayout:Lcom/google/android/material/appbar/AppBarLayout;

    const v0, 0x7f090329

    .line 52
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Frag_One_Box;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/Toolbar;

    iput-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box;->toolbar:Landroidx/appcompat/widget/Toolbar;

    .line 53
    iget-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box;->toolbar:Landroidx/appcompat/widget/Toolbar;

    const-string v2, "\u0413\u0440\u0443\u043f\u043f\u044b"

    invoke-virtual {v0, v2}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    .line 55
    iget-object v0, p0, Ling/galgaev/quran/activity/Frag_One_Box;->toolbar:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/Frag_One_Box;->setSupportActionBar(Landroidx/appcompat/widget/Toolbar;)V

    if-nez p1, :cond_2

    if-eqz v1, :cond_0

    const-string p1, "oldStarsModelFrag"

    .line 63
    invoke-virtual {v1, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 64
    invoke-direct {p0}, Ling/galgaev/quran/activity/Frag_One_Box;->showFrag_OldStars()V

    goto :goto_0

    :cond_0
    if-eqz v1, :cond_1

    const-string p1, "fragSelectText"

    .line 67
    invoke-virtual {v1, p1}, Ljava/lang/String;->contentEquals(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 68
    invoke-direct {p0}, Ling/galgaev/quran/activity/Frag_One_Box;->openSelectText()V

    .line 69
    iget-object p1, p0, Ling/galgaev/quran/activity/Frag_One_Box;->toolbar:Landroidx/appcompat/widget/Toolbar;

    const-string v0, "\u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u0442\u0435\u043a\u0441\u0442"

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/Toolbar;->setTitle(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 72
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/activity/Frag_One_Box;->showFrag_2()V

    :cond_2
    :goto_0
    return-void
.end method
