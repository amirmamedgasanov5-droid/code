.class Ling/galgaev/quran/fragments/HadisNaizustListFragment$1;
.super Ljava/lang/Object;
.source "HadisNaizustListFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/fragments/HadisNaizustListFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/HadisNaizustListFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/HadisNaizustListFragment;)V
    .locals 0

    .line 113
    iput-object p1, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment$1;->this$0:Ling/galgaev/quran/fragments/HadisNaizustListFragment;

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

    .line 122
    iget-object p1, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment$1;->this$0:Ling/galgaev/quran/fragments/HadisNaizustListFragment;

    iget-object p1, p1, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->play:Ling/galgaev/quran/common/PlayHadis_Zubri;

    iget-object p2, p0, Ling/galgaev/quran/fragments/HadisNaizustListFragment$1;->this$0:Ling/galgaev/quran/fragments/HadisNaizustListFragment;

    iget p2, p2, Ling/galgaev/quran/fragments/HadisNaizustListFragment;->pageNum:I

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2, p3}, Ling/galgaev/quran/common/PlayHadis_Zubri;->listItemClicked(II)V

    return-void
.end method
