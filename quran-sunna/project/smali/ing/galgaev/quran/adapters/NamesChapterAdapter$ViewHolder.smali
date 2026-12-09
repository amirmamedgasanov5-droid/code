.class Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "NamesChapterAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/NamesChapterAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field clickListener:Landroid/view/View$OnClickListener;

.field longClickListener:Landroid/view/View$OnLongClickListener;

.field final synthetic this$0:Ling/galgaev/quran/adapters/NamesChapterAdapter;

.field tvArabic:Landroid/widget/TextView;

.field tvNum:Landroid/widget/TextView;

.field tvRu:Landroid/widget/TextView;

.field tvTrans:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/NamesChapterAdapter;Landroid/view/View;)V
    .locals 2

    .line 82
    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/NamesChapterAdapter;

    .line 83
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 101
    new-instance v0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$1;-><init>(Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    .line 112
    new-instance v0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder$2;-><init>(Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    const v0, 0x7f09033f

    .line 85
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->tvNum:Landroid/widget/TextView;

    const v0, 0x7f090341

    .line 86
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->tvRu:Landroid/widget/TextView;

    const v0, 0x7f09033d

    .line 87
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->tvArabic:Landroid/widget/TextView;

    const v0, 0x7f090344

    .line 88
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->tvTrans:Landroid/widget/TextView;

    .line 90
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->tvArabic:Landroid/widget/TextView;

    iget-object v1, p1, Ling/galgaev/quran/adapters/NamesChapterAdapter;->fontAR:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 91
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->tvNum:Landroid/widget/TextView;

    iget-object v1, p1, Ling/galgaev/quran/adapters/NamesChapterAdapter;->fontNUM:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 92
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->tvTrans:Landroid/widget/TextView;

    iget-object v1, p1, Ling/galgaev/quran/adapters/NamesChapterAdapter;->fontTRANS:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 93
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->tvRu:Landroid/widget/TextView;

    iget-object p1, p1, Ling/galgaev/quran/adapters/NamesChapterAdapter;->fontRU:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 95
    iget-object p1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 96
    iget-object p1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method
