.class public abstract Lcom/mta/tehreer/internal/util/LruCache;
.super Ljava/lang/Object;
.source "LruCache.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/internal/util/LruCache$Segment;,
        Lcom/mta/tehreer/internal/util/LruCache$List;,
        Lcom/mta/tehreer/internal/util/LruCache$Node;
    }
.end annotation


# instance fields
.field private capacity:I

.field private final list:Lcom/mta/tehreer/internal/util/LruCache$List;

.field private size:I


# direct methods
.method public constructor <init>(I)V
    .locals 3

    .line 132
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-lez p1, :cond_0

    .line 137
    new-instance v0, Lcom/mta/tehreer/internal/util/LruCache$List;

    invoke-direct {v0}, Lcom/mta/tehreer/internal/util/LruCache$List;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache;->list:Lcom/mta/tehreer/internal/util/LruCache$List;

    .line 138
    iput p1, p0, Lcom/mta/tehreer/internal/util/LruCache;->capacity:I

    const/4 p1, 0x0

    .line 139
    iput p1, p0, Lcom/mta/tehreer/internal/util/LruCache;->size:I

    return-void

    .line 134
    :cond_0
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Invalid Capacity: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method static synthetic access$000(Lcom/mta/tehreer/internal/util/LruCache;)Lcom/mta/tehreer/internal/util/LruCache$List;
    .locals 0

    .line 25
    iget-object p0, p0, Lcom/mta/tehreer/internal/util/LruCache;->list:Lcom/mta/tehreer/internal/util/LruCache$List;

    return-object p0
.end method

.method static synthetic access$100(Lcom/mta/tehreer/internal/util/LruCache;)I
    .locals 0

    .line 25
    iget p0, p0, Lcom/mta/tehreer/internal/util/LruCache;->size:I

    return p0
.end method

.method static synthetic access$102(Lcom/mta/tehreer/internal/util/LruCache;I)I
    .locals 0

    .line 25
    iput p1, p0, Lcom/mta/tehreer/internal/util/LruCache;->size:I

    return p1
.end method

.method static synthetic access$200(Lcom/mta/tehreer/internal/util/LruCache;)I
    .locals 0

    .line 25
    iget p0, p0, Lcom/mta/tehreer/internal/util/LruCache;->capacity:I

    return p0
.end method


# virtual methods
.method public final declared-synchronized capacity()I
    .locals 1

    monitor-enter p0

    .line 143
    :try_start_0
    iget v0, p0, Lcom/mta/tehreer/internal/util/LruCache;->capacity:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public declared-synchronized clear()V
    .locals 1

    monitor-enter p0

    .line 151
    :try_start_0
    iget-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache;->list:Lcom/mta/tehreer/internal/util/LruCache$List;

    invoke-virtual {v0}, Lcom/mta/tehreer/internal/util/LruCache$List;->clear()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 152
    monitor-exit p0

    return-void

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized size()I
    .locals 1

    monitor-enter p0

    .line 147
    :try_start_0
    iget v0, p0, Lcom/mta/tehreer/internal/util/LruCache;->size:I
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit p0

    return v0

    :catchall_0
    move-exception v0

    monitor-exit p0

    throw v0
.end method

.method public trimToSize(I)V
    .locals 2

    .line 156
    :goto_0
    monitor-enter p0

    .line 157
    :try_start_0
    iget v0, p0, Lcom/mta/tehreer/internal/util/LruCache;->size:I

    if-gt v0, p1, :cond_0

    .line 158
    monitor-exit p0

    goto :goto_1

    .line 161
    :cond_0
    iget-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache;->list:Lcom/mta/tehreer/internal/util/LruCache$List;

    invoke-virtual {v0}, Lcom/mta/tehreer/internal/util/LruCache$List;->last()Lcom/mta/tehreer/internal/util/LruCache$Node;

    move-result-object v0

    .line 162
    iget-object v1, p0, Lcom/mta/tehreer/internal/util/LruCache;->list:Lcom/mta/tehreer/internal/util/LruCache$List;

    iget-object v1, v1, Lcom/mta/tehreer/internal/util/LruCache$List;->header:Lcom/mta/tehreer/internal/util/LruCache$Node;

    if-ne v0, v1, :cond_1

    .line 163
    monitor-exit p0

    :goto_1
    return-void

    .line 166
    :cond_1
    iget-object v1, v0, Lcom/mta/tehreer/internal/util/LruCache$Node;->segment:Lcom/mta/tehreer/internal/util/LruCache$Segment;

    .line 167
    iget-object v0, v0, Lcom/mta/tehreer/internal/util/LruCache$Node;->key:Ljava/lang/Object;

    .line 168
    invoke-virtual {v1, v0}, Lcom/mta/tehreer/internal/util/LruCache$Segment;->remove(Ljava/lang/Object;)V

    .line 169
    monitor-exit p0

    goto :goto_0

    :catchall_0
    move-exception p1

    monitor-exit p0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_3

    :goto_2
    throw p1

    :goto_3
    goto :goto_2
.end method
