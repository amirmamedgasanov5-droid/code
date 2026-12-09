.class public Ling/galgaev/quran/adapters/HadisNaizustListAdapter;
.super Landroid/widget/BaseAdapter;
.source "HadisNaizustListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field ctx:Landroid/content/Context;

.field private hadis:[Ljava/lang/String;

.field hadisParts:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;"
        }
    .end annotation
.end field

.field private mInflater:Landroid/view/LayoutInflater;

.field private final tf:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;Ljava/util/ArrayList;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "[",
            "Ljava/lang/String;",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;)V"
        }
    .end annotation

    .line 29
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 31
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 32
    iput-object p1, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->ctx:Landroid/content/Context;

    .line 33
    iput-object p2, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->hadis:[Ljava/lang/String;

    .line 34
    iput-object p3, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->hadisParts:Ljava/util/ArrayList;

    .line 35
    iget-object p1, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/menu/MenuF_Fonts;->Q_FONT_1:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->tf:Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 47
    iget-object v0, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->hadis:[Ljava/lang/String;

    array-length v0, v0

    div-int/lit8 v0, v0, 0x3

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 53
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1
.end method

.method public getItemId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 5

    if-nez p2, :cond_0

    .line 93
    iget-object p2, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->mInflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0c006a

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 95
    new-instance p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;

    invoke-direct {p3}, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;-><init>()V

    const v0, 0x7f090348

    .line 96
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;->textCounter:Landroid/widget/TextView;

    const v0, 0x7f09033e

    .line 97
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    const v0, 0x7f09034b

    .line 98
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;->HadiZ_Ar:Landroid/widget/TextView;

    .line 99
    iget-object v0, p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;->HadiZ_Ar:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->tf:Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 100
    iget-object v0, p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;->HadiZ_Ar:Landroid/widget/TextView;

    const/high16 v1, 0x41b00000    # 22.0f

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextSize(F)V

    const v0, 0x7f09034c

    .line 102
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;->HadiZ_Ru:Landroid/widget/TextView;

    .line 103
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 105
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;

    :goto_0
    mul-int/lit8 v0, p1, 0x3

    const/4 v1, 0x0

    .line 109
    invoke-virtual {p2, v1}, Landroid/view/View;->setBackgroundColor(I)V

    .line 111
    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->hadisParts:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Counter_Obj;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Counter_Obj;->getCounter()I

    move-result v1

    const-string v2, ""

    if-lez v1, :cond_1

    .line 114
    iget-object v3, p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;->textCounter:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v3, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    goto :goto_1

    .line 116
    :cond_1
    iget-object v1, p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;->textCounter:Landroid/widget/TextView;

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 118
    :goto_1
    iget-object v1, p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;->HadiZ_Ar:Landroid/widget/TextView;

    iget-object v3, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->hadis:[Ljava/lang/String;

    add-int/lit8 v4, v0, 0x1

    aget-object v3, v3, v4

    invoke-static {v3}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 119
    iget-object v1, p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;->HadiZ_Ru:Landroid/widget/TextView;

    iget-object v3, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->hadis:[Ljava/lang/String;

    add-int/lit8 v0, v0, 0x2

    aget-object v0, v3, v0

    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 121
    iget-object v0, p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 v3, p1, 0x1

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    iget-object v0, p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;->textCounter:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->hadisParts:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    .line 127
    iget-object p1, p3, Ling/galgaev/quran/adapters/HadisNaizustListAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    iget-object p3, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->hadisParts:Ljava/util/ArrayList;

    invoke-virtual {p1, p3}, Landroid/widget/TextView;->setTag(Ljava/lang/Object;)V

    return-object p2
.end method

.method public myRefreshAdapter([Ljava/lang/String;)V
    .locals 0

    .line 39
    iput-object p1, p0, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->hadis:[Ljava/lang/String;

    .line 40
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/HadisNaizustListAdapter;->notifyDataSetChanged()V

    return-void
.end method
