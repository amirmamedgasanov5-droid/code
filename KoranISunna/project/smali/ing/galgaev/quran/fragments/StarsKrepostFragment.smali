.class public Ling/galgaev/quran/fragments/StarsKrepostFragment;
.super Landroidx/fragment/app/Fragment;
.source "StarsKrepostFragment.java"

# interfaces
.implements Ling/galgaev/quran/intrface/MyAdapterClickListner;


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field adapter:Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;

.field private res:Landroid/content/res/Resources;

.field private starsHelperAddMore:Ling/galgaev/quran/common/PrefStarsCommon;

.field private starsHelperMain:Ling/galgaev/quran/common/PrefStarsCommon;

.field starsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Type;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 29
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const-string v0, "myLogs"

    .line 34
    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->LOG_TAG:Ljava/lang/String;

    .line 37
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsList:Ljava/util/ArrayList;

    return-void
.end method

.method private makeAdapterList()V
    .locals 1

    .line 50
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsList:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 51
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->readMainKrepost()V

    .line 52
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->readAddMoreKrepost()V

    return-void
.end method

.method private readAddMoreKrepost()V
    .locals 3

    .line 75
    new-instance v0, Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-string v2, "pref_addua"

    invoke-direct {v0, v1, v2}, Ling/galgaev/quran/common/PrefStarsCommon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsHelperAddMore:Ling/galgaev/quran/common/PrefStarsCommon;

    .line 76
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsHelperAddMore:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarsPagesSet()Ljava/util/Set;

    move-result-object v0

    .line 77
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsHelperAddMore:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {v1}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarsPagesNums()[I

    move-result-object v1

    .line 79
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 81
    invoke-direct {p0, v1}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->sobiraemMore([I)V

    :cond_0
    return-void
.end method

.method private readMainKrepost()V
    .locals 3

    .line 102
    new-instance v0, Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-string v2, "pref_Krepost"

    invoke-direct {v0, v1, v2}, Ling/galgaev/quran/common/PrefStarsCommon;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsHelperMain:Ling/galgaev/quran/common/PrefStarsCommon;

    .line 103
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsHelperMain:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {v0}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarsPagesSet()Ljava/util/Set;

    move-result-object v0

    .line 105
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsHelperMain:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {v1}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarsPagesNums()[I

    move-result-object v1

    .line 107
    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    if-eqz v0, :cond_0

    .line 109
    invoke-direct {p0, v1}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->sobiraemImya([I)V

    :cond_0
    return-void
.end method

.method private refreshUI()V
    .locals 2

    .line 165
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->makeAdapterList()V

    .line 166
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->adapter:Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;

    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsList:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;->myRefreshAdapter(Ljava/util/ArrayList;)V

    return-void
.end method

.method private sobiraemImya([I)V
    .locals 12

    .line 117
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->res:Landroid/content/res/Resources;

    const v1, 0x7f0337ae

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    .line 118
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->res:Landroid/content/res/Resources;

    const v2, 0x7f0335f6

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object v1

    .line 119
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->res:Landroid/content/res/Resources;

    const v3, 0x7f0335f8

    invoke-virtual {v2, v3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v2

    .line 122
    array-length v3, p1

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v3, :cond_1

    aget v5, p1, v4

    .line 124
    new-instance v6, Ling/galgaev/quran/objects/Stars_Type;

    invoke-direct {v6}, Ling/galgaev/quran/objects/Stars_Type;-><init>()V

    .line 127
    aget-object v7, v0, v5

    const-string v8, "_"

    .line 131
    invoke-virtual {v7, v8}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v8

    const-string v9, "t"

    .line 132
    invoke-virtual {v7, v9}, Ljava/lang/String;->lastIndexOf(Ljava/lang/String;)I

    move-result v9

    const/4 v10, 0x1

    add-int/2addr v9, v10

    .line 134
    invoke-virtual {v7, v9, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    .line 135
    invoke-static {v9}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    add-int/2addr v8, v10

    .line 139
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v11

    invoke-virtual {v7, v8, v11}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 140
    invoke-static {v7}, Ljava/lang/Integer;->valueOf(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    .line 142
    aget v8, v1, v5

    const-string v11, "<br/>"

    if-le v8, v10, :cond_0

    .line 143
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, -0x1

    aget-object v9, v2, v9

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, " <font color=\"#00ff66\">"

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "</font>/<font color=\"#8a0000\">"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v7, v1, v5

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, "</font><br/>"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ling/galgaev/quran/objects/Stars_Type;->setName(Ljava/lang/String;)V

    goto :goto_1

    .line 145
    :cond_0
    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v9, v9, -0x1

    aget-object v8, v2, v9

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ling/galgaev/quran/objects/Stars_Type;->setName(Ljava/lang/String;)V

    .line 147
    :goto_1
    invoke-virtual {v6, v10}, Ling/galgaev/quran/objects/Stars_Type;->setType(I)V

    .line 148
    invoke-virtual {v6, v5}, Ling/galgaev/quran/objects/Stars_Type;->setOpenPage(I)V

    .line 149
    iget-object v5, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsList:Ljava/util/ArrayList;

    invoke-virtual {v5, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_0

    :cond_1
    return-void
.end method

.method private sobiraemMore([I)V
    .locals 6

    .line 91
    array-length v0, p1

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    aget v2, p1, v1

    .line 92
    new-instance v3, Ling/galgaev/quran/objects/Stars_Type;

    invoke-direct {v3}, Ling/galgaev/quran/objects/Stars_Type;-><init>()V

    .line 93
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u041c\u043e\u043b\u044c\u0431\u044b \u043f\u0440\u043e\u0440\u043e\u043a\u0430 \ufdfa "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v5, v2, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ling/galgaev/quran/objects/Stars_Type;->setName(Ljava/lang/String;)V

    const/4 v4, 0x2

    .line 94
    invoke-virtual {v3, v4}, Ling/galgaev/quran/objects/Stars_Type;->setType(I)V

    .line 95
    invoke-virtual {v3, v2}, Ling/galgaev/quran/objects/Stars_Type;->setOpenPage(I)V

    .line 96
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsList:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method


# virtual methods
.method public longClick(ILandroid/view/View;)V
    .locals 1

    .line 201
    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->showToast(I)V

    .line 203
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsList:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/objects/Stars_Type;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/Stars_Type;->getType()I

    move-result p2

    const/4 v0, 0x1

    if-ne p2, v0, :cond_0

    .line 204
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsHelperMain:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/common/PrefStarsCommon;->removeStarInList(I)V

    .line 205
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsList:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/objects/Stars_Type;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/Stars_Type;->getType()I

    move-result p2

    const/4 v0, 0x2

    if-ne p2, v0, :cond_1

    .line 207
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsHelperMain:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {p2}, Ling/galgaev/quran/common/PrefStarsCommon;->getStarsPagesNums()[I

    move-result-object p2

    array-length p2, p2

    sub-int/2addr p1, p2

    .line 209
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsHelperAddMore:Ling/galgaev/quran/common/PrefStarsCommon;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/common/PrefStarsCommon;->removeStarInList(I)V

    .line 212
    :cond_1
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->refreshUI()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 1

    .line 41
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 43
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->res:Landroid/content/res/Resources;

    .line 45
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->makeAdapterList()V

    const-string p1, "myLogs"

    const-string v0, "StarsKrepostFragment onCreate"

    .line 46
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0036

    const/4 v0, 0x0

    .line 60
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 62
    new-instance p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 63
    new-instance p2, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsList:Ljava/util/ArrayList;

    invoke-direct {p2, p3, v0, p0}, Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;Ling/galgaev/quran/intrface/MyAdapterClickListner;)V

    iput-object p2, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->adapter:Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;

    .line 64
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->adapter:Ling/galgaev/quran/adapters/StarsListiRecyclerAdapter;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 180
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    const-string v0, "myLogs"

    const-string v1, "StarsKrepostFragment onDestroy"

    .line 181
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 170
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    const-string v0, "myLogs"

    const-string v1, "StarsKrepostFragment onPause"

    .line 171
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 159
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 160
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->refreshUI()V

    const-string v0, "myLogs"

    const-string v1, "StarsKrepostFragment onResume"

    .line 161
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 154
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    const-string v0, "myLogs"

    const-string v1, "StarsKrepostFragment onStart"

    .line 155
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStop()V
    .locals 2

    .line 175
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    const-string v0, "myLogs"

    const-string v1, "StarsKrepostFragment onStop"

    .line 176
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public showToast(I)V
    .locals 4

    .line 71
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsList:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Type;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Type;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "<br/> <big>\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0430 \u0423\u0434\u0430\u043b\u0435\u043d\u0430</big>"

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const/16 v2, 0x50

    const/16 v3, 0x1e

    invoke-direct {v0, v1, p1, v2, v3}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method

.method public simpleClick(ILandroid/view/View;)V
    .locals 2

    .line 187
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 189
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Type;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Stars_Type;->getType()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 190
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/activity/Krepost_Activity;

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    goto :goto_0

    .line 192
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Type;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Stars_Type;->getType()I

    move-result v0

    const/4 v1, 0x2

    if-ne v0, v1, :cond_1

    .line 193
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/activity/Krepost_UserContentActivity;

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 195
    :cond_1
    :goto_0
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsKrepostFragment;->starsList:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Type;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Type;->getOpenPage()I

    move-result p1

    const-string v0, "page"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 196
    invoke-virtual {p0, p2}, Ling/galgaev/quran/fragments/StarsKrepostFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
