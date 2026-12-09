.class public Ling/galgaev/quran/bookmarks/BookmarkObj;
.super Ljava/lang/Object;
.source "BookmarkObj.java"


# instance fields
.field public final ayah:Ljava/lang/Integer;

.field public final comment:Ljava/lang/String;

.field public final id:I

.field public final note:Ljava/lang/String;

.field public final sura:Ljava/lang/Integer;

.field public final tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final timestamp:J


# direct methods
.method public constructor <init>(ILjava/lang/Integer;Ljava/lang/Integer;)V
    .locals 8

    .line 19
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    const-string v4, ""

    const-string v5, ""

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    invoke-direct/range {v0 .. v7}, Ling/galgaev/quran/bookmarks/BookmarkObj;-><init>(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;J)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;J)V
    .locals 9

    .line 23
    invoke-static {}, Ljava/util/Collections;->emptyList()Ljava/util/List;

    move-result-object v8

    move-object v0, p0

    move v1, p1

    move-object v2, p2

    move-object v3, p3

    move-object v4, p4

    move-object v5, p5

    move-wide v6, p6

    invoke-direct/range {v0 .. v8}, Ling/galgaev/quran/bookmarks/BookmarkObj;-><init>(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;JLjava/util/List;)V

    return-void
.end method

.method public constructor <init>(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;JLjava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/Integer;",
            "Ljava/lang/Integer;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            "J",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)V"
        }
    .end annotation

    .line 26
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 27
    iput p1, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->id:I

    .line 28
    iput-object p2, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->sura:Ljava/lang/Integer;

    .line 29
    iput-object p3, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->ayah:Ljava/lang/Integer;

    .line 30
    iput-object p4, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->note:Ljava/lang/String;

    .line 31
    iput-object p5, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->comment:Ljava/lang/String;

    .line 32
    iput-wide p6, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->timestamp:J

    .line 33
    invoke-static {p8}, Ljava/util/Collections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->tags:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getAyahText()Ljava/lang/String;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public isPageBookmark()Z
    .locals 1

    .line 37
    iget-object v0, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->sura:Ljava/lang/Integer;

    if-nez v0, :cond_0

    iget-object v0, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->ayah:Ljava/lang/Integer;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public withAyahText(Ljava/lang/String;)Ling/galgaev/quran/bookmarks/BookmarkObj;
    .locals 1

    .line 49
    new-instance v0, Ling/galgaev/quran/bookmarks/BookmarkWithAyahText;

    invoke-direct {v0, p0, p1}, Ling/galgaev/quran/bookmarks/BookmarkWithAyahText;-><init>(Ling/galgaev/quran/bookmarks/BookmarkObj;Ljava/lang/String;)V

    return-object v0
.end method

.method public withTags(Ljava/util/List;)Ling/galgaev/quran/bookmarks/BookmarkObj;
    .locals 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/Long;",
            ">;)",
            "Ling/galgaev/quran/bookmarks/BookmarkObj;"
        }
    .end annotation

    .line 41
    new-instance v9, Ling/galgaev/quran/bookmarks/BookmarkObj;

    iget v1, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->id:I

    iget-object v2, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->sura:Ljava/lang/Integer;

    iget-object v3, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->ayah:Ljava/lang/Integer;

    iget-object v4, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->note:Ljava/lang/String;

    iget-object v5, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->comment:Ljava/lang/String;

    iget-wide v6, p0, Ling/galgaev/quran/bookmarks/BookmarkObj;->timestamp:J

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    move-object v0, v9

    invoke-direct/range {v0 .. v8}, Ling/galgaev/quran/bookmarks/BookmarkObj;-><init>(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;JLjava/util/List;)V

    return-object v9
.end method
