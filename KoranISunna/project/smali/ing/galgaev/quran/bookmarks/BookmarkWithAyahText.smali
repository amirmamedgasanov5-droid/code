.class public Ling/galgaev/quran/bookmarks/BookmarkWithAyahText;
.super Ling/galgaev/quran/bookmarks/BookmarkObj;
.source "BookmarkWithAyahText.java"


# instance fields
.field public final ayahText:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ling/galgaev/quran/bookmarks/BookmarkObj;Ljava/lang/String;)V
    .locals 9

    .line 7
    iget v1, p1, Ling/galgaev/quran/bookmarks/BookmarkObj;->id:I

    iget-object v2, p1, Ling/galgaev/quran/bookmarks/BookmarkObj;->sura:Ljava/lang/Integer;

    iget-object v3, p1, Ling/galgaev/quran/bookmarks/BookmarkObj;->ayah:Ljava/lang/Integer;

    iget-object v4, p1, Ling/galgaev/quran/bookmarks/BookmarkObj;->note:Ljava/lang/String;

    iget-object v5, p1, Ling/galgaev/quran/bookmarks/BookmarkObj;->comment:Ljava/lang/String;

    iget-wide v6, p1, Ling/galgaev/quran/bookmarks/BookmarkObj;->timestamp:J

    iget-object v8, p1, Ling/galgaev/quran/bookmarks/BookmarkObj;->tags:Ljava/util/List;

    move-object v0, p0

    invoke-direct/range {v0 .. v8}, Ling/galgaev/quran/bookmarks/BookmarkObj;-><init>(ILjava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;Ljava/lang/String;JLjava/util/List;)V

    .line 9
    iput-object p2, p0, Ling/galgaev/quran/bookmarks/BookmarkWithAyahText;->ayahText:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public getAyahText()Ljava/lang/String;
    .locals 1

    .line 14
    iget-object v0, p0, Ling/galgaev/quran/bookmarks/BookmarkWithAyahText;->ayahText:Ljava/lang/String;

    return-object v0
.end method
