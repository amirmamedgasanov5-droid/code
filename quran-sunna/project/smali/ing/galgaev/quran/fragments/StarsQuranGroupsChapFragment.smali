.class public Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;
.super Landroidx/fragment/app/Fragment;
.source "StarsQuranGroupsChapFragment.java"


# static fields
.field private static final REQUEST_ADD_TAG_DAIALOG:I = 0x1

.field private static final REQUEST_TAG_ACTIVITY:I = 0x3

.field private static final REQUEST_UPDATE_TAG_DAIALOG:I = 0x2


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field private adapter:Ling/galgaev/quran/adapters/QuranStarsTagsExpListAdapter;

.field bookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

.field childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

.field dlgGoTo:Landroidx/fragment/app/DialogFragment;

.field dlgTagAdd:Landroidx/fragment/app/DialogFragment;

.field dlgTagUpdate:Landroidx/fragment/app/DialogFragment;

.field private expandList:Landroid/widget/ExpandableListView;

.field private fromDB_Data:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;"
        }
    .end annotation
.end field

.field groupsMaker:Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;

.field head_tv:Landroid/widget/TextView;

.field private sorting_type:I

.field sp_Menu:Landroid/content/SharedPreferences;


# direct methods
.method public constructor <init>()V
    .locals 1

    .line 52
    invoke-direct {p0}, Landroidx/fragment/app/Fragment;-><init>()V

    const-string v0, "myLogs"

    .line 55
    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->LOG_TAG:Ljava/lang/String;

    const/4 v0, 0x2

    .line 68
    iput v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sorting_type:I

    .line 136
    new-instance v0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$2;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$2;-><init>(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;)V

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    return-void
.end method

