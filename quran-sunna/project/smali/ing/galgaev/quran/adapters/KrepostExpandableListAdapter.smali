.class public Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;
.super Landroid/widget/BaseExpandableListAdapter;
.source "KrepostExpandableListAdapter.java"


# static fields
.field private static final EMPTY_STATE_SET:[I

.field private static final GROUP_EXPANDED_STATE_SET:[I

.field private static final GROUP_STATE_SETS:[[I


# instance fields
.field private ctx:Landroid/content/Context;

.field private glavi:[Ljava/lang/String;

.field private groupname:[Ljava/lang/String;

.field private mGroups:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x0

    new-array v1, v0, [I

    .line 18
    sput-object v1, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->EMPTY_STATE_SET:[I

    const/4 v1, 0x1

    new-array v2, v1, [I

    const v3, 0x10100a8

    aput v3, v2, v0

    .line 19
    sput-object v2, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->GROUP_EXPANDED_STATE_SET:[I

    const/4 v2, 0x2

    new-array v2, v2, [[I

    .line 20
    sget-object v3, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->EMPTY_STATE_SET:[I

    aput-object v3, v2, v0

    sget-object v0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->GROUP_EXPANDED_STATE_SET:[I

    aput-object v0, v2, v1

    sput-object v2, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->GROUP_STATE_SETS:[[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ljava/util/ArrayList;[Ljava/lang/String;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/ArrayList<",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Integer;",
            ">;>;[",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    .line 28
    invoke-direct {p0}, Landroid/widget/BaseExpandableListAdapter;-><init>()V

    .line 29
    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->ctx:Landroid/content/Context;

    .line 30
    iput-object p2, p0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->mGroups:Ljava/util/ArrayList;

    .line 31
    iput-object p3, p0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->groupname:[Ljava/lang/String;

    .line 33
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const p2, 0x7f0335f8

    invoke-virtual {p1, p2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->glavi:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getChild(II)Ljava/lang/Object;
    .locals 1

    .line 53
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->mGroups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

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

    if-nez p4, :cond_0

    .line 116
    iget-object p3, p0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->ctx:Landroid/content/Context;

    const-string p4, "layout_inflater"

    invoke-virtual {p3, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/LayoutInflater;

    const p4, 0x7f0c007e

    const/4 p5, 0x0

    .line 117
    invoke-virtual {p3, p4, p5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p4

    :cond_0
    const p3, 0x7f09036e

    .line 120
    invoke-virtual {p4, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 122
    iget-object p5, p0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->mGroups:Ljava/util/ArrayList;

    invoke-virtual {p5, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    add-int/lit8 p1, p1, -0x1

    .line 123
    iget-object p2, p0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->glavi:[Ljava/lang/String;

    aget-object p1, p2, p1

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p4
.end method

.method public getChildrenCount(I)I
    .locals 1

    .line 43
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->mGroups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    return p1
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 1

    .line 48
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->mGroups:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public getGroupCount()I
    .locals 1

    .line 38
    iget-object v0, p0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->mGroups:Ljava/util/ArrayList;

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

    .line 76
    iget-object p3, p0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->ctx:Landroid/content/Context;

    const-string p4, "layout_inflater"

    invoke-virtual {p3, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/LayoutInflater;

    const p4, 0x7f0c007f

    const/4 v0, 0x0

    .line 77
    invoke-virtual {p3, p4, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    :cond_0
    const p4, 0x7f090112

    .line 87
    invoke-virtual {p3, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p4

    if-eqz p4, :cond_2

    .line 89
    check-cast p4, Landroid/widget/ImageView;

    .line 90
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->getChildrenCount(I)I

    move-result v0

    if-nez v0, :cond_1

    const/4 p2, 0x4

    .line 91
    invoke-virtual {p4, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 93
    invoke-virtual {p4, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 96
    invoke-virtual {p4}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p4

    .line 97
    sget-object v0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->GROUP_STATE_SETS:[[I

    aget-object p2, v0, p2

    invoke-virtual {p4, p2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_2
    :goto_0
    const p2, 0x7f090024

    .line 105
    invoke-virtual {p3, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 106
    iget-object p4, p0, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;->groupname:[Ljava/lang/String;

    aget-object p1, p4, p1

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
