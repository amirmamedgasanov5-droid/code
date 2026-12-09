.class Ling/galgaev/quran/activity/Hadis_Zubri_Activity$MyFragmentPagerAdapter;
.super Landroidx/fragment/app/FragmentPagerAdapter;
.source "Hadis_Zubri_Activity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/Hadis_Zubri_Activity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyFragmentPagerAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Hadis_Zubri_Activity;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/activity/Hadis_Zubri_Activity;Landroidx/fragment/app/FragmentManager;)V
    .locals 0

    .line 65
    iput-object p1, p0, Ling/galgaev/quran/activity/Hadis_Zubri_Activity$MyFragmentPagerAdapter;->this$0:Ling/galgaev/quran/activity/Hadis_Zubri_Activity;

    .line 66
    invoke-direct {p0, p2}, Landroidx/fragment/app/FragmentPagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    const/16 v0, 0x2a

    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 1

    .line 71
    iget-object v0, p0, Ling/galgaev/quran/activity/Hadis_Zubri_Activity$MyFragmentPagerAdapter;->this$0:Ling/galgaev/quran/activity/Hadis_Zubri_Activity;

    iget-object v0, v0, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;->adrsHadisNaizustContent:[I

    aget v0, v0, p1

    invoke-static {v0, p1}, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->newInstance(II)Ling/galgaev/quran/fragments/HadisNaizustListFragment;

    move-result-object p1

    return-object p1
.end method
