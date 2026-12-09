.class public Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;
.super Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
.source "PapperMushafChooseRecyclerAdapter.java"

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "ViewHolder"
.end annotation


# instance fields
.field imageView:Landroid/widget/ImageView;

.field textView:Landroid/widget/TextView;

.field final synthetic this$0:Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;


# direct methods
.method constructor <init>(Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;Landroid/view/View;)V
    .locals 0

    .line 60
    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;

    .line 61
    invoke-direct {p0, p2}, Landroidx/recyclerview/widget/RecyclerView$ViewHolder;-><init>(Landroid/view/View;)V

    const p1, 0x7f09018b

    .line 62
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ImageView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    const p1, 0x7f09038c

    .line 63
    invoke-virtual {p2, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    .line 64
    invoke-virtual {p2, p0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .locals 2

    .line 69
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->access$000(Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;)Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ItemClickListener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;->this$0:Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;

    invoke-static {v0}, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->access$000(Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;)Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ItemClickListener;

    move-result-object v0

    invoke-virtual {p0}, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;->getAdapterPosition()I

    move-result v1

    invoke-interface {v0, p1, v1}, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ItemClickListener;->onItemClick(Landroid/view/View;I)V

    :cond_0
    return-void
.end method
