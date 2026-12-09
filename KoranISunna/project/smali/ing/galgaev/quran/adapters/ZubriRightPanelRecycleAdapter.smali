.class public Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "ZubriRightPanelRecycleAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;,
        Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListChildViewHolder;,
        Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListGroupViewHolder;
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
            "Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;",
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
            "Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;",
            ">;)V"
        }
    .end annotation

    .line 44
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 45
    iput-object p1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->ctx:Landroid/content/Context;

    .line 46
    iput-object p2, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->data:Ljava/util/List;

    const-string p2, "pref_Quran_Zubri"

    const/4 v0, 0x0

    .line 47
    invoke-virtual {p1, p2, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->sPref:Landroid/content/SharedPreferences;

    .line 48
    new-instance v0, Ling/galgaev/quran/common/ThemeFontsConfig;

    invoke-direct {v0, p1, p2}, Ling/galgaev/quran/common/ThemeFontsConfig;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->fonts_thems:Ling/galgaev/quran/common/ThemeFontsConfig;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Ljava/util/List;
    .locals 0

    .line 34
    iget-object p0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->data:Ljava/util/List;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/SharedPreferences;
    .locals 0

    .line 34
    iget-object p0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->sPref:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;)Landroid/content/Context;
    .locals 0

    .line 34
    iget-object p0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->ctx:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 265
    iget-object v0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method public getItemViewType(I)I
    .locals 1

    .line 260
    iget-object v0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    iget p1, p1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->type:I

    return p1
.end method

.method public onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 2

    .line 95
    iget-object v0, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    .line 96
    iget v1, v0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->type:I

    if-eqz v1, :cond_1

    const/4 v0, 0x1

    if-eq v1, v0, :cond_0

    goto :goto_1

    .line 146
    :cond_0
    check-cast p1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListChildViewHolder;

    .line 149
    iget-object v0, p1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListChildViewHolder;->child_title:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    iget-object v1, v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 150
    iget-object v0, p1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListChildViewHolder;->iv_child:Landroid/widget/ImageView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;->data:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    iget v1, v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->imageResID:I

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 152
    iget-object v0, p1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListChildViewHolder;->child_title:Landroid/widget/TextView;

    new-instance v1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;

    invoke-direct {v1, p0, p2, p1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$2;-><init>(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;ILing/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListChildViewHolder;)V

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_1

    .line 99
    :cond_1
    check-cast p1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListGroupViewHolder;

    .line 100
    iput-object v0, p1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListGroupViewHolder;->refferalItem:Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;

    .line 101
    iget-object p2, p1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListGroupViewHolder;->header_title:Landroid/widget/TextView;

    iget-object v1, v0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->text:Ljava/lang/String;

    invoke-virtual {p2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 104
    new-instance p2, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$1;

    invoke-direct {p2, p0, v0, p1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$1;-><init>(Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter;Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListGroupViewHolder;)V

    .line 132
    iget-object v0, v0, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$Item;->invisibleChildren:Ljava/util/List;

    if-nez v0, :cond_2

    .line 133
    iget-object v0, p1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListGroupViewHolder;->btn_expand_toggle:Landroid/widget/ImageView;

    const v1, 0x7f080193

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    goto :goto_0

    .line 135
    :cond_2
    iget-object v0, p1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListGroupViewHolder;->btn_expand_toggle:Landroid/widget/ImageView;

    const v1, 0x7f080192

    invoke-virtual {v0, v1}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 139
    :goto_0
    iget-object p1, p1, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListGroupViewHolder;->header_title:Landroid/widget/TextView;

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_1
    return-void
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 3

    .line 58
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    const/4 v0, 0x0

    const-string v1, "layout_inflater"

    if-eqz p2, :cond_1

    const/4 v2, 0x1

    if-eq p2, v2, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 73
    :cond_0
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const v1, 0x7f0c008f

    .line 74
    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 75
    new-instance p2, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListChildViewHolder;

    invoke-direct {p2, p1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListChildViewHolder;-><init>(Landroid/view/View;)V

    return-object p2

    .line 66
    :cond_1
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-virtual {p2, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const v1, 0x7f0c0090

    .line 67
    invoke-virtual {p2, v1, p1, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 68
    new-instance p2, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListGroupViewHolder;

    invoke-direct {p2, p1}, Ling/galgaev/quran/adapters/ZubriRightPanelRecycleAdapter$ListGroupViewHolder;-><init>(Landroid/view/View;)V

    return-object p2
.end method
