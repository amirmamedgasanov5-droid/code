.class public Ling/galgaev/quran/adapters/CommontListExpAdapter;
.super Landroid/widget/BaseExpandableListAdapter;
.source "CommontListExpAdapter.java"


# static fields
.field private static final EMPTY_STATE_SET:[I

.field private static final GROUP_EXPANDED_STATE_SET:[I

.field private static final GROUP_STATE_SETS:[[I


# instance fields
.field private ctx:Landroid/content/Context;

.field private groupNames:[Ljava/lang/String;

.field private res_names:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 4

    const/4 v0, 0x0

    new-array v1, v0, [I

    .line 16
    sput-object v1, Ling/galgaev/quran/adapters/CommontListExpAdapter;->EMPTY_STATE_SET:[I

    const/4 v1, 0x1

    new-array v2, v1, [I

    const v3, 0x10100a8

    aput v3, v2, v0

    .line 17
    sput-object v2, Ling/galgaev/quran/adapters/CommontListExpAdapter;->GROUP_EXPANDED_STATE_SET:[I

    const/4 v2, 0x2

    new-array v2, v2, [[I

    .line 18
    sget-object v3, Ling/galgaev/quran/adapters/CommontListExpAdapter;->EMPTY_STATE_SET:[I

    aput-object v3, v2, v0

    sget-object v0, Ling/galgaev/quran/adapters/CommontListExpAdapter;->GROUP_EXPANDED_STATE_SET:[I

    aput-object v0, v2, v1

    sput-object v2, Ling/galgaev/quran/adapters/CommontListExpAdapter;->GROUP_STATE_SETS:[[I

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;[Ljava/lang/String;)V
    .locals 0

    .line 26
    invoke-direct {p0}, Landroid/widget/BaseExpandableListAdapter;-><init>()V

    .line 27
    iput-object p1, p0, Ling/galgaev/quran/adapters/CommontListExpAdapter;->ctx:Landroid/content/Context;

    .line 28
    iput-object p2, p0, Ling/galgaev/quran/adapters/CommontListExpAdapter;->res_names:[Ljava/lang/String;

    const/4 p1, 0x1

    .line 31
    aget-object p1, p2, p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/CommontListExpAdapter;->getStringArrayFromOneName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/adapters/CommontListExpAdapter;->groupNames:[Ljava/lang/String;

    return-void
.end method

.method private getStringArrayFromOneName(Ljava/lang/String;)[Ljava/lang/String;
    .locals 3

    .line 44
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommontListExpAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "array"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 47
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommontListExpAdapter;->ctx:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private myGetChildFromRes(I)[Ljava/lang/String;
    .locals 1

    add-int/lit8 p1, p1, 0x1

    mul-int/lit8 p1, p1, 0x2

    .line 54
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommontListExpAdapter;->res_names:[Ljava/lang/String;

    aget-object p1, v0, p1

    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/CommontListExpAdapter;->getStringArrayFromOneName(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public getChild(II)Ljava/lang/Object;
    .locals 0

    .line 75
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/CommontListExpAdapter;->myGetChildFromRes(I)[Ljava/lang/String;

    move-result-object p1

    aget-object p1, p1, p2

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

    .line 139
    iget-object p3, p0, Ling/galgaev/quran/adapters/CommontListExpAdapter;->ctx:Landroid/content/Context;

    const-string p4, "layout_inflater"

    invoke-virtual {p3, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/LayoutInflater;

    const p4, 0x7f0c002a

    const/4 p5, 0x0

    .line 140
    invoke-virtual {p3, p4, p5}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p4

    :cond_0
    const p3, 0x7f09036e

    .line 143
    invoke-virtual {p4, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/TextView;

    .line 153
    invoke-virtual {p0, p1, p2}, Ling/galgaev/quran/adapters/CommontListExpAdapter;->getChild(II)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p4
.end method

.method public getChildrenCount(I)I
    .locals 0

    .line 64
    invoke-direct {p0, p1}, Ling/galgaev/quran/adapters/CommontListExpAdapter;->myGetChildFromRes(I)[Ljava/lang/String;

    move-result-object p1

    array-length p1, p1

    return p1
.end method

.method public getGroup(I)Ljava/lang/Object;
    .locals 1

    .line 69
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommontListExpAdapter;->groupNames:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public getGroupCount()I
    .locals 1

    .line 59
    iget-object v0, p0, Ling/galgaev/quran/adapters/CommontListExpAdapter;->groupNames:[Ljava/lang/String;

    array-length v0, v0

    return v0
.end method

.method public getGroupId(I)J
    .locals 2

    int-to-long v0, p1

    return-wide v0
.end method

.method public getGroupView(IZLandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .locals 2

    if-nez p3, :cond_0

    .line 98
    iget-object p3, p0, Ling/galgaev/quran/adapters/CommontListExpAdapter;->ctx:Landroid/content/Context;

    const-string p4, "layout_inflater"

    .line 99
    invoke-virtual {p3, p4}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Landroid/view/LayoutInflater;

    const p4, 0x7f0c002b

    const/4 v0, 0x0

    .line 100
    invoke-virtual {p3, p4, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p3

    :cond_0
    const p4, 0x7f090112

    .line 110
    invoke-virtual {p3, p4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p4

    if-eqz p4, :cond_2

    .line 112
    check-cast p4, Landroid/widget/ImageView;

    .line 114
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/CommontListExpAdapter;->getChildrenCount(I)I

    move-result v0

    const/4 v1, 0x1

    if-gt v0, v1, :cond_1

    const/4 p2, 0x4

    .line 115
    invoke-virtual {p4, p2}, Landroid/widget/ImageView;->setVisibility(I)V

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    .line 117
    invoke-virtual {p4, v0}, Landroid/widget/ImageView;->setVisibility(I)V

    .line 120
    invoke-virtual {p4}, Landroid/widget/ImageView;->getDrawable()Landroid/graphics/drawable/Drawable;

    move-result-object p4

    .line 121
    sget-object v0, Ling/galgaev/quran/adapters/CommontListExpAdapter;->GROUP_STATE_SETS:[[I

    aget-object p2, v0, p2

    invoke-virtual {p4, p2}, Landroid/graphics/drawable/Drawable;->setState([I)Z

    :cond_2
    :goto_0
    const p2, 0x7f090024

    .line 128
    invoke-virtual {p3, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/TextView;

    .line 129
    invoke-virtual {p0, p1}, Ling/galgaev/quran/adapters/CommontListExpAdapter;->getGroup(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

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
