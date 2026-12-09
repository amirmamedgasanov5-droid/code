.class public Lcom/mta/tehreer/internal/util/LruCache$Segment;
.super Ljava/lang/Object;
.source "LruCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/internal/util/LruCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xc
    name = "Segment"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field protected final cache:Lcom/mta/tehreer/internal/util/LruCache;

.field private final map:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "TK;",
            "Lcom/mta/tehreer/internal/util/LruCache$Node<",
            "TK;TV;>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/mta/tehreer/internal/util/LruCache;)V
    .locals 1

    .line 78
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 76
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->map:Ljava/util/HashMap;

    if-eqz p1, :cond_0

    .line 83
    iput-object p1, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->cache:Lcom/mta/tehreer/internal/util/LruCache;

    return-void

    .line 80
    :cond_0
    new-instance p1, Ljava/lang/NullPointerException;

    invoke-direct {p1}, Ljava/lang/NullPointerException;-><init>()V

    throw p1
.end method


# virtual methods
.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)TV;"
        }
    .end annotation

    .line 91
    iget-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->cache:Lcom/mta/tehreer/internal/util/LruCache;

    monitor-enter v0

    .line 92
    :try_start_0
    iget-object v1, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->map:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mta/tehreer/internal/util/LruCache$Node;

    if-eqz p1, :cond_0

    .line 94
    iget-object v1, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->cache:Lcom/mta/tehreer/internal/util/LruCache;

    invoke-static {v1}, Lcom/mta/tehreer/internal/util/LruCache;->access$000(Lcom/mta/tehreer/internal/util/LruCache;)Lcom/mta/tehreer/internal/util/LruCache$List;

    move-result-object v1

    invoke-virtual {v1, p1}, Lcom/mta/tehreer/internal/util/LruCache$List;->makeFirst(Lcom/mta/tehreer/internal/util/LruCache$Node;)V

    .line 95
    iget-object p1, p1, Lcom/mta/tehreer/internal/util/LruCache$Node;->value:Ljava/lang/Object;

    monitor-exit v0

    return-object p1

    .line 97
    :cond_0
    monitor-exit v0

    const/4 p1, 0x0

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method public final put(Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)V"
        }
    .end annotation

    .line 103
    iget-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->cache:Lcom/mta/tehreer/internal/util/LruCache;

    monitor-enter v0

    .line 104
    :try_start_0
    new-instance v1, Lcom/mta/tehreer/internal/util/LruCache$Node;

    invoke-direct {v1, p0, p1, p2}, Lcom/mta/tehreer/internal/util/LruCache$Node;-><init>(Lcom/mta/tehreer/internal/util/LruCache$Segment;Ljava/lang/Object;Ljava/lang/Object;)V

    .line 105
    iget-object v2, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->map:Ljava/util/HashMap;

    invoke-virtual {v2, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mta/tehreer/internal/util/LruCache$Node;

    if-nez v2, :cond_0

    .line 110
    iget-object v2, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->cache:Lcom/mta/tehreer/internal/util/LruCache;

    invoke-static {v2}, Lcom/mta/tehreer/internal/util/LruCache;->access$100(Lcom/mta/tehreer/internal/util/LruCache;)I

    move-result v3

    invoke-virtual {p0, p1, p2}, Lcom/mta/tehreer/internal/util/LruCache$Segment;->sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    add-int/2addr v3, p1

    invoke-static {v2, v3}, Lcom/mta/tehreer/internal/util/LruCache;->access$102(Lcom/mta/tehreer/internal/util/LruCache;I)I

    .line 111
    iget-object p1, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->cache:Lcom/mta/tehreer/internal/util/LruCache;

    invoke-static {p1}, Lcom/mta/tehreer/internal/util/LruCache;->access$000(Lcom/mta/tehreer/internal/util/LruCache;)Lcom/mta/tehreer/internal/util/LruCache$List;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/mta/tehreer/internal/util/LruCache$List;->addFirst(Lcom/mta/tehreer/internal/util/LruCache$Node;)V

    .line 112
    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 114
    iget-object p1, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->cache:Lcom/mta/tehreer/internal/util/LruCache;

    invoke-static {p1}, Lcom/mta/tehreer/internal/util/LruCache;->access$200(Lcom/mta/tehreer/internal/util/LruCache;)I

    move-result p2

    invoke-virtual {p1, p2}, Lcom/mta/tehreer/internal/util/LruCache;->trimToSize(I)V

    return-void

    .line 107
    :cond_0
    :try_start_1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "An entry with same key has already been added"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :catchall_0
    move-exception p1

    .line 112
    monitor-exit v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    throw p1
.end method

.method public final remove(Ljava/lang/Object;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)V"
        }
    .end annotation

    .line 118
    iget-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->cache:Lcom/mta/tehreer/internal/util/LruCache;

    monitor-enter v0

    .line 119
    :try_start_0
    iget-object v1, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->map:Ljava/util/HashMap;

    invoke-virtual {v1, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/internal/util/LruCache$Node;

    if-eqz v1, :cond_0

    .line 121
    iget-object v2, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->cache:Lcom/mta/tehreer/internal/util/LruCache;

    invoke-static {v2}, Lcom/mta/tehreer/internal/util/LruCache;->access$100(Lcom/mta/tehreer/internal/util/LruCache;)I

    move-result v3

    iget-object v4, v1, Lcom/mta/tehreer/internal/util/LruCache$Node;->value:Ljava/lang/Object;

    invoke-virtual {p0, p1, v4}, Lcom/mta/tehreer/internal/util/LruCache$Segment;->sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    sub-int/2addr v3, p1

    invoke-static {v2, v3}, Lcom/mta/tehreer/internal/util/LruCache;->access$102(Lcom/mta/tehreer/internal/util/LruCache;I)I

    .line 122
    iget-object p1, p0, Lcom/mta/tehreer/internal/util/LruCache$Segment;->cache:Lcom/mta/tehreer/internal/util/LruCache;

    invoke-static {p1}, Lcom/mta/tehreer/internal/util/LruCache;->access$000(Lcom/mta/tehreer/internal/util/LruCache;)Lcom/mta/tehreer/internal/util/LruCache$List;

    move-result-object p1

    invoke-virtual {p1, v1}, Lcom/mta/tehreer/internal/util/LruCache$List;->remove(Lcom/mta/tehreer/internal/util/LruCache$Node;)V

    .line 124
    :cond_0
    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw p1
.end method

.method protected sizeOf(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)I"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method
