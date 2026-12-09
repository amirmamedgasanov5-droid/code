.class Ling/galgaev/quran/fragments/StarsQuranPageFragment$2;
.super Ljava/lang/Object;
.source "StarsQuranPageFragment.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnGroupClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/fragments/StarsQuranPageFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/StarsQuranPageFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/StarsQuranPageFragment;)V
    .locals 0

    .line 209
    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranPageFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGroupClick(Landroid/widget/ExpandableListView;Landroid/view/View;IJ)Z
    .locals 0

    .line 214
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranPageFragment;

    iget-object p2, p1, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->editbleArrayStars:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->str_suraNum_z_ayaIndex_COMMENT(Ljava/lang/String;)V

    .line 216
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 217
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranPageFragment;

    invoke-virtual {p2}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-class p3, Ling/galgaev/quran/Q_PaperPage;

    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 218
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranPageFragment;

    iget p2, p2, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->pageNumber:I

    const-string p3, "openNumOfPage"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 219
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranPageFragment;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->startActivity(Landroid/content/Intent;)V

    .line 221
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranPageFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->finish()V

    const/4 p1, 0x1

    return p1
.end method
