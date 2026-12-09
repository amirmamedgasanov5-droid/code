.class public Ling/galgaev/quran/adapters/QuranChapterAdapter;
.super Landroidx/recyclerview/widget/RecyclerView$Adapter;
.source "QuranChapterAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroidx/recyclerview/widget/RecyclerView$Adapter<",
        "Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;",
        ">;"
    }
.end annotation


# instance fields
.field clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

.field ctx:Landroid/content/Context;

.field final options:Landroid/graphics/BitmapFactory$Options;

.field private final snameThemeBuf:[I

.field sortingSuraPos:Ling/galgaev/quran/objects/QuranSort_Objs;

.field tfRU:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ling/galgaev/quran/objects/QuranSort_Objs;Ling/galgaev/quran/intrface/MyAdapterClickListner;)V
    .locals 1

    .line 43
    invoke-direct {p0}, Landroidx/recyclerview/widget/RecyclerView$Adapter;-><init>()V

    .line 30
    new-instance v0, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v0}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->options:Landroid/graphics/BitmapFactory$Options;

    .line 45
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->ctx:Landroid/content/Context;

    .line 47
    iput-object p3, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->clickPeredast:Ling/galgaev/quran/intrface/MyAdapterClickListner;

    .line 51
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->sortingSuraPos:Ling/galgaev/quran/objects/QuranSort_Objs;

    .line 53
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->options:Landroid/graphics/BitmapFactory$Options;

    sget-object p2, Landroid/graphics/Bitmap$Config;->ALPHA_8:Landroid/graphics/Bitmap$Config;

    iput-object p2, p1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    .line 54
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_13:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->tfRU:Landroid/graphics/Typeface;

    .line 55
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->ctx:Landroid/content/Context;

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    const/4 p2, 0x2

    const-string p3, "theme_ver"

    .line 56
    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    if-ne p1, p2, :cond_0

    .line 59
    sget-object p1, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->SNAME_WHITE_ADR:[I

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->snameThemeBuf:[I

    goto :goto_0

    .line 61
    :cond_0
    sget-object p1, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->SNAME_BLACK_ADR:[I

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->snameThemeBuf:[I

    :goto_0
    return-void
.end method


# virtual methods
.method public getItemCount()I
    .locals 1

    .line 122
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->sortingSuraPos:Ling/galgaev/quran/objects/QuranSort_Objs;

    if-eqz v0, :cond_0

    .line 124
    invoke-virtual {v0}, Ling/galgaev/quran/objects/QuranSort_Objs;->getCount()I

    move-result v0

    goto :goto_0

    :cond_0
    const/16 v0, 0x72

    :goto_0
    return v0
.end method

.method public bridge synthetic onBindViewHolder(Landroidx/recyclerview/widget/RecyclerView$ViewHolder;I)V
    .locals 0

    .line 25
    check-cast p1, Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;

    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranChapterAdapter;->onBindViewHolder(Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;I)V

    return-void
.end method

.method public onBindViewHolder(Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;I)V
    .locals 3

    .line 94
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->sortingSuraPos:Ling/galgaev/quran/objects/QuranSort_Objs;

    if-eqz v0, :cond_1

    .line 96
    invoke-virtual {v0}, Ling/galgaev/quran/objects/QuranSort_Objs;->isPlaceALL()Z

    move-result v0

    if-nez v0, :cond_0

    .line 98
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->sortingSuraPos:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {v0, p2}, Ling/galgaev/quran/objects/QuranSort_Objs;->getPlacePos(I)I

    move-result p2

    .line 102
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->sortingSuraPos:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/QuranSort_Objs;->isSortChrono()Z

    move-result v0

    if-eqz v0, :cond_1

    .line 103
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->sortingSuraPos:Ling/galgaev/quran/objects/QuranSort_Objs;

    invoke-virtual {v0, p2}, Ling/galgaev/quran/objects/QuranSort_Objs;->getPoryadokPos(I)I

    move-result p2

    .line 106
    :cond_1
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;->access$000(Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->ctx:Landroid/content/Context;

    invoke-static {v1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 107
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;->access$100(Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->ctx:Landroid/content/Context;

    invoke-static {v1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v1

    aget-object v1, v1, p2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 108
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;->access$200(Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;)Landroid/widget/TextView;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v2, p2, 0x1

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ""

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->snameThemeBuf:[I

    aget p2, v1, p2

    iget-object v1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->options:Landroid/graphics/BitmapFactory$Options;

    invoke-static {v0, p2, v1}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object p2

    .line 112
    invoke-static {p1}, Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;->access$300(Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;)Landroid/widget/ImageView;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/widget/ImageView;->setImageBitmap(Landroid/graphics/Bitmap;)V

    return-void
.end method

.method public bridge synthetic onCreateViewHolder(Landroid/view/ViewGroup;I)Landroidx/recyclerview/widget/RecyclerView$ViewHolder;
    .locals 0

    .line 25
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranChapterAdapter;->onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;

    move-result-object p1

    return-object p1
.end method

.method public onCreateViewHolder(Landroid/view/ViewGroup;I)Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;
    .locals 2

    .line 80
    invoke-virtual {p1}, Landroid/view/ViewGroup;->getContext()Landroid/content/Context;

    move-result-object p2

    invoke-static {p2}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p2

    const v0, 0x7f0c00ba

    const/4 v1, 0x0

    .line 81
    invoke-virtual {p2, v0, p1, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 84
    new-instance p2, Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;

    invoke-direct {p2, p0, p1}, Ling/galgaev/quran/adapters/QuranChapterAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/QuranChapterAdapter;Landroid/view/View;)V

    return-object p2
.end method

.method public setNewSorting(Ling/galgaev/quran/objects/QuranSort_Objs;)V
    .locals 0

    .line 67
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranChapterAdapter;->sortingSuraPos:Ling/galgaev/quran/objects/QuranSort_Objs;

    .line 69
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QuranChapterAdapter;->notifyDataSetChanged()V

    return-void
.end method
