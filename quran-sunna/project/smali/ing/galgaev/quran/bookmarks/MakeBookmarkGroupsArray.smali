.class public Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;
.super Ljava/lang/Object;
.source "MakeBookmarkGroupsArray.java"


# instance fields
.field final LOG_TAG:Ljava/lang/String;

.field ctx:Landroid/content/Context;

.field dbBookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

.field isPagerContent:Z

.field resInst:Ling/galgaev/quran/common/KoranResInst;

.field sorting_type:I


# direct methods
.method public constructor <init>(Landroid/content/Context;Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;)V
    .locals 1

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "myLogs"

    .line 25
    iput-object v0, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->LOG_TAG:Ljava/lang/String;

    .line 34
    iput-object p1, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->ctx:Landroid/content/Context;

    .line 35
    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->resInst:Ling/galgaev/quran/common/KoranResInst;

    .line 36
    iput-object p2, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->dbBookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;Z)V
    .locals 1

    .line 39
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "myLogs"

    .line 25
    iput-object v0, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->LOG_TAG:Ljava/lang/String;

    .line 40
    iput-object p1, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->ctx:Landroid/content/Context;

    .line 41
    iput-object p2, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->dbBookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    .line 42
    invoke-static {p1}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->resInst:Ling/galgaev/quran/common/KoranResInst;

    .line 44
    iput-boolean p3, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->isPagerContent:Z

    return-void
.end method

