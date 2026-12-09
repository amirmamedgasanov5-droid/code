.class Ling/galgaev/quran/tab_frags/QuranFragmentOLD$4;
.super Ljava/lang/Object;
.source "QuranFragmentOLD.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/tab_frags/QuranFragmentOLD;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;


# direct methods
.method constructor <init>(Ling/galgaev/quran/tab_frags/QuranFragmentOLD;)V
    .locals 0

    .line 225
    iput-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$4;->this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 230
    invoke-static {p4, p5}, Landroid/widget/ExpandableListView;->getPackedPositionGroup(J)I

    move-result p1

    .line 239
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    const-string p3, "pos"

    .line 240
    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 241
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$4;->this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;

    invoke-virtual {p1}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class p3, Ling/galgaev/quran/activity/JuzeExt;

    invoke-virtual {p2, p1, p3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 242
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$4;->this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;

    invoke-virtual {p1, p2}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1
.end method
