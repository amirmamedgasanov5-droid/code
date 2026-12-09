.class public Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "QuranRightPaneListMiXRecycleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;,
        Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListChildViewHolder;,
        Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListGroupViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Landroidx/recyclerview/widget/RecyclerView$ViewHolder;",
        ">;"
    }
.end annotation


# static fields
.field public static final CHILD:I = 0x1

.field public static final HEADER:I


# instance fields
.field private ctx:Landroid/content/Context;

.field private data:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;",
            ">;)V"
        }
    .end annotation

    .line 37
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 38
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->ctx:Landroid/content/Context;

    .line 39
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->data:Ljava/util/List;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Ljava/util/List;
    .locals 0

    .line 30
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->data:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;)Landroid/content/Context;
    .locals 0

    .line 30
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->ctx:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 226
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 221
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    iget p1, p1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;->type:I

    return p1
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 2

    .line 85
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    .line 86
    iget v1, v0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;->type:I

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    if-eq v1, v0, :cond_0

    goto :goto_1

    .line 136
    :cond_0
    check-cast p1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListChildViewHolder;

    .line 139
    iget-object v0, p1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListChildViewHolder;->child_title:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    iget-object v1, v1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 140
    iget-object v0, p1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListChildViewHolder;->iv_child:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    iget v1, v1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;->imageResID:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 142
    iget-object v0, p1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListChildViewHolder;->child_title:Landroid/widget/TextView;

    new-instance v1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;

    invoke-direct {v1, p0, p2, p1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$2;-><init>(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;ILing/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListChildViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 89
    :cond_1
    check-cast p1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListGroupViewHolder;

    .line 90
    iput-object v0, p1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListGroupViewHolder;->refferalItem:Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;

    .line 91
    iget-object p2, p1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListGroupViewHolder;->header_title:Landroid/widget/TextView;

    iget-object v1, v0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;->text:Ljava/lang/String;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 94
    new-instance p2, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$1;

    invoke-direct {p2, p0, v0, p1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$1;-><init>(Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter;Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListGroupViewHolder;)V

    .line 122
    iget-object v0, v0, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    if-nez v0, :cond_2

    .line 123
    iget-object v0, p1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListGroupViewHolder;->btn_expand_toggle:Landroid/widget/ImageView;

    const v1, 0x7f080193

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 125
    :cond_2
    iget-object v0, p1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListGroupViewHolder;->btn_expand_toggle:Landroid/widget/ImageView;

    const v1, 0x7f080192

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 129
    :goto_0
    iget-object p1, p1, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListGroupViewHolder;->header_title:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_1
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 3

    .line 48
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    const/4 v0, 0x0

    const-string v1, "layout_inflater"

    if-eqz p2, :cond_1

    const/4 v2, 0x1

    if-eq p2, v2, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 63
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const v1, 0x7f0c008f

    .line 64
    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 65
    new-instance p2, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListChildViewHolder;

    invoke-direct {p2, p1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListChildViewHolder;-><init>(Landroid/view/View;)V

    return-object p2

    .line 56
    :cond_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const v1, 0x7f0c0090

    .line 57
    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 58
    new-instance p2, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListGroupViewHolder;

    invoke-direct {p2, p1}, Ling/galgaev/quran/adapters/QuranRightPaneListMiXRecycleAdapter$ListGroupViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method