.method private makeOneGroup_forPagesMode(Landroid/content/Context;)Ling/galgaev/quran/objects/Stars_Group;
    .locals 9

    const/4 v0, 0x0

    const-string v1, "pref_QuranPapper"

    .line 190
    invoke-virtual {p1, v1, v0}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p1

    .line 192
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    const-string v2, "Star_"

    invoke-interface {p1, v2, v1}, Landroid/content/SharedPreferences;->getStringSet(Ljava/lang/String;Ljava/util/Set;)Ljava/util/Set;

    move-result-object p1

    .line 193
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 197
    new-instance p1, Ling/galgaev/quran/objects/Stars_Group;

    invoke-direct {p1}, Ling/galgaev/quran/objects/Stars_Group;-><init>()V

    const-string v2, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430"

    .line 200
    invoke-virtual {p1, v2}, Ling/galgaev/quran/objects/Stars_Group;->setName(Ljava/lang/String;)V

    const/4 v2, -0x1

    .line 201
    invoke-virtual {p1, v2}, Ling/galgaev/quran/objects/Stars_Group;->setId(I)V

    .line 204
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    .line 207
    invoke-virtual {v1}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 209
    new-instance v5, Ling/galgaev/quran/objects/Stars_Child;

    invoke-direct {v5}, Ling/galgaev/quran/objects/Stars_Child;-><init>()V

    const/4 v6, 0x0

    const-string v7, "&"

    .line 214
    invoke-virtual {v4, v7}, Ljava/lang/String;->indexOf(Ljava/lang/String;)I

    move-result v7

    if-eq v7, v2, :cond_0

    add-int/lit8 v6, v7, 0x1

    .line 218
    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    invoke-virtual {v4, v6, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    .line 221
    invoke-virtual {v4, v0, v7}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    goto :goto_1

    .line 225
    :cond_0
    invoke-static {v4}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v4

    .line 229
    :goto_1
    invoke-virtual {v5, v4}, Ling/galgaev/quran/objects/Stars_Child;->setSuraNum(I)V

    .line 232
    invoke-virtual {p0, v6, v4}, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->get_TitleСomments(Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v5, v4}, Ling/galgaev/quran/objects/Stars_Child;->setPerevod(Ljava/lang/String;)V

    .line 235
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 240
    :cond_1
    invoke-virtual {p1, v3}, Ling/galgaev/quran/objects/Stars_Group;->setSpisokChildov(Ljava/util/ArrayList;)V

    return-object p1
.end method

.method private makeOneGroup_onTag(Ling/galgaev/quran/bookmarks/Tag;)Ling/galgaev/quran/objects/Stars_Group;
    .locals 7

    .line 89
    new-instance v0, Ling/galgaev/quran/objects/Stars_Group;

    invoke-direct {v0}, Ling/galgaev/quran/objects/Stars_Group;-><init>()V

    .line 93
    iget-object v1, p1, Ling/galgaev/quran/bookmarks/Tag;->name:Ljava/lang/String;

    const-string v2, "NO_TAG"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    .line 94
    iget-object v1, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->ctx:Landroid/content/Context;

    const v2, 0x7f1001b6

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/Stars_Group;->setName(Ljava/lang/String;)V

    goto :goto_0

    .line 95
    :cond_0
    iget-object v1, p1, Ling/galgaev/quran/bookmarks/Tag;->name:Ljava/lang/String;

    const-string v2, "DUA_TAG"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 96
    iget-object v1, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->ctx:Landroid/content/Context;

    const v2, 0x7f1001b5

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/Stars_Group;->setName(Ljava/lang/String;)V

    goto :goto_0

    .line 97
    :cond_1
    iget-object v1, p1, Ling/galgaev/quran/bookmarks/Tag;->name:Ljava/lang/String;

    const-string v2, "RUKIA_TAG"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    .line 98
    iget-object v1, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->ctx:Landroid/content/Context;

    const v2, 0x7f1001b7

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/Stars_Group;->setName(Ljava/lang/String;)V

    goto :goto_0

    .line 102
    :cond_2
    iget-object v1, p1, Ling/galgaev/quran/bookmarks/Tag;->name:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/Stars_Group;->setName(Ljava/lang/String;)V

    .line 105
    :goto_0
    iget v1, p1, Ling/galgaev/quran/bookmarks/Tag;->id:I

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/Stars_Group;->setId(I)V

    .line 109
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 110
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->dbBookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    iget p1, p1, Ling/galgaev/quran/bookmarks/Tag;->id:I

    iget v3, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->sorting_type:I

    invoke-virtual {v2, p1, v3}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getOneTag_allBookmarks(II)Ljava/util/List;

    move-result-object p1

    .line 115
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ling/galgaev/quran/bookmarks/BookmarkObj;

    .line 117
    new-instance v3, Ling/galgaev/quran/objects/Stars_Child;

    invoke-direct {v3}, Ling/galgaev/quran/objects/Stars_Child;-><init>()V

    .line 119
    iget v4, v2, Ling/galgaev/quran/bookmarks/BookmarkObj;->id:I

    invoke-virtual {v3, v4}, Ling/galgaev/quran/objects/Stars_Child;->setId(I)V

    .line 120
    iget-object v4, v2, Ling/galgaev/quran/bookmarks/BookmarkObj;->sura:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Ling/galgaev/quran/objects/Stars_Child;->setSuraNum(I)V

    .line 121
    iget-object v4, v2, Ling/galgaev/quran/bookmarks/BookmarkObj;->ayah:Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v3, v4}, Ling/galgaev/quran/objects/Stars_Child;->setAyaNum(I)V

    .line 122
    iget-object v4, v2, Ling/galgaev/quran/bookmarks/BookmarkObj;->note:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ling/galgaev/quran/objects/Stars_Child;->setNote(Ljava/lang/String;)V

    .line 123
    iget-object v4, v2, Ling/galgaev/quran/bookmarks/BookmarkObj;->comment:Ljava/lang/String;

    invoke-virtual {v3, v4}, Ling/galgaev/quran/objects/Stars_Child;->setComment(Ljava/lang/String;)V

    .line 125
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const-string v5, "\u0441\u0443\u0440\u0430 = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Ling/galgaev/quran/bookmarks/BookmarkObj;->sura:Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " \u0430\u044f = "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Ling/galgaev/quran/bookmarks/BookmarkObj;->ayah:Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const-string v5, "myLogs"

    invoke-static {v5, v4}, Ling/galgaev/quran/common/Log;->d(Ljava/lang/String;Ljava/lang/String;)V

    .line 126
    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v5, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->resInst:Ling/galgaev/quran/common/KoranResInst;

    invoke-virtual {v5}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v5

    iget-object v6, v2, Ling/galgaev/quran/bookmarks/BookmarkObj;->sura:Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    add-int/lit8 v6, v6, -0x1

    aget-object v5, v5, v6

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "  ("

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Ling/galgaev/quran/bookmarks/BookmarkObj;->sura:Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, " : "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v5, v2, Ling/galgaev/quran/bookmarks/BookmarkObj;->ayah:Ljava/lang/Integer;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v5, ") "

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v2, v2, Ling/galgaev/quran/bookmarks/BookmarkObj;->comment:Ljava/lang/String;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ling/galgaev/quran/objects/Stars_Child;->setPerevod(Ljava/lang/String;)V

    .line 132
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    .line 137
    :cond_3
    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/Stars_Group;->setSpisokChildov(Ljava/util/ArrayList;)V

    return-object v0
.end method

