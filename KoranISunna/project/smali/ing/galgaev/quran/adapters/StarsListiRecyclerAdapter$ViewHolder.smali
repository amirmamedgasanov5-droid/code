.class Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "StarsListiRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field clickListener:Landroid/view/View$OnClickListener;

.field longClickListener:Landroid/view/View$OnLongClickListener;

.field textChapShort:Landroid/widget/TextView;

.field textNumber:Landroid/widget/TextView;

.field final synthetic this$0:Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;Landroid/view/View;)V
    .locals 2

    .line 90
    iput-object p1, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;

    .line 91
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 106
    new-instance v0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder$1;-><init>(Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    .line 113
    new-instance v0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder$2;-><init>(Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    const v0, 0x7f09033e

    .line 93
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    .line 94
    iget-object v0, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    iget-object v1, p1, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->tf:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v0, 0x7f090342

    .line 96
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    .line 97
    iget-object v0, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    iget-object p1, p1, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->tf:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 100
    iget-object p1, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 101
    iget-object p1, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
