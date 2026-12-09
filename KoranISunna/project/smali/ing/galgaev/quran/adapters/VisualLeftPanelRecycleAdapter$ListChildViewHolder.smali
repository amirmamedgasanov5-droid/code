.class Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListChildViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "VisualLeftPanelRecycleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ListChildViewHolder"
.end annotation


# instance fields
.field public child_title:Landroid/widget/TextView;

.field public iv_child:Landroid/widget/ImageView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 226
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const v0, 0x7f0900ab

    .line 227
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListChildViewHolder;->child_title:Landroid/widget/TextView;

    const v0, 0x7f0900aa

    .line 228
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/VisualLeftPanelRecycleAdapter$ListChildViewHolder;->iv_child:Landroid/widget/ImageView;

    return-void
.end method