.method private makeOneGroup_withoutTag()Ling/galgaev/quran/objects/Stars_Group;
    .locals 8

    .line 147
    new-instance v0, Ling/galgaev/quran/objects/Stars_Group;

    invoke-direct {v0}, Ling/galgaev/quran/objects/Stars_Group;-><init>()V

    .line 150
    iget-object v1, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->ctx:Landroid/content/Context;

    const v2, 0x7f1001b6

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/Stars_Group;->setName(Ljava/lang/String;)V

    const/4 v1, -0x1

    .line 151
    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/Stars_Group;->setId(I)V

    .line 154
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    .line 156
    iget-object v2, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->dbBookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-virtual {v2}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getBookmarks_withoutTags()Ljava/util/List;

    move-result-object v2

    .line 159
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ling/galgaev/quran/bookmarks/BookmarkObj;

    .line 161
    new-instance v4, Ling/galgaev/quran/objects/Stars_Child;

    invoke-direct {v4}, Ling/galgaev/quran/objects/Stars_Child;-><init>()V

    .line 163
    iget v5, v3, Ling/galgaev/quran/bookmarks/BookmarkObj;->id:I

    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setId(I)V

    .line 164
    iget-object v5, v3, Ling/galgaev/quran/bookmarks/BookmarkObj;->sura:Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setSuraNum(I)V

    .line 165
    iget-object v5, v3, Ling/galgaev/quran/bookmarks/BookmarkObj;->ayah:Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setAyaNum(I)V

    .line 166
    iget-object v5, v3, Ling/galgaev/quran/bookmarks/BookmarkObj;->note:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setNote(Ljava/lang/String;)V

    .line 167
    iget-object v5, v3, Ling/galgaev/quran/bookmarks/BookmarkObj;->comment:Ljava/lang/String;

    invoke-virtual {v4, v5}, Ling/galgaev/quran/objects/Stars_Child;->setComment(Ljava/lang/String;)V

    .line 170
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v6, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->ctx:Landroid/content/Context;

    invoke-static {v6}, Ling/galgaev/quran/common/KoranResInst;->getInstance(Landroid/content/Context;)Ling/galgaev/quran/common/KoranResInst;

    move-result-object v6

    invoke-virtual {v6}, Ling/galgaev/quran/common/KoranResInst;->getSursTitles_Transliteration()[Ljava/lang/String;

    move-result-object v6

    iget-object v7, v3, Ling/galgaev/quran/bookmarks/BookmarkObj;->sura:Ljava/lang/Integer;

    invoke-virtual {v7}, Ljava/lang/Integer;->intValue()I

    move-result v7

    add-int/lit8 v7, v7, -0x1

    aget-object v6, v6, v7

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, "  ("

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v3, Ling/galgaev/quran/bookmarks/BookmarkObj;->sura:Ljava/lang/Integer;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, " : "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v3, Ling/galgaev/quran/bookmarks/BookmarkObj;->ayah:Ljava/lang/Integer;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ") "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v3, v3, Ling/galgaev/quran/bookmarks/BookmarkObj;->comment:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v4, v3}, Ling/galgaev/quran/objects/Stars_Child;->setPerevod(Ljava/lang/String;)V

    .line 176
    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 181
    :cond_0
    invoke-virtual {v0, v1}, Ling/galgaev/quran/objects/Stars_Group;->setSpisokChildov(Ljava/util/ArrayList;)V

    return-object v0
.end method


# virtual methods
.method public get_TitleСomments(Ljava/lang/String;I)Ljava/lang/String;
    .locals 2

    if-nez p1, :cond_0

    .line 250
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 "

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, 0x1

    invoke-virtual {p0, p2}, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->reverseNumPager(I)I

    move-result p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 252
    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "<![CDATA[<font color=\"#914951\">"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "</font><br/>&nbsp;&nbsp;<small><small><font face=\"serif\" ><i>\u0421\u0442\u0440\u0430\u043d\u0438\u0446\u0430 "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 p2, p2, 0x1

    .line 254
    invoke-virtual {p0, p2}, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->reverseNumPager(I)I

    move-result p1

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "</i></font></small></small>]]>"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method reverseNumPager(I)I
    .locals 0

    add-int/lit16 p1, p1, -0x25d

    mul-int/lit8 p1, p1, -0x1

    return p1
.end method

.method public sozdaemGruppj(I)Ljava/util/ArrayList;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ArrayList<",
            "Ling/galgaev/quran/objects/Stars_Group;",
            ">;"
        }
    .end annotation

    .line 49
    iput p1, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->sorting_type:I

    .line 51
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 60
    iget-object v1, p0, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->dbBookmarksAdapter:Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;

    invoke-virtual {v1, p1}, Ling/galgaev/quran/bookmarks/BookmarksDBAdapter;->getTags(I)Ljava/util/List;

    move-result-object p1

    .line 62
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ling/galgaev/quran/bookmarks/Tag;

    .line 67
    iget-object v2, v1, Ling/galgaev/quran/bookmarks/Tag;->name:Ljava/lang/String;

    const-string v3, "NO_TAG"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_0

    .line 68
    invoke-direct {p0, v1}, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->makeOneGroup_onTag(Ling/galgaev/quran/bookmarks/Tag;)Ling/galgaev/quran/objects/Stars_Group;

    move-result-object v2

    invoke-virtual {v2}, Ling/galgaev/quran/objects/Stars_Group;->getSpisokChildov()Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_0

    goto :goto_0

    .line 71
    :cond_0
    invoke-direct {p0, v1}, Ling/galgaev/quran/bookmarks/MakeBookmarkGroupsArray;->makeOneGroup_onTag(Ling/galgaev/quran/bookmarks/Tag;)Ling/galgaev/quran/objects/Stars_Group;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method
