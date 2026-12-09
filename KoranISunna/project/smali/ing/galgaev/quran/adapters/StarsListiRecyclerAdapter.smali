.class public Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "StarsListiRecyclerAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

.field ctx:Landroid/content/Context;

.field private glavi:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Type;",
            ">;"
        }
    .end annotation
.end field

.field tf:Landroid/graphics/Typeface;

.field tfNum:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;Ling/galgaev/quran/intrface/MyAdapterClickListner;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Type;",
            ">;",
            "Ling/galgaev/quran/intrface/MyAdapterClickListner;",
            ")V"
        }
    .end annotation

    .line 35
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 37
    iput-object p1, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->ctx:Landroid/content/Context;

    .line 38
    iput-object p2, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->glavi:Ljava/util/ArrayList;

    .line 39
    iput-object p3, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    .line 40
    iget-object p1, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_7:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->tfNum:Landroid/graphics/Typeface;

    .line 41
    iget-object p1, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_6:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->tf:Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 78
    iget-object v0, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->glavi:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public myRefreshAdapter(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Type;",
            ">;)V"
        }
    .end annotation

    .line 49
    iput-object p1, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->glavi:Ljava/util/ArrayList;

    .line 50
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 21
    check-cast p1, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->onBindViewHolder(Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;I)V
    .locals 2

    .line 71
    iget-object v0, p1, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->glavi:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Stars_Type;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Stars_Type;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 72
    iget-object p1, p1, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p2, ""

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 21
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;
    .locals 2

    .line 59
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c002e

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 63
    new-instance p2, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;

    invoke-direct {p2, p0, p1}, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;Landroid/view/View;)V

    return-object p2
.end method
