.class Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;
.super Landroidx/fragment/app/FragmentStatePagerAdapter;
.source "Quran_Groups_Content_Activity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MyFragmentPagerAdapter"
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;Landroidx/fragment/app/FragmentManager;)V
    .locals 0

    .line 570
    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    .line 571
    invoke-direct {p0, p2}, Landroidx/fragment/app/FragmentStatePagerAdapter;-><init>(Landroidx/fragment/app/FragmentManager;)V

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 3

    .line 591
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->access$700(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 594
    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-static {v2}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->access$700(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)I

    move-result v2

    if-ne v2, v1, :cond_1

    .line 595
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->access$000(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    :cond_1
    return v0
.end method

.method public getItem(I)Landroidx/fragment/app/Fragment;
    .locals 3

    .line 582
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "MyFragmentPagerAdapter, pos = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 583
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->access$000(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    iget-object v1, v1, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->allPagesRepeatCounts:Ljava/util/List;

    invoke-interface {v1, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/ArrayList;

    iget-object v2, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-static {v2}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->access$600(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)I

    move-result v2

    invoke-static {v0, v1, p1, v2}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->newInstance(Ljava/util/ArrayList;Ljava/util/ArrayList;II)Ling/galgaev/quran/fragments/QuranGroupsListFragment;

    move-result-object p1

    return-object p1
.end method
