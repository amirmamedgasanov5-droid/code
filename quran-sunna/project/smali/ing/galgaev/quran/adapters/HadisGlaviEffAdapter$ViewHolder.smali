.class Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "HadisGlaviEffAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;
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

.field final synthetic this$0:Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;Landroid/view/View;)V
    .locals 2

    .line 72
    iput-object p1, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;

    .line 73
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 88
    new-instance v0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder$1;-><init>(Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    .line 99
    new-instance v0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder$2;-><init>(Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    const v0, 0x7f09033e

    .line 75
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    .line 76
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    iget-object v1, p1, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->tf:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v0, 0x7f090342

    .line 78
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    .line 79
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    iget-object p1, p1, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->tf:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 82
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 83
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
