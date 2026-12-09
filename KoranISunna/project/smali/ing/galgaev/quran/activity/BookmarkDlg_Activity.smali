.class public Ling/galgaev/quran/activity/BookmarkDlg_Activity;
.super Landroidx/fragment/app/FragmentActivity;
.source "BookmarkDlg_Activity.java"

# interfaces
.implements Landroid/view/View$OnClickListener;
.implements Ling/galgaev/quran/intrface/MyAdapterClickListner;


# instance fields
.field adapter:Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;

.field bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

.field child_ID:I

.field edTextComment:Landroid/widget/EditText;

.field etBegin:Landroid/widget/EditText;

.field etEnd:Landroid/widget/EditText;

.field group_ID:I

.field idBookmark:I

.field private isBookmarkStation:Z

.field private isNoNeedFixChangesInPref:Z

.field kolAyatov:[I

.field private linLayRange:Landroid/widget/LinearLayout;

.field nomerAyaInt:I

.field nomerSuriInt:I

.field sPref:Landroid/content/SharedPreferences;

.field spinCheckList:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/GroupStarObj;",
            ">;"
        }
    .end annotation
.end field

.field spinner:Landroid/widget/Spinner;

.field tagsListSpinner:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/Tag;",
            ">;"
        }
    .end annotation
.end field

.field tvComment:Landroid/widget/TextView;

.field tvRange:Landroid/widget/TextView;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Landroidx/fragment/app/FragmentActivity;-><init>()V

    return-void
.end method

.method static synthetic access$000(Ling/galgaev/quran/activity/BookmarkDlg_Activity;)Landroid/widget/LinearLayout;
    .locals 0

    .line 35
    iget-object p0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->linLayRange:Landroid/widget/LinearLayout;

    return-object p0
.end method

