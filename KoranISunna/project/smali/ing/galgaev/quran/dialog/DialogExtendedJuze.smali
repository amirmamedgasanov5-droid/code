.class public Ling/galgaev/quran/dialog/DialogExtendedJuze;
.super Landroid/app/DialogFragment;
.source "DialogExtendedJuze.java"


# instance fields
.field childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

.field listView:Landroid/widget/ExpandableListView;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 24
    invoke-direct {p0}, Landroid/app/DialogFragment;-><init>()V

    .line 145
    new-instance v0, Ling/galgaev/quran/dialog/DialogExtendedJuze$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/dialog/DialogExtendedJuze$1;-><init>(Ling/galgaev/quran/dialog/DialogExtendedJuze;)V

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogExtendedJuze;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    return-void
.end method


# virtual methods
.method public GetPixelFromDips(F)I
    .locals 1

    .line 139
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogExtendedJuze;->getResources()Landroid/content/res/Resources;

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

.method public onAttach(Landroid/app/Activity;)V
    .locals 0

    .line 32
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onAttach(Landroid/app/Activity;)V

    return-void
.end method

.method public onCancel(Landroid/content/DialogInterface;)V
    .locals 0

    .line 194
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onCancel(Landroid/content/DialogInterface;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 17

    move-object/from16 v0, p0

    .line 37
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogExtendedJuze;->getDialog()Landroid/app/Dialog;

    move-result-object v1

    const-string v2, "\u0425\u0438\u0437\u0431"

    invoke-virtual {v1, v2}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 41
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogExtendedJuze;->getArguments()Landroid/os/Bundle;

    move-result-object v1

    const/4 v2, 0x1

    const-string v3, "SuraNumber"

    .line 42
    invoke-virtual {v1, v3, v2}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 43
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0414\u0438\u0430\u043b\u043e\u0433 \u043f\u0435\u0440\u0435\u0434\u0430\u043d\u043d\u043e\u0435 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u0435 = "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v3, "myLogs"

    invoke-static {v3, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v1, 0x0

    const v3, 0x7f0c0074

    move-object/from16 v4, p1

    move-object/from16 v5, p2

    .line 45
    invoke-virtual {v4, v3, v5, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object v3

    const v4, 0x7f0901a9

    .line 50
    invoke-virtual {v3, v4}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/ExpandableListView;

    iput-object v4, v0, Ling/galgaev/quran/dialog/DialogExtendedJuze;->listView:Landroid/widget/ExpandableListView;

    const/16 v4, 0xa

    new-array v5, v4, [Ljava/lang/String;

    const/4 v6, 0x0

    aput-object v6, v5, v1

    const-string v7, " - \u041f\u0435\u0440\u0432\u0430\u044f \u0447\u0430\u0441\u0442\u044c    (\u0420\u0443\u0431\u02bb \u0430\u043b\u044c-\u0445\u0438\u0437\u0431)"

    aput-object v7, v5, v2

    const-string v8, " - \u0412\u0442\u043e\u0440\u0430\u044f \u0447\u0430\u0441\u0442\u044c    (\u0420\u0443\u0431\u02bb \u0430\u043b\u044c-\u0445\u0438\u0437\u0431)"

    const/4 v9, 0x2

    aput-object v8, v5, v9

    const-string v9, " - \u0422\u0440\u0435\u0442\u044c\u044f \u0447\u0430\u0441\u0442\u044c    (\u0420\u0443\u0431\u02bb \u0430\u043b\u044c-\u0445\u0438\u0437\u0431)"

    const/4 v10, 0x3

    aput-object v9, v5, v10

    const-string v10, " - \u0427\u0435\u0442\u0432\u0435\u0440\u0442\u0430\u044f \u0447\u0430\u0441\u0442\u044c (\u0420\u0443\u0431\u02bb \u0430\u043b\u044c-\u0445\u0438\u0437\u0431)"

    const/4 v11, 0x4

    aput-object v10, v5, v11

    const/4 v11, 0x5

    aput-object v6, v5, v11

    const/4 v6, 0x6

    aput-object v7, v5, v6

    const/4 v7, 0x7

    aput-object v8, v5, v7

    const/16 v7, 0x8

    aput-object v9, v5, v7

    const/16 v7, 0x9

    aput-object v10, v5, v7

    new-array v7, v4, [I

    .line 66
    fill-array-data v7, :array_0

    .line 73
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    const/4 v9, 0x1

    const/4 v10, 0x1

    :goto_0
    const/16 v11, 0x1e

    if-gt v9, v11, :cond_6

    .line 86
    new-instance v11, Ling/galgaev/quran/objects/Juze_Group;

    invoke-direct {v11}, Ling/galgaev/quran/objects/Juze_Group;-><init>()V

    .line 87
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    move v13, v10

    const/4 v10, 0x1

    :goto_1
    if-gt v10, v4, :cond_5

    .line 92
    new-instance v14, Ling/galgaev/quran/objects/Juze_Child;

    invoke-direct {v14}, Ling/galgaev/quran/objects/Juze_Child;-><init>()V

    if-ne v10, v2, :cond_0

    const/4 v15, 0x1

    goto :goto_2

    :cond_0
    const/4 v15, 0x0

    :goto_2
    if-ne v10, v6, :cond_1

    const/16 v16, 0x1

    goto :goto_3

    :cond_1
    const/16 v16, 0x0

    :goto_3
    or-int v15, v15, v16

    if-eqz v15, :cond_4

    const-string v15, ")"

    if-ne v10, v2, :cond_2

    .line 98
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0425\u0438\u0437\u0431 1 ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v15}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v14, v1}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    :cond_2
    if-ne v10, v6, :cond_3

    .line 100
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0425\u0438\u0437\u0431 2 ("

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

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

    .line 104
    aget-object v1, v5, v1

    invoke-virtual {v14, v1}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    :goto_4
    add-int/lit8 v1, v10, -0x1

    .line 106
    aget v1, v7, v1

    invoke-virtual {v14, v1}, Ling/galgaev/quran/objects/Juze_Child;->setImage(I)V

    .line 108
    invoke-virtual {v12, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 110
    invoke-virtual {v11, v12}, Ling/galgaev/quran/objects/Juze_Group;->setSpisokChildov(Ljava/util/ArrayList;)V

    add-int/lit8 v10, v10, 0x1

    const/4 v1, 0x0

    const/4 v2, 0x1

    goto :goto_1

    .line 113
    :cond_5
    invoke-virtual {v8, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    move v10, v13

    const/4 v1, 0x0

    const/4 v2, 0x1

    goto :goto_0

    .line 117
    :cond_6
    new-instance v1, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;

    .line 118
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogExtendedJuze;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-direct {v1, v2, v8}, Ling/galgaev/quran/adapters/JuzeExpandableListAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 119
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogExtendedJuze;->listView:Landroid/widget/ExpandableListView;

    invoke-virtual {v2, v1}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 121
    iget-object v1, v0, Ling/galgaev/quran/dialog/DialogExtendedJuze;->listView:Landroid/widget/ExpandableListView;

    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogExtendedJuze;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    invoke-virtual {v1, v2}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 125
    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    .line 126
    invoke-virtual/range {p0 .. p0}, Ling/galgaev/quran/dialog/DialogExtendedJuze;->getActivity()Landroid/app/Activity;

    move-result-object v2

    invoke-virtual {v2}, Landroid/app/Activity;->getWindowManager()Landroid/view/WindowManager;

    move-result-object v2

    invoke-interface {v2}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v2

    .line 127
    invoke-virtual {v2, v1}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    .line 128
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    .line 130
    iget-object v2, v0, Ling/galgaev/quran/dialog/DialogExtendedJuze;->listView:Landroid/widget/ExpandableListView;

    const/high16 v4, 0x42480000    # 50.0f

    invoke-virtual {v0, v4}, Ling/galgaev/quran/dialog/DialogExtendedJuze;->GetPixelFromDips(F)I

    move-result v4

    sub-int v4, v1, v4

    const/high16 v5, 0x41200000    # 10.0f

    .line 131
    invoke-virtual {v0, v5}, Ling/galgaev/quran/dialog/DialogExtendedJuze;->GetPixelFromDips(F)I

    move-result v5

    sub-int/2addr v1, v5

    .line 130
    invoke-virtual {v2, v4, v1}, Landroid/widget/ExpandableListView;->setIndicatorBounds(II)V

    return-object v3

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

.method public onDismiss(Landroid/content/DialogInterface;)V
    .locals 0

    .line 189
    invoke-super {p0, p1}, Landroid/app/DialogFragment;->onDismiss(Landroid/content/DialogInterface;)V

    return-void
.end method
