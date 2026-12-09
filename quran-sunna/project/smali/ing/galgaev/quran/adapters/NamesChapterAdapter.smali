.class public Ling/galgaev/quran/adapters/NamesChapterAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "NamesChapterAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field allItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Chapter_item;",
            ">;"
        }
    .end annotation
.end field

.field ctx:Landroid/content/Context;

.field fontAR:Landroid/graphics/Typeface;

.field fontNUM:Landroid/graphics/Typeface;

.field fontRU:Landroid/graphics/Typeface;

.field fontTRANS:Landroid/graphics/Typeface;

.field private mBackground:I

.field private final mTypedValue:Landroid/util/TypedValue;

.field private onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

.field pageCorector:[I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/List;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Chapter_item;",
            ">;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 26
    new-instance v0, Landroid/util/TypedValue;

    invoke-direct {v0}, Landroid/util/TypedValue;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->mTypedValue:Landroid/util/TypedValue;

    .line 132
    new-instance v0, Ling/galgaev/quran/adapters/NamesChapterAdapter$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/adapters/NamesChapterAdapter$1;-><init>(Ling/galgaev/quran/adapters/NamesChapterAdapter;)V

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    .line 34
    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->ctx:Landroid/content/Context;

    .line 35
    iput-object p2, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->allItems:Ljava/util/List;

    .line 36
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/NamesChapterAdapter;->getResourceForChapter()V

    .line 39
    invoke-virtual {p1}, Landroid/content/Context;->getTheme()Landroid/content/res/Resources$Theme;

    move-result-object p1

    iget-object p2, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->mTypedValue:Landroid/util/TypedValue;

    const v0, 0x7f04017d

    const/4 v1, 0x1

    invoke-virtual {p1, v0, p2, v1}, Landroid/content/res/Resources$Theme;->resolveAttribute(ILandroid/util/TypedValue;Z)Z

    .line 40
    iget-object p1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->mTypedValue:Landroid/util/TypedValue;

    iget p1, p1, Landroid/util/TypedValue;->resourceId:I

    iput p1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->mBackground:I

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/adapters/NamesChapterAdapter;)Landroid/media/MediaPlayer$OnCompletionListener;
    .locals 0

    .line 24
    iget-object p0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    return-object p0
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 72
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->allItems:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    return v0
.end method

.method getResourceForChapter()V
    .locals 2

    .line 144
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f03392f

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->pageCorector:[I

    .line 146
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->fontAR:Landroid/graphics/Typeface;

    .line 147
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_3:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->fontNUM:Landroid/graphics/Typeface;

    .line 148
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_6:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->fontTRANS:Landroid/graphics/Typeface;

    .line 149
    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_15:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->fontRU:Landroid/graphics/Typeface;

    return-void
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 24
    check-cast p1, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/NamesChapterAdapter;->onBindViewHolder(Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;I)V
    .locals 3

    .line 64
    iget-object v0, p1, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->tvNum:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v2, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->allItems:Ljava/util/List;

    invoke-interface {v2, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/objects/Chapter_item;

    invoke-virtual {v2}, Ling/galgaev/quran/objects/Chapter_item;->getPos_num()I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 65
    iget-object v0, p1, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->tvRu:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->allItems:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Chapter_item;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Chapter_item;->getName_RU()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 66
    iget-object v0, p1, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->tvArabic:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->allItems:Ljava/util/List;

    invoke-interface {v1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Chapter_item;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Chapter_item;->getName_AR()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 67
    iget-object p1, p1, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;->tvTrans:Landroid/widget/TextView;

    iget-object v0, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->allItems:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/objects/Chapter_item;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/Chapter_item;->getName_Trans()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 24
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/NamesChapterAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;
    .locals 2

    .line 53
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c0098

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 54
    iget p2, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->mBackground:I

    invoke-virtual {p1, p2}, Landroid/view/View;->setBackgroundResource(I)V

    .line 56
    new-instance p2, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;

    invoke-direct {p2, p0, p1}, Ling/galgaev/quran/adapters/NamesChapterAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/NamesChapterAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public setChapList(Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Chapter_item;",
            ">;)V"
        }
    .end annotation

    .line 44
    iput-object p1, p0, Ling/galgaev/quran/adapters/NamesChapterAdapter;->allItems:Ljava/util/List;

    .line 45
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/NamesChapterAdapter;->notifyDataSetChanged()V

    return-void
.end method
