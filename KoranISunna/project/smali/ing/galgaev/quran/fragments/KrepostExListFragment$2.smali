.class Ling/galgaev/quran/fragments/KrepostExListFragment$2;
.super Ljava/lang/Object;
.source "KrepostExListFragment.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnChildClickListener;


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

    .line 112
    iput-object p1, p0, Ling/galgaev/quran/fragments/KrepostExListFragment$2;->this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 0

    .line 123
    iget-object p1, p0, Ling/galgaev/quran/fragments/KrepostExListFragment$2;->this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/fragments/KrepostExListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostExListFragment$2;->this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;

    iget-object p2, p2, Ling/galgaev/quran/fragments/KrepostExListFragment;->childsPOS_ID:[I

    aget p2, p2, p3

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p1

    .line 125
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 126
    iget-object p3, p0, Ling/galgaev/quran/fragments/KrepostExListFragment$2;->this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-virtual {p3}, Ling/galgaev/quran/fragments/KrepostExListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    const-class p5, Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-virtual {p2, p3, p5}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 128
    iget-object p3, p0, Ling/galgaev/quran/fragments/KrepostExListFragment$2;->this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;

    iget-object p3, p3, Ling/galgaev/quran/fragments/KrepostExListFragment;->pageCorector:[I

    aget p1, p1, p4

    add-int/lit8 p1, p1, -0x1

    aget p1, p3, p1

    const-string p3, "page"

    invoke-virtual {p2, p3, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 129
    iget-object p1, p0, Ling/galgaev/quran/fragments/KrepostExListFragment$2;->this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-virtual {p1, p2}, Ling/galgaev/quran/fragments/KrepostExListFragment;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x0

    return p1
.end method
