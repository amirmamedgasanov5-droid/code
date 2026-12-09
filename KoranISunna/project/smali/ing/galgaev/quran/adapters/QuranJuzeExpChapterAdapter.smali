.class public Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;
.super Landroid/widget/BaseExpandableListAdapter;
.source "QuranJuzeExpChapterAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field private mContext:Landroid/content/Context;

.field private mGroups:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Juze_Group;",
            ">;"
        }
    .end annotation
.end field

.field private tfGroup:Landroid/graphics/Typeface;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Juze_Group;",
            ">;)V"
        }
    .end annotation

    .line 25
    invoke-direct {p0}, Landroid/widget/BaseExpandableListAdapter;-><init>()V

    .line 26
    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;->mContext:Landroid/content/Context;

    .line 27
    iput-object p2, p0, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;->mGroups:Ljava/util/ArrayList;

    .line 28
    iget-object p1, p0, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p1

    sget-object p2, Ling/galgaev/quran/menu/MenuF_Fonts;->RU_FONT_6:Ljava/lang/String;

    invoke-static {p1, p2}, Landroid/graphics/Typeface;->createFromAsset(Landroid/content/res/AssetManager;Ljava/lang/String;)Landroid/graphics/Typeface;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;->tfGroup:Landroid/graphics/Typeface;

    return-void
.end method


# virtual methods
.method public getChild(II)Ljava/lang/Object;
    .locals 1

    .line 49
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;->mGroups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Juze_Group;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Juze_Group;->getSpisokChildov()Ljava/util/ArrayList;

    move-result-object p1

    .line 50
    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getChildId(II)J
    .locals 0

    int-to-long p1, p2

    return-wide p1
.end method

.method public getChildView(IIZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 0

    .line 103
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Juze_Child;

    .line 105
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;->mContext:Landroid/content/Context;

    const-string p3, "layout_inflater"

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    if-nez p4, :cond_0

    const p3, 0x7f0c00c9

    const/4 p4, 0x0

    .line 108
    invoke-virtual {p2, p3, p4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p2

    .line 109
    new-instance p3, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter$ViewHolder;

    invoke-direct {p3, p0, p4}, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter$1;)V

    const p4, 0x7f09034f

    .line 110
    invoke-virtual {p2, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/TextView;

    iput-object p4, p3, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter$ViewHolder;->txtTitle:Landroid/widget/TextView;

    const p4, 0x7f090108

    .line 111
    invoke-virtual {p2, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p4

    check-cast p4, Landroid/widget/ImageView;

    iput-object p4, p3, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    .line 112
    invoke-virtual {p2, p3}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 115
    :cond_0
    invoke-virtual {p4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p2

    move-object p3, p2

    check-cast p3, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter$ViewHolder;

    move-object p2, p4

    .line 123
    :goto_0
    iget-object p4, p3, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter$ViewHolder;->txtTitle:Landroid/widget/TextView;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Juze_Child;->getJuzeName()Ljava/lang/String;

    move-result-object p5

    invoke-virtual {p4, p5}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 124
    iget-object p3, p3, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Juze_Child;->getImage()I

    move-result p1

    invoke-virtual {p3, p1}, Landroid/widget/ImageView;->setImageResource(I)V

    return-object p2
.end method

.method public getChildrenCount(I)I
    .locals 1

    .line 38
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;->mGroups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Juze_Group;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Juze_Group;->getSpisokChildov()Ljava/util/ArrayList;

    move-result-object p1

    .line 39
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    return p1
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 1

    .line 44
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;->mGroups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getGroupCount()I
    .locals 1

    .line 33
    iget-object v0, p0, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;->mGroups:Ljava/util/ArrayList;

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

    if-nez p3, :cond_0

    .line 73
    iget-object p2, p0, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;->mContext:Landroid/content/Context;

    const-string p3, "layout_inflater"

    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const p3, 0x7f0c00ca

    const/4 p4, 0x0

    .line 74
    invoke-virtual {p2, p3, p4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    :cond_0
    const p2, 0x7f090307

    .line 84
    invoke-virtual {p3, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 85
    iget-object p4, p0, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;->tfGroup:Landroid/graphics/Typeface;

    const/4 v0, 0x1

    invoke-virtual {p2, p4, v0}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;I)V

    .line 87
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    add-int/2addr p1, v0

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ""

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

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
