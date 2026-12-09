.class Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "MainLeftPanelRecycleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "ListChildViewHolder"
.end annotation


# instance fields
.field public child_title:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .locals 1

    .line 211
    invoke-direct {p0, p1}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const v0, 0x7f0900ab

    .line 212
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;->child_title:Landroid/widget/TextView;

    return-void
.end method
