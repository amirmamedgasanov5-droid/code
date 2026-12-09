.class Ling/galgaev/quran/fragments/StarsQuranFragment$2;
.super Ljava/lang/Object;
.source "StarsQuranFragment.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnChildClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/fragments/StarsQuranFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/StarsQuranFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/StarsQuranFragment;)V
    .locals 0

    .line 213
    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 0

    .line 218
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranFragment;

    iget-object p2, p1, Ling/galgaev/quran/fragments/StarsQuranFragment;->arrayStarsFromPref:Ljava/util/ArrayList;

    invoke-virtual {p2, p3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Ling/galgaev/quran/fragments/StarsQuranFragment;->str_suraNum_z_ayaIndex_COMMENT(Ljava/lang/String;)V

    .line 220
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranFragment;

    iget-object p2, p1, Ling/galgaev/quran/fragments/StarsQuranFragment;->rKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p2}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result p2

    iput p2, p1, Ling/galgaev/quran/fragments/StarsQuranFragment;->suraNum:I

    .line 221
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranFragment;

    iget-object p2, p1, Ling/galgaev/quran/fragments/StarsQuranFragment;->rKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {p2}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result p2

    iput p2, p1, Ling/galgaev/quran/fragments/StarsQuranFragment;->ayaNum:I

    .line 223
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    .line 224
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsQuranFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranFragment;

    iget p2, p2, Ling/galgaev/quran/fragments/StarsQuranFragment;->suraNum:I

    const-string p3, "SuraNumber"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 225
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsQuranFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranFragment;

    iget p2, p2, Ling/galgaev/quran/fragments/StarsQuranFragment;->ayaNum:I

    const-string p3, "AyaNumber"

    invoke-virtual {p1, p3, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 226
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsQuranFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranFragment;

    iget-object p2, p2, Ling/galgaev/quran/fragments/StarsQuranFragment;->dlgGoTo:Landroidx/fragment/app/DialogFragment;

    invoke-virtual {p2, p1}, Landroidx/fragment/app/DialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 228
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranFragment;

    iget-object p1, p1, Ling/galgaev/quran/fragments/StarsQuranFragment;->dlgGoTo:Landroidx/fragment/app/DialogFragment;

    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsQuranFragment$2;->this$0:Ling/galgaev/quran/fragments/StarsQuranFragment;

    invoke-virtual {p2}, Ling/galgaev/quran/fragments/StarsQuranFragment;->getChildFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    const-string p3, "dlgGoTo"

    invoke-virtual {p1, p2, p3}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    const/4 p1, 0x0

    return p1
.end method
