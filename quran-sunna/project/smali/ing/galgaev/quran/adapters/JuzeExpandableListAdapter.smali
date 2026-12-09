.class public Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;
.super Landroid/widget/BaseExpandableListAdapter;
.source "JuzeExpandableListAdapter.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ling/galgaev/quran/adapters/JuzeExpandableListAdapter$ViewHolder;
    }
.end annotation


# instance fields
.field RubNames:[Ljava/lang/String;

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

.field rKoran:Ling/galgaev/quran/common/KoranResInst;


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

    .line 27
    invoke-direct {p0}, Landroid/widget/BaseExpandableListAdapter;-><init>()V

    .line 28
    iput-object p1, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->mContext:Landroid/content/Context;

    .line 29
    iput-object p2, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->mGroups:Ljava/util/ArrayList;

    .line 31
    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->rKoran:Ling/galgaev/quran/common/KoranResInst;

    .line 33
    iget-object p1, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->mContext:Landroid/content/Context;

    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f030001

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->RubNames:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getChild(II)Ljava/lang/Object;
    .locals 1

    .line 55
    iget-object v0, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->mGroups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Juze_Group;

    .line 56
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Juze_Group;->getSpisokChildov()Ljava/util/ArrayList;

    move-result-object p1

    .line 57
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
    .locals 2

    .line 110
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ling/galgaev/quran/objects/Juze_Child;

    .line 112
    iget-object p5, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->mContext:Landroid/content/Context;

    const-string v0, "layout_inflater"

    .line 113
    invoke-virtual {p5, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Landroid/view/LayoutInflater;

    if-nez p4, :cond_0

    const p4, 0x7f0c0072

    const/4 v0, 0x0

    .line 116
    invoke-virtual {p5, p4, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p4

    .line 117
    new-instance p5, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter$ViewHolder;

    invoke-direct {p5, p0, v0}, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter$ViewHolder;-><init>(Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;Ling/galgaev/quran/adapters/JuzeExpandableListAdapter$1;)V

    const v0, 0x7f09034f

    .line 118
    invoke-virtual {p4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p5, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter$ViewHolder;->txtTitle:Landroid/widget/TextView;

    const v0, 0x7f090350

    .line 120
    invoke-virtual {p4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p5, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter$ViewHolder;->txtName:Landroid/widget/TextView;

    const v0, 0x7f090108

    .line 123
    invoke-virtual {p4, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/ImageView;

    iput-object v0, p5, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    .line 124
    invoke-virtual {p4, p5}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    goto :goto_0

    .line 126
    :cond_0
    invoke-virtual {p4}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object p5

    check-cast p5, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter$ViewHolder;

    .line 136
    :goto_0
    iget-object v0, p5, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter$ViewHolder;->txtTitle:Landroid/widget/TextView;

    invoke-virtual {p3}, Ling/galgaev/quran/objects/Juze_Child;->getJuzeName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    iget-object v0, p5, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter$ViewHolder;->imageView:Landroid/widget/ImageView;

    invoke-virtual {p3}, Ling/galgaev/quran/objects/Juze_Child;->getImage()I

    move-result p3

    invoke-virtual {v0, p3}, Landroid/widget/ImageView;->setImageResource(I)V

    .line 140
    iget-object p3, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->RubNames:[Ljava/lang/String;

    mul-int/lit8 p1, p1, 0xa

    add-int/2addr p1, p2

    aget-object p1, p3, p1

    .line 142
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const/4 p3, 0x1

    if-ge p2, p3, :cond_1

    .line 144
    iget-object p1, p5, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter$ViewHolder;->txtName:Landroid/widget/TextView;

    const/16 p2, 0x8

    invoke-virtual {p1, p2}, Landroid/widget/TextView;->setVisibility(I)V

    goto :goto_1

    .line 146
    :cond_1
    iget-object p2, p5, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter$ViewHolder;->txtName:Landroid/widget/TextView;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Landroid/widget/TextView;->setVisibility(I)V

    const-string p2, ","

    .line 150
    invoke-virtual {p1, p2}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result p2

    .line 153
    invoke-virtual {p1, v0, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    add-int/2addr p2, p3

    .line 155
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    .line 154
    invoke-virtual {p1, p2, v1}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    .line 157
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<font color=\"#1e7800\"><b>"

    invoke-virtual {p2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->mContext:Landroid/content/Context;

    .line 158
    invoke-static {v1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v1

    sub-int/2addr v0, p3

    aget-object p3, v1, v0

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "</b></font> - <font color=\"#d2691e\">"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object p3, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->mContext:Landroid/content/Context;

    .line 160
    invoke-static {p3}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p3

    invoke-virtual {p3}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object p3

    aget-object p3, p3, v0

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p3, "</font> : \u0430\u044f\u0442 <font color=\"#007564\"><b><i>"

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "</i></b></font>"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 165
    iget-object p2, p5, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter$ViewHolder;->txtName:Landroid/widget/TextView;

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {p2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_1
    return-object p4
.end method

.method public getChildrenCount(I)I
    .locals 1

    .line 43
    iget-object v0, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->mGroups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Juze_Group;

    .line 44
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Juze_Group;->getSpisokChildov()Ljava/util/ArrayList;

    move-result-object p1

    .line 45
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    return p1
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 1

    .line 50
    iget-object v0, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->mGroups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getGroupCount()I
    .locals 1

    .line 38
    iget-object v0, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->mGroups:Ljava/util/ArrayList;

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

    .line 80
    iget-object p2, p0, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;->mContext:Landroid/content/Context;

    const-string p3, "layout_inflater"

    .line 81
    invoke-virtual {p2, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Landroid/view/LayoutInflater;

    const p3, 0x7f0c0073

    const/4 p4, 0x0

    .line 82
    invoke-virtual {p2, p3, p4}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    :cond_0
    const p2, 0x7f090307

    .line 92
    invoke-virtual {p3, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 93
    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0414\u0436\u0443\u0437 "

    invoke-virtual {p4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p4, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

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
