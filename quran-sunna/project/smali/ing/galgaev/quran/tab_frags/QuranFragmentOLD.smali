.class public Ling/galgaev/quran/tab_frags/QuranFragmentOLD;
.super Landroidx/fragment/app/Fragment;
.source "QuranFragmentOLD.java"


# instance fields
.field childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

.field dlgExtendedJuze:Landroid/app/DialogFragment;

.field dlgGoToAya:Landroid/app/DialogFragment;

.field explvJuzeChapter:Landroid/widget/ExpandableListView;

.field itemListener:Landroid/widget/AdapterView$OnItemClickListener;

.field itemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

.field juzeItemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

.field lvMainChapter:Landroid/widget/ListView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 30
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 58
    new-instance v0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$1;-><init>(Ling/galgaev/quran/tab_frags/QuranFragmentOLD;)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 82
    new-instance v0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$2;-><init>(Ling/galgaev/quran/tab_frags/QuranFragmentOLD;)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->itemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

    .line 183
    new-instance v0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$3;-><init>(Ling/galgaev/quran/tab_frags/QuranFragmentOLD;)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    .line 225
    new-instance v0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD$4;-><init>(Ling/galgaev/quran/tab_frags/QuranFragmentOLD;)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->juzeItemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-void
.end method

.method private juzeContent(Landroid/view/View;)V
    .locals 16

    move-object/from16 v0, p0

    const v1, 0x7f09018c

    move-object/from16 v2, p1

    .line 105
    invoke-virtual {v2, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/ExpandableListView;

    iput-object v1, v0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->explvJuzeChapter:Landroid/widget/ExpandableListView;

    const/16 v1, 0xa

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v5, "1"

    const/4 v6, 0x1

    aput-object v5, v2, v6

    const-string v7, "2"

    const/4 v8, 0x2

    aput-object v7, v2, v8

    const-string v8, "3"

    const/4 v9, 0x3

    aput-object v8, v2, v9

    const-string v9, "4"

    const/4 v10, 0x4

    aput-object v9, v2, v10

    const/4 v10, 0x5

    aput-object v3, v2, v10

    const/4 v3, 0x6

    aput-object v5, v2, v3

    const/4 v5, 0x7

    aput-object v7, v2, v5

    const/16 v5, 0x8

    aput-object v8, v2, v5

    const/16 v5, 0x9

    aput-object v9, v2, v5

    new-array v5, v1, [I

    .line 116
    fill-array-data v5, :array_0

    .line 129
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    const/4 v8, 0x1

    const/4 v9, 0x1

    :goto_0
    const/16 v10, 0x1e

    if-gt v8, v10, :cond_6

    .line 142
    new-instance v10, Ling/galgaev/quran/objects/Juze_Group;

    invoke-direct {v10}, Ling/galgaev/quran/objects/Juze_Group;-><init>()V

    .line 143
    new-instance v11, Ljava/util/ArrayList;

    invoke-direct {v11}, Ljava/util/ArrayList;-><init>()V

    move v12, v9

    const/4 v9, 0x1

    :goto_1
    if-gt v9, v1, :cond_5

    .line 148
    new-instance v13, Ling/galgaev/quran/objects/Juze_Child;

    invoke-direct {v13}, Ling/galgaev/quran/objects/Juze_Child;-><init>()V

    if-ne v9, v6, :cond_0

    const/4 v14, 0x1

    goto :goto_2

    :cond_0
    const/4 v14, 0x0

    :goto_2
    if-ne v9, v3, :cond_1

    const/4 v15, 0x1

    goto :goto_3

    :cond_1
    const/4 v15, 0x0

    :goto_3
    or-int/2addr v14, v15

    if-eqz v14, :cond_4

    const-string v14, ")"

    if-ne v9, v6, :cond_2

    .line 154
    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0425\u0438\u0437\u0431 1 ("

    invoke-virtual {v15, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    :cond_2
    if-ne v9, v3, :cond_3

    .line 156
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v15, "\u0425\u0438\u0437\u0431 2 ("

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v13, v1}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    :cond_3
    add-int/lit8 v12, v12, 0x1

    goto :goto_4

    :cond_4
    add-int/lit8 v1, v9, -0x1

    .line 160
    aget-object v1, v2, v1

    invoke-virtual {v13, v1}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    :goto_4
    add-int/lit8 v1, v9, -0x1

    .line 162
    aget v1, v5, v1

    invoke-virtual {v13, v1}, Ling/galgaev/quran/objects/Juze_Child;->setImage(I)V

    .line 164
    invoke-virtual {v11, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 166
    invoke-virtual {v10, v11}, Ling/galgaev/quran/objects/Juze_Group;->setSpisokChildov(Ljava/util/ArrayList;)V

    add-int/lit8 v9, v9, 0x1

    const/16 v1, 0xa

    goto :goto_1

    .line 169
    :cond_5
    invoke-virtual {v7, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v8, v8, 0x1

    move v9, v12

    const/16 v1, 0xa

    goto :goto_0

    .line 173
    :cond_6
    new-instance v1, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;

    .line 174
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2, v7}, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 175
    iget-object v2, v0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->explvJuzeChapter:Landroid/widget/ExpandableListView;

    invoke-virtual {v2, v1}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 177
    iget-object v1, v0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->explvJuzeChapter:Landroid/widget/ExpandableListView;

    iget-object v2, v0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 178
    iget-object v1, v0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->explvJuzeChapter:Landroid/widget/ExpandableListView;

    iget-object v2, v0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->juzeItemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    return-void

    :array_0
    .array-data 4
        0x7f080143
        0x7f080144
        0x7f080145
        0x7f080146
        0x7f080147
        0x7f080148
        0x7f080149
        0x7f08014a
        0x7f08014b
        0x7f08014c
    .end array-data
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    .line 41
    new-instance p3, Ling/galgaev/quran/dialog/DialogExtendedJuze;

    invoke-direct {p3}, Ling/galgaev/quran/dialog/DialogExtendedJuze;-><init>()V

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->dlgExtendedJuze:Landroid/app/DialogFragment;

    const p3, 0x7f0c00bd

    const/4 v0, 0x0

    .line 42
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 53
    invoke-direct {p0, p1}, Ling/galgaev/quran/tab_frags/QuranFragmentOLD;->juzeContent(Landroid/view/View;)V

    return-object p1
.end method
