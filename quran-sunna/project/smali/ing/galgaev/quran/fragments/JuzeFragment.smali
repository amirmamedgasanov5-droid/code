.class public Ling/galgaev/quran/fragments/JuzeFragment;
.super Landroidx/fragment/app/Fragment;
.source "JuzeFragment.java"


# instance fields
.field childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

.field listView:Landroid/widget/ExpandableListView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 136
    new-instance v0, Ling/galgaev/quran/fragments/JuzeFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/JuzeFragment$1;-><init>(Ling/galgaev/quran/fragments/JuzeFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/JuzeFragment;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    return-void
.end method


# virtual methods
.method public GetPixelFromDips(F)I
    .locals 1

    .line 130
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/JuzeFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->density:F

    mul-float p1, p1, v0

    const/high16 v0, 0x3f000000    # 0.5f

    add-float/2addr p1, v0

    float-to-int p1, p1

    return p1
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    const/4 v1, 0x0

    const v2, 0x7f0c0074

    move-object/from16 v3, p1

    move-object/from16 v4, p2

    .line 31
    invoke-virtual {v3, v2, v4, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v2

    const v3, 0x7f0901a9

    .line 36
    invoke-virtual {v2, v3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ExpandableListView;

    iput-object v3, v0, Ling/galgaev/quran/fragments/JuzeFragment;->listView:Landroid/widget/ExpandableListView;

    const/16 v3, 0xa

    new-array v4, v3, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v5, v4, v1

    const-string v6, " - \u041f\u0435\u0440\u0432\u0430\u044f \u0447\u0430\u0441\u0442\u044c    (\u0420\u0443\u0431\u02bb \u0430\u043b\u044c-\u0445\u0438\u0437\u0431)"

    const/4 v7, 0x1

    aput-object v6, v4, v7

    const-string v8, " - \u0412\u0442\u043e\u0440\u0430\u044f \u0447\u0430\u0441\u0442\u044c    (\u0420\u0443\u0431\u02bb \u0430\u043b\u044c-\u0445\u0438\u0437\u0431)"

    const/4 v9, 0x2

    aput-object v8, v4, v9

    const-string v9, " - \u0422\u0440\u0435\u0442\u044c\u044f \u0447\u0430\u0441\u0442\u044c    (\u0420\u0443\u0431\u02bb \u0430\u043b\u044c-\u0445\u0438\u0437\u0431)"

    const/4 v10, 0x3

    aput-object v9, v4, v10

    const-string v10, " - \u0427\u0435\u0442\u0432\u0435\u0440\u0442\u0430\u044f \u0447\u0430\u0441\u0442\u044c (\u0420\u0443\u0431\u02bb \u0430\u043b\u044c-\u0445\u0438\u0437\u0431)"

    const/4 v11, 0x4

    aput-object v10, v4, v11

    const/4 v11, 0x5

    aput-object v5, v4, v11

    const/4 v5, 0x6

    aput-object v6, v4, v5

    const/4 v6, 0x7

    aput-object v8, v4, v6

    const/16 v6, 0x8

    aput-object v9, v4, v6

    const/16 v6, 0x9

    aput-object v10, v4, v6

    new-array v6, v3, [I

    .line 52
    fill-array-data v6, :array_0

    .line 59
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x1

    const/4 v10, 0x1

    :goto_0
    const/16 v11, 0x1e

    if-gt v9, v11, :cond_6

    .line 72
    new-instance v11, Ling/galgaev/quran/objects/Juze_Group;

    invoke-direct {v11}, Ling/galgaev/quran/objects/Juze_Group;-><init>()V

    .line 73
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    move v13, v10

    const/4 v10, 0x1

    :goto_1
    if-gt v10, v3, :cond_5

    .line 78
    new-instance v14, Ling/galgaev/quran/objects/Juze_Child;

    invoke-direct {v14}, Ling/galgaev/quran/objects/Juze_Child;-><init>()V

    if-ne v10, v7, :cond_0

    const/4 v15, 0x1

    goto :goto_2

    :cond_0
    const/4 v15, 0x0

    :goto_2
    if-ne v10, v5, :cond_1

    const/16 v16, 0x1

    goto :goto_3

    :cond_1
    const/16 v16, 0x0

    :goto_3
    or-int v15, v15, v16

    if-eqz v15, :cond_4

    const-string v15, ")"

    if-ne v10, v7, :cond_2

    .line 84
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0425\u0438\u0437\u0431 1 ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    :cond_2
    if-ne v10, v5, :cond_3

    .line 86
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0425\u0438\u0437\u0431 2 ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    :cond_3
    add-int/lit8 v13, v13, 0x1

    goto :goto_4

    :cond_4
    add-int/lit8 v1, v10, -0x1

    .line 90
    aget-object v1, v4, v1

    invoke-virtual {v14, v1}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    :goto_4
    add-int/lit8 v1, v10, -0x1

    .line 92
    aget v1, v6, v1

    invoke-virtual {v14, v1}, Ling/galgaev/quran/objects/Juze_Child;->setImage(I)V

    .line 94
    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 96
    invoke-virtual {v11, v12}, Ling/galgaev/quran/objects/Juze_Group;->setSpisokChildov(Ljava/util/ArrayList;)V

    add-int/lit8 v10, v10, 0x1

    const/4 v1, 0x0

    const/16 v3, 0xa

    goto :goto_1

    .line 99
    :cond_5
    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    move v10, v13

    const/4 v1, 0x0

    const/16 v3, 0xa

    goto/16 :goto_0

    .line 103
    :cond_6
    new-instance v1, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;

    .line 104
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/fragments/JuzeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v1, v3, v8}, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 105
    iget-object v3, v0, Ling/galgaev/quran/fragments/JuzeFragment;->listView:Landroid/widget/ExpandableListView;

    invoke-virtual {v3, v1}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 107
    iget-object v1, v0, Ling/galgaev/quran/fragments/JuzeFragment;->listView:Landroid/widget/ExpandableListView;

    iget-object v3, v0, Ling/galgaev/quran/fragments/JuzeFragment;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    invoke-virtual {v1, v3}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 113
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 114
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/fragments/JuzeFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-virtual {v3}, Landroidx/fragment/app/FragmentActivity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v3

    .line 115
    invoke-virtual {v3, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 116
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 118
    iget-object v3, v0, Ling/galgaev/quran/fragments/JuzeFragment;->listView:Landroid/widget/ExpandableListView;

    const/high16 v4, 0x42480000    # 50.0f

    invoke-virtual {v0, v4}, Ling/galgaev/quran/fragments/JuzeFragment;->GetPixelFromDips(F)I

    move-result v4

    sub-int v4, v1, v4

    const/high16 v5, 0x41200000    # 10.0f

    .line 119
    invoke-virtual {v0, v5}, Ling/galgaev/quran/fragments/JuzeFragment;->GetPixelFromDips(F)I

    move-result v5

    sub-int/2addr v1, v5

    .line 118
    invoke-virtual {v3, v4, v1}, Landroid/widget/ExpandableListView;->setIndicatorBounds(II)V

    .line 121
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x15

    if-lt v1, v3, :cond_7

    .line 122
    iget-object v1, v0, Ling/galgaev/quran/fragments/JuzeFragment;->listView:Landroid/widget/ExpandableListView;

    invoke-virtual {v1, v7}, Landroid/widget/ExpandableListView;->setNestedScrollingEnabled(Z)V

    :cond_7
    return-object v2

    nop

    :array_0
    .array-data 4
        0x7f080143
        0x7f08014d
        0x7f08014d
        0x7f08014d
        0x7f08014d
        0x7f080143
        0x7f08014d
        0x7f08014d
        0x7f08014d
        0x7f08014d
    .end array-data
.end method
