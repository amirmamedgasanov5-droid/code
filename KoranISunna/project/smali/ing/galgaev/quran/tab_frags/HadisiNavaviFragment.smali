.class public Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;
.super Landroidx/fragment/app/Fragment;
.source "HadisiNavaviFragment.java"


# instance fields
.field FROM:[Ljava/lang/String;

.field glavi:[Ljava/lang/String;

.field itemListener:Landroid/widget/AdapterView$OnItemClickListener;

.field itemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

.field private mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

.field nomerGlaviArab:[Ljava/lang/String;

.field nomerGlaviRus:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 3

    .line 38
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "Hadis"

    aput-object v2, v0, v1

    .line 40
    iput-object v0, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->FROM:[Ljava/lang/String;

    .line 88
    new-instance v0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$1;-><init>(Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->itemListener:Landroid/widget/AdapterView$OnItemClickListener;

    .line 109
    new-instance v0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$2;-><init>(Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->itemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;)Landroidx/cursoradapter/widget/SimpleCursorAdapter;
    .locals 0

    .line 38
    iget-object p0, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;Ljava/lang/Integer;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->startHadisAct(Ljava/lang/Integer;)V

    return-void
.end method

.method static synthetic access$200(Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;Ljava/lang/String;)V
    .locals 0

    .line 38
    invoke-direct {p0, p1}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->populateAdapter(Ljava/lang/String;)V

    return-void
.end method

.method private populateAdapter(Ljava/lang/String;)V
    .locals 7

    .line 254
    new-instance v0, Landroid/database/MatrixCursor;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    iget-object v4, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->FROM:[Ljava/lang/String;

    aget-object v4, v4, v3

    const/4 v5, 0x1

    aput-object v4, v2, v5

    invoke-direct {v0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 255
    :goto_0
    iget-object v4, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->glavi:[Ljava/lang/String;

    array-length v6, v4

    if-ge v2, v6, :cond_1

    .line 256
    aget-object v4, v4, v2

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v4

    const/4 v6, -0x1

    if-eq v4, v6, :cond_0

    new-array v4, v1, [Ljava/lang/Object;

    .line 257
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v4, v3

    iget-object v6, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->glavi:[Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-static {v6}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v6

    aput-object v6, v4, v5

    invoke-virtual {v0, v4}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 260
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    invoke-virtual {p1, v0}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->changeCursor(Landroid/database/Cursor;)V

    return-void
.end method

.method private searchMenu()V
    .locals 8

    .line 50
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f033502

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->glavi:[Ljava/lang/String;

    const/4 v0, 0x1

    new-array v6, v0, [I

    const/4 v0, 0x0

    const v1, 0x1020014

    aput v1, v6, v0

    .line 53
    new-instance v0, Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    iget-object v5, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->FROM:[Ljava/lang/String;

    const v3, 0x1090003

    const/4 v4, 0x0

    const/4 v7, 0x2

    move-object v1, v0

    invoke-direct/range {v1 .. v7}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[II)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    return-void
.end method

.method private startHadisAct(Ljava/lang/Integer;)V
    .locals 3

    .line 246
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 247
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/Hadis_Navavi_Activity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "page"

    .line 248
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/io/Serializable;)Landroid/content/Intent;

    .line 249
    invoke-virtual {p0, v0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method


# virtual methods
.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 45
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->searchMenu()V

    .line 46
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 1

    const v0, 0x7f0d000b

    .line 145
    invoke-virtual {p2, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    .line 146
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0036

    const/4 v0, 0x0

    .line 67
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/recyclerview/widget/RecyclerView;

    .line 70
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f03352d

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->nomerGlaviRus:[Ljava/lang/String;

    .line 71
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    const p3, 0x7f0334d7

    invoke-virtual {p2, p3}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->nomerGlaviArab:[Ljava/lang/String;

    .line 74
    new-instance p2, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p1}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object p3

    invoke-direct {p2, p3}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 75
    new-instance p2, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->glavi:[Ljava/lang/String;

    invoke-direct {p2, p3, v0}, Ling/galgaev/quran/adapters/HadisGlaviEffAdapter;-><init>(Landroid/content/Context;[Ljava/lang/String;)V

    .line 76
    invoke-virtual {p1, p2}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    const/4 p2, 0x1

    .line 82
    invoke-virtual {p0, p2}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->setHasOptionsMenu(Z)V

    return-object p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 4

    .line 153
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const/4 v1, 0x4

    const/4 v2, 0x0

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    .line 172
    :sswitch_0
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v0, v0, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;

    if-eqz v0, :cond_0

    .line 175
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const-string v3, "pref_Common"

    invoke-virtual {v0, v3, v2}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 176
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "starsLastMenuInBox"

    .line 177
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    .line 178
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 181
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;->showStarsFragment()V

    goto :goto_0

    .line 162
    :sswitch_1
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 163
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/Hadis_Zubri_Activity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const/4 v1, 0x1

    const-string v2, "page"

    .line 164
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 165
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentActivity;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 189
    :sswitch_2
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 190
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-class v3, Ling/galgaev/quran/download/Frag_box_Download;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v2, "openFrag"

    .line 191
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v2, "version"

    .line 192
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 193
    invoke-virtual {p0, v0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 157
    :sswitch_3
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const-string v1, "pref_SorokHadisov"

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "start_page_pos"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 158
    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->startHadisAct(Ljava/lang/Integer;)V

    .line 199
    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f090123 -> :sswitch_3
        0x7f090127 -> :sswitch_2
        0x7f090135 -> :sswitch_1
        0x7f090158 -> :sswitch_0
    .end sparse-switch
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)V
    .locals 1

    .line 205
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onPrepareOptionsMenu(Landroid/view/Menu;)V

    const v0, 0x7f090036

    .line 206
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    invoke-static {p1}, Landroidx/core/view/MenuItemCompat;->getActionView(Landroid/view/MenuItem;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/SearchView;

    .line 207
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setSuggestionsAdapter(Landroidx/cursoradapter/widget/CursorAdapter;)V

    const/4 v0, 0x0

    .line 208
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setIconifiedByDefault(Z)V

    .line 211
    new-instance v0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$3;-><init>(Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setOnSuggestionListener(Landroidx/appcompat/widget/SearchView$OnSuggestionListener;)V

    .line 229
    new-instance v0, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$4;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/HadisiNavaviFragment$4;-><init>(Ling/galgaev/quran/tab_frags/HadisiNavaviFragment;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setOnQueryTextListener(Landroidx/appcompat/widget/SearchView$OnQueryTextListener;)V

    return-void
.end method
