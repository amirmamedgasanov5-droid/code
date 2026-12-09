.class public Ling/galgaev/quran/tab_frags/NamesFragment;
.super Landroidx/fragment/app/Fragment;
.source "NamesFragment.java"

# interfaces
.implements Ling/galgaev/quran/intrface/MyAdapterClickListner;
.implements Landroidx/appcompat/widget/SearchView$OnQueryTextListener;


# static fields
.field public static names_arabic:[Ljava/lang/String;

.field public static names_perevod:[Ljava/lang/String;

.field public static names_transcript:[Ljava/lang/String;


# instance fields
.field adapter:Ling/galgaev/quran/adapters/NamesChapterAdapter;

.field private allItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Chapter_item;",
            ">;"
        }
    .end annotation
.end field

.field private onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 37
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 92
    new-instance v0, Ling/galgaev/quran/tab_frags/NamesFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/NamesFragment$1;-><init>(Ling/galgaev/quran/tab_frags/NamesFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/NamesFragment;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    return-void
.end method

.method private static filter(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Chapter_item;",
            ">;",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Chapter_item;",
            ">;"
        }
    .end annotation

    .line 123
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 125
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 126
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_0
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Chapter_item;

    .line 127
    invoke-virtual {v1}, Ling/galgaev/quran/objects/Chapter_item;->getName_AR()Ljava/lang/String;

    move-result-object v2

    .line 128
    invoke-virtual {v1}, Ling/galgaev/quran/objects/Chapter_item;->getName_RU()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 130
    invoke-virtual {v1}, Ling/galgaev/quran/objects/Chapter_item;->getName_Trans()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v4

    .line 131
    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    .line 135
    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 136
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private setupRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V
    .locals 3

    .line 67
    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 68
    new-instance v0, Ling/galgaev/quran/adapters/NamesChapterAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/NamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/tab_frags/NamesFragment;->allItems:Ljava/util/List;

    invoke-direct {v0, v1, v2}, Ling/galgaev/quran/adapters/NamesChapterAdapter;-><init>(Landroid/content/Context;Ljava/util/List;)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/NamesFragment;->adapter:Ling/galgaev/quran/adapters/NamesChapterAdapter;

    .line 69
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/NamesFragment;->adapter:Ling/galgaev/quran/adapters/NamesChapterAdapter;

    invoke-virtual {p1, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    return-void
.end method


# virtual methods
.method getResourceForChapter()V
    .locals 3

    .line 197
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/NamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    .line 198
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0339b4

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ling/galgaev/quran/tab_frags/NamesFragment;->names_transcript:[Ljava/lang/String;

    .line 199
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const v2, 0x7f0339b3

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v1

    sput-object v1, Ling/galgaev/quran/tab_frags/NamesFragment;->names_perevod:[Ljava/lang/String;

    .line 200
    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f0339b2

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ling/galgaev/quran/tab_frags/NamesFragment;->names_arabic:[Ljava/lang/String;

    return-void
.end method

.method public longClick(ILandroid/view/View;)V
    .locals 2

    .line 80
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/NamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "n_"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "raw"

    const-string v1, "ing.galgaev.quran"

    invoke-virtual {p2, p1, v0, v1}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    .line 83
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/NamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-static {p2, p1}, Landroid/media/MediaPlayer;->create(Landroid/content/Context;I)Landroid/media/MediaPlayer;

    move-result-object p1

    .line 85
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->isPlaying()Z

    move-result p2

    if-nez p2, :cond_0

    .line 86
    invoke-virtual {p1}, Landroid/media/MediaPlayer;->start()V

    .line 88
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/NamesFragment;->onCompletionListener:Landroid/media/MediaPlayer$OnCompletionListener;

    invoke-virtual {p1, p2}, Landroid/media/MediaPlayer;->setOnCompletionListener(Landroid/media/MediaPlayer$OnCompletionListener;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 2

    const v0, 0x7f0d000e

    .line 104
    invoke-virtual {p2, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const v0, 0x7f090036

    .line 105
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 106
    invoke-static {v0}, Landroidx/core/view/MenuItemCompat;->getActionView(Landroid/view/MenuItem;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/SearchView;

    const-string v1, "\u041f\u043e\u0438\u0441\u043a"

    .line 107
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SearchView;->setQueryHint(Ljava/lang/CharSequence;)V

    .line 108
    invoke-virtual {v0, p0}, Landroidx/appcompat/widget/SearchView;->setOnQueryTextListener(Landroidx/appcompat/widget/SearchView$OnQueryTextListener;)V

    .line 110
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const/4 p3, 0x0

    const v0, 0x7f0c0036

    .line 44
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 46
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/NamesFragment;->allItems:Ljava/util/List;

    .line 47
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/NamesFragment;->getResourceForChapter()V

    :goto_0
    const/16 p2, 0x63

    if-ge p3, p2, :cond_0

    .line 50
    new-instance p2, Ling/galgaev/quran/objects/Chapter_item;

    invoke-direct {p2}, Ling/galgaev/quran/objects/Chapter_item;-><init>()V

    .line 52
    invoke-virtual {p2, p3}, Ling/galgaev/quran/objects/Chapter_item;->setPos_num(I)V

    .line 53
    sget-object v0, Ling/galgaev/quran/tab_frags/NamesFragment;->names_arabic:[Ljava/lang/String;

    aget-object v0, v0, p3

    invoke-virtual {p2, v0}, Ling/galgaev/quran/objects/Chapter_item;->setName_AR(Ljava/lang/String;)V

    .line 54
    sget-object v0, Ling/galgaev/quran/tab_frags/NamesFragment;->names_perevod:[Ljava/lang/String;

    aget-object v0, v0, p3

    invoke-virtual {p2, v0}, Ling/galgaev/quran/objects/Chapter_item;->setName_RU(Ljava/lang/String;)V

    .line 55
    sget-object v0, Ling/galgaev/quran/tab_frags/NamesFragment;->names_transcript:[Ljava/lang/String;

    aget-object v0, v0, p3

    invoke-virtual {p2, v0}, Ling/galgaev/quran/objects/Chapter_item;->setName_Trans(Ljava/lang/String;)V

    .line 57
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/NamesFragment;->allItems:Ljava/util/List;

    invoke-interface {v0, p2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, 0x1

    goto :goto_0

    .line 60
    :cond_0
    invoke-direct {p0, p1}, Ling/galgaev/quran/tab_frags/NamesFragment;->setupRecyclerView(Landroidx/recyclerview/widget/RecyclerView;)V

    const/4 p2, 0x1

    .line 62
    invoke-virtual {p0, p2}, Ling/galgaev/quran/tab_frags/NamesFragment;->setHasOptionsMenu(Z)V

    return-object p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .line 150
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 152
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const v2, 0x7f090123

    const/4 v3, 0x0

    if-eq v1, v2, :cond_2

    const v2, 0x7f090142

    if-eq v1, v2, :cond_1

    const v0, 0x7f090158

    if-eq v1, v0, :cond_0

    goto :goto_0

    .line 175
    :cond_0
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/NamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v0, v0, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;

    if-eqz v0, :cond_3

    .line 178
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/NamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/NamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const-string v1, "pref_Common"

    invoke-virtual {v0, v1, v3}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 179
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x3

    const-string v2, "starsLastMenuInBox"

    .line 180
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 181
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 184
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/NamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;->showStarsFragment()V

    goto :goto_0

    .line 156
    :cond_1
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/NamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/NamesQuizHomeActivity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 157
    invoke-virtual {p0, v0}, Ling/galgaev/quran/tab_frags/NamesFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 163
    :cond_2
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/NamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/NamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const-string v2, "pref_Names"

    invoke-virtual {v1, v2, v3}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "start_page_pos"

    invoke-interface {v1, v2, v3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 166
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/NamesFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-class v3, Ling/galgaev/quran/activity/Names_Activity;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v2, "page"

    .line 167
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 168
    invoke-virtual {p0, v0}, Ling/galgaev/quran/tab_frags/NamesFragment;->startActivity(Landroid/content/Intent;)V

    .line 190
    :cond_3
    :goto_0
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 1

    .line 116
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/NamesFragment;->allItems:Ljava/util/List;

    invoke-static {v0, p1}, Ling/galgaev/quran/tab_frags/NamesFragment;->filter(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 117
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/NamesFragment;->adapter:Ling/galgaev/quran/adapters/NamesChapterAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/NamesChapterAdapter;->setChapList(Ljava/util/List;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public simpleClick(ILandroid/view/View;)V
    .locals 0

    return-void
.end method
