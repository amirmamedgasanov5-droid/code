.class Ling/galgaev/quran/tab_frags/QuranFragmentOLD$2;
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

    .line 82
    iput-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$2;->this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;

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

    .line 90
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    const-string p2, "SuraNumber"

    .line 91
    invoke-virtual {p1, p2, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 92
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$2;->this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;

    iget-object p2, p2, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->dlgGoToAya:Landroid/app/DialogFragment;

    invoke-virtual {p2, p1}, Landroid/app/DialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 94
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$2;->this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;

    iget-object p1, p1, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->dlgGoToAya:Landroid/app/DialogFragment;

    iget-object p2, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$2;->this$0:Ling/galgaev/quran/tab_frags/QuranFragmentOLD;

    invoke-virtual {p2}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getFragmentManager()Landroid/app/FragmentManager;

    move-result-object p2

    const-string p3, "dlgGoToAya"

    invoke-virtual {p1, p2, p3}, Landroid/app/DialogFragment;->show(Landroid/app/FragmentManager;Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
