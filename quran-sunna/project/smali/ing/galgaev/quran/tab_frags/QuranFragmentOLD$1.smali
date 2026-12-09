.class Ling/galgaev/quran/tab_frags/QuranFragmentOLD$1;
.super Ljava/lang/Object;
.source "QuranFragmentOLD.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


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

    .line 58
    iput-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$1;->this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;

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

    .line 69
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$1;->this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;

    invoke-virtual {p1}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/MyApp;

    iget-object p1, p1, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    if-eqz p1, :cond_0

    .line 70
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$1;->this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;

    invoke-virtual {p1}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getApplication()Landroid/app/Application;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/MyApp;

    iget-object p1, p1, Ling/galgaev/quran/MyApp;->listMiX:Ling/galgaev/quran/Q_ListMiX;

    add-int/lit8 p3, p3, 0x1

    const/4 p2, 0x0

    invoke-virtual {p1, p3, p2}, Ling/galgaev/quran/Q_ListMiX;->someEvent(II)V

    .line 71
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$1;->this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;

    invoke-virtual {p1}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->finish()V

    goto :goto_0

    .line 74
    :cond_0
    new-instance p1, Landroid/content/Intent;

    invoke-direct {p1}, Landroid/content/Intent;-><init>()V

    .line 75
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$1;->this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;

    invoke-virtual {p2}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-class p4, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {p1, p2, p4}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    add-int/lit8 p3, p3, 0x1

    const-string p2, "nomerSuri"

    .line 76
    invoke-virtual {p1, p2, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 77
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$1;->this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->startActivity(Landroid/content/Intent;)V

    :goto_0
    return-void
.end method
