.class public Ling/galgaev/quran/fragments/StarsQuranFragment;
.super Landroidx/fragment/app/Fragment;
.source "StarsQuranFragment.java"


# instance fields
.field Comment:Ljava/lang/String;

.field private ExpAdapter:Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;

.field private ExpListItems:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;"
        }
    .end annotation
.end field

.field private ExpandList:Landroid/widget/ExpandableListView;

.field arrayStarsFromPref:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field ayaNum:I

.field childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

.field dlgGoTo:Landroidx/fragment/app/DialogFragment;

.field head_tv:Landroid/widget/TextView;

.field lastAyaPos:I

.field lastSuraPos:I

.field rKoran:Ling/galgaev/quran/common/KoranResInst;

.field sp_Menu:Landroid/content/SharedPreferences;

.field suraNum:I


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 39
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 43
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->arrayStarsFromPref:Ljava/util/ArrayList;

    .line 213
    new-instance v0, Ling/galgaev/quran/fragments/StarsQuranFragment$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/StarsQuranFragment$2;-><init>(Ling/galgaev/quran/fragments/StarsQuranFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    return-void
.end method

.method private HeaderForELV(Landroid/view/LayoutInflater;)V
    .locals 2

    const v0, 0x7f0c0101

    const/4 v1, 0x0

    .line 95
    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f090388

    .line 96
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->head_tv:Landroid/widget/TextView;

    .line 98
    new-instance v0, Ling/galgaev/quran/fragments/StarsQuranFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/StarsQuranFragment$1;-><init>(Ling/galgaev/quran/fragments/StarsQuranFragment;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 110
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpandList:Landroid/widget/ExpandableListView;

    invoke-virtual {v0, p1}, Landroid/widget/ExpandableListView;->addHeaderView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public get_Сomments_Sura_Aya_ChapterNames(II)Ljava/lang/String;
    .locals 3

    add-int/lit8 p1, p1, -0x1

    .line 198
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, " : \u0430\u044f\u0442 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    .line 200
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->Comment:Ljava/lang/String;

    const-string v1, " - "

    if-nez v0, :cond_0

    .line 201
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v2

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 202
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v1

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 204
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "<![CDATA[<font color=\"#914951\">"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->Comment:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "</font><br/>&nbsp;&nbsp;<small><small><font face=\"serif\" ><i>"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    invoke-static {v2}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v2

    invoke-virtual {v2}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v2

    aget-object v2, v2, p1

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-static {v1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v1

    invoke-virtual {v1}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v1

    aget-object p1, v1, p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "</i></font></small></small>]]>"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 5

    .line 261
    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v0

    check-cast v0, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;

    .line 267
    iget-wide v1, v0, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;->packedPosition:J

    invoke-static {v1, v2}, Landroid/widget/ExpandableListView;->getPackedPositionGroup(J)I

    move-result v1

    .line 268
    iget-wide v2, v0, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;->packedPosition:J

    invoke-static {v2, v3}, Landroid/widget/ExpandableListView;->getPackedPositionChild(J)I

    move-result v0

    .line 270
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041f\u043e\u0437\u0438\u0446\u0438\u044f \u0433\u0440\u0443\u043f\u043f\u044b = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "myLogs"

    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 272
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041f\u043e\u0437\u0438\u0446\u0438\u044f \u0434\u0438\u0442\u044f = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 277
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpListItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object v0

    const/4 v2, 0x0

    .line 280
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Child;

    .line 282
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v2, 0x7f0900ba

    if-eq v0, v2, :cond_0

    .line 312
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    .line 302
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->arrayStarsFromPref:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 303
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->zapis()V

    .line 305
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpListItems:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 307
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->restartAdapter()V

    const/4 p1, 0x1

    return p1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 0

    .line 55
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 66
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    .line 68
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->sPrefLoad()V

    .line 70
    new-instance p1, Ling/galgaev/quran/dialog/DialogGoTo;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogGoTo;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->dlgGoTo:Landroidx/fragment/app/DialogFragment;

    return-void
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 0

    .line 251
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    .line 253
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p2

    const p3, 0x7f0d0003

    .line 254
    invoke-virtual {p2, p3, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0102

    const/4 v0, 0x0

    .line 77
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    const p3, 0x7f09001e

    .line 79
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ExpandableListView;

    iput-object p3, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpandList:Landroid/widget/ExpandableListView;

    .line 81
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    invoke-static {p3}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p3

    iput-object p3, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->rKoran:Ling/galgaev/quran/common/KoranResInst;

    .line 83
    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/StarsQuranFragment;->HeaderForELV(Landroid/view/LayoutInflater;)V

    .line 85
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->sozdaemGrupj()Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpListItems:Ljava/util/ArrayList;

    .line 86
    new-instance p1, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpListItems:Ljava/util/ArrayList;

    invoke-direct {p1, p3, v0}, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpAdapter:Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;

    .line 87
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpandList:Landroid/widget/ExpandableListView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpAdapter:Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;

    invoke-virtual {p1, p3}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 88
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpandList:Landroid/widget/ExpandableListView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    invoke-virtual {p1, p3}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 89
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpandList:Landroid/widget/ExpandableListView;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/StarsQuranFragment;->registerForContextMenu(Landroid/view/View;)V

    return-object p2
.end method

.method public onResume()V
    .locals 5

    .line 364
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    const-string v0, "myLogs"

    const-string v1, "StarsQuranFragment onResume StarsFrag"

    .line 365
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 369
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    const-string v3, "keyStarsChanged"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 371
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 372
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 373
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 374
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->sPrefLoad()V

    .line 375
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->sozdaemGrupj()Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpListItems:Ljava/util/ArrayList;

    .line 376
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpAdapter:Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;

    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpListItems:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->myRefreshAdapter(Ljava/util/ArrayList;)V

    .line 379
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v2, 0x1

    const-string v3, "lastSura"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->lastSuraPos:I

    .line 380
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "lastAya"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->lastAyaPos:I

    .line 382
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onResume StarsFrag lastSuraPos "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->lastSuraPos:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 390
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->head_tv:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<b>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-static {v3}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v3

    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->lastSuraPos:I

    sub-int/2addr v4, v2

    aget-object v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "</b> - "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 392
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-static {v3}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v3

    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v3

    iget v4, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->lastSuraPos:I

    sub-int/2addr v4, v2

    aget-object v3, v3, v4

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " : <small>\u0430\u044f\u0442</small> <b>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->lastAyaPos:I

    add-int/2addr v3, v2

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "</b>"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 390
    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method restartAdapter()V
    .locals 2

    .line 319
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpAdapter:Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;

    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->ExpListItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->myRefreshAdapter(Ljava/util/ArrayList;)V

    return-void
.end method

.method sPrefLoad()V
    .locals 6

    .line 351
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->arrayStarsFromPref:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    .line 355
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v1, 0x0

    const-string v2, "Stars_size"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 359
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->arrayStarsFromPref:Ljava/util/ArrayList;

    iget-object v3, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->sp_Menu:Landroid/content/SharedPreferences;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "Star_"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    invoke-interface {v3, v4, v5}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public sozdaemGrupj()Ljava/util/ArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;"
        }
    .end annotation

    .line 116
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 122
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->arrayStarsFromPref:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 124
    invoke-virtual {p0, v2}, Ling/galgaev/quran/fragments/StarsQuranFragment;->str_suraNum_z_ayaIndex_COMMENT(Ljava/lang/String;)V

    .line 127
    new-instance v2, Ling/galgaev/quran/objects/Stars_Group;

    invoke-direct {v2}, Ling/galgaev/quran/objects/Stars_Group;-><init>()V

    .line 130
    iget-object v3, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->rKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v3}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v3

    iget-object v4, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->rKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v4}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v4

    invoke-virtual {p0, v3, v4}, Ling/galgaev/quran/fragments/StarsQuranFragment;->get_Сomments_Sura_Aya_ChapterNames(II)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ling/galgaev/quran/objects/Stars_Group;->setName(Ljava/lang/String;)V

    .line 133
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 136
    new-instance v4, Ling/galgaev/quran/objects/Stars_Child;

    invoke-direct {v4}, Ling/galgaev/quran/objects/Stars_Child;-><init>()V

    .line 138
    iget-object v5, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->rKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getSuraPos()I

    move-result v5

    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setSuraNum(I)V

    .line 139
    iget-object v5, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->rKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getAyaIndex()I

    move-result v5

    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setAyaNum(I)V

    .line 140
    iget-object v5, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->rKoran:Ling/galgaev/quran/common/KoranResInst;

    const/4 v6, 0x1

    invoke-virtual {v5, v6}, Ling/galgaev/quran/common/KoranResInst;->getStringARABIC(Z)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setAya(Ljava/lang/String;)V

    .line 141
    iget-object v5, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->rKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getStringPEREVOD()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setPerevod(Ljava/lang/String;)V

    .line 142
    iget-object v5, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->rKoran:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getStringTAFSIR()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setTafsir(Ljava/lang/String;)V

    .line 146
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 149
    invoke-virtual {v2, v3}, Ling/galgaev/quran/objects/Stars_Group;->setSpisokChildov(Ljava/util/ArrayList;)V

    .line 152
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public str_suraNum_z_ayaIndex(Ljava/lang/String;)V
    .locals 3

    const-string v0, ","

    .line 186
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    .line 189
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->rKoran:Ling/galgaev/quran/common/KoranResInst;

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    invoke-virtual {v1, v2}, Ling/galgaev/quran/common/KoranResInst;->setSuraPos(I)V

    .line 190
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->rKoran:Ling/galgaev/quran/common/KoranResInst;

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1, v0, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    invoke-virtual {v1, p1}, Ling/galgaev/quran/common/KoranResInst;->setAyaIndex(I)V

    return-void
.end method

.method public str_suraNum_z_ayaIndex_COMMENT(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    .line 165
    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->Comment:Ljava/lang/String;

    const-string v0, "&"

    .line 167
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 171
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->Comment:Ljava/lang/String;

    const/4 v1, 0x0

    .line 174
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/StarsQuranFragment;->str_suraNum_z_ayaIndex(Ljava/lang/String;)V

    goto :goto_0

    .line 178
    :cond_0
    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/StarsQuranFragment;->str_suraNum_z_ayaIndex(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method zapis()V
    .locals 4

    .line 329
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-static {v0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 330
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 334
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->arrayStarsFromPref:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const-string v2, "Stars_size"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putInt(Ljava/lang/String;I)Landroid/content/SharedPreferences$Editor;

    const/4 v1, 0x0

    .line 336
    :goto_0
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->arrayStarsFromPref:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_0

    .line 340
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "Star_"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    .line 341
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Ling/galgaev/quran/fragments/StarsQuranFragment;->arrayStarsFromPref:Ljava/util/ArrayList;

    invoke-virtual {v3, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 344
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
