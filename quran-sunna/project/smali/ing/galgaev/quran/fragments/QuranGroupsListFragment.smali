.class public Ling/galgaev/quran/fragments/QuranGroupsListFragment;
.super Landroidx/fragment/app/Fragment;
.source "QuranGroupsListFragment.java"

# interfaces
.implements Ling/galgaev/quran/intrface/MyAdapterClickListner;


# static fields
.field private static final ARRAY_LIST_CONTER:Ljava/lang/String; = "arrlist_Counter"

.field private static final ARRAY_LIST_GROUPS:Ljava/lang/String; = "arrlist_Groups"

.field private static final LIST_ELEMENT:Ljava/lang/String; = "nomer_lvElementa"

.field private static final PAGE_NUM:Ljava/lang/String; = "nomer_stranici"

.field public static isFirstStart:Z = true

.field public static isStartAdapterRefresh:Z = false


# instance fields
.field public adapter:Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;

.field allGroupsList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;"
        }
    .end annotation
.end field

.field ayaConterArray:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;"
        }
    .end annotation
.end field

.field deti:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Stars_Child;",
            ">;"
        }
    .end annotation
.end field

.field private elementNum:I

.field llManager:Landroidx/recyclerview/widget/LinearLayoutManager;

.field oneGroup:Ling/galgaev/quran/objects/Stars_Group;

.field private pageNum:I

.field private rvList:Landroidx/recyclerview/widget/RecyclerView;

.field private state:Landroid/os/Parcelable;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    return-void
.end method

.method public constructor <init>()V
    .locals 0

    .line 32
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method public static newInstance(Ljava/util/ArrayList;Ljava/util/ArrayList;II)Ling/galgaev/quran/fragments/QuranGroupsListFragment;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;II)",
            "Ling/galgaev/quran/fragments/QuranGroupsListFragment;"
        }
    .end annotation

    .line 54
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "arrlist_Groups"

    .line 56
    invoke-virtual {v0, v1, p0}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const-string p0, "arrlist_Counter"

    .line 57
    invoke-virtual {v0, p0, p1}, Landroid/os/Bundle;->putParcelableArrayList(Ljava/lang/String;Ljava/util/ArrayList;)V

    const-string p0, "nomer_stranici"

    .line 59
    invoke-virtual {v0, p0, p2}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 62
    sget-boolean p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->isFirstStart:Z

    if-eqz p0, :cond_0

    const-string p0, "nomer_lvElementa"

    .line 64
    invoke-virtual {v0, p0, p3}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const/4 p0, 0x0

    .line 65
    sput-boolean p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->isFirstStart:Z

    .line 68
    :cond_0
    new-instance p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;

    invoke-direct {p0}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;-><init>()V

    .line 69
    invoke-virtual {p0, v0}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->setArguments(Landroid/os/Bundle;)V

    return-object p0
.end method

