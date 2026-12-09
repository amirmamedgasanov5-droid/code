.class Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$2;
.super Ljava/lang/Object;
.source "HadisiNavaviFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;)V
    .locals 0

    .line 109
    iput-object p1, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$2;->this$0:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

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

    .line 120
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 121
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$2;->this$0:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    invoke-virtual {p2}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-class p4, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string p2, "page"

    .line 122
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 123
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$2;->this$0:Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->startActivity(Landroid/content/Intent;)V

    const/4 p1, 0x1

    return p1
.end method
