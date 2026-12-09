.class Ling/galgaev/quran/fragments/CommonListExtFragment$2;
.super Ljava/lang/Object;
.source "CommonListExtFragment.java"

# interfaces
.implements Landroid/widget/ExpandableListView$OnChildClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/fragments/CommonListExtFragment;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Ling/galgaev/quran/fragments/CommonListExtFragment;


# direct methods
.method constructor <init>(Ling/galgaev/quran/fragments/CommonListExtFragment;)V
    .locals 0

    .line 118
    iput-object p1, p0, Ling/galgaev/quran/fragments/CommonListExtFragment$2;->this$0:Ling/galgaev/quran/fragments/CommonListExtFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onChildClick(Landroid/widget/ExpandableListView;Landroid/view/View;IIJ)Z
    .locals 0

    .line 130
    iget-object p1, p0, Ling/galgaev/quran/fragments/CommonListExtFragment$2;->this$0:Ling/galgaev/quran/fragments/CommonListExtFragment;

    iget p1, p1, Ling/galgaev/quran/fragments/CommonListExtFragment;->resExListResID:I

    const/4 p2, 0x0

    const p5, 0x7f0334d2

    if-ne p1, p5, :cond_0

    if-nez p3, :cond_0

    .line 132
    iget-object p1, p0, Ling/galgaev/quran/fragments/CommonListExtFragment$2;->this$0:Ling/galgaev/quran/fragments/CommonListExtFragment;

    invoke-virtual {p1}, Ling/galgaev/quran/fragments/CommonListExtFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1, p4}, Ling/galgaev/quran/adapters/KrepostAddDuaAdapter;->openAzkarMoreAct(Landroid/content/Context;I)V

    return p2

    .line 137
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/fragments/CommonListExtFragment$2;->this$0:Ling/galgaev/quran/fragments/CommonListExtFragment;

    invoke-static {p1, p3, p4}, Ling/galgaev/quran/fragments/CommonListExtFragment;->access$000(Ling/galgaev/quran/fragments/CommonListExtFragment;II)V

    return p2
.end method
