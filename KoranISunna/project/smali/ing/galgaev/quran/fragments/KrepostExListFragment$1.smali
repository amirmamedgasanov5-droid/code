.class Ling/galgaev/quran/fragments/KrepostExListFragment$1;
.super Ljava/lang/Object;
.source "KrepostExListFragment.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnGroupClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/fragments/KrepostExListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/KrepostExListFragment;)V
    .locals 0

    .line 96
    iput-object p1, p0, Ling/galgaev/quran/fragments/KrepostExListFragment$1;->this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGroupClick(Landroid/widget/ExpandableListView;Landroid/view/View;IJ)Z
    .locals 0

    .line 101
    iget-object p1, p0, Ling/galgaev/quran/fragments/KrepostExListFragment$1;->this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;

    iget-object p1, p1, Ling/galgaev/quran/fragments/KrepostExListFragment;->childsPOS_ID:[I

    array-length p1, p1

    const/4 p2, 0x1

    sub-int/2addr p1, p2

    if-ne p3, p1, :cond_0

    .line 103
    iget-object p1, p0, Ling/galgaev/quran/fragments/KrepostExListFragment$1;->this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/fragments/KrepostExListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->openAzkarMoreMiniList(Landroid/content/Context;)V

    return p2

    :cond_0
    const/4 p1, 0x0

    return p1
.end method
