.class public Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "QuranSearchAdapteRecyle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private clickedPos:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private colorClicked:I

.field private ctx:Landroid/content/Context;

.field list:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private mBackground:I

.field private final mTypedValue:Landroid/util/TypedValue;

.field private onItemClickListener:Ling/galgaev/quran/intrface/MyAdapterClickListner;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;Ling/galgaev/quran/intrface/MyAdapterClickListner;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;",
            "Ling/galgaev/quran/intrface/MyAdapterClickListner;",
            ")V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 23
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->clickedPos:Ljava/util/Set;

    .line 25
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->mTypedValue:Landroid/util/TypedValue;

    const v0, 0x7f080239

    .line 29
    iput v0, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->colorClicked:I

    .line 33
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->ctx:Landroid/content/Context;

    .line 34
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->list:Ljava/util/ArrayList;

    .line 35
    iput-object p3, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->onItemClickListener:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;)Ling/galgaev/quran/intrface/MyAdapterClickListner;
    .locals 0

    .line 20
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->onItemClickListener:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;)Ljava/util/Set;
    .locals 0

    .line 20
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->clickedPos:Ljava/util/Set;

    return-object p0
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 76
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->list:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 20
    check-cast p1, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->onBindViewHolder(Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;I)V
    .locals 2

    .line 64
    iget-object v0, p1, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;->name:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->list:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->clickedPos:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-interface {v0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_0

    .line 67
    iget-object p1, p1, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;->name:Landroid/widget/TextView;

    iget p2, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->colorClicked:I

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    goto :goto_0

    .line 69
    :cond_0
    iget-object p1, p1, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;->name:Landroid/widget/TextView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setBackgroundResource(I)V

    :goto_0
    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 20
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;
    .locals 2

    .line 52
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c00ea

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 56
    new-instance p2, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;

    invoke-direct {p2, p0, p1}, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle$ViewHolder;-><init>(Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;Landroid/view/View;)V

    return-object p2
.end method

.method public searchNewQuery()V
    .locals 1

    .line 43
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSearchAdapteRecyle;->clickedPos:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->clear()V

    return-void
.end method
