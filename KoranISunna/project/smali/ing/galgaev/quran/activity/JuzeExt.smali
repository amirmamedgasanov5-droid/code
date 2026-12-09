.class public Ling/galgaev/quran/activity/JuzeExt;
.super Landroidx/fragment/app/FragmentActivity;
.source "JuzeExt.java"


# instance fields
.field childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

.field listView:Landroid/widget/ExpandableListView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 23
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    .line 142
    new-instance v0, Ling/galgaev/quran/activity/JuzeExt$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/JuzeExt$1;-><init>(Ling/galgaev/quran/activity/JuzeExt;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/JuzeExt;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    return-void
.end method


# virtual methods
.method protected onCreate(Landroid/os/Bundle;)V
    .locals 18

    move-object/from16 v0, p0

    .line 29
    invoke-super/range {p0 .. p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const v1, 0x7f0c0074

    .line 30
    invoke-virtual {v0, v1}, Ling/galgaev/quran/activity/JuzeExt;->setContentView(I)V

    .line 49
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/activity/JuzeExt;->getIntent()Landroid/content/Intent;

    move-result-object v1

    const/4 v2, 0x0

    const-string v3, "pos"

    .line 50
    invoke-virtual {v1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    const v3, 0x7f0901a9

    .line 53
    invoke-virtual {v0, v3}, Ling/galgaev/quran/activity/JuzeExt;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ExpandableListView;

    iput-object v3, v0, Ling/galgaev/quran/activity/JuzeExt;->listView:Landroid/widget/ExpandableListView;

    const/16 v3, 0xa

    new-array v4, v3, [Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v5, v4, v2

    const-string v6, " - \u041f\u0435\u0440\u0432\u0430\u044f \u0447\u0430\u0441\u0442\u044c    (\u0420\u0443\u0431\u02bb \u0430\u043b\u044c-\u0445\u0438\u0437\u0431)"

    const/4 v7, 0x1

    aput-object v6, v4, v7

    const-string v8, " - \u0412\u0442\u043e\u0440\u0430\u044f \u0447\u0430\u0441\u0442\u044c    (\u0420\u0443\u0431\u02bb \u0430\u043b\u044c-\u0445\u0438\u0437\u0431)"

    const/4 v9, 0x2

    aput-object v8, v4, v9

    const-string v9, " - \u0422\u0440\u0435\u0442\u044c\u044f \u0447\u0430\u0441\u0442\u044c    (\u0420\u0443\u0431\u02bb \u0430\u043b\u044c-\u0445\u0438\u0437\u0431)"

    const/4 v10, 0x3

    aput-object v9, v4, v10

    const-string v11, " - \u0427\u0435\u0442\u0432\u0435\u0440\u0442\u0430\u044f \u0447\u0430\u0441\u0442\u044c (\u0420\u0443\u0431\u02bb \u0430\u043b\u044c-\u0445\u0438\u0437\u0431)"

    const/4 v12, 0x4

    aput-object v11, v4, v12

    const/4 v12, 0x5

    aput-object v5, v4, v12

    const/4 v12, 0x6

    aput-object v6, v4, v12

    const/4 v6, 0x7

    aput-object v8, v4, v6

    const/16 v6, 0x8

    aput-object v9, v4, v6

    const/16 v6, 0x9

    aput-object v11, v4, v6

    new-array v6, v3, [I

    .line 69
    fill-array-data v6, :array_0

    .line 76
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x1

    const/4 v11, 0x1

    :goto_0
    const/16 v13, 0x1e

    if-gt v9, v13, :cond_6

    .line 89
    new-instance v13, Ling/galgaev/quran/objects/Juze_Group;

    invoke-direct {v13}, Ling/galgaev/quran/objects/Juze_Group;-><init>()V

    .line 90
    new-instance v14, Ljava/util/ArrayList;

    invoke-direct {v14}, Ljava/util/ArrayList;-><init>()V

    move v15, v11

    const/4 v11, 0x1

    :goto_1
    if-gt v11, v3, :cond_5

    .line 95
    new-instance v2, Ling/galgaev/quran/objects/Juze_Child;

    invoke-direct {v2}, Ling/galgaev/quran/objects/Juze_Child;-><init>()V

    if-ne v11, v7, :cond_0

    const/16 v16, 0x1

    goto :goto_2

    :cond_0
    const/16 v16, 0x0

    :goto_2
    if-ne v11, v12, :cond_1

    const/16 v17, 0x1

    goto :goto_3

    :cond_1
    const/16 v17, 0x0

    :goto_3
    or-int v16, v16, v17

    if-eqz v16, :cond_4

    const-string v3, ")"

    if-ne v11, v7, :cond_2

    .line 101
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0425\u0438\u0437\u0431 1 ("

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v2, v7}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    :cond_2
    if-ne v11, v12, :cond_3

    .line 103
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0425\u0438\u0437\u0431 2 ("

    invoke-virtual {v7, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    :cond_3
    add-int/lit8 v15, v15, 0x1

    goto :goto_4

    :cond_4
    add-int/lit8 v3, v11, -0x1

    .line 107
    aget-object v3, v4, v3

    invoke-virtual {v2, v3}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    :goto_4
    add-int/lit8 v3, v11, -0x1

    .line 109
    aget v3, v6, v3

    invoke-virtual {v2, v3}, Ling/galgaev/quran/objects/Juze_Child;->setImage(I)V

    .line 111
    invoke-virtual {v14, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 113
    invoke-virtual {v13, v14}, Ling/galgaev/quran/objects/Juze_Group;->setSpisokChildov(Ljava/util/ArrayList;)V

    add-int/lit8 v11, v11, 0x1

    const/4 v2, 0x0

    const/16 v3, 0xa

    const/4 v7, 0x1

    const/4 v10, 0x3

    goto :goto_1

    .line 116
    :cond_5
    invoke-virtual {v8, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    move v11, v15

    const/4 v2, 0x0

    const/16 v3, 0xa

    const/4 v7, 0x1

    const/4 v10, 0x3

    goto/16 :goto_0

    .line 120
    :cond_6
    new-instance v2, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;

    invoke-direct {v2, v0, v8}, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 122
    iget-object v3, v0, Ling/galgaev/quran/activity/JuzeExt;->listView:Landroid/widget/ExpandableListView;

    invoke-virtual {v3, v2}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    if-ltz v1, :cond_7

    .line 126
    iget-object v2, v0, Ling/galgaev/quran/activity/JuzeExt;->listView:Landroid/widget/ExpandableListView;

    invoke-virtual {v2, v1}, Landroid/widget/ExpandableListView;->setSelection(I)V

    .line 127
    iget-object v2, v0, Ling/galgaev/quran/activity/JuzeExt;->listView:Landroid/widget/ExpandableListView;

    invoke-virtual {v2, v1}, Landroid/widget/ExpandableListView;->expandGroup(I)Z

    .line 129
    :cond_7
    iget-object v1, v0, Ling/galgaev/quran/activity/JuzeExt;->listView:Landroid/widget/ExpandableListView;

    iget-object v2, v0, Ling/galgaev/quran/activity/JuzeExt;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 130
    iget-object v1, v0, Ling/galgaev/quran/activity/JuzeExt;->listView:Landroid/widget/ExpandableListView;

    invoke-virtual {v1, v5}, Landroid/widget/ExpandableListView;->setGroupIndicator(Landroid/graphics/drawable/Drawable;)V

    const/4 v1, 0x3

    new-array v2, v1, [I

    .line 132
    fill-array-data v2, :array_1

    .line 133
    iget-object v3, v0, Ling/galgaev/quran/activity/JuzeExt;->listView:Landroid/widget/ExpandableListView;

    new-instance v4, Landroid/graphics/drawable/GradientDrawable;

    sget-object v5, Landroid/graphics/drawable/GradientDrawable$Orientation;->RIGHT_LEFT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-direct {v4, v5, v2}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v3, v4}, Landroid/widget/ExpandableListView;->setDivider(Landroid/graphics/drawable/Drawable;)V

    .line 134
    iget-object v2, v0, Ling/galgaev/quran/activity/JuzeExt;->listView:Landroid/widget/ExpandableListView;

    const/4 v3, 0x1

    invoke-virtual {v2, v3}, Landroid/widget/ExpandableListView;->setDividerHeight(I)V

    new-array v1, v1, [I

    .line 136
    fill-array-data v1, :array_2

    .line 137
    iget-object v2, v0, Ling/galgaev/quran/activity/JuzeExt;->listView:Landroid/widget/ExpandableListView;

    new-instance v3, Landroid/graphics/drawable/GradientDrawable;

    sget-object v4, Landroid/graphics/drawable/GradientDrawable$Orientation;->RIGHT_LEFT:Landroid/graphics/drawable/GradientDrawable$Orientation;

    invoke-direct {v3, v4, v1}, Landroid/graphics/drawable/GradientDrawable;-><init>(Landroid/graphics/drawable/GradientDrawable$Orientation;[I)V

    invoke-virtual {v2, v3}, Landroid/widget/ExpandableListView;->setChildDivider(Landroid/graphics/drawable/Drawable;)V

    return-void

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

    :array_1
    .array-data 4
        0x0
        -0x19190600
        0x0
    .end array-data

    :array_2
    .array-data 4
        0x0
        0x25000000
        0x0
    .end array-data
.end method
