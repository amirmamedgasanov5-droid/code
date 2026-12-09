.class Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListGroupViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "ZubriRightPanelRecycleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ListGroupViewHolder"
.end annotation


# instance fields
.field public btn_expand_toggle:Landroid/widget/ImageView;

.field public header_title:Landroid/widget/TextView;

.field public refferalItem:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 280
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const v0, 0x7f0900f9

    .line 281
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListGroupViewHolder;->header_title:Landroid/widget/TextView;

    const v0, 0x7f090080

    .line 282
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListGroupViewHolder;->btn_expand_toggle:Landroid/widget/ImageView;

    return-void
.end method