.method private HeaderForELV(Landroid/view/LayoutInflater;)V
    .locals 2

    const v0, 0x7f0c0101

    const/4 v1, 0x0

    .line 117
    invoke-virtual {p1, v0, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object p1

    const v0, 0x7f090388

    .line 118
    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->head_tv:Landroid/widget/TextView;

    .line 120
    new-instance v0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$1;-><init>(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;)V

    invoke-virtual {p1, v0}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 132
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->expandList:Landroid/widget/ExpandableListView;

    invoke-virtual {v0, p1}, Landroid/widget/ExpandableListView;->addHeaderView(Landroid/view/View;)V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->colapseAllGroups()V

    return-void
.end method

.method static synthetic access$100(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;)V
    .locals 0

    .line 52
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->restartAdapter()V

    return-void
.end method

.method private bookmarkShow(IIII)V
    .locals 3

    .line 340
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 341
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/BookmarkDlg_Activity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    const-string v1, "nomerSuri"

    .line 342
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "nomerAya"

    .line 343
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "child_ID"

    .line 345
    invoke-virtual {v0, p1, p4}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "group_ID"

    .line 346
    invoke-virtual {v0, p1, p3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const/4 p1, 0x1

    const-string p2, "isBookmarkStation"

    .line 348
    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const-string p2, "noNeedDetectChangesInPref"

    .line 351
    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/4 p1, 0x3

    .line 353
    invoke-virtual {p0, v0, p1}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->startActivityForResult(Landroid/content/Intent;I)V

    return-void
.end method

.method private colapseAllGroups()V
    .locals 3

    .line 494
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->adapter:Ling/galgaev/quran/adapters/QuranStarsTagsExpListAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/adapters/QuranStarsTagsExpListAdapter;->getGroupCount()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 496
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->expandList:Landroid/widget/ExpandableListView;

    invoke-virtual {v2, v1}, Landroid/widget/ExpandableListView;->collapseGroup(I)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private offDetectChangesFromContent()V
    .locals 3

    .line 585
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sp_Menu:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v1, "isGroupsChangedFromContent"

    const/4 v2, 0x0

    .line 586
    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 587
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    return-void
.end method

.method private restartAdapter()V
    .locals 2

    .line 504
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->groupsMaker:Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;

    iget v1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sorting_type:I

    invoke-virtual {v0, v1}, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->sozdaemGruppj(I)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->fromDB_Data:Ljava/util/ArrayList;

    .line 507
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->adapter:Ling/galgaev/quran/adapters/QuranStarsTagsExpListAdapter;

    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->fromDB_Data:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/QuranStarsTagsExpListAdapter;->myRefreshAdapter(Ljava/util/ArrayList;)V

    return-void
.end method

.method private zhdemOtvetOfDialoga()V
    .locals 3

    .line 319
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->dlgTagAdd:Landroidx/fragment/app/DialogFragment;

    const/4 v1, 0x1

    invoke-virtual {v0, p0, v1}, Landroidx/fragment/app/DialogFragment;->setTargetFragment(Landroidx/fragment/app/Fragment;I)V

    .line 320
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->dlgTagAdd:Landroidx/fragment/app/DialogFragment;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    const-string v2, "dlgTagAdd"

    invoke-virtual {v0, v1, v2}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method

.method private zhdemOtvetOfDialogaUpdate(ILjava/lang/String;)V
    .locals 2

    .line 328
    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "id_tag"

    .line 329
    invoke-virtual {v0, v1, p1}, Landroid/os/Bundle;->putInt(Ljava/lang/String;I)V

    const-string p1, "old_tag"

    .line 330
    invoke-virtual {v0, p1, p2}, Landroid/os/Bundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    .line 332
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->dlgTagUpdate:Landroidx/fragment/app/DialogFragment;

    invoke-virtual {p1, v0}, Landroidx/fragment/app/DialogFragment;->setArguments(Landroid/os/Bundle;)V

    .line 334
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->dlgTagUpdate:Landroidx/fragment/app/DialogFragment;

    const/4 p2, 0x2

    invoke-virtual {p1, p0, p2}, Landroidx/fragment/app/DialogFragment;->setTargetFragment(Landroidx/fragment/app/Fragment;I)V

    .line 335
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->dlgTagUpdate:Landroidx/fragment/app/DialogFragment;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getFragmentManager()Landroidx/fragment/app/FragmentManager;

    move-result-object p2

    const-string v0, "dlgTagUpdate"

    invoke-virtual {p1, p2, v0}, Landroidx/fragment/app/DialogFragment;->show(Landroidx/fragment/app/FragmentManager;Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public onActivityResult(IILandroid/content/Intent;)V
    .locals 2

    .line 522
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onActivityResult(IILandroid/content/Intent;)V

    const/4 v0, -0x1

    if-ne p2, v0, :cond_3

    const/4 p2, 0x1

    const-string v1, "new_tag"

    if-eq p1, p2, :cond_1

    const/4 p2, 0x2

    if-eq p1, p2, :cond_0

    goto :goto_0

    .line 534
    :cond_0
    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "id_tag"

    .line 535
    invoke-virtual {p3, p2, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p2

    if-eq p2, v0, :cond_2

    .line 538
    iget-object p3, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->bookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-virtual {p3, p2, p1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->updateTag(ILjava/lang/String;)Z

    goto :goto_0

    .line 527
    :cond_1
    invoke-virtual {p3, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 529
    iget-object p2, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->bookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-virtual {p2, p1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addTag(Ljava/lang/String;)J

    .line 551
    :cond_2
    :goto_0
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->restartAdapter()V

    :cond_3
    return-void
.end method

.method public onContextItemSelected(Landroid/view/MenuItem;)Z
    .locals 7

    .line 369
    invoke-interface {p1}, Landroid/view/MenuItem;->getMenuInfo()Landroid/view/ContextMenu$ContextMenuInfo;

    move-result-object v0

    check-cast v0, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;

    .line 373
    iget-wide v1, v0, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;->packedPosition:J

    invoke-static {v1, v2}, Landroid/widget/ExpandableListView;->getPackedPositionGroup(J)I

    move-result v1

    .line 374
    iget-wide v2, v0, Landroid/widget/ExpandableListView$ExpandableListContextMenuInfo;->packedPosition:J

    invoke-static {v2, v3}, Landroid/widget/ExpandableListView;->getPackedPositionChild(J)I

    move-result v0

    .line 376
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041f\u043e\u0437\u0438\u0446\u0438\u044f \u0413\u0440\u0443\u043f\u043f\u044b = "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v3, "myLogs"

    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 377
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041f\u043e\u0437\u0438\u0446\u0438\u044f \u0414\u0438\u0442\u044f = "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 381
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->fromDB_Data:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/objects/Stars_Group;

    .line 385
    invoke-virtual {v1}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object v2

    .line 391
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v3

    const v4, 0x7f0900b4

    const/4 v5, 0x1

    const/4 v6, -0x1

    if-eq v3, v4, :cond_2

    const v4, 0x7f0900ba

    if-eq v3, v4, :cond_0

    .line 441
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onContextItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    :cond_0
    if-ne v0, v6, :cond_1

    .line 396
    invoke-virtual {p0, v1}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->showAlert_Dialog(Ling/galgaev/quran/objects/Stars_Group;)V

    goto :goto_0

    .line 400
    :cond_1
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Child;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Child;->getId()I

    move-result p1

    .line 402
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->bookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Stars_Group;->getId()I

    move-result v1

    invoke-virtual {v0, p1, v1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->removeOneBookmark_fromOneGroup(II)I

    .line 403
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->restartAdapter()V

    :goto_0
    return v5

    :cond_2
    if-eq v0, v6, :cond_3

    .line 420
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/objects/Stars_Child;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Child;->getSuraNum()I

    move-result p1

    .line 421
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ling/galgaev/quran/objects/Stars_Child;

    invoke-virtual {v3}, Ling/galgaev/quran/objects/Stars_Child;->getAyaNum()I

    move-result v3

    .line 423
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ling/galgaev/quran/objects/Stars_Child;

    invoke-virtual {v0}, Ling/galgaev/quran/objects/Stars_Child;->getId()I

    move-result v0

    .line 424
    invoke-virtual {v1}, Ling/galgaev/quran/objects/Stars_Group;->getId()I

    move-result v1

    invoke-direct {p0, p1, v3, v1, v0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->bookmarkShow(IIII)V

    .line 426
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->restartAdapter()V

    goto :goto_1

    .line 431
    :cond_3
    invoke-virtual {v1}, Ling/galgaev/quran/objects/Stars_Group;->getId()I

    move-result p1

    invoke-virtual {v1}, Ling/galgaev/quran/objects/Stars_Group;->getName()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->zhdemOtvetOfDialogaUpdate(ILjava/lang/String;)V

    .line 432
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->restartAdapter()V

    :goto_1
    return v5
.end method

.method public onCreate(Landroid/os/Bundle;)V
    .locals 2

    .line 72
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onCreate(Landroid/os/Bundle;)V

    .line 74
    new-instance p1, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->bookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    .line 76
    new-instance p1, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->bookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-direct {p1, v0, v1}, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;-><init>(Landroid/content/Context;Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;)V

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->groupsMaker:Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;

    .line 77
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->groupsMaker:Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;

    iget v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sorting_type:I

    invoke-virtual {p1, v0}, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->sozdaemGruppj(I)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->fromDB_Data:Ljava/util/ArrayList;

    .line 80
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p1

    invoke-static {p1}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sp_Menu:Landroid/content/SharedPreferences;

    .line 84
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->offDetectChangesFromContent()V

    .line 86
    new-instance p1, Ling/galgaev/quran/dialog/DialogGoTo;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogGoTo;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->dlgGoTo:Landroidx/fragment/app/DialogFragment;

    .line 87
    new-instance p1, Ling/galgaev/quran/dialog/DialogTagAdd;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogTagAdd;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->dlgTagAdd:Landroidx/fragment/app/DialogFragment;

    .line 88
    new-instance p1, Ling/galgaev/quran/dialog/DialogTagUpdate;

    invoke-direct {p1}, Ling/galgaev/quran/dialog/DialogTagUpdate;-><init>()V

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->dlgTagUpdate:Landroidx/fragment/app/DialogFragment;

    return-void
.end method

.method public onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V
    .locals 0

    .line 359
    invoke-super {p0, p1, p2, p3}, Landroidx/fragment/app/Fragment;->onCreateContextMenu(Landroid/view/ContextMenu;Landroid/view/View;Landroid/view/ContextMenu$ContextMenuInfo;)V

    .line 361
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object p2

    invoke-virtual {p2}, Landroidx/fragment/app/FragmentActivity;->getMenuInflater()Landroid/view/MenuInflater;

    move-result-object p2

    const p3, 0x7f0d0002

    .line 362
    invoke-virtual {p2, p3, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    return-void
.end method

.method public onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .locals 2

    const v0, 0x7f0d0019

    .line 166
    invoke-virtual {p2, v0, p1}, Landroid/view/MenuInflater;->inflate(ILandroid/view/Menu;)V

    const v0, 0x7f09014c

    .line 168
    invoke-interface {p1, v0}, Landroid/view/Menu;->findItem(I)Landroid/view/MenuItem;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 170
    invoke-super {p0, p1, p2}, Landroidx/fragment/app/Fragment;->onCreateOptionsMenu(Landroid/view/Menu;Landroid/view/MenuInflater;)V

    return-void
.end method

.method public onCreateView(Landroid/view/LayoutInflater;Landroid/view/ViewGroup;Landroid/os/Bundle;)Landroid/view/View;
    .locals 2

    const p3, 0x7f0c0102

    const/4 v0, 0x0

    .line 94
    invoke-virtual {p1, p3, p2, v0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    const p3, 0x7f09001e

    .line 96
    invoke-virtual {p2, p3}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p3

    check-cast p3, Landroid/widget/ExpandableListView;

    iput-object p3, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->expandList:Landroid/widget/ExpandableListView;

    .line 97
    invoke-direct {p0, p1}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->HeaderForELV(Landroid/view/LayoutInflater;)V

    .line 100
    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 p3, 0x1

    const/16 v0, 0x15

    if-lt p1, v0, :cond_0

    .line 101
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->expandList:Landroid/widget/ExpandableListView;

    invoke-virtual {p1, p3}, Landroid/widget/ExpandableListView;->setNestedScrollingEnabled(Z)V

    .line 104
    :cond_0
    new-instance p1, Ling/galgaev/quran/adapters/QuranStarsTagsExpListAdapter;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->fromDB_Data:Ljava/util/ArrayList;

    invoke-direct {p1, v0, v1}, Ling/galgaev/quran/adapters/QuranStarsTagsExpListAdapter;-><init>(Landroid/content/Context;Ljava/util/ArrayList;)V

    iput-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->adapter:Ling/galgaev/quran/adapters/QuranStarsTagsExpListAdapter;

    .line 105
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->expandList:Landroid/widget/ExpandableListView;

    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->adapter:Ling/galgaev/quran/adapters/QuranStarsTagsExpListAdapter;

    invoke-virtual {p1, v0}, Landroid/widget/ExpandableListView;->setAdapter(Landroid/widget/ExpandableListAdapter;)V

    .line 106
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->expandList:Landroid/widget/ExpandableListView;

    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->childClick:Landroid/widget/ExpandableListView$OnChildClickListener;

    invoke-virtual {p1, v0}, Landroid/widget/ExpandableListView;->setOnChildClickListener(Landroid/widget/ExpandableListView$OnChildClickListener;)V

    .line 107
    iget-object p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->expandList:Landroid/widget/ExpandableListView;

    invoke-virtual {p0, p1}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->registerForContextMenu(Landroid/view/View;)V

    .line 109
    invoke-virtual {p0, p3}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->setHasOptionsMenu(Z)V

    return-object p2
.end method

.method public onDestroy()V
    .locals 2

    .line 606
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroy()V

    .line 607
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->bookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->closeDB()V

    const-string v0, "myLogs"

    const-string v1, "QuranGroupsChapFragment onDestroy"

    .line 608
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDestroyView()V
    .locals 2

    .line 601
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDestroyView()V

    const-string v0, "myLogs"

    const-string v1, "QuranGroupsChapFragment onDestroyView"

    .line 602
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onDetach()V
    .locals 2

    .line 612
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onDetach()V

    const-string v0, "myLogs"

    const-string v1, "QuranGroupsChapFragment onDetach"

    .line 613
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onOptionsItemSelected(Landroid/view/MenuItem;)Z
    .locals 7

    const-string v0, "android.intent.action.VIEW"

    .line 178
    invoke-interface {p1}, Landroid/view/MenuItem;->getItemId()I

    move-result v1

    const-string v2, "\u0413\u0440\u0443\u043f\u043f\u0430 \u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u0430 \u0440\u0430\u043d\u0435\u0435"

    const-string v3, "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0438"

    const/4 v4, -0x1

    const/4 v5, 0x0

    const/4 v6, 0x1

    sparse-switch v1, :sswitch_data_0

    goto/16 :goto_0

    .line 204
    :sswitch_0
    invoke-interface {p1, v6}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    .line 205
    iput v5, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sorting_type:I

    .line 206
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->colapseAllGroups()V

    .line 207
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->restartAdapter()V

    goto/16 :goto_0

    .line 217
    :sswitch_1
    invoke-interface {p1, v6}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    const/4 v0, 0x4

    .line 218
    iput v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sorting_type:I

    .line 219
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->colapseAllGroups()V

    .line 220
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->restartAdapter()V

    goto/16 :goto_0

    .line 197
    :sswitch_2
    invoke-interface {p1, v6}, Landroid/view/MenuItem;->setChecked(Z)Landroid/view/MenuItem;

    const/4 v0, 0x2

    .line 198
    iput v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sorting_type:I

    .line 199
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->colapseAllGroups()V

    .line 200
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->restartAdapter()V

    goto/16 :goto_0

    :sswitch_3
    const/4 v0, 0x0

    .line 235
    invoke-virtual {p0, v0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->showAlert_Dialog(Ling/galgaev/quran/objects/Stars_Group;)V

    goto/16 :goto_0

    .line 182
    :sswitch_4
    :try_start_0
    new-instance v1, Landroid/content/Intent;

    const-string v2, "vnd.youtube://Nht0uK_c_rQ"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->startActivity(Landroid/content/Intent;)V
    :try_end_0
    .catch Landroid/content/ActivityNotFoundException; {:try_start_0 .. :try_end_0} :catch_0

    goto/16 :goto_0

    :catch_0
    move-exception v1

    .line 184
    invoke-virtual {v1}, Landroid/content/ActivityNotFoundException;->printStackTrace()V

    .line 185
    new-instance v1, Landroid/content/Intent;

    const-string v2, "https://youtu.be/Nht0uK_c_rQ"

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->startActivity(Landroid/content/Intent;)V

    goto/16 :goto_0

    .line 227
    :sswitch_5
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-string v2, "GBookmarks.vai"

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentActivity;->getDatabasePath(Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Ling/galgaev/quran/iodata/DB_ImExport;->exportDB(Landroid/content/Context;Ljava/lang/String;)V

    goto/16 :goto_0

    .line 191
    :sswitch_6
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->zhdemOtvetOfDialoga()V

    goto/16 :goto_0

    .line 241
    :sswitch_7
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->bookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    const-string v1, "RUKIA_TAG"

    invoke-virtual {v0, v1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->get_Group_ID_by_name(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v4, :cond_0

    .line 242
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 243
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    .line 247
    :cond_0
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 248
    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    const-string v1, "\u0420\u0443\u043a\u044a\u044f - \u0414\u043e\u0431\u0430\u0432\u043b\u044f\u044e \u0433\u0440\u0443\u043f\u043f\u0443..."

    .line 249
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 250
    invoke-virtual {v0, v5}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 251
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 253
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$3;-><init>(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;Landroid/app/ProgressDialog;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 270
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    goto :goto_0

    .line 278
    :sswitch_8
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->bookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    const-string v1, "DUA_TAG"

    invoke-virtual {v0, v1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->get_Group_ID_by_name(Ljava/lang/String;)I

    move-result v0

    if-eq v0, v4, :cond_1

    .line 279
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1, v2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 280
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    .line 282
    :cond_1
    new-instance v0, Landroid/app/ProgressDialog;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/app/ProgressDialog;-><init>(Landroid/content/Context;)V

    .line 283
    invoke-virtual {v0, v3}, Landroid/app/ProgressDialog;->setTitle(Ljava/lang/CharSequence;)V

    const-string v1, "\u0414\u0443\u0430 - \u0414\u043e\u0431\u0430\u0432\u043b\u044f\u044e \u0433\u0440\u0443\u043f\u043f\u0443..."

    .line 284
    invoke-virtual {v0, v1}, Landroid/app/ProgressDialog;->setMessage(Ljava/lang/CharSequence;)V

    .line 285
    invoke-virtual {v0, v5}, Landroid/app/ProgressDialog;->setCancelable(Z)V

    .line 286
    invoke-virtual {v0}, Landroid/app/ProgressDialog;->show()V

    .line 288
    new-instance v1, Ljava/lang/Thread;

    new-instance v2, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;

    invoke-direct {v2, p0, v0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$4;-><init>(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;Landroid/app/ProgressDialog;)V

    invoke-direct {v1, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;)V

    .line 305
    invoke-virtual {v1}, Ljava/lang/Thread;->start()V

    .line 314
    :goto_0
    invoke-super {p0, p1}, Landroidx/fragment/app/Fragment;->onOptionsItemSelected(Landroid/view/MenuItem;)Z

    move-result p1

    return p1

    nop

    :sswitch_data_0
    .sparse-switch
        0x7f09011b -> :sswitch_8
        0x7f09011d -> :sswitch_7
        0x7f09011f -> :sswitch_6
        0x7f09012c -> :sswitch_5
        0x7f09012f -> :sswitch_4
        0x7f090130 -> :sswitch_3
        0x7f09014c -> :sswitch_2
        0x7f09014d -> :sswitch_1
        0x7f09014e -> :sswitch_0
    .end sparse-switch
.end method

.method public onPause()V
    .locals 2

    .line 591
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onPause()V

    const-string v0, "myLogs"

    const-string v1, "QuranGroupsChapFragment onPause"

    .line 592
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onResume()V
    .locals 6

    .line 561
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onResume()V

    const-string v0, "myLogs"

    const-string v1, "QuranGroupsChapFragment onResume"

    .line 562
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 564
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v1, "isGroupsChangedFromContent"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    .line 568
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->restartAdapter()V

    .line 569
    invoke-direct {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->offDetectChangesFromContent()V

    .line 574
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const/4 v1, 0x1

    const-string v2, "lastSura"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v0

    .line 575
    iget-object v2, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sp_Menu:Landroid/content/SharedPreferences;

    const-string v3, "lastAya"

    invoke-interface {v2, v3, v1}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v2

    .line 576
    iget-object v3, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->head_tv:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "<b>"

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    invoke-static {v5}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v5

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v5

    sub-int/2addr v0, v1

    aget-object v5, v5, v0

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "</b> - "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 578
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v5

    invoke-static {v5}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v5

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Perevod()[Ljava/lang/String;

    move-result-object v5

    aget-object v0, v5, v0

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " : <small>\u0430\u044f\u0442</small> <b>"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/2addr v2, v1

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "</b>"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 576
    invoke-static {v0}, Landroid/text/Html;->fromHtml(Ljava/lang/String;)Landroid/text/Spanned;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onStart()V
    .locals 2

    .line 556
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStart()V

    const-string v0, "myLogs"

    const-string v1, "QuranGroupsChapFragment onStart"

    .line 557
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onStop()V
    .locals 2

    .line 596
    invoke-super {p0}, Landroidx/fragment/app/Fragment;->onStop()V

    const-string v0, "myLogs"

    const-string v1, "QuranGroupsChapFragment onStop"

    .line 597
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public showAlert_Dialog(Ling/galgaev/quran/objects/Stars_Group;)V
    .locals 4

    if-nez p1, :cond_0

    const-string v0, "\u0412\u043e\u0441\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c \u0438\u0437 \u0440\u0435\u0437\u0435\u0440\u0432\u0430"

    const-string v1, "\u0422\u0435\u043a\u0443\u0449\u0438\u0435 \u0437\u0430\u043a\u043b\u0430\u0434\u043a\u0438 \u0431\u0443\u0434\u0443\u0442 \u0443\u0434\u0430\u043b\u0435\u043d\u044b"

    goto :goto_0

    .line 458
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ling/galgaev/quran/objects/Stars_Group;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\" \u0438 \u0435\u0451 \u0437\u0430\u043a\u043b\u0430\u0434\u043a\u0438?"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v0, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c \u0413\u0440\u0443\u043f\u043f\u0443"

    .line 461
    :goto_0
    new-instance v2, Landroidx/appcompat/app/AlertDialog$Builder;

    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    invoke-direct {v2, v3}, Landroidx/appcompat/app/AlertDialog$Builder;-><init>(Landroid/content/Context;)V

    .line 462
    invoke-virtual {v2, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 463
    invoke-virtual {v2, v1}, Landroidx/appcompat/app/AlertDialog$Builder;->setMessage(Ljava/lang/CharSequence;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 465
    new-instance v0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$5;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$5;-><init>(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;Ling/galgaev/quran/objects/Stars_Group;)V

    const-string p1, "\u0414\u0430"

    invoke-virtual {v2, p1, v0}, Landroidx/appcompat/app/AlertDialog$Builder;->setPositiveButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 482
    new-instance p1, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$6;

    invoke-direct {p1, p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment$6;-><init>(Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;)V

    const-string v0, "\u041e\u0442\u043c\u0435\u043d\u0430"

    invoke-virtual {v2, v0, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setNegativeButton(Ljava/lang/CharSequence;Landroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/AlertDialog$Builder;

    const/4 p1, 0x1

    .line 486
    invoke-virtual {v2, p1}, Landroidx/appcompat/app/AlertDialog$Builder;->setCancelable(Z)Landroidx/appcompat/app/AlertDialog$Builder;

    .line 487
    invoke-virtual {v2}, Landroidx/appcompat/app/AlertDialog$Builder;->create()Landroidx/appcompat/app/AlertDialog;

    move-result-object p1

    invoke-virtual {p1}, Landroidx/appcompat/app/AlertDialog;->show()V

    return-void
.end method

.method public startGropsList(II)V
    .locals 3

    .line 150
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 151
    invoke-virtual {p0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->getActivity()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const-class v2, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 154
    iget-object v1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->fromDB_Data:Ljava/util/ArrayList;

    const-string v2, "contentData"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putParcelableArrayListExtra(Ljava/lang/String;Ljava/util/ArrayList;)Landroid/content/Intent;

    const-string v1, "nPage"

    .line 155
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p1, "nListElement"

    .line 156
    invoke-virtual {v0, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 157
    iget p1, p0, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->sorting_type:I

    const-string p2, "nSortingType"

    invoke-virtual {v0, p2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 160
    invoke-virtual {p0, v0}, Ling/galgaev/quran/fragments/StarsQuranGroupsChapFragment;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
