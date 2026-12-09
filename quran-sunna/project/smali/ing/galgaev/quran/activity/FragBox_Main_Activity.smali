.class public Ling/galgaev/quran/activity/FragBox_Main_Activity;
.super Landroidx/fragment/app/FragmentActivity;
.source "FragBox_Main_Activity.java"


# instance fields
.field fTrans:Landroidx/fragment/app/FragmentTransaction;

.field fragBuf:Landroidx/fragment/app/Fragment;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 14
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method

.method private showFrag()V
    .locals 3

    .line 57
    invoke-virtual {p0}, Ling/galgaev/quran/activity/FragBox_Main_Activity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->beginTransaction()Landroidx/fragment/app/FragmentTransaction;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/FragBox_Main_Activity;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    .line 58
    iget-object v0, p0, Ling/galgaev/quran/activity/FragBox_Main_Activity;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    iget-object v1, p0, Ling/galgaev/quran/activity/FragBox_Main_Activity;->fragBuf:Landroidx/fragment/app/Fragment;

    const v2, 0x7f0900f4

    invoke-virtual {v0, v2, v1}, Landroidx/fragment/app/FragmentTransaction;->add(ILandroidx/fragment/app/Fragment;)Landroidx/fragment/app/FragmentTransaction;

    .line 64
    iget-object v0, p0, Ling/galgaev/quran/activity/FragBox_Main_Activity;->fTrans:Landroidx/fragment/app/FragmentTransaction;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentTransaction;->commit()I

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 24
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0067

    .line 27
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/FragBox_Main_Activity;->setContentView(I)V

    .line 30
    invoke-virtual {p0}, Ling/galgaev/quran/activity/FragBox_Main_Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    const/16 v0, 0x400

    invoke-virtual {p1, v0, v0}, Landroid/view/Window;->setFlags(II)V

    .line 39
    invoke-virtual {p0}, Ling/galgaev/quran/activity/FragBox_Main_Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, -0x1

    const-string v1, "openFragment"

    .line 40
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, v0, :cond_0

    .line 43
    invoke-virtual {p0}, Ling/galgaev/quran/activity/FragBox_Main_Activity;->finish()V

    :cond_0
    const/4 v0, 0x1

    if-ne p1, v0, :cond_1

    .line 49
    new-instance p1, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;

    invoke-direct {p1}, Ling/galgaev/quran/fragments/ZakladkiTabsColorsFragment;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/activity/FragBox_Main_Activity;->fragBuf:Landroidx/fragment/app/Fragment;

    .line 53
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/activity/FragBox_Main_Activity;->showFrag()V

    return-void
.end method
