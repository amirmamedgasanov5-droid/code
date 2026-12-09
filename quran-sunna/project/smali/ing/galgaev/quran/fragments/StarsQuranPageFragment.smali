.class public Ling/galgaev/quran/fragments/StarsQuranPageFragment;
.super Landroidx/fragment/app/Fragment;
.source "StarsQuranPageFragment.java"


# instance fields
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

.field childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

.field comment:Ljava/lang/String;

.field dlgGoTo:Landroidx/fragment/app/DialogFragment;

.field editbleArrayStars:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field groupClick:Landroid/widget/ExpandableListView$OnGroupClickListener;

.field head_tv:Landroid/widget/TextView;

.field lastPagePos:I

.field pageNumber:I

.field setStarsFromPref:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field sp_Menu:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 38
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    .line 42
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->editbleArrayStars:Ljava/util/ArrayList;

    .line 209
    new-instance v0, Ling/galgaev/quran/fragments/StarsQuranPageFragment$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment$2;-><init>(Ling/galgaev/quran/fragments/StarsQuranPageFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->groupClick:Landroid/widget/ExpandableListView$OnGroupClickListener;

    .line 229
    new-instance v0, Ling/galgaev/quran/fragments/StarsQuranPageFragment$3;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment$3;-><init>(Ling/galgaev/quran/fragments/StarsQuranPageFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    return-void
.end method

.method private HeaderForELV(Landroid/view/LayoutInflater;)V
    .locals 2

    const v0, 0x7f0c0101

    const/4 v1, 0x0

    .line 82
    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f090388

    .line 83
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->head_tv:Landroid/widget/TextView;

    .line 85
    new-instance v0, Ling/galgaev/quran/fragments/StarsQuranPageFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment$1;-><init>(Ling/galgaev/quran/fragments/StarsQuranPageFragment;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 98
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpandList:Landroid/widget/ExpandableListView;

    invoke-virtual {v0, p1}, Landroid/widget/ExpandableListView;->addHeaderView(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public get_TitleСomments()Ljava/lang/String;
    .locals 2

    .line 198
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->comment:Ljava/lang/String;

    if-nez v0, :cond_0

    .line 199
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->pageNumber:I

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {p0, v1}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->reverseNumPager(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    .line 201
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<![CDATA[<font color=\"#914951\">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->comment:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "</font><br/>&nbsp;&nbsp;<small><small><font face=\"serif\" ><i>\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->pageNumber:I

    add-int/lit8 v1, v1, 0x1

    .line 203
    invoke-virtual {p0, v1}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->reverseNumPager(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "</i></font></small></small>]]>"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 5

    .line 250
    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v0

    check-cast v0, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;

    .line 255
    iget-wide v1, v0, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;->packedPosition:J

    invoke-static {v1, v2}, Landroid/widget/ExpandableListView;->getPackedPositionGroup(J)I

    move-result v1

    .line 256
    iget-wide v2, v0, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;->packedPosition:J

    invoke-static {v2, v3}, Landroid/widget/ExpandableListView;->getPackedPositionChild(J)I

    move-result v0

    .line 258
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041f\u043e\u0437\u0438\u0446\u0438\u044f \u0433\u0440\u0443\u043f\u043f\u044b = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "myLogs"

    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 260
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041f\u043e\u0437\u0438\u0446\u0438\u044f \u0434\u0438\u0442\u044f = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 265
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpListItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Group;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object v0

    const/4 v2, 0x0

    .line 268
    invoke-interface {v0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Child;

    .line 270
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v0

    const v2, 0x7f0900ba

    if-eq v0, v2, :cond_0

    .line 298
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    .line 288
    :cond_0
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->editbleArrayStars:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 289
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->zapis()V

    .line 291
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpListItems:Ljava/util/ArrayList;

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    .line 293
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->restartAdapter()V

    const/4 p1, 0x1

    return p1
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 53
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 55
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    const-string v0, "pref_QuranPapper"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroidx/fragment/app/FragmentActivity;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->sp_Menu:Landroid/content/SharedPreferences;

    .line 56
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->sPrefLoad()V

    .line 57
    new-instance p1, Ling/galgaev/quran/dialog/DialogGoTo;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogGoTo;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->dlgGoTo:Landroidx/fragment/app/DialogFragment;

    return-void
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 0

    .line 240
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    .line 242
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p2

    const p3, 0x7f0d0003

    .line 243
    invoke-virtual {p2, p3, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 1

    const p3, 0x7f0c0102

    const/4 v0, 0x0

    .line 63
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    const p3, 0x7f09001e

    .line 65
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ExpandableListView;

    iput-object p3, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpandList:Landroid/widget/ExpandableListView;

    .line 69
    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->HeaderForELV(Landroid/view/LayoutInflater;)V

    .line 71
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->sozdaemGrupj()Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpListItems:Ljava/util/ArrayList;

    .line 72
    new-instance p1, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p3

    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpListItems:Ljava/util/ArrayList;

    invoke-direct {p1, p3, v0}, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpAdapter:Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;

    .line 73
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpandList:Landroid/widget/ExpandableListView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpAdapter:Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;

    invoke-virtual {p1, p3}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 75
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpandList:Landroid/widget/ExpandableListView;

    iget-object p3, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->groupClick:Landroid/widget/ExpandableListView$OnGroupClickListener;

    invoke-virtual {p1, p3}, Landroid/widget/ExpandableListView;->setOnGroupClickListener(Landroid/widget/ExpandableListView$OnGroupClickListener;)V

    .line 76
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpandList:Landroid/widget/ExpandableListView;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->registerForContextMenu(Landroid/view/View;)V

    return-object p2
.end method

.method public onResume()V
    .locals 4

    .line 362
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    const-string v0, "myLogs"

    const-string v1, "StarsQuranFragment onResume StarsFrag"

    .line 363
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 367
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    const-string v3, "keyStarsChanged"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 369
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    .line 370
    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 371
    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->commit()Z

    .line 372
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->sPrefLoad()V

    .line 373
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->sozdaemGrupj()Ljava/util/ArrayList;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpListItems:Ljava/util/ArrayList;

    .line 374
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpAdapter:Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;

    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpListItems:Ljava/util/ArrayList;

    invoke-virtual {v1, v2}, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->myRefreshAdapter(Ljava/util/ArrayList;)V

    .line 377
    :cond_0
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v2, 0x1

    const-string v3, "lastPagePos"

    invoke-interface {v1, v3, v2}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->lastPagePos:I

    .line 380
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "onResume StarsFrag lastPagePos "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->lastPagePos:I

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 383
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->head_tv:Landroid/widget/TextView;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "<b>"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v3, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->lastPagePos:I

    add-int/2addr v3, v2

    invoke-virtual {p0, v3}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->reverseNumPager(I)I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "</b> - \u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method restartAdapter()V
    .locals 2

    .line 305
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpAdapter:Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;

    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->ExpListItems:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/QuranStarsExpListAdapter;->myRefreshAdapter(Ljava/util/ArrayList;)V

    return-void
.end method

.method reverseNumPager(I)I
    .locals 0

    add-int/lit16 p1, p1, -0x25d

    mul-int/lit8 p1, p1, -0x1

    return p1
.end method

.method sPrefLoad()V
    .locals 3

    .line 323
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->sp_Menu:Landroid/content/SharedPreferences;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v2, "Star_"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->setStarsFromPref:Ljava/util/Set;

    .line 324
    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->setStarsFromPref:Ljava/util/Set;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->editbleArrayStars:Ljava/util/ArrayList;

    return-void
.end method

.method public sozdaemGrupj()Ljava/util/ArrayList;
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;"
        }
    .end annotation

    .line 112
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 118
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->editbleArrayStars:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 120
    invoke-virtual {p0, v2}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->str_suraNum_z_ayaIndex_COMMENT(Ljava/lang/String;)V

    .line 123
    new-instance v2, Ling/galgaev/quran/objects/Stars_Group;

    invoke-direct {v2}, Ling/galgaev/quran/objects/Stars_Group;-><init>()V

    .line 126
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->get_TitleСomments()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ling/galgaev/quran/objects/Stars_Group;->setName(Ljava/lang/String;)V

    .line 129
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 132
    new-instance v4, Ling/galgaev/quran/objects/Stars_Child;

    invoke-direct {v4}, Ling/galgaev/quran/objects/Stars_Child;-><init>()V

    .line 134
    iget v5, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->pageNumber:I

    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setSuraNum(I)V

    const/4 v5, 0x1

    .line 135
    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setAyaNum(I)V

    const-string v5, "\u0413\u0440\u0443\u043f\u043f\u0430"

    .line 136
    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setAya(Ljava/lang/String;)V

    .line 137
    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setPerevod(Ljava/lang/String;)V

    .line 138
    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setTafsir(Ljava/lang/String;)V

    .line 142
    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    .line 145
    invoke-virtual {v2, v3}, Ling/galgaev/quran/objects/Stars_Group;->setSpisokChildov(Ljava/util/ArrayList;)V

    .line 148
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method public str_suraNum_z_ayaIndex(Ljava/lang/String;)V
    .locals 0

    .line 184
    invoke-static {p1}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->pageNumber:I

    return-void
.end method

.method public str_suraNum_z_ayaIndex_COMMENT(Ljava/lang/String;)V
    .locals 3

    const/4 v0, 0x0

    .line 161
    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->comment:Ljava/lang/String;

    const-string v0, "&"

    .line 163
    invoke-virtual {p1, v0}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v0

    const/4 v1, -0x1

    if-eq v0, v1, :cond_0

    add-int/lit8 v1, v0, 0x1

    .line 167
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    invoke-virtual {p1, v1, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v1

    iput-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->comment:Ljava/lang/String;

    const/4 v1, 0x0

    .line 170
    invoke-virtual {p1, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->str_suraNum_z_ayaIndex(Ljava/lang/String;)V

    goto :goto_0

    .line 174
    :cond_0
    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->str_suraNum_z_ayaIndex(Ljava/lang/String;)V

    :goto_0
    return-void
.end method

.method zapis()V
    .locals 3

    .line 316
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    .line 317
    new-instance v1, Ljava/util/LinkedHashSet;

    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsQuranPageFragment;->editbleArrayStars:Ljava/util/ArrayList;

    invoke-direct {v1, v2}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    const-string v2, "Star_"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putStringSet(Ljava/lang/String;Ljava/util/Set;)Landroid/content/SharedPreferences$Editor;

    .line 318
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method
