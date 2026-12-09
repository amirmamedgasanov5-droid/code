.class public Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "QuranSelecTextAdapteRecyle.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field private ctx:Landroid/content/Context;

.field private final findInTextSet:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field iFrag:Ling/galgaev/quran/intrface/DownloadTextInterface;

.field private mBackground:I

.field private final mTypedValue:Landroid/util/TypedValue;

.field public textsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/SelectableQTEXT_Obj;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ling/galgaev/quran/intrface/DownloadTextInterface;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ling/galgaev/quran/intrface/DownloadTextInterface;",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/SelectableQTEXT_Obj;",
            ">;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 29
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->mTypedValue:Landroid/util/TypedValue;

    .line 35
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->ctx:Landroid/content/Context;

    .line 36
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->iFrag:Ling/galgaev/quran/intrface/DownloadTextInterface;

    .line 37
    iput-object p3, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->textsList:Ljava/util/ArrayList;

    .line 39
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->ctx:Landroid/content/Context;

    invoke-static {p1}, Ling/galgaev/quran/find/QSearchAll;->prefLoadFindInText(Landroid/content/Context;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->findInTextSet:Ljava/util/Set;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;)Ljava/util/Set;
    .locals 0

    .line 23
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->findInTextSet:Ljava/util/Set;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;)Landroid/content/Context;
    .locals 0

    .line 23
    iget-object p0, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->ctx:Landroid/content/Context;

    return-object p0
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 90
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->textsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 23
    check-cast p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->onBindViewHolder(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;I)V
    .locals 5

    .line 68
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->textsList:Ljava/util/ArrayList;

    invoke-virtual {v0, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;

    .line 70
    invoke-virtual {p2}, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->getByKey(Ljava/lang/String;)Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;

    move-result-object v0

    .line 74
    invoke-virtual {p2}, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->isDBready()Z

    move-result v1

    .line 75
    iget-object v2, p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->name:Landroid/widget/TextView;

    iget-object v3, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->ctx:Landroid/content/Context;

    invoke-virtual {v3}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget v4, v0, Ling/galgaev/quran/dialog/DialogMushaf$Mushaf;->tit_id:I

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 77
    iget-object v2, p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->cb:Landroid/widget/CheckBox;

    const/4 v3, 0x0

    if-eqz v1, :cond_0

    const/4 v4, 0x0

    goto :goto_0

    :cond_0
    const/4 v4, 0x4

    :goto_0
    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setVisibility(I)V

    .line 78
    iget-object v2, p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->cb:Landroid/widget/CheckBox;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->isSelected()Z

    move-result v4

    invoke-virtual {v2, v4}, Landroid/widget/CheckBox;->setChecked(Z)V

    .line 79
    iget-object v2, p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->cb:Landroid/widget/CheckBox;

    invoke-virtual {v2, v0}, Landroid/widget/CheckBox;->setTag(Ljava/lang/Object;)V

    .line 81
    invoke-virtual {p2}, Ling/galgaev/quran/objects/SelectableQTEXT_Obj;->getName()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ling/galgaev/quran/dialog/DialogMushaf;->isLocalTextData(Ljava/lang/String;)Z

    move-result p2

    xor-int/lit8 p2, p2, 0x1

    and-int/2addr p2, v1

    .line 82
    iget-object v2, p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->ivDelete:Landroid/widget/ImageView;

    const/16 v4, 0x8

    if-eqz p2, :cond_1

    const/4 p2, 0x0

    goto :goto_1

    :cond_1
    const/16 p2, 0x8

    :goto_1
    invoke-virtual {v2, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 83
    iget-object p2, p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->ivLoad:Landroid/widget/ImageView;

    if-eqz v1, :cond_2

    const/16 v3, 0x8

    :cond_2
    invoke-virtual {p2, v3}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 84
    iget-object p1, p1, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;->ivLoad:Landroid/widget/ImageView;

    invoke-virtual {p1, v0}, Landroid/widget/ImageView;->setTag(Ljava/lang/Object;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 23
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;
    .locals 2

    .line 55
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c00c4

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 57
    iget p2, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->mBackground:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 59
    new-instance p2, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;

    invoke-direct {p2, p0, p1}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle$ViewHolder;-><init>(Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;Landroid/view/View;)V

    return-object p2
.end method

.method public setNewData(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/SelectableQTEXT_Obj;",
            ">;)V"
        }
    .end annotation

    .line 46
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->textsList:Ljava/util/ArrayList;

    .line 47
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QuranSelecTextAdapteRecyle;->notifyDataSetChanged()V

    return-void
.end method