.method private addBookmarkBottom()V
    .locals 5

    .line 303
    iget v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->idBookmark:I

    const/4 v1, 0x0

    const/4 v2, -0x1

    if-ne v0, v2, :cond_0

    const-string v0, "\u0414\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u0430 \u0432 <br>\"\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0438 (\u0432\u043d\u0435 \u0433\u0440\u0443\u043f\u043f)\""

    .line 304
    invoke-virtual {p0, v0, v1}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->showToast(Ljava/lang/String;I)V

    .line 309
    :cond_0
    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->etBegin:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    .line 310
    iget-object v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->etEnd:Landroid/widget/EditText;

    invoke-virtual {v2}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2

    sub-int v3, v2, v0

    if-nez v3, :cond_1

    .line 314
    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    iget v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerSuriInt:I

    iget v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerAyaInt:I

    iget-object v3, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->edTextComment:Landroid/widget/EditText;

    invoke-virtual {v3}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addBookmarkComment(IILjava/lang/String;)I

    move-result v0

    iput v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->idBookmark:I

    .line 315
    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    iget v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->idBookmark:I

    int-to-long v1, v1

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->includeInNO_Group(J)V

    goto :goto_0

    .line 320
    :cond_1
    iget-object v3, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->kolAyatov:[I

    iget v4, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerSuriInt:I

    add-int/lit8 v4, v4, -0x1

    aget v3, v3, v4

    if-le v2, v3, :cond_2

    .line 324
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u0412 \u044d\u0442\u043e\u0439 \u0441\u0443\u0440\u0435 \u0442\u043e\u043b\u044c\u043a\u043e  "

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " \u0410\u044f"

    invoke-virtual {v2, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p0, v2, v1}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->showToast(Ljava/lang/String;I)V

    move v2, v3

    .line 327
    :cond_2
    iget-object v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    iget-object v3, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->spinCheckList:Ljava/util/ArrayList;

    iget v4, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerSuriInt:I

    invoke-virtual {v1, v3, v4, v0, v2}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addRangeBookmarks(Ljava/util/ArrayList;III)I

    :goto_0
    return-void
.end method

.method private fixChangesInPref()V
    .locals 3

    .line 268
    iget-boolean v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->isNoNeedFixChangesInPref:Z

    if-nez v0, :cond_0

    const-string v0, "myLogs"

    const-string v1, "\u0411\u0410\u0417\u0410 \u041c\u0415\u041d\u042f\u041b\u0410\u0421\u042c \u0418\u0417 \u041a\u041e\u041d\u0422\u0415\u041d\u0422\u0410"

    .line 270
    invoke-static {v0, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 271
    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    const-string v2, "isGroupsChangedFromContent"

    .line 272
    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    .line 273
    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->commit()Z

    :cond_0
    return-void
.end method

.method private fragsPagerOpen(I)V
    .locals 2

    .line 288
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    const-string v1, "openFragment"

    .line 289
    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    .line 290
    const-class p1, Ling/galgaev/quran/activity/FragBox_vPager_Books;

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 291
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private makeSpinnerList()Ljava/util/ArrayList;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/GroupStarObj;",
            ">;"
        }
    .end annotation

    .line 187
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->spinCheckList:Ljava/util/ArrayList;

    .line 190
    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getTagsSpinner()Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tagsListSpinner:Ljava/util/List;

    .line 194
    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    iget v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->idBookmark:I

    invoke-virtual {v0, v1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getOneBookmarkTags(I)Ljava/util/List;

    move-result-object v0

    .line 195
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041a\u043e\u043b\u0438\u0447\u0435\u0441\u0442\u0432\u043e \u0441\u0432\u044f\u0437\u0430\u043d\u043d\u044b\u0445 \u0413\u0440\u0443\u043f\u043f =  "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    const-string v2, "myLogs"

    invoke-static {v2, v1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 199
    iget-object v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tagsListSpinner:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/bookmarks/Tag;

    .line 203
    new-instance v3, Ling/galgaev/quran/objects/GroupStarObj;

    invoke-direct {v3}, Ling/galgaev/quran/objects/GroupStarObj;-><init>()V

    .line 204
    iget-object v4, v2, Ling/galgaev/quran/bookmarks/Tag;->name:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ling/galgaev/quran/objects/GroupStarObj;->setTitle(Ljava/lang/String;)V

    const/4 v4, 0x0

    .line 206
    invoke-virtual {v3, v4}, Ling/galgaev/quran/objects/GroupStarObj;->setSelected(Z)V

    .line 209
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_0
    :goto_1
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    .line 211
    iget v6, v2, Ling/galgaev/quran/bookmarks/Tag;->id:I

    if-ne v6, v5, :cond_0

    const/4 v5, 0x1

    .line 212
    invoke-virtual {v3, v5}, Ling/galgaev/quran/objects/GroupStarObj;->setSelected(Z)V

    goto :goto_1

    .line 216
    :cond_1
    iget-object v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->spinCheckList:Ljava/util/ArrayList;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 219
    :cond_2
    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->spinCheckList:Ljava/util/ArrayList;

    return-object v0
.end method

.method private oneFragOpen()V
    .locals 2

    .line 279
    new-instance v0, Landroid/content/Intent;

    invoke-direct {v0}, Landroid/content/Intent;-><init>()V

    .line 281
    const-class v1, Ling/galgaev/quran/activity/Frag_One_Box;

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->setClass(Landroid/content/Context;Ljava/lang/Class;)Landroid/content/Intent;

    .line 282
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method private perviiPunkt()V
    .locals 2

    .line 227
    new-instance v0, Ling/galgaev/quran/objects/GroupStarObj;

    invoke-direct {v0}, Ling/galgaev/quran/objects/GroupStarObj;-><init>()V

    const-string v1, "\u0421\u043e\u0437\u0434\u0430\u0442\u044c \u041d\u043e\u0432\u0443\u044e \u0413\u0440\u0443\u043f\u043f\u0443"

    .line 228
    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/GroupStarObj;->setTitle(Ljava/lang/String;)V

    const/4 v1, 0x0

    .line 229
    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/GroupStarObj;->setSelected(Z)V

    .line 230
    iget-object v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->spinCheckList:Ljava/util/ArrayList;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private removeOneBookmark()V
    .locals 3

    .line 296
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "id   g=  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->group_ID:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, "  c=  "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->child_ID:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "myLogs"

    invoke-static {v1, v0}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 297
    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    iget v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->child_ID:I

    iget v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->group_ID:I

    invoke-virtual {v0, v1, v2}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->removeOneBookmark_fromOneGroup(II)I

    return-void
.end method

.method private setSpinner()V
    .locals 3

    const v0, 0x7f0902d8

    .line 151
    invoke-virtual {p0, v0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/Spinner;

    iput-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->spinner:Landroid/widget/Spinner;

    .line 154
    new-instance v0, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;

    invoke-direct {p0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->makeSpinnerList()Ljava/util/ArrayList;

    move-result-object v1

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2, v1}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;-><init>(Landroid/content/Context;ILjava/util/List;)V

    iput-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->adapter:Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;

    .line 155
    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->spinner:Landroid/widget/Spinner;

    iget-object v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->adapter:Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setAdapter(Landroid/widget/SpinnerAdapter;)V

    .line 158
    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->spinner:Landroid/widget/Spinner;

    new-instance v1, Ling/galgaev/quran/activity/BookmarkDlg_Activity$2;

    invoke-direct {v1, p0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity$2;-><init>(Ling/galgaev/quran/activity/BookmarkDlg_Activity;)V

    invoke-virtual {v0, v1}, Landroid/widget/Spinner;->setOnItemSelectedListener(Landroid/widget/AdapterView$OnItemSelectedListener;)V

    return-void
.end method


# virtual methods
.method public longClick(ILandroid/view/View;)V
    .locals 0

    return-void
.end method

.method public onClick(Landroid/view/View;)V
    .locals 1

    .line 237
    invoke-virtual {p1}, Landroid/view/View;->getId()I

    move-result p1

    const v0, 0x7f090072

    if-eq p1, v0, :cond_1

    const v0, 0x7f09007a

    if-eq p1, v0, :cond_0

    goto :goto_0

    .line 239
    :cond_0
    invoke-direct {p0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->addBookmarkBottom()V

    goto :goto_0

    .line 248
    :cond_1
    iget-boolean p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->isBookmarkStation:Z

    if-eqz p1, :cond_2

    .line 250
    invoke-direct {p0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->removeOneBookmark()V

    goto :goto_0

    .line 253
    :cond_2
    invoke-direct {p0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->oneFragOpen()V

    .line 259
    :goto_0
    invoke-direct {p0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->fixChangesInPref()V

    const/4 p1, -0x1

    .line 261
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->setResult(I)V

    .line 262
    invoke-virtual {p0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->finish()V

    return-void
.end method

.method protected onCreate(Landroid/os/Bundle;)V
    .locals 6

    .line 59
    invoke-super {p0, p1}, Landroidx/fragment/app/FragmentActivity;->onCreate(Landroid/os/Bundle;)V

    const p1, 0x7f0c0025

    .line 61
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->setContentView(I)V

    .line 63
    invoke-virtual {p0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    const/4 v0, 0x1

    const-string v1, "nomerSuri"

    .line 64
    invoke-virtual {p1, v1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    iput v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerSuriInt:I

    const/4 v1, 0x0

    const-string v2, "nomerAya"

    .line 65
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerAyaInt:I

    const/4 v2, -0x1

    const-string v3, "child_ID"

    .line 67
    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v3

    iput v3, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->child_ID:I

    const-string v3, "group_ID"

    .line 68
    invoke-virtual {p1, v3, v2}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    iput v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->group_ID:I

    const-string v2, "isBookmarkStation"

    .line 70
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v2

    iput-boolean v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->isBookmarkStation:Z

    const-string v2, "noNeedDetectChangesInPref"

    .line 71
    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    iput-boolean p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->isNoNeedFixChangesInPref:Z

    .line 74
    invoke-static {p0}, Landroid/preference/PreferenceManager;->getDefaultSharedPreferences(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->sPref:Landroid/content/SharedPreferences;

    .line 77
    new-instance p1, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-direct {p1, p0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;-><init>(Landroid/content/Context;)V

    iput-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    .line 81
    iget-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    iget v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerSuriInt:I

    iget v3, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerAyaInt:I

    invoke-virtual {p1, v2, v3}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getBookmarkID(II)I

    move-result p1

    iput p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->idBookmark:I

    .line 84
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "idBookmark  =  "

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->idBookmark:I

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v2, "myLogs"

    invoke-static {v2, p1}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 87
    invoke-direct {p0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->setSpinner()V

    const p1, 0x7f09037d

    .line 89
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tvComment:Landroid/widget/TextView;

    const p1, 0x7f0900df

    .line 90
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/EditText;

    iput-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->edTextComment:Landroid/widget/EditText;

    .line 92
    iget-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    iget v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerSuriInt:I

    iget v3, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerAyaInt:I

    invoke-virtual {p1, v2, v3}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getBookmarkComment(II)Ljava/lang/String;

    move-result-object p1

    .line 93
    iget-object v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->edTextComment:Landroid/widget/EditText;

    invoke-virtual {v2, p1}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    const p1, 0x7f09007a

    .line 96
    invoke-virtual {p0, p1}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/Button;

    const v2, 0x7f090072

    .line 97
    invoke-virtual {p0, v2}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v2

    check-cast v2, Landroid/widget/Button;

    .line 100
    invoke-virtual {p1, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 101
    invoke-virtual {v2, p0}, Landroid/widget/Button;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    .line 105
    iget-object v3, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tvComment:Landroid/widget/TextView;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u041a\u043e\u043c\u043c\u0435\u043d\u0442\u0430\u0440\u0438\u0439 \u043a \u0410\u044f\u0442\u0443 "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v5, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerAyaInt:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v3, 0x7f09038e

    .line 107
    invoke-virtual {p0, v3}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tvRange:Landroid/widget/TextView;

    .line 108
    new-instance v3, Landroid/text/SpannableString;

    const-string v4, "\u041d\u0435\u0441\u043a\u043e\u043b\u044c\u043a\u043e \u0430\u044f\u0442\u043e\u0432?"

    invoke-direct {v3, v4}, Landroid/text/SpannableString;-><init>(Ljava/lang/CharSequence;)V

    .line 109
    new-instance v4, Landroid/text/style/UnderlineSpan;

    invoke-direct {v4}, Landroid/text/style/UnderlineSpan;-><init>()V

    invoke-virtual {v3}, Landroid/text/SpannableString;->length()I

    move-result v5

    invoke-virtual {v3, v4, v1, v5, v1}, Landroid/text/SpannableString;->setSpan(Ljava/lang/Object;III)V

    .line 110
    iget-object v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tvRange:Landroid/widget/TextView;

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const v1, 0x7f09019c

    .line 113
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/LinearLayout;

    iput-object v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->linLayRange:Landroid/widget/LinearLayout;

    .line 114
    iget-object v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->linLayRange:Landroid/widget/LinearLayout;

    const/16 v3, 0x8

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    const v1, 0x7f0900e1

    .line 116
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->etBegin:Landroid/widget/EditText;

    const v1, 0x7f0900e0

    .line 117
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->findViewById(I)Landroid/view/View;

    move-result-object v1

    check-cast v1, Landroid/widget/EditText;

    iput-object v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->etEnd:Landroid/widget/EditText;

    .line 119
    iget-object v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->etBegin:Landroid/widget/EditText;

    iget v4, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerAyaInt:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 120
    iget-object v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->etEnd:Landroid/widget/EditText;

    iget v4, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerAyaInt:I

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v4}, Landroid/widget/EditText;->setText(Ljava/lang/CharSequence;)V

    .line 123
    iget-boolean v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->isBookmarkStation:Z

    if-eqz v1, :cond_0

    .line 124
    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tvRange:Landroid/widget/TextView;

    invoke-virtual {v0, v3}, Landroid/widget/TextView;->setVisibility(I)V

    const-string v0, "\u0418\u0437\u043c\u0435\u043d\u0438\u0442\u044c"

    .line 126
    invoke-virtual {p1, v0}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    const-string p1, "\u0423\u0434\u0430\u043b\u0438\u0442\u044c"

    .line 127
    invoke-virtual {v2, p1}, Landroid/widget/Button;->setText(Ljava/lang/CharSequence;)V

    goto :goto_0

    .line 130
    :cond_0
    sput-boolean v0, Ling/galgaev/quran/activity/Quran_Groups_Content_Activity;->isDbBookmarksEdited:Z

    .line 131
    invoke-static {p0}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    invoke-virtual {p1}, Ling/galgaev/quran/common/KoranResInst;->getKol_aya_v_surah()[I

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->kolAyatov:[I

    .line 133
    iget-object p1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tvRange:Landroid/widget/TextView;

    new-instance v0, Ling/galgaev/quran/activity/BookmarkDlg_Activity$1;

    invoke-direct {v0, p0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity$1;-><init>(Ling/galgaev/quran/activity/BookmarkDlg_Activity;)V

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :goto_0
    return-void
.end method

.method protected onDestroy()V
    .locals 1

    .line 374
    invoke-super {p0}, Landroidx/fragment/app/FragmentActivity;->onDestroy()V

    .line 375
    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-virtual {v0}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->closeDB()V

    return-void
.end method

.method refreshSpinnerAdapter()V
    .locals 2

    .line 223
    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->adapter:Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;

    invoke-direct {p0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->makeSpinnerList()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/adapters/QuranGroupsSpinnerAdapter;->myRefreshAdapter(Ljava/util/List;)V

    return-void
.end method

.method public showToast(Ljava/lang/String;I)V
    .locals 2

    .line 380
    new-instance v0, Ling/galgaev/quran/saview/VaiToast;

    const/16 v1, 0x11

    invoke-direct {v0, p0, p1, v1, p2}, Ling/galgaev/quran/saview/VaiToast;-><init>(Landroid/content/Context;Ljava/lang/String;II)V

    return-void
.end method

.method public simpleClick(ILandroid/view/View;)V
    .locals 6

    .line 337
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "simpleClick "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const-string v0, "myLogs"

    invoke-static {v0, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 341
    iget p2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->idBookmark:I

    const/4 v1, -0x1

    if-ne p2, v1, :cond_0

    .line 342
    iget-object p2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    iget v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerSuriInt:I

    iget v3, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->nomerAyaInt:I

    iget-object v4, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->edTextComment:Landroid/widget/EditText;

    invoke-virtual {v4}, Landroid/widget/EditText;->getText()Landroid/text/Editable;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2, v2, v3, v4}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->addBookmarkComment(IILjava/lang/String;)I

    move-result p2

    iput p2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->idBookmark:I

    .line 344
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u0417\u0430\u043a\u043b\u0430\u0434\u043a\u0430 \u0421\u043e\u0437\u0434\u0430\u043d\u0430<br>\u0434\u043e\u0431\u0430\u0432\u043b\u0435\u043d\u0430 \u0432 \u0433\u0440\u0443\u043f\u043f\u0443<br><br>"

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tagsListSpinner:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/bookmarks/Tag;

    iget-object v2, v2, Ling/galgaev/quran/bookmarks/Tag;->name:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    const/16 v2, 0x190

    invoke-virtual {p0, p2, v2}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->showToast(Ljava/lang/String;I)V

    .line 347
    :cond_0
    iget-object p2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->spinCheckList:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ling/galgaev/quran/objects/GroupStarObj;

    invoke-virtual {p2}, Ling/galgaev/quran/objects/GroupStarObj;->isSelected()Z

    move-result p2

    if-eqz p2, :cond_1

    .line 350
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "spinner.OnItemSelectedListener \u0414\u041e\u0411\u0410\u0412\u0418\u0422\u042c \u0432 \u0433\u0440\u0443\u043f\u043f\u0443 "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tagsListSpinner:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/bookmarks/Tag;

    iget-object v2, v2, Ling/galgaev/quran/bookmarks/Tag;->name:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 351
    iget-object p2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    iget v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->idBookmark:I

    int-to-long v2, v0

    iget-object v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tagsListSpinner:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/bookmarks/Tag;

    iget p1, p1, Ling/galgaev/quran/bookmarks/Tag;->id:I

    int-to-long v4, p1

    invoke-virtual {p2, v2, v3, v4, v5}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->includeInGroup(JJ)J

    goto :goto_0

    .line 354
    :cond_1
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "spinner.OnItemSelectedListener \u0423\u0414\u0410\u041b\u0418\u0422\u042c \u0438\u0437 \u0433\u0440\u0443\u043f\u043f\u044b "

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tagsListSpinner:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/bookmarks/Tag;

    iget-object v2, v2, Ling/galgaev/quran/bookmarks/Tag;->name:Ljava/lang/String;

    invoke-virtual {p2, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {v0, p2}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 355
    iget-object p2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->bookAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    iget v0, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->idBookmark:I

    iget-object v2, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->tagsListSpinner:Ljava/util/List;

    invoke-interface {v2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ling/galgaev/quran/bookmarks/Tag;

    iget p1, p1, Ling/galgaev/quran/bookmarks/Tag;->id:I

    invoke-virtual {p2, v0, p1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->removeOneBookmark_fromOneGroup(II)I

    move-result p1

    if-ne p1, v1, :cond_2

    .line 357
    iput v1, p0, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->idBookmark:I

    .line 362
    :cond_2
    :goto_0
    invoke-virtual {p0, v1}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->setResult(I)V

    .line 364
    invoke-direct {p0}, Ling/galgaev/quran/activity/BookmarkDlg_Activity;->fixChangesInPref()V

    return-void
.end method
