.class public Ling/galgaev/quran/fragments/StarsNamesFragment;
.super Landroidx/fragment/app/Fragment;
.source "StarsNamesFragment.java"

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

.field imenaRus:[Ljava/lang/String;

.field imenaTranscript:[Ljava/lang/String;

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

    .line 29
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 34
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->araySobiraem:Ljava/util/ArrayList;

    .line 38
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->allNamesInPage:Ljava/lang/StringBuilder;

    const-string v0, "myLogs"

    .line 40
    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->LOG_TAG:Ljava/lang/String;

    return-void
.end method

.method private chitaemNastroikiDlyaAdaptera()V
    .locals 4

    .line 97
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->sPref:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v2, "stars"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->stars:Ljava/util/Set;

    .line 99
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->stars:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->size()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1

    .line 101
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->stars:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    .line 102
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->stars:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->size()I

    move-result v2

    new-array v2, v2, [Ljava/lang/Integer;

    iput-object v2, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->starsINT:[Ljava/lang/Integer;

    .line 104
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->araySobiraem:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->clear()V

    .line 106
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    .line 107
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->starsINT:[Ljava/lang/Integer;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    aput-object v3, v2, v1

    .line 108
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->starsINT:[Ljava/lang/Integer;

    aget-object v2, v2, v1

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-direct {p0, v2}, Ling/galgaev/quran/fragments/StarsNamesFragment;->sobiraemImya(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 120
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->araySobiraem:Ljava/util/ArrayList;

    .line 121
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    new-array v1, v1, [Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->gotovieImenaDlyaAdaptera:[Ljava/lang/String;

    goto :goto_1

    :cond_1
    new-array v0, v1, [Ljava/lang/String;

    .line 126
    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->gotovieImenaDlyaAdaptera:[Ljava/lang/String;

    :goto_1
    return-void
.end method

.method private refreshUI()V
    .locals 2

    .line 182
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->chitaemNastroikiDlyaAdaptera()V

    .line 183
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->adapter:Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;

    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->gotovieImenaDlyaAdaptera:[Ljava/lang/String;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;->myRefreshAdapter([Ljava/lang/String;)V

    return-void
.end method

.method private sobiraemImya(I)V
    .locals 6

    .line 138
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "names_dev_"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "array"

    const-string v2, "ing.galgaev.quran"

    invoke-virtual {v0, p1, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 140
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p1

    .line 143
    array-length v0, p1

    .line 145
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->allNamesInPage:Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->length()I

    move-result v2

    const/4 v3, 0x0

    invoke-virtual {v1, v3, v2}, Ljava/lang/StringBuilder;->delete(II)Ljava/lang/StringBuilder;

    :goto_0
    if-ge v3, v0, :cond_1

    .line 150
    aget v1, p1, v3

    add-int/lit8 v1, v1, -0x1

    .line 153
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->allNamesInPage:Ljava/lang/StringBuilder;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "<small><font face=\"serif\">"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->imenaTranscript:[Ljava/lang/String;

    aget-object v5, v5, v1

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "</font></tt> - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->imenaRus:[Ljava/lang/String;

    aget-object v1, v5, v1

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "</small>"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v0, -0x1

    if-ge v3, v1, :cond_0

    .line 159
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->allNamesInPage:Ljava/lang/StringBuilder;

    const-string v2, "<br/>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    .line 161
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->araySobiraem:Ljava/util/ArrayList;

    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->allNamesInPage:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method


# virtual methods
.method public longClick(ILandroid/view/View;)V
    .locals 1

    .line 212
    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/StarsNamesFragment;->showToast(I)V

    .line 213
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->stars:Ljava/util/Set;

    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->starsINT:[Ljava/lang/Integer;

    aget-object p1, v0, p1

    invoke-virtual {p1}, Ljava/lang/Integer;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-interface {p2, p1}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    .line 214
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    .line 215
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->stars:Ljava/util/Set;

    const-string v0, "stars"

    invoke-interface {p1, v0, p2}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 217
    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 218
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->refreshUI()V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 43
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 45
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0339b4

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->imenaTranscript:[Ljava/lang/String;

    .line 48
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0339b3

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->imenaRus:[Ljava/lang/String;

    .line 51
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0335f8

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->glavi:[Ljava/lang/String;

    .line 53
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    .line 54
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const-string v0, "pref_Names"

    const/4 v1, 0x0

    .line 53
    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->sPref:Landroid/content/SharedPreferences;

    .line 56
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->chitaemNastroikiDlyaAdaptera()V

    const-string p1, "myLogs"

    const-string v0, "StarsNamesFragment onCreate"

    .line 58
    invoke-static {p1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0036

    const/4 v0, 0x0

    .line 66
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 68
    new-instance p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 69
    new-instance p2, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->gotovieImenaDlyaAdaptera:[Ljava/lang/String;

    invoke-direct {p2, p3, v0, p0}, Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;-><init>(Landroid/content/Context;[Ljava/lang/String;Ling/galgaev/quran/intrface/MyAdapterClickListner;)V

    iput-object p2, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->adapter:Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;

    .line 70
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->adapter:Ling/galgaev/quran/adapters/CommonListGlaviRecyclerAdapter;

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 197
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    const-string v0, "myLogs"

    const-string v1, "StarsNamesFragment onDestroy"

    .line 198
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onPause()V
    .locals 2

    .line 187
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    const-string v0, "myLogs"

    const-string v1, "StarsNamesFragment onPause"

    .line 188
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onResume()V
    .locals 2

    .line 170
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    .line 171
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->refreshUI()V

    const-string v0, "myLogs"

    const-string v1, "StarsNamesFragment onResume"

    .line 172
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 165
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    const-string v0, "myLogs"

    const-string v1, "StarsNamesFragment onStart"

    .line 166
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStop()V
    .locals 2

    .line 192
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    const-string v0, "myLogs"

    const-string v1, "StarsNamesFragment onStop"

    .line 193
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public showToast(I)V
    .locals 4

    .line 78
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v3, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->araySobiraem:Ljava/util/ArrayList;

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "<br/> <big>\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0430 <font color=\"#FFA3A4\">\u0423\u0434\u0430\u043b\u0435\u043d\u0430</font></big>"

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

    .line 204
    new-instance p2, Landroid/content/Intent;

    invoke-direct {p2}, Landroid/content/Intent;-><init>()V

    .line 205
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsNamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-class v1, Ling/galgaev/quran/activity/Names_Activity;

    invoke-virtual {p2, v0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 206
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsNamesFragment;->starsINT:[Ljava/lang/Integer;

    aget-object p1, v0, p1

    const-string v0, "page"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 207
    invoke-virtual {p0, p2}, Ling/galgaev/quran/fragments/StarsNamesFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