.method private setupRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 4

    .line 133
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->llManager:Landroidx/recyclerview/widget/LinearLayoutManager;

    .line 134
    iget-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->llManager:Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 137
    new-instance v0, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->oneGroup:Ling/galgaev/quran/objects/Stars_Group;

    iget-object v3, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->ayaConterArray:Ljava/util/ArrayList;

    invoke-direct {v0, v1, p0, v2, v3}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;-><init>(Landroid/content/Context;Ling/galgaev/quran/intrface/MyAdapterClickListner;Ling/galgaev/quran/objects/Stars_Group;Ljava/util/ArrayList;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->adapter:Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;

    .line 138
    iget-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->adapter:Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 143
    iget p1, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->elementNum:I

    const/4 v0, -0x1

    if-eq p1, v0, :cond_0

    .line 144
    iget-object v1, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->llManager:Landroidx/recyclerview/widget/LinearLayoutManager;

    const/4 v2, 0x0

    invoke-virtual {v1, p1, v2}, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V

    .line 145
    iput v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->elementNum:I

    :cond_0
    return-void
.end method


# virtual methods
.method public longClick(ILandroid/view/View;)V
    .locals 0

    .line 216
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/intrface/BookmarksTransDataInterface;

    invoke-interface {p2, p1}, Ling/galgaev/quran/intrface/BookmarksTransDataInterface;->longToch(I)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c00c8

    const/4 v0, 0x0

    .line 81
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    return-object p1
.end method

.method public onResume()V
    .locals 0

    .line 180
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    return-void
.end method

.method public onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V
    .locals 2

    .line 87
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onViewCreated(Landroid/view/View;Landroid/os/Bundle;)V

    .line 89
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->getArguments()Landroid/os/Bundle;

    move-result-object p2

    if-eqz p2, :cond_1

    const-string v0, "arrlist_Groups"

    .line 93
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->allGroupsList:Ljava/util/ArrayList;

    const-string v0, "arrlist_Counter"

    .line 94
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getParcelableArrayList(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->ayaConterArray:Ljava/util/ArrayList;

    const-string v0, "nomer_stranici"

    .line 99
    invoke-virtual {p2, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->pageNum:I

    const/4 v0, -0x1

    const-string v1, "nomer_lvElementa"

    .line 100
    invoke-virtual {p2, v1, v0}, Landroid/os/Bundle;->getInt(Ljava/lang/String;I)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->elementNum:I

    .line 103
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "myQGroupPage"

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->pageNum:I

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    .line 108
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->allGroupsList:Ljava/util/ArrayList;

    iget v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->pageNum:I

    invoke-virtual {p2, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/objects/Stars_Group;

    iput-object p2, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->oneGroup:Ling/galgaev/quran/objects/Stars_Group;

    .line 114
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->oneGroup:Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->deti:Ljava/util/List;

    .line 116
    iget-object p2, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->deti:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-lez p2, :cond_0

    .line 117
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "Tag, \u0421\u0443\u0440\u0430:\u0410\u044f\u0442= "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->deti:Ljava/util/List;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Child;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Stars_Child;->getSuraNum()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, " "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->deti:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Child;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Stars_Child;->getAyaNum()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "myLogs"

    invoke-static {v0, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    :cond_0
    const p2, 0x7f090256

    .line 123
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p1, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->rvList:Landroidx/recyclerview/widget/RecyclerView;

    .line 124
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->rvList:Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->setupRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    :cond_1
    return-void
.end method

.method public refreshContent(Ling/galgaev/quran/objects/Stars_Group;Ljava/util/ArrayList;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ling/galgaev/quran/objects/Stars_Group;",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;)V"
        }
    .end annotation

    const-string v0, "myLogs"

    const-string v1, "\u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u043a\u043e\u043d\u0442\u0435\u043d\u0442 \u0434\u0430\u043d\u043d\u044b\u0445 \u0434\u043b\u044f \u0430\u0434\u0430\u043f\u0442\u0435\u0440\u0430"

    .line 161
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 163
    iput-object p1, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->oneGroup:Ling/galgaev/quran/objects/Stars_Group;

    .line 164
    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->deti:Ljava/util/List;

    .line 165
    iput-object p2, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->ayaConterArray:Ljava/util/ArrayList;

    .line 167
    iget-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->adapter:Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;

    if-eqz v0, :cond_0

    .line 168
    invoke-virtual {v0, p1, p2}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->refreshAdapter(Ling/galgaev/quran/objects/Stars_Group;Ljava/util/ArrayList;)V

    .line 170
    iget-object p1, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->adapter:Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->notifyDataSetChanged()V

    :cond_0
    return-void
.end method

.method public refreshCounter(Ljava/util/ArrayList;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Counter_Obj;",
            ">;)V"
        }
    .end annotation

    .line 238
    iput-object p1, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->ayaConterArray:Ljava/util/ArrayList;

    return-void
.end method

.method public refresh_CURRENT_Page()V
    .locals 2

    const-string v0, "myLogs"

    const-string v1, "\u041e\u0431\u043d\u043e\u0432\u043b\u0435\u043d\u0438\u0435 \u0432\u0438\u0434\u0435\u043c\u043e\u0433\u043e \u0444\u0440\u0430\u0433\u043c\u0435\u043d\u0442\u0430 \u0441 recyclerView"

    .line 152
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 154
    iget-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->llManager:Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {v0}, Landroidx/recyclerview/widget/LinearLayoutManager;->onSaveInstanceState()Landroid/os/Parcelable;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->state:Landroid/os/Parcelable;

    .line 155
    iget-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->rvList:Landroidx/recyclerview/widget/RecyclerView;

    invoke-direct {p0, v0}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->setupRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    .line 156
    iget-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->llManager:Landroidx/recyclerview/widget/LinearLayoutManager;

    iget-object v1, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->state:Landroid/os/Parcelable;

    invoke-virtual {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->onRestoreInstanceState(Landroid/os/Parcelable;)V

    return-void
.end method

.method public scrolLV(I)V
    .locals 2

    .line 243
    iget-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->llManager:Landroidx/recyclerview/widget/LinearLayoutManager;

    const/16 v1, 0x14

    invoke-virtual {v0, p1, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;->scrollToPositionWithOffset(II)V

    return-void
.end method

.method public setAllCounter()V
    .locals 1

    .line 234
    iget-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->adapter:Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->notifyDataSetChanged()V

    return-void
.end method

.method public setCounter(I)V
    .locals 1

    .line 229
    iget-object v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->adapter:Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;

    if-eqz v0, :cond_0

    .line 230
    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/QuranGBookmarksRecyclerAdapter;->notifyItemChanged(I)V

    :cond_0
    return-void
.end method

.method public simpleClick(ILandroid/view/View;)V
    .locals 1

    .line 205
    invoke-virtual {p2}, Landroid/view/View;->getId()I

    move-result p2

    const v0, 0x7f090188

    if-ne p2, v0, :cond_0

    .line 206
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/intrface/BookmarksTransDataInterface;

    invoke-interface {p2, p1}, Ling/galgaev/quran/intrface/BookmarksTransDataInterface;->editDBaction(I)V

    goto :goto_0

    .line 208
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/intrface/BookmarksTransDataInterface;

    iget v0, p0, Ling/galgaev/quran/fragments/QuranGroupsListFragment;->pageNum:I

    invoke-interface {p2, v0, p1}, Ling/galgaev/quran/intrface/BookmarksTransDataInterface;->simleToch(II)V

    :goto_0
    return-void
.end method
