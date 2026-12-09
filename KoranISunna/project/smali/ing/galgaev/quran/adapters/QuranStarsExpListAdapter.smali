.class public Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;
.super Landroid/widget/BaseExpandableListAdapter;
.source "QuranStarsExpListAdapter.java"


# instance fields
.field private context:Landroid/content/Context;

.field private groups:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;)V"
        }
    .end annotation

    .line 31
    invoke-direct {p0}, Landroid/widget/BaseExpandableListAdapter;-><init>()V

    .line 32
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->context:Landroid/content/Context;

    .line 33
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->groups:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public getChild(II)Ljava/lang/Object;
    .locals 1

    .line 43
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->groups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object p1

    .line 44
    invoke-interface {p1, p2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getChildId(II)J
    .locals 0

    int-to-long p1, p2

    return-wide p1
.end method

.method public getChildView(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    .line 56
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Child;

    if-nez p4, :cond_0

    .line 58
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->context:Landroid/content/Context;

    const-string p3, "layout_inflater"

    .line 59
    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const p3, 0x7f0c00ff

    const/4 p4, 0x0

    .line 60
    invoke-virtual {p2, p3, p4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p4

    :cond_0
    const p2, 0x7f090339

    .line 62
    invoke-virtual {p4, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    const p3, 0x7f090360

    .line 63
    invoke-virtual {p4, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    const p5, 0x7f090368

    .line 64
    invoke-virtual {p4, p5}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p5

    check-cast p5, Landroid/widget/TextView;

    .line 66
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->context:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object v0

    const-string v1, "fonts/Quran_1.ttf"

    invoke-static {v0, v1}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    .line 73
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Child;->getAya()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 74
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Child;->getPerevod()Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p2

    invoke-virtual {p3, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 75
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Child;->getTafsir()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {p5, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 76
    new-instance p1, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter$1;

    invoke-direct {p1, p0}, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter$1;-><init>(Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;)V

    invoke-virtual {p5, p1}, Landroid/widget/TextView;->setOnTouchListener(Landroid/view/View$OnTouchListener;)V

    return-object p4
.end method

.method public getChildrenCount(I)I
    .locals 1

    .line 118
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->groups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object p1

    .line 119
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    return p1
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 1

    .line 124
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->groups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getGroupCount()I
    .locals 1

    .line 129
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->groups:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    return v0
.end method

.method public getGroupId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getGroupView(IZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 1

    .line 139
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->getGroup(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Group;

    if-nez p3, :cond_0

    .line 141
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->context:Landroid/content/Context;

    const-string p3, "layout_inflater"

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const p3, 0x7f0c0100

    const/4 p4, 0x0

    .line 142
    invoke-virtual {p2, p3, p4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    :cond_0
    const p2, 0x7f090390

    .line 144
    invoke-virtual {p3, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 145
    iget-object p4, p0, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->context:Landroid/content/Context;

    invoke-virtual {p4}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p4

    sget-object v0, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_13:Ljava/lang/String;

    invoke-static {p4, v0}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p4

    const/4 v0, 0x1

    .line 146
    invoke-virtual {p2, p4, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 151
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Group;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    .line 153
    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p3
.end method

.method public hasStableIds()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public isChildSelectable(II)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public myRefreshAdapter(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;)V"
        }
    .end annotation

    .line 37
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->groups:Ljava/util/ArrayList;

    .line 38
    invoke-virtual {p0}, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->notifyDataSetChanged()V

    return-void
.end method
