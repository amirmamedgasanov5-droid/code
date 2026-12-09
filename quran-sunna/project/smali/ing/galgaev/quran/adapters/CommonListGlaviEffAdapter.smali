.class public Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter;
.super Landroid/widget/BaseAdapter;
.source "CommonListGlaviEffAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field ctx:Landroid/content/Context;

.field private glavi:[Ljava/lang/String;

.field private mInflater:Landroid/view/LayoutInflater;


# direct methods
.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 1

    .line 21
    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    .line 23
    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter;->mInflater:Landroid/view/LayoutInflater;

    .line 24
    iput-object p1, p0, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter;->ctx:Landroid/content/Context;

    .line 25
    iput-object p2, p0, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter;->glavi:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getCount()I
    .locals 1

    .line 36
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter;->glavi:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public getItem(I)Ljava/lang/Object;
    .locals 0

    .line 42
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
    .locals 2

    if-nez p2, :cond_0

    .line 82
    iget-object p2, p0, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter;->mInflater:Landroid/view/LayoutInflater;

    const p3, 0x7f0c002e

    const/4 v0, 0x0

    invoke-virtual {p2, p3, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 84
    new-instance p3, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter$ViewHolder;

    invoke-direct {p3}, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter$ViewHolder;-><init>()V

    const v0, 0x7f09033e

    .line 87
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    .line 89
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_7:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    .line 90
    iget-object v1, p3, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    const v0, 0x7f090342

    .line 93
    invoke-virtual {p2, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p3, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    .line 95
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    sget-object v1, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_14:Ljava/lang/String;

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    .line 96
    iget-object v1, p3, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 98
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 103
    :cond_0
    invoke-virtual {p2}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter$ViewHolder;

    .line 109
    :goto_0
    iget-object v0, p3, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter$ViewHolder;->textChapShort:Landroid/widget/TextView;

    iget-object v1, p0, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter;->glavi:[Ljava/lang/String;

    aget-object v1, v1, p1

    .line 110
    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 111
    iget-object p3, p3, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter$ViewHolder;->textNumber:Landroid/widget/TextView;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

.method public myRefreshAdapter([Ljava/lang/String;)V
    .locals 0

    .line 30
    iput-object p1, p0, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter;->glavi:[Ljava/lang/String;

    .line 31
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/CommonListGlaviEffAdapter;->notifyDataSetChanged()V

    return-void
.end method
