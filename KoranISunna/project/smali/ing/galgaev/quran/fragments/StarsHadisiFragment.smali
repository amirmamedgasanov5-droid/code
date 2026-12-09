.class public Ling/galgaev/quran/fragments/StarsHadisiFragment;
.super Landroidx/fragment/app/Fragment;
.source "StarsHadisiFragment.java"

# interfaces
.implements Ling/galgaev/quran/intrface/MyAdapterClickListner;


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field adapter:Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;

.field allNamesInPage:Ljava/lang/StringBuilder;

.field araySobiraem:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field glavi:[Ljava/lang/String;

.field gotovieImenaDlyaAdaptera:[Ljava/lang/String;

.field itemListener:Landroid/widget/AdapterView$OnItemClickListener;

.field sPref:Landroid/content/SharedPreferences;

.field stars:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field starsINT:[Ljava/lang/Integer;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 31
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 36
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->araySobiraem:Ljava/util/ArrayList;

    .line 40
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->allNamesInPage:Ljava/lang/StringBuilder;

    const-string v0, "myLogs"

    .line 42
    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->LOG_TAG:Ljava/lang/String;

    .line 86
    new-instance v0, Ling/galgaev/quran/fragments/StarsHadisiFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/StarsHadisiFragment$1;-><init>(Ling/galgaev/quran/fragments/StarsHadisiFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    return-void
.end method

.method private chitaemNastroikiDlyaAdaptera()V
    .locals 4

    .line 150
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->sPref:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v2, "stars"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->stars:Ljava/util/Set;

    .line 152
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->stars:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 154
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->stars:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 155
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->stars:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/Integer;

    iput-object v2, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->starsINT:[Ljava/lang/Integer;

    .line 157
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->araySobiraem:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 159
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 160
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->starsINT:[Ljava/lang/Integer;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    .line 161
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->starsINT:[Ljava/lang/Integer;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v2}, Ling/galgaev/quran/fragments/StarsHadisiFragment;->sobiraemImya(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 173
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->araySobiraem:Ljava/util/ArrayList;

    .line 174
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->gotovieImenaDlyaAdaptera:[Ljava/lang/String;

    goto :goto_1

    :cond_1
    new-array v0, v1, [Ljava/lang/String;

    .line 179
    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->gotovieImenaDlyaAdaptera:[Ljava/lang/String;

    :goto_1
    return-void
.end method

.method private refreshUI()V
    .locals 2

    .line 214
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsHadisiFragment;->chitaemNastroikiDlyaAdaptera()V

    .line 215
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->adapter:Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;

    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->gotovieImenaDlyaAdaptera:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;->myRefreshAdapter([Ljava/lang/String;)V

    return-void
.end method

.method private sobiraemImya(I)V
    .locals 2

    .line 191
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->araySobiraem:Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->glavi:[Ljava/lang/String;

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public longClick(ILandroid/view/View;)V
    .locals 1

    .line 244
    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/StarsHadisiFragment;->showToast(I)V

    .line 246
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->stars:Ljava/util/Set;

    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->starsINT:[Ljava/lang/Integer;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 248
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 249
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->stars:Ljava/util/Set;

    const-string v0, "stars"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 251
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 252
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsHadisiFragment;->refreshUI()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 45
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 48
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsHadisiFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f033502

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->glavi:[Ljava/lang/String;

    .line 50
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsHadisiFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    .line 51
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsHadisiFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const-string v0, "pref_SorokHadisov"

    const/4 v1, 0x0

    .line 50
    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->sPref:Landroid/content/SharedPreferences;

    .line 53
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsHadisiFragment;->chitaemNastroikiDlyaAdaptera()V

    const-string p1, "myLogs"

    const-string v0, "StarsHadisiFragment onCreate"

    .line 55
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0036

    const/4 v0, 0x0

    .line 63
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 65
    new-instance p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 66
    new-instance p2, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsHadisiFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->gotovieImenaDlyaAdaptera:[Ljava/lang/String;

    invoke-direct {p2, p3, v0, p0}, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;-><init>(Landroid/content/Context;[Ljava/lang/String;Ling/galgaev/quran/intrface/MyAdapterClickListner;)V

    iput-object p2, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->adapter:Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;

    .line 67
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->adapter:Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 230
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    const-string v0, "myLogs"

    const-string v1, "StarsHadisiFragment onDestroy"

    .line 231
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 220
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    const-string v0, "myLogs"

    const-string v1, "StarsHadisiFragment onPause"

    .line 221
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 200
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 202
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsHadisiFragment;->refreshUI()V

    const-string v0, "myLogs"

    const-string v1, "StarsHadisiFragment onResume"

    .line 204
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 195
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    const-string v0, "myLogs"

    const-string v1, "StarsHadisiFragment onStart"

    .line 196
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStop()V
    .locals 2

    .line 225
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    const-string v0, "myLogs"

    const-string v1, "StarsHadisiFragment onStop"

    .line 226
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public showToast(I)V
    .locals 4

    .line 123
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsHadisiFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->araySobiraem:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". <br/> <big>\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0430 <font color=\"#FFA3A4\">\u0423\u0434\u0430\u043b\u0435\u043d\u0430</font></big>"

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

    .line 236
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 237
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsHadisiFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 238
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsHadisiFragment;->starsINT:[Ljava/lang/Integer;

    aget-object p1, v0, p1

    const-string v0, "page"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 239
    invoke-virtual {p0, p2}, Ling/galgaev/quran/fragments/StarsHadisiFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
