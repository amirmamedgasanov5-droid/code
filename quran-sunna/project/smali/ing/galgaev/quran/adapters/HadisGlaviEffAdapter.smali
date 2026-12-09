.class public Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "HadisGlaviEffAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field ctx:Landroid/content/Context;

.field private glavi:[Ljava/lang/String;

.field private mBackground:I

.field private final mTypedValue:Landroid/util/TypedValue;

.field tf:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 2

    .line 27
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 23
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->mTypedValue:Landroid/util/TypedValue;

    .line 29
    iput-object p1, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->ctx:Landroid/content/Context;

    .line 30
    iput-object p2, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->glavi:[Ljava/lang/String;

    .line 32
    iget-object p2, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p2}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p2

    sget-object v0, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_6:Ljava/lang/String;

    invoke-static {p2, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->tf:Landroid/graphics/Typeface;

    .line 34
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    iget-object p2, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->mTypedValue:Landroid/util/TypedValue;

    const v0, 0x7f04017d

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p2, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 35
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->mTypedValue:Landroid/util/TypedValue;

    iget p1, p1, Landroid/util/TypedValue;->resourceId:I

    iput p1, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->mBackground:I

    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 61
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->glavi:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 20
    check-cast p1, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->onBindViewHolder(Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;I)V
    .locals 2

    .line 55
    iget-object v0, p1, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->glavi:[Ljava/lang/String;

    aget-object v1, v1, p2

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 56
    iget-object p1, p1, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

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

    .line 20
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;
    .locals 2

    .line 43
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c0068

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 45
    iget p2, p0, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;->mBackground:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 47
    new-instance p2, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;

    invoke-direct {p2, p0, p1}, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;Landroid/view/View;)V

    return-object p2
.end method
