.class Ling/galgaev/quran/fragments/CommonListFragment$1;
.super Ljava/lang/Object;
.source "CommonListFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/fragments/CommonListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/CommonListFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/CommonListFragment;)V
    .locals 0

    .line 111
    iput-object p1, p0, Ling/galgaev/quran/fragments/CommonListFragment$1;->this$0:Ling/galgaev/quran/fragments/CommonListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    .line 119
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 120
    iget-object p2, p0, Ling/galgaev/quran/fragments/CommonListFragment$1;->this$0:Ling/galgaev/quran/fragments/CommonListFragment;

    invoke-virtual {p2}, Ling/galgaev/quran/fragments/CommonListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-class p4, Ling/galgaev/quran/activity/Common_Page_Activity;

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string p2, "page"

    .line 122
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 123
    iget-object p2, p0, Ling/galgaev/quran/fragments/CommonListFragment$1;->this$0:Ling/galgaev/quran/fragments/CommonListFragment;

    iget p2, p2, Ling/galgaev/quran/fragments/CommonListFragment;->resIntAdress:I

    const-string p3, "id_res_names"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 124
    iget-object p2, p0, Ling/galgaev/quran/fragments/CommonListFragment$1;->this$0:Ling/galgaev/quran/fragments/CommonListFragment;

    iget p2, p2, Ling/galgaev/quran/fragments/CommonListFragment;->resNamesGlavi:I

    const-string p3, "glavi"

    invoke-virtual {p1, p3, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 125
    iget-object p2, p0, Ling/galgaev/quran/fragments/CommonListFragment$1;->this$0:Ling/galgaev/quran/fragments/CommonListFragment;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/fragments/CommonListFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
