.class public Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "MainLeftPanelRecycleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;,
        Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;,
        Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListGroupViewHolder;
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
            "Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;",
            ">;"
        }
    .end annotation
.end field

.field fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

.field private final sPref:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;",
            ">;)V"
        }
    .end annotation

    .line 36
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 37
    iput-object p1, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;->ctx:Landroid/content/Context;

    .line 38
    iput-object p2, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;->data:Ljava/util/List;

    const-string p2, "pref_Quran_Zubri"

    const/4 v0, 0x0

    .line 39
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 40
    new-instance v0, Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-direct {v0, p1, p2}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;)Ljava/util/List;
    .locals 0

    .line 26
    iget-object p0, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;->data:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;)Landroid/content/Context;
    .locals 0

    .line 26
    iget-object p0, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;->ctx:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 185
    iget-object v0, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 180
    iget-object v0, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    iget p1, p1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->type:I

    return p1
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 2

    .line 87
    iget-object v0, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    .line 88
    iget v1, v0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->type:I

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    if-eq v1, v0, :cond_0

    goto :goto_1

    .line 138
    :cond_0
    check-cast p1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;

    .line 141
    iget-object v0, p1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;->child_title:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    iget-object v1, v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 144
    iget-object v0, p1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;->child_title:Landroid/widget/TextView;

    new-instance v1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$2;

    invoke-direct {v1, p0, p2, p1}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$2;-><init>(Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;ILing/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 91
    :cond_1
    check-cast p1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListGroupViewHolder;

    .line 92
    iput-object v0, p1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListGroupViewHolder;->refferalItem:Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;

    .line 93
    iget-object p2, p1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListGroupViewHolder;->header_title:Landroid/widget/TextView;

    iget-object v1, v0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->text:Ljava/lang/String;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 96
    new-instance p2, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$1;

    invoke-direct {p2, p0, v0, p1}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$1;-><init>(Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter;Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListGroupViewHolder;)V

    .line 124
    iget-object v0, v0, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    if-nez v0, :cond_2

    .line 125
    iget-object v0, p1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListGroupViewHolder;->btn_expand_toggle:Landroid/widget/ImageView;

    const v1, 0x7f080193

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 127
    :cond_2
    iget-object v0, p1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListGroupViewHolder;->btn_expand_toggle:Landroid/widget/ImageView;

    const v1, 0x7f080192

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 131
    :goto_0
    iget-object p1, p1, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListGroupViewHolder;->header_title:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_1
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 3

    .line 50
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    const/4 v0, 0x0

    const-string v1, "layout_inflater"

    if-eqz p2, :cond_1

    const/4 v2, 0x1

    if-eq p2, v2, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 65
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const v1, 0x7f0c0091

    .line 66
    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 67
    new-instance p2, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;

    invoke-direct {p2, p1}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListChildViewHolder;-><init>(Landroid/view/View;)V

    return-object p2

    .line 58
    :cond_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const v1, 0x7f0c0092

    .line 59
    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 60
    new-instance p2, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListGroupViewHolder;

    invoke-direct {p2, p1}, Ling/galgaev/quran/adapters/MainLeftPanelRecycleAdapter$ListGroupViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method
