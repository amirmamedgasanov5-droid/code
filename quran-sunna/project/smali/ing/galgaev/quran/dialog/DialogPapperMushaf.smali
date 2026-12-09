.class public Ling/galgaev/quran/dialog/DialogPapperMushaf;
.super Landroidx/fragment/app/DialogFragment;
.source "DialogPapperMushaf.java"

# interfaces
.implements Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ItemClickListener;


# instance fields
.field private adapter:Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;

.field private data:[I

.field private sPref:Landroid/content/SharedPreferences;

.field titles:[Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 21
    invoke-direct {p0}, Landroidx/fragment/app/DialogFragment;-><init>()V

    const/4 v0, 0x6

    new-array v0, v0, [I

    .line 24
    fill-array-data v0, :array_0

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogPapperMushaf;->data:[I

    return-void

    :array_0
    .array-data 4
        0x7f08021f
        0x7f08021f
        0x7f08021f
        0x7f08021f
        0x7f08021f
        0x7f08021f
    .end array-data
.end method


# virtual methods
.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 4

    .line 40
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogPapperMushaf;->getDialog()Landroid/app/Dialog;

    move-result-object p3

    const v0, 0x7f100129

    invoke-virtual {p0, v0}, Ling/galgaev/quran/dialog/DialogPapperMushaf;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Landroid/app/Dialog;->setTitle(Ljava/lang/CharSequence;)V

    .line 42
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogPapperMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-virtual {p3}, Landroidx/fragment/app/FragmentActivity;->getResources()Landroid/content/res/Resources;

    move-result-object p3

    const v0, 0x7f033a15

    invoke-virtual {p3, v0}, Landroid/content/res/Resources;->getStringArray(I)[Ljava/lang/String;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/dialog/DialogPapperMushaf;->titles:[Ljava/lang/String;

    const/4 p3, 0x0

    const v0, 0x7f0c0036

    .line 44
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    const p2, 0x7f090257

    .line 48
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    .line 49
    new-instance v0, Landroidx/recyclerview/widget/GridLayoutManager;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogPapperMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Landroidx/recyclerview/widget/GridLayoutManager;-><init>(Landroid/content/Context;I)V

    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 50
    new-instance v0, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogPapperMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    iget-object v2, p0, Ling/galgaev/quran/dialog/DialogPapperMushaf;->data:[I

    iget-object v3, p0, Ling/galgaev/quran/dialog/DialogPapperMushaf;->titles:[Ljava/lang/String;

    invoke-direct {v0, v1, v2, v3}, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;-><init>(Landroid/content/Context;[I[Ljava/lang/String;)V

    iput-object v0, p0, Ling/galgaev/quran/dialog/DialogPapperMushaf;->adapter:Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;

    .line 51
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogPapperMushaf;->adapter:Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;

    invoke-virtual {v0, p0}, Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;->setClickListener(Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter$ItemClickListener;)V

    .line 52
    iget-object v0, p0, Ling/galgaev/quran/dialog/DialogPapperMushaf;->adapter:Ling/galgaev/quran/adapters/PapperMushafChooseRecyclerAdapter;

    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 54
    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogPapperMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    const-string v0, "pref_QuranPapper"

    invoke-virtual {p2, v0, p3}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Ling/galgaev/quran/dialog/DialogPapperMushaf;->sPref:Landroid/content/SharedPreferences;

    return-object p1
.end method

.method public onItemClick(Landroid/view/View;I)V
    .locals 2

    .line 62
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogPapperMushaf;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    add-int/lit8 v0, p2, 0x1

    const-string v1, "mushaf_ver"

    invoke-interface {p1, v1, v0}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 65
    iget-object p1, p0, Ling/galgaev/quran/dialog/DialogPapperMushaf;->titles:[Ljava/lang/String;

    aget-object p1, p1, p2

    invoke-virtual {p0, p1}, Ling/galgaev/quran/dialog/DialogPapperMushaf;->showToast(Ljava/lang/String;)V

    return-void
.end method

.method public showToast(Ljava/lang/String;)V
    .locals 6

    .line 69
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/dialog/DialogPapperMushaf;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/16 v3, 0x11

    const/16 v4, 0x64

    const/4 v5, 0x0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    return-void
.end method
