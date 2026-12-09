.class public Ling/galgaev/quran/find/FindFrag;
.super Landroidx/fragment/app/Fragment;
.source "FindFrag.java"


# instance fields
.field SUGGESTIONS:[Ljava/lang/String;

.field private mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

.field private pageCorector:[I


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 23
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/find/FindFrag;)Landroidx/cursoradapter/widget/SimpleCursorAdapter;
    .locals 0

    .line 23
    iget-object p0, p0, Ling/galgaev/quran/find/FindFrag;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    return-object p0
.end method

.method static synthetic access$100(Ling/galgaev/quran/find/FindFrag;)[I
    .locals 0

    .line 23
    iget-object p0, p0, Ling/galgaev/quran/find/FindFrag;->pageCorector:[I

    return-object p0
.end method

.method static synthetic access$200(Ling/galgaev/quran/find/FindFrag;Ljava/lang/String;)V
    .locals 0

    .line 23
    invoke-direct {p0, p1}, Ling/galgaev/quran/find/FindFrag;->populateAdapter(Ljava/lang/String;)V

    return-void
.end method

.method private populateAdapter(Ljava/lang/String;)V
    .locals 7

    .line 113
    new-instance v0, Landroid/database/MatrixCursor;

    const/4 v1, 0x2

    new-array v2, v1, [Ljava/lang/String;

    const/4 v3, 0x0

    const-string v4, "_id"

    aput-object v4, v2, v3

    const/4 v4, 0x1

    const-string v5, "Azkar"

    aput-object v5, v2, v4

    invoke-direct {v0, v2}, Landroid/database/MatrixCursor;-><init>([Ljava/lang/String;)V

    const/4 v2, 0x0

    .line 114
    :goto_0
    iget-object v5, p0, Ling/galgaev/quran/find/FindFrag;->SUGGESTIONS:[Ljava/lang/String;

    array-length v6, v5

    if-ge v2, v6, :cond_1

    .line 118
    aget-object v5, v5, v2

    invoke-virtual {v5}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v5, v6}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v5

    const/4 v6, -0x1

    if-eq v5, v6, :cond_0

    new-array v5, v1, [Ljava/lang/Object;

    .line 119
    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    aput-object v6, v5, v3

    iget-object v6, p0, Ling/galgaev/quran/find/FindFrag;->SUGGESTIONS:[Ljava/lang/String;

    aget-object v6, v6, v2

    invoke-static {v6}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v6

    aput-object v6, v5, v4

    invoke-virtual {v0, v5}, Landroid/database/MatrixCursor;->addRow([Ljava/lang/Object;)V

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 123
    :cond_1
    iget-object p1, p0, Ling/galgaev/quran/find/FindFrag;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    invoke-virtual {p1, v0}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;->changeCursor(Landroid/database/Cursor;)V

    return-void
.end method


# virtual methods
.method public onActivityCreated(Landroid/os/Bundle;)V
    .locals 0

    .line 50
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onActivityCreated(Landroid/os/Bundle;)V

    const/4 p1, 0x1

    .line 51
    invoke-virtual {p0, p1}, Ling/galgaev/quran/find/FindFrag;->setHasOptionsMenu(Z)V

    return-void
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 7

    .line 33
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 35
    invoke-virtual {p0}, Ling/galgaev/quran/find/FindFrag;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0335f8

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/find/FindFrag;->SUGGESTIONS:[Ljava/lang/String;

    .line 36
    invoke-virtual {p0}, Ling/galgaev/quran/find/FindFrag;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    const v0, 0x7f0337ad

    invoke-virtual {p1, v0}, Landroid/content/res/Resources;->getIntArray(I)[I

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/find/FindFrag;->pageCorector:[I

    const/4 p1, 0x1

    new-array v4, p1, [Ljava/lang/String;

    const/4 v0, 0x0

    const-string v1, "Azkar"

    aput-object v1, v4, v0

    new-array v5, p1, [I

    const p1, 0x1020014

    aput p1, v5, v0

    .line 40
    new-instance p1, Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/find/FindFrag;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const v2, 0x1090003

    const/4 v3, 0x0

    const/4 v6, 0x2

    move-object v0, p1

    invoke-direct/range {v0 .. v6}, Landroidx/cursoradapter/widget/SimpleCursorAdapter;-><init>(Landroid/content/Context;ILandroid/database/Cursor;[Ljava/lang/String;[II)V

    iput-object p1, p0, Ling/galgaev/quran/find/FindFrag;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 1

    .line 56
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    const v0, 0x7f0d0010

    .line 57
    invoke-virtual {p2, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    return-void
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)V
    .locals 1

    .line 62
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onPrepareOptionsMenu(Landroid/view/Menu;)V

    const v0, 0x7f090036

    .line 64
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    invoke-static {p1}, Landroidx/core/view/MenuItemCompat;->getActionView(Landroid/view/MenuItem;)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/widget/SearchView;

    .line 65
    iget-object v0, p0, Ling/galgaev/quran/find/FindFrag;->mAdapter:Landroidx/cursoradapter/widget/SimpleCursorAdapter;

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setSuggestionsAdapter(Landroidx/cursoradapter/widget/CursorAdapter;)V

    const/4 v0, 0x0

    .line 66
    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setIconifiedByDefault(Z)V

    .line 69
    new-instance v0, Ling/galgaev/quran/find/FindFrag$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/find/FindFrag$1;-><init>(Ling/galgaev/quran/find/FindFrag;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setOnSuggestionListener(Landroidx/appcompat/widget/SearchView$OnSuggestionListener;)V

    .line 95
    new-instance v0, Ling/galgaev/quran/find/FindFrag$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/find/FindFrag$2;-><init>(Ling/galgaev/quran/find/FindFrag;)V

    invoke-virtual {p1, v0}, Landroidx/appcompat/widget/SearchView;->setOnQueryTextListener(Landroidx/appcompat/widget/SearchView$OnQueryTextListener;)V

    return-void
.end method
