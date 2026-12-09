.class public Ling/galgaev/quran/fragments/KrepostExListFragment;
.super Landroidx/fragment/app/Fragment;
.source "KrepostExListFragment.java"


# instance fields
.field private adapter:Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;

.field childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

.field childsPOS_ID:[I

.field glaviFullName:[Ljava/lang/String;

.field groupClick:Landroid/widget/ExpandableListView$OnGroupClickListener;

.field listView:Landroid/widget/ExpandableListView;

.field longClick:Landroid/widget/AdapterView$OnItemLongClickListener;

.field pageCorector:[I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 25
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/16 v0, 0xc

    new-array v0, v0, [I

    .line 31
    fill-array-data v0, :array_0

    iput-object v0, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->childsPOS_ID:[I

    .line 96
    new-instance v0, Ling/galgaev/quran/fragments/KrepostExListFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/KrepostExListFragment$1;-><init>(Ling/galgaev/quran/fragments/KrepostExListFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->groupClick:Landroid/widget/ExpandableListView$OnGroupClickListener;

    .line 112
    new-instance v0, Ling/galgaev/quran/fragments/KrepostExListFragment$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/KrepostExListFragment$2;-><init>(Ling/galgaev/quran/fragments/KrepostExListFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    .line 136
    new-instance v0, Ling/galgaev/quran/fragments/KrepostExListFragment$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/KrepostExListFragment$3;-><init>(Ling/galgaev/quran/fragments/KrepostExListFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->longClick:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-void

    :array_0
    .array-data 4
        0x7f0335f5
        0x7f0335ec
        0x7f0335ed
        0x7f0335f4
        0x7f0335f3
        0x7f0335f0
        0x7f0335ef
        0x7f0335ee
        0x7f0335f1
        0x7f0335f2
        0x7f0335eb
        0x7f0335ea
    .end array-data
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 6

    const p3, 0x7f0c007d

    const/4 v0, 0x0

    .line 41
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f0901aa

    .line 46
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroid/widget/ExpandableListView;

    iput-object p2, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->listView:Landroid/widget/ExpandableListView;

    .line 48
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/KrepostExListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f033762

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    .line 51
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 52
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 54
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/KrepostExListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0337ad

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->pageCorector:[I

    .line 56
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/KrepostExListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0335f7

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->glaviFullName:[Ljava/lang/String;

    const/4 v0, 0x1

    const/4 v1, 0x1

    .line 59
    :goto_0
    array-length v2, p2

    if-gt v1, v2, :cond_2

    .line 60
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 62
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/KrepostExListFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    iget-object v4, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->childsPOS_ID:[I

    add-int/lit8 v5, v1, -0x1

    aget v4, v4, v5

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v3

    const/4 v4, 0x1

    .line 64
    :goto_1
    array-length v5, v3

    if-gt v4, v5, :cond_1

    .line 65
    array-length v5, v3

    if-lez v5, :cond_0

    add-int/lit8 v5, v4, -0x1

    .line 66
    aget v5, v3, v5

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 69
    :cond_1
    invoke-virtual {p3, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 73
    :cond_2
    new-instance v1, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/KrepostExListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2, p3, p2}, Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;[Ljava/lang/String;)V

    iput-object v1, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->adapter:Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;

    .line 75
    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->listView:Landroid/widget/ExpandableListView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->adapter:Ling/galgaev/quran/adapters/KrepostExpandableListAdapter;

    invoke-virtual {p2, p3}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 76
    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->listView:Landroid/widget/ExpandableListView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->groupClick:Landroid/widget/ExpandableListView$OnGroupClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/ExpandableListView;->setOnGroupClickListener(Landroid/widget/ExpandableListView$OnGroupClickListener;)V

    .line 77
    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->listView:Landroid/widget/ExpandableListView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 78
    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->listView:Landroid/widget/ExpandableListView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->longClick:Landroid/widget/AdapterView$OnItemLongClickListener;

    invoke-virtual {p2, p3}, Landroid/widget/ExpandableListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 80
    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->listView:Landroid/widget/ExpandableListView;

    const/4 p3, 0x0

    invoke-virtual {p2, p3}, Landroid/widget/ExpandableListView;->setGroupIndicator(Landroid/graphics/drawable/Drawable;)V

    .line 82
    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x15

    if-lt p2, p3, :cond_3

    .line 83
    iget-object p2, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->listView:Landroid/widget/ExpandableListView;

    invoke-virtual {p2, v0}, Landroid/widget/ExpandableListView;->setNestedScrollingEnabled(Z)V

    :cond_3
    return-object p1
.end method

.method public showToast(Landroid/view/View;I)V
    .locals 3

    .line 167
    new-instance p1, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/KrepostExListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/fragments/KrepostExListFragment;->glaviFullName:[Ljava/lang/String;

    aget-object p2, v1, p2

    const/16 v1, 0x50

    const/16 v2, 0x3e8

    invoke-direct {p1, v0, p2, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method
