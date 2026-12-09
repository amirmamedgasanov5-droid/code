.class Ling/galgaev/quran/fragments/KrepostExListFragment$3;
.super Ljava/lang/Object;
.source "KrepostExListFragment.java"

# interfaces
.implements Landroid/widget/AdapterView$OnItemLongClickListener;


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

    .line 136
    iput-object p1, p0, Ling/galgaev/quran/fragments/KrepostExListFragment$3;->this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onItemLongClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)Z
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)Z"
        }
    .end annotation

    .line 139
    invoke-static {p4, p5}, Landroid/widget/ExpandableListView;->getPackedPositionType(J)I

    move-result p1

    const/4 p3, 0x1

    if-ne p1, p3, :cond_0

    .line 143
    invoke-static {p4, p5}, Landroid/widget/ExpandableListView;->getPackedPositionChild(J)I

    move-result p1

    .line 144
    invoke-static {p4, p5}, Landroid/widget/ExpandableListView;->getPackedPositionGroup(J)I

    move-result p4

    .line 147
    iget-object p5, p0, Ling/galgaev/quran/fragments/KrepostExListFragment$3;->this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;

    invoke-virtual {p5}, Ling/galgaev/quran/fragments/KrepostExListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p5

    iget-object v0, p0, Ling/galgaev/quran/fragments/KrepostExListFragment$3;->this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;

    iget-object v0, v0, Ling/galgaev/quran/fragments/KrepostExListFragment;->childsPOS_ID:[I

    aget p4, v0, p4

    invoke-virtual {p5, p4}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p4

    .line 149
    iget-object p5, p0, Ling/galgaev/quran/fragments/KrepostExListFragment$3;->this$0:Ling/galgaev/quran/fragments/KrepostExListFragment;

    aget p1, p4, p1

    sub-int/2addr p1, p3

    invoke-virtual {p5, p2, p1}, Ling/galgaev/quran/fragments/KrepostExListFragment;->showToast(Landroid/view/View;I)V

    return p3

    :cond_0
    if-nez p1, :cond_1

    .line 154
    invoke-static {p4, p5}, Landroid/widget/ExpandableListView;->getPackedPositionGroup(J)I

    return p3

    :cond_1
    const/4 p1, 0x0

    return p1
.end method
