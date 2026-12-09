.class public Ling/galgaev/quran/bookmarks/BookmarkData;
.super Ljava/lang/Object;
.source "BookmarkData.java"


# instance fields
.field private final bookmarks:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/BookmarkObj;",
            ">;"
        }
    .end annotation
.end field

.field private final tags:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/Tag;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/Tag;",
            ">;",
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/BookmarkObj;",
            ">;)V"
        }
    .end annotation

    .line 9
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 10
    iput-object p1, p0, Ling/galgaev/quran/bookmarks/BookmarkData;->tags:Ljava/util/List;

    .line 11
    iput-object p2, p0, Ling/galgaev/quran/bookmarks/BookmarkData;->bookmarks:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public getBookmarks()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/BookmarkObj;",
            ">;"
        }
    .end annotation

    .line 19
    iget-object v0, p0, Ling/galgaev/quran/bookmarks/BookmarkData;->bookmarks:Ljava/util/List;

    return-object v0
.end method

.method public getTags()Ljava/util/List;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ling/galgaev/quran/bookmarks/Tag;",
            ">;"
        }
    .end annotation

    .line 15
    iget-object v0, p0, Ling/galgaev/quran/bookmarks/BookmarkData;->tags:Ljava/util/List;

    return-object v0
.end method
