.class Ling/galgaev/quran/tab_frags/QuranFragment$2;
.super Ljava/lang/Object;
.source "QuranFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/tab_frags/QuranFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/tab_frags/QuranFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/tab_frags/QuranFragment;)V
    .locals 0

    .line 251
    iput-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment$2;->this$0:Ling/galgaev/quran/tab_frags/QuranFragment;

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

    .line 256
    invoke-static {p4, p5}, Landroid/widget/ExpandableListView;->getPackedPositionGroup(J)I

    move-result p1

    .line 265
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    const-string p3, "pos"

    .line 266
    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 267
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment$2;->this$0:Ling/galgaev/quran/tab_frags/QuranFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-class p3, Ling/galgaev/quran/activity/JuzeExt;

    invoke-virtual {p2, p1, p3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 268
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment$2;->this$0:Ling/galgaev/quran/tab_frags/QuranFragment;

    invoke-virtual {p1, p2}, Ling/galgaev/quran/tab_frags/QuranFragment;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1
.end method
