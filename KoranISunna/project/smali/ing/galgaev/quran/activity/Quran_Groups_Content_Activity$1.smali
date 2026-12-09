.class Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$1;
.super Ljava/lang/Object;
.source "Quran_Groups_Content_Activity.java"

# interfaces
.implements Landroidx/viewpager/widget/ViewPager$OnPageChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;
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

    .line 249
    iput-object p1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$1;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPageScrollStateChanged(I)V
    .locals 0

    return-void
.end method

.method public onPageScrolled(IFI)V
    .locals 0

    return-void
.end method

.method public onPageSelected(I)V
    .locals 2

    .line 256
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$1;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->access$100(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$1;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-static {v1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->access$000(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Stars_Group;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 257
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$1;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-static {v0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->access$200(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;I)Ling/galgaev/quran/fragments/QuranGroupsListFragment;

    move-result-object v1

    iput-object v1, v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->curentFragment:Ling/galgaev/quran/fragments/QuranGroupsListFragment;

    .line 258
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$1;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-static {v0, p1}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->access$302(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;I)I

    .line 260
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$1;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->access$400(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)Ling/galgaev/quran/intrface/PlayerZubriFace;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 262
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$1;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-static {v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->access$400(Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;)Ling/galgaev/quran/intrface/PlayerZubriFace;

    move-result-object v0

    invoke-interface {v0, p1}, Ling/galgaev/quran/intrface/PlayerZubriFace;->setPagerPos(I)V

    .line 263
    iget-object v0, p0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity$1;->this$0:Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-virtual {v0}, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->setPanelNormal()V

    .line 266
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Quran_Groups_Content_Activity onPageSelected, pos = "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
