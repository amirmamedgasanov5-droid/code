.class Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "QuranChapterRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = "ViewHolder"
.end annotation


# instance fields
.field clickListener:Landroid/view/View$OnClickListener;

.field private imageSname:Landroid/widget/ImageView;

.field longClickListener:Landroid/view/View$OnLongClickListener;

.field private textNumber:Landroid/widget/TextView;

.field private textPerevod:Landroid/widget/TextView;

.field private textTranscript:Landroid/widget/TextView;

.field final synthetic this$0:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;Landroid/view/View;)V
    .locals 2

    .line 124
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;

    .line 125
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    .line 139
    new-instance v0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder$1;-><init>(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    .line 146
    new-instance v0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder$2;-><init>(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    const v0, 0x7f09033e

    .line 127
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    const v0, 0x7f090340

    .line 128
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->textPerevod:Landroid/widget/TextView;

    const v0, 0x7f090343

    .line 129
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->textTranscript:Landroid/widget/TextView;

    const v0, 0x7f090182

    .line 130
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->imageSname:Landroid/widget/ImageView;

    .line 132
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->textPerevod:Landroid/widget/TextView;

    iget-object p1, p1, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->tfRU:Landroid/graphics/Typeface;

    const/4 v1, 0x1

    invoke-virtual {v0, p1, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 134
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->longClickListener:Landroid/view/View$OnLongClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    .line 135
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->clickListener:Landroid/view/View$OnClickListener;

    invoke-virtual {p2, p1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 117
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->textTranscript:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 117
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->textPerevod:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;)Landroid/widget/TextView;
    .locals 0

    .line 117
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    return-object p0
.end method

.method static synthetic access$300(Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;)Landroid/widget/ImageView;
    .locals 0

    .line 117
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter$ViewHolder;->imageSname:Landroid/widget/ImageView;

    return-object p0
.end method
