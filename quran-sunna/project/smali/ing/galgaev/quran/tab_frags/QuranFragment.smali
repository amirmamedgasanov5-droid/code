.class public Ling/galgaev/quran/tab_frags/QuranFragment;
.super Landroidx/fragment/app/Fragment;
.source "QuranFragment.java"

# interfaces
.implements Ling/galgaev/quran/intrface/MyAdapterClickListner;
.implements Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;
.implements Landroidx/appcompat/widget/SearchView$OnQueryTextListener;


# static fields
.field public static final LAST_SURA_QURAN_MODE_KEY:Ljava/lang/String; = "lastSuraInQuranMode"

.field static final hisbRubImages:[I

.field static final parts:[Ljava/lang/String;


# instance fields
.field private adapter:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;

.field private allItems:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/objects/Chapter_item;",
            ">;"
        }
    .end annotation
.end field

.field childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

.field dlgExtendedJuze:Landroid/app/DialogFragment;

.field dlgGoToAya:Landroidx/appcompat/app/AppCompatDialogFragment;

.field explvJuzeChapter:Landroid/widget/ExpandableListView;

.field juzeItemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

.field lastQuranMode:Ljava/lang/String;

.field lastSura:I

.field lvMainChapter:Landroidx/recyclerview/widget/RecyclerView;

.field sp_Menu:Landroid/content/SharedPreferences;

.field private sur_names_arab:[Ljava/lang/String;

.field private sur_names_rus:[Ljava/lang/String;

.field private sur_names_transcript:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 8

    const/16 v0, 0xa

    new-array v1, v0, [Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x0

    aput-object v2, v1, v3

    const-string v3, "1"

    const/4 v4, 0x1

    aput-object v3, v1, v4

    const-string v4, "2"

    const/4 v5, 0x2

    aput-object v4, v1, v5

    const-string v5, "3"

    const/4 v6, 0x3

    aput-object v5, v1, v6

    const-string v6, "4"

    const/4 v7, 0x4

    aput-object v6, v1, v7

    const/4 v7, 0x5

    aput-object v2, v1, v7

    const/4 v2, 0x6

    aput-object v3, v1, v2

    const/4 v2, 0x7

    aput-object v4, v1, v2

    const/16 v2, 0x8

    aput-object v5, v1, v2

    const/16 v2, 0x9

    aput-object v6, v1, v2

    .line 139
    sput-object v1, Ling/galgaev/quran/tab_frags/QuranFragment;->parts:[Ljava/lang/String;

    new-array v0, v0, [I

    .line 140
    fill-array-data v0, :array_0

    sput-object v0, Ling/galgaev/quran/tab_frags/QuranFragment;->hisbRubImages:[I

    return-void

    nop

    :array_0
    .array-data 4
        0x7f080143
        0x7f080144
        0x7f080145
        0x7f080146
        0x7f080147
        0x7f080148
        0x7f080149
        0x7f08014a
        0x7f08014b
        0x7f08014c
    .end array-data
.end method

.method public constructor <init>()V
    .locals 1

    .line 56
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 209
    new-instance v0, Ling/galgaev/quran/tab_frags/QuranFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/QuranFragment$1;-><init>(Ling/galgaev/quran/tab_frags/QuranFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    .line 251
    new-instance v0, Ling/galgaev/quran/tab_frags/QuranFragment$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/tab_frags/QuranFragment$2;-><init>(Ling/galgaev/quran/tab_frags/QuranFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->juzeItemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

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

    .line 306
    invoke-virtual {p1}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object p1

    .line 308
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 309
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

    .line 310
    invoke-virtual {v1}, Ling/galgaev/quran/objects/Chapter_item;->getName_AR()Ljava/lang/String;

    move-result-object v2

    .line 311
    invoke-virtual {v1}, Ling/galgaev/quran/objects/Chapter_item;->getName_RU()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v3

    .line 312
    invoke-virtual {v1}, Ling/galgaev/quran/objects/Chapter_item;->getName_Trans()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->toLowerCase()Ljava/lang/String;

    move-result-object v4

    .line 314
    invoke-virtual {v2, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v3, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_1

    invoke-virtual {v4, p1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 315
    :cond_1
    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_2
    return-object v0
.end method

.method private juzeContent(Landroid/view/View;)V
    .locals 11

    const v0, 0x7f09018c

    .line 149
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/ExpandableListView;

    iput-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->explvJuzeChapter:Landroid/widget/ExpandableListView;

    .line 152
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 v0, 0x1

    const/4 v1, 0x1

    const/4 v2, 0x1

    :goto_0
    const/16 v3, 0x1e

    if-gt v1, v3, :cond_6

    .line 165
    new-instance v3, Ling/galgaev/quran/objects/Juze_Group;

    invoke-direct {v3}, Ling/galgaev/quran/objects/Juze_Group;-><init>()V

    .line 166
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    move v5, v2

    const/4 v2, 0x1

    :goto_1
    const/16 v6, 0xa

    if-gt v2, v6, :cond_5

    .line 171
    new-instance v6, Ling/galgaev/quran/objects/Juze_Child;

    invoke-direct {v6}, Ling/galgaev/quran/objects/Juze_Child;-><init>()V

    const/4 v7, 0x0

    if-ne v2, v0, :cond_0

    const/4 v8, 0x1

    goto :goto_2

    :cond_0
    const/4 v8, 0x0

    :goto_2
    const/4 v9, 0x6

    if-ne v2, v9, :cond_1

    const/4 v7, 0x1

    :cond_1
    or-int/2addr v7, v8

    if-eqz v7, :cond_4

    const-string v7, ")"

    if-ne v2, v0, :cond_2

    .line 177
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v10, "\u0425\u0438\u0437\u0431 1 ("

    invoke-virtual {v8, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    :cond_2
    if-ne v2, v9, :cond_3

    .line 179
    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "\u0425\u0438\u0437\u0431 2 ("

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_3

    .line 183
    :cond_4
    sget-object v7, Ling/galgaev/quran/tab_frags/QuranFragment;->parts:[Ljava/lang/String;

    add-int/lit8 v8, v2, -0x1

    aget-object v7, v7, v8

    invoke-virtual {v6, v7}, Ling/galgaev/quran/objects/Juze_Child;->setJuzeName(Ljava/lang/String;)V

    .line 185
    :goto_3
    sget-object v7, Ling/galgaev/quran/tab_frags/QuranFragment;->hisbRubImages:[I

    add-int/lit8 v8, v2, -0x1

    aget v7, v7, v8

    invoke-virtual {v6, v7}, Ling/galgaev/quran/objects/Juze_Child;->setImage(I)V

    .line 187
    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 189
    invoke-virtual {v3, v4}, Ling/galgaev/quran/objects/Juze_Group;->setSpisokChildov(Ljava/util/ArrayList;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 192
    :cond_5
    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    move v2, v5

    goto :goto_0

    .line 196
    :cond_6
    new-instance v1, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-direct {v1, v2, p1}, Ling/galgaev/quran/adapters/QuranJuzeExpChapterAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    .line 197
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->explvJuzeChapter:Landroid/widget/ExpandableListView;

    invoke-virtual {p1, v1}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 199
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->explvJuzeChapter:Landroid/widget/ExpandableListView;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    invoke-virtual {p1, v1}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 200
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->explvJuzeChapter:Landroid/widget/ExpandableListView;

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->juzeItemlonglistner:Landroid/widget/AdapterView$OnItemLongClickListener;

    invoke-virtual {p1, v1}, Landroid/widget/ExpandableListView;->setOnItemLongClickListener(Landroid/widget/AdapterView$OnItemLongClickListener;)V

    .line 202
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x15

    if-lt p1, v1, :cond_7

    .line 203
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->explvJuzeChapter:Landroid/widget/ExpandableListView;

    invoke-virtual {p1, v0}, Landroid/widget/ExpandableListView;->setNestedScrollingEnabled(Z)V

    :cond_7
    return-void
.end method

.method private showToastCentre(Ljava/lang/String;)V
    .locals 6

    .line 437
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/16 v3, 0x30

    const/16 v4, 0x64

    const/4 v5, 0x0

    move-object v2, p1

    invoke-direct/range {v0 .. v5}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;III)V

    return-void
.end method

.method private suraNames()V
    .locals 1

    .line 88
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v0

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Arabic()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sur_names_arab:[Ljava/lang/String;

    .line 89
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v0

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sur_names_rus:[Ljava/lang/String;

    .line 90
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v0

    invoke-virtual {v0}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sur_names_transcript:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public longClick(ILandroid/view/View;)V
    .locals 1

    .line 480
    new-instance p2, Landroid/os/Bundle;

    invoke-direct {p2}, Landroid/os/Bundle;-><init>()V

    const-string v0, "SuraNumber"

    .line 481
    invoke-virtual {p2, v0, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    .line 482
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->dlgGoToAya:Landroidx/appcompat/app/AppCompatDialogFragment;

    invoke-virtual {p1, p2}, Landroidx/appcompat/app/AppCompatDialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 484
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->dlgGoToAya:Landroidx/appcompat/app/AppCompatDialogFragment;

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getSupportFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    const-string v0, "dlgGoToAya"

    invoke-virtual {p1, p2, v0}, Landroidx/appcompat/app/AppCompatDialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 2

    const v0, 0x7f0d000f

    .line 285
    invoke-virtual {p2, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const v0, 0x7f090036

    .line 288
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    .line 289
    invoke-static {v0}, Landroidx/core/view/MenuItemCompat;->getActionView(Landroid/view/MenuItem;)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroidx/appcompat/widget/SearchView;

    const-string v1, "\u041d\u0430\u0437\u0432\u0430\u043d\u0438\u0435 \u0421\u0443\u0440\u044b"

    .line 290
    invoke-virtual {v0, v1}, Landroidx/appcompat/widget/SearchView;->setQueryHint(Ljava/lang/CharSequence;)V

    .line 291
    invoke-virtual {v0, p0}, Landroidx/appcompat/widget/SearchView;->setOnQueryTextListener(Landroidx/appcompat/widget/SearchView$OnQueryTextListener;)V

    .line 293
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 3

    .line 97
    invoke-direct {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->suraNames()V

    .line 100
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-static {p3}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    .line 101
    iget-object p3, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {p3, p0}, Landroid/content/SharedPreferences;->registerOnSharedPreferenceChangeListener(Landroid/content/SharedPreferences$OnSharedPreferenceChangeListener;)V

    .line 105
    new-instance p3, Ling/galgaev/quran/dialog/DialogGoToAya;

    invoke-direct {p3}, Ling/galgaev/quran/dialog/DialogGoToAya;-><init>()V

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->dlgGoToAya:Landroidx/appcompat/app/AppCompatDialogFragment;

    .line 106
    new-instance p3, Ling/galgaev/quran/dialog/DialogExtendedJuze;

    invoke-direct {p3}, Ling/galgaev/quran/dialog/DialogExtendedJuze;-><init>()V

    iput-object p3, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->dlgExtendedJuze:Landroid/app/DialogFragment;

    const/4 p3, 0x0

    const v0, 0x7f0c00bc

    .line 107
    invoke-virtual {p1, v0, p2, p3}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p1

    .line 110
    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->allItems:Ljava/util/List;

    const/4 p2, 0x0

    :goto_0
    const/16 v0, 0x72

    if-ge p2, v0, :cond_0

    .line 113
    new-instance v0, Ling/galgaev/quran/objects/Chapter_item;

    invoke-direct {v0}, Ling/galgaev/quran/objects/Chapter_item;-><init>()V

    .line 115
    invoke-virtual {v0, p2}, Ling/galgaev/quran/objects/Chapter_item;->setPos_num(I)V

    .line 116
    iget-object v1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sur_names_arab:[Ljava/lang/String;

    aget-object v1, v1, p2

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/Chapter_item;->setName_AR(Ljava/lang/String;)V

    .line 117
    iget-object v1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sur_names_rus:[Ljava/lang/String;

    aget-object v1, v1, p2

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/Chapter_item;->setName_RU(Ljava/lang/String;)V

    .line 118
    iget-object v1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sur_names_transcript:[Ljava/lang/String;

    aget-object v1, v1, p2

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/Chapter_item;->setName_Trans(Ljava/lang/String;)V

    .line 120
    iget-object v1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->allItems:Ljava/util/List;

    invoke-interface {v1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 p2, p2, 0x1

    goto :goto_0

    :cond_0
    const p2, 0x7f0901b7

    .line 124
    invoke-virtual {p1, p2}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p2

    check-cast p2, Landroidx/recyclerview/widget/RecyclerView;

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->lvMainChapter:Landroidx/recyclerview/widget/RecyclerView;

    .line 125
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->lvMainChapter:Landroidx/recyclerview/widget/RecyclerView;

    new-instance v0, Landroidx/recyclerview/widget/LinearLayoutManager;

    invoke-virtual {p2}, Landroidx/recyclerview/widget/RecyclerView;->getContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Landroidx/recyclerview/widget/LinearLayoutManager;-><init>(Landroid/content/Context;)V

    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setLayoutManager(Landroidx/recyclerview/widget/RecyclerView$LayoutManager;)V

    .line 126
    new-instance p2, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->allItems:Ljava/util/List;

    iget-object v2, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-direct {p2, v0, v1, p0, v2}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;-><init>(Landroid/content/Context;Ljava/util/List;Ling/galgaev/quran/intrface/MyAdapterClickListner;Landroid/content/SharedPreferences;)V

    iput-object p2, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->adapter:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;

    .line 127
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->lvMainChapter:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->adapter:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;

    invoke-virtual {p2, v0}, Landroidx/recyclerview/widget/RecyclerView;->setAdapter(Landroidx/recyclerview/widget/RecyclerView$Adapter;)V

    .line 129
    iget-object p2, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->lvMainChapter:Landroidx/recyclerview/widget/RecyclerView;

    iget-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "lastSuraInQuranMode"

    invoke-interface {v0, v1, p3}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p3

    add-int/lit8 p3, p3, -0x3

    invoke-virtual {p2, p3}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    .line 131
    invoke-direct {p0, p1}, Ling/galgaev/quran/tab_frags/QuranFragment;->juzeContent(Landroid/view/View;)V

    const/4 p2, 0x1

    .line 133
    invoke-virtual {p0, p2}, Ling/galgaev/quran/tab_frags/QuranFragment;->setHasOptionsMenu(Z)V

    return-object p1
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 9

    .line 347
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 348
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const-string v2, "nomerAya"

    const-string v3, "nomerSuri"

    const-string v4, "lastSura"

    const-string v5, "lastAya"

    const/4 v6, 0x0

    const/4 v7, 0x1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    .line 356
    :sswitch_0
    iget-object v1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v1, v5, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 357
    iget-object v5, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v5, v4, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v4

    .line 359
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    const-class v6, Ling/galgaev/quran/Q_ListMiX;

    invoke-virtual {v0, v5, v6}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 360
    invoke-virtual {v0, v3, v4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 361
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 362
    invoke-virtual {p0, v0}, Ling/galgaev/quran/tab_frags/QuranFragment;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 388
    :sswitch_1
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-string v8, "pref_Quran_Visual"

    invoke-virtual {v1, v8, v6}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 390
    invoke-interface {v1, v5, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 391
    invoke-interface {v1, v4, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 393
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    const-class v6, Ling/galgaev/quran/Q_VisualAya;

    invoke-virtual {v0, v4, v6}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 394
    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    sub-int/2addr v5, v7

    .line 395
    invoke-virtual {v0, v2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 396
    invoke-virtual {p0, v0}, Ling/galgaev/quran/tab_frags/QuranFragment;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 381
    :sswitch_2
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-string v2, "pref_QuranPapper"

    invoke-virtual {v1, v2, v6}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    const-string v2, "lastPagePos"

    invoke-interface {v1, v2, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 382
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-class v3, Ling/galgaev/quran/Q_PaperPage;

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v2, "openNumOfPage"

    .line 383
    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 384
    invoke-virtual {p0, v0}, Ling/galgaev/quran/tab_frags/QuranFragment;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 367
    :sswitch_3
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-string v8, "pref_Quran_Zubri"

    invoke-virtual {v1, v8, v6}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v1

    .line 369
    invoke-interface {v1, v5, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v5

    .line 370
    invoke-interface {v1, v4, v7}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    .line 372
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v4

    const-class v6, Ling/galgaev/quran/Q_Naizust;

    invoke-virtual {v0, v4, v6}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 373
    invoke-virtual {v0, v3, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 374
    invoke-virtual {v0, v2, v5}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 375
    invoke-virtual {p0, v0}, Ling/galgaev/quran/tab_frags/QuranFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 409
    :sswitch_4
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    instance-of v0, v0, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;

    if-eqz v0, :cond_0

    .line 412
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    .line 413
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    const-string v1, "pref_Common"

    invoke-virtual {v0, v1, v6}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "starsLastMenuInBox"

    .line 414
    invoke-interface {v0, v1, v7}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 416
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;

    invoke-interface {v0}, Ling/galgaev/quran/intrface/MyFragMenuButtomsAction;->showStarsFragment()V

    goto :goto_0

    .line 402
    :sswitch_5
    invoke-static {}, Ling/galgaev/quran/find/QSearchAll;->FIND_InAllQURAN()V

    .line 403
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentActivity;->onSearchRequested()Z

    goto :goto_0

    .line 422
    :sswitch_6
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 423
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/download/Frag_box_Download;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    move-result-object v1

    const-string v2, "openFrag"

    invoke-virtual {v1, v2, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 424
    invoke-virtual {p0, v0}, Ling/galgaev/quran/tab_frags/QuranFragment;->startActivity(Landroid/content/Intent;)V

    goto :goto_0

    .line 351
    :sswitch_7
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const v1, 0x7f1000e9

    invoke-virtual {v0, v1}, Landroid/content/res/Resources;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Ling/galgaev/quran/tab_frags/QuranFragment;->showToastCentre(Ljava/lang/String;)V

    .line 432
    :cond_0
    :goto_0
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f090123 -> :sswitch_7
        0x7f090126 -> :sswitch_6
        0x7f09012d -> :sswitch_5
        0x7f090158 -> :sswitch_4
        0x7f09018f -> :sswitch_3
        0x7f090190 -> :sswitch_2
        0x7f090191 -> :sswitch_1
        0x7f090192 -> :sswitch_0
    .end sparse-switch
.end method

.method public onPrepareOptionsMenu(Landroid/view/Menu;)V
    .locals 3

    .line 330
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "last_QuranMode"

    const-string v2, "ing.galgaev.quran_preferences"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->lastQuranMode:Ljava/lang/String;

    .line 332
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->lastQuranMode:Ljava/lang/String;

    const-string v1, "pref_QuranPapper"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_0

    const v0, 0x7f090190

    goto :goto_0

    .line 334
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->lastQuranMode:Ljava/lang/String;

    const-string v1, "pref_Quran_Visual"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const v0, 0x7f090191

    goto :goto_0

    .line 336
    :cond_1
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->lastQuranMode:Ljava/lang/String;

    const-string v1, "pref_Quran_Zubri"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    const v0, 0x7f09018f

    goto :goto_0

    :cond_2
    const v0, 0x7f090192

    .line 340
    :goto_0
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object p1

    const v0, 0x7f080180

    invoke-interface {p1, v0}, Landroid/view/MenuItem;->setIcon(I)Landroid/view/MenuItem;

    return-void
.end method

.method public onQueryTextChange(Ljava/lang/String;)Z
    .locals 1

    .line 299
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->allItems:Ljava/util/List;

    invoke-static {v0, p1}, Ling/galgaev/quran/tab_frags/QuranFragment;->filter(Ljava/util/List;Ljava/lang/String;)Ljava/util/List;

    move-result-object p1

    .line 300
    iget-object v0, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->adapter:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;

    invoke-virtual {v0, p1}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->setChapList(Ljava/util/List;)V

    const/4 p1, 0x1

    return p1
.end method

.method public onQueryTextSubmit(Ljava/lang/String;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method public onSharedPreferenceChanged(Landroid/content/SharedPreferences;Ljava/lang/String;)V
    .locals 2

    .line 491
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "QuranFragment onSharedPreferenceChanged  key = "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "myLogs"

    invoke-static {v0, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "lastSuraInQuranMode"

    .line 492
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    .line 493
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->lastSura:I

    .line 494
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->adapter:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->setLastSura()V

    .line 495
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->adapter:Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;

    invoke-virtual {p1}, Ling/galgaev/quran/adapters/QuranChapterRecyclerAdapter;->notifyDataSetChanged()V

    .line 496
    iget-object p1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->lvMainChapter:Landroidx/recyclerview/widget/RecyclerView;

    iget v1, p0, Ling/galgaev/quran/tab_frags/QuranFragment;->lastSura:I

    sub-int/2addr v1, v0

    invoke-virtual {p1, v1}, Landroidx/recyclerview/widget/RecyclerView;->scrollToPosition(I)V

    :cond_0
    const-string p1, "last_QuranMode"

    .line 500
    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1

    .line 507
    :try_start_0
    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentActivity;->invalidateOptionsMenu()V
    :try_end_0
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    return-void
.end method

.method public simpleClick(ILandroid/view/View;)V
    .locals 2

    .line 470
    new-instance p2, Ling/galgaev/quran/common/StartQuranMode;

    invoke-virtual {p0}, Ling/galgaev/quran/tab_frags/QuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    add-int/lit8 p1, p1, 0x1

    const/4 v1, 0x0

    invoke-direct {p2, v0, p1, v1}, Ling/galgaev/quran/common/StartQuranMode;-><init>(Landroid/content/Context;II)V

    return-void
.end method
