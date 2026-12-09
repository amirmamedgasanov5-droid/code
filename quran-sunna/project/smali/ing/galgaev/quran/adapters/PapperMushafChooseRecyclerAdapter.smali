.class public Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "PapperMushafChooseRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ItemClickListener;,
        Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private mClickListener:Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ItemClickListener;

.field private mData:[I

.field private mInflater:Landroid/view/LayoutInflater;

.field private titles:[Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/content/Context;[I[Ljava/lang/String;)V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 24
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 25
    iput-object p2, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->mData:[I

    .line 26
    iput-object p3, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->titles:[Ljava/lang/String;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;)Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ItemClickListener;
    .locals 0

    .line 15
    iget-object p0, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->mClickListener:Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ItemClickListener;

    return-object p0
.end method


# virtual methods
.method public getItem(I)I
    .locals 1

    .line 75
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->mData:[I

    aget p1, v0, p1

    return p1
.end method

.method public getItemCount()I
    .locals 1

    .line 51
    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->mData:[I

    array-length v0, v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 15
    check-cast p1, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->onBindViewHolder(Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;I)V
    .locals 2

    .line 44
    iget-object v0, p1, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->mData:[I

    aget v1, v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 45
    iget-object p1, p1, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;->textView:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->titles:[Ljava/lang/String;

    aget-object p2, v0, p2

    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 15
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;
    .locals 2

    .line 32
    iget-object p2, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->mInflater:Landroid/view/LayoutInflater;

    const v0, 0x7f0c00cc

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 33
    new-instance p2, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;

    invoke-direct {p2, p0, p1}, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public setClickListener(Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ItemClickListener;)V
    .locals 0

    .line 80
    iput-object p1, p0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->mClickListener:Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ItemClickListener;

    return-void
.end method
