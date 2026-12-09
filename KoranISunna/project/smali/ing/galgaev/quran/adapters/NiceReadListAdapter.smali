.class public Ling/galgaev/quran/adapters/NiceReadListAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "NiceReadListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

.field ctx:Landroid/content/Context;

.field private glavi:[Ljava/lang/String;

.field private final mTypedValue:Landroid/util/TypedValue;

.field tf:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;Ling/galgaev/quran/intrface/MyAdapterClickListner;)V
    .locals 1

    .line 31
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 28
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter;->mTypedValue:Landroid/util/TypedValue;

    .line 32
    iput-object p1, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter;->ctx:Landroid/content/Context;

    .line 35
    iput-object p2, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter;->glavi:[Ljava/lang/String;

    .line 36
    iput-object p3, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter;->clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    .line 39
    iget-object p1, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_6:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter;->tf:Landroid/graphics/Typeface;

    return-void
.end method

.method private getTitleName(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    const-string v0, "%"

    .line 67
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 72
    iget-object v0, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter;->glavi:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 21
    check-cast p1, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/NiceReadListAdapter;->onBindViewHolder(Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;I)V
    .locals 2

    .line 62
    iget-object v0, p1, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/NiceReadListAdapter;->glavi:[Ljava/lang/String;

    aget-object v1, v1, p2

    invoke-direct {p0, v1}, Ling/galgaev/quran/adapters/NiceReadListAdapter;->getTitleName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 63
    iget-object p1, p1, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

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
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/NiceReadListAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;
    .locals 2

    .line 50
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c00cd

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 54
    new-instance p2, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;

    invoke-direct {p2, p0, p1}, Ling/galgaev/quran/adapters/NiceReadListAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/NiceReadListAdapter;Landroid/view/View;)V

    return-object p2
.end method
