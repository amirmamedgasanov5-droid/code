.class Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$4;
.super Ljava/lang/Object;
.source "Quran_Groups_Content_Activity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->refreshAllCountersUI()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;


# direct methods
.method constructor <init>(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)V
    .locals 0

    .line 525
    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$4;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 1

    .line 528
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$4;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    iget-object v0, v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->curentFragment:Ling/galgaev/quran/fragments/QuranGroupsListFragment;

    invoke-virtual {v0}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->setAllCounter()V

    .line 529
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$4;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->access$500(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;

    move-result-object v0

    invoke-virtual {v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$MyFragmentPagerAdapter;->notifyDataSetChanged()V

    return-void
.end method
