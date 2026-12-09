.class Lcom/mta/tehreer/internal/util/LruCache$List;
.super Ljava/lang/Object;
.source "LruCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/internal/util/LruCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "List"
.end annotation


# instance fields
.field final header:Lcom/mta/tehreer/internal/util/LruCache$Node;


# direct methods
.method public constructor <init>()V
    .locals 2

    .line 43
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 41
    new-instance v0, Lcom/mta/tehreer/internal/util/LruCache$Node;

    const/4 v1, 0x0

    invoke-direct {v0, v1, v1, v1}, Lcom/mta/tehreer/internal/util/LruCache$Node;-><init>(Lcom/mta/tehreer/internal/util/LruCache$Segment;Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache$List;->header:Lcom/mta/tehreer/internal/util/LruCache$Node;

    .line 44
    iget-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache$List;->header:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iput-object v0, v0, Lcom/mta/tehreer/internal/util/LruCache$Node;->next:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iput-object v0, v0, Lcom/mta/tehreer/internal/util/LruCache$Node;->previous:Lcom/mta/tehreer/internal/util/LruCache$Node;

    return-void
.end method


# virtual methods
.method public addFirst(Lcom/mta/tehreer/internal/util/LruCache$Node;)V
    .locals 1

    .line 57
    iget-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache$List;->header:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iput-object v0, p1, Lcom/mta/tehreer/internal/util/LruCache$Node;->previous:Lcom/mta/tehreer/internal/util/LruCache$Node;

    .line 58
    iget-object v0, v0, Lcom/mta/tehreer/internal/util/LruCache$Node;->next:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iput-object v0, p1, Lcom/mta/tehreer/internal/util/LruCache$Node;->next:Lcom/mta/tehreer/internal/util/LruCache$Node;

    .line 59
    iget-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache$List;->header:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iget-object v0, v0, Lcom/mta/tehreer/internal/util/LruCache$Node;->next:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iput-object p1, v0, Lcom/mta/tehreer/internal/util/LruCache$Node;->previous:Lcom/mta/tehreer/internal/util/LruCache$Node;

    .line 60
    iget-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache$List;->header:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iput-object p1, v0, Lcom/mta/tehreer/internal/util/LruCache$Node;->next:Lcom/mta/tehreer/internal/util/LruCache$Node;

    return-void
.end method

.method public clear()V
    .locals 1

    .line 70
    iget-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache$List;->header:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iput-object v0, v0, Lcom/mta/tehreer/internal/util/LruCache$Node;->next:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iput-object v0, v0, Lcom/mta/tehreer/internal/util/LruCache$Node;->previous:Lcom/mta/tehreer/internal/util/LruCache$Node;

    return-void
.end method

.method public last()Lcom/mta/tehreer/internal/util/LruCache$Node;
    .locals 1

    .line 48
    iget-object v0, p0, Lcom/mta/tehreer/internal/util/LruCache$List;->header:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iget-object v0, v0, Lcom/mta/tehreer/internal/util/LruCache$Node;->previous:Lcom/mta/tehreer/internal/util/LruCache$Node;

    return-object v0
.end method

.method public makeFirst(Lcom/mta/tehreer/internal/util/LruCache$Node;)V
    .locals 0

    .line 52
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/util/LruCache$List;->remove(Lcom/mta/tehreer/internal/util/LruCache$Node;)V

    .line 53
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/util/LruCache$List;->addFirst(Lcom/mta/tehreer/internal/util/LruCache$Node;)V

    return-void
.end method

.method public remove(Lcom/mta/tehreer/internal/util/LruCache$Node;)V
    .locals 2

    .line 64
    iget-object v0, p1, Lcom/mta/tehreer/internal/util/LruCache$Node;->previous:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iget-object v1, p1, Lcom/mta/tehreer/internal/util/LruCache$Node;->next:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iput-object v1, v0, Lcom/mta/tehreer/internal/util/LruCache$Node;->next:Lcom/mta/tehreer/internal/util/LruCache$Node;

    .line 65
    iget-object v0, p1, Lcom/mta/tehreer/internal/util/LruCache$Node;->next:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iget-object v1, p1, Lcom/mta/tehreer/internal/util/LruCache$Node;->previous:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iput-object v1, v0, Lcom/mta/tehreer/internal/util/LruCache$Node;->previous:Lcom/mta/tehreer/internal/util/LruCache$Node;

    const/4 v0, 0x0

    .line 66
    iput-object v0, p1, Lcom/mta/tehreer/internal/util/LruCache$Node;->previous:Lcom/mta/tehreer/internal/util/LruCache$Node;

    iput-object v0, p1, Lcom/mta/tehreer/internal/util/LruCache$Node;->next:Lcom/mta/tehreer/internal/util/LruCache$Node;

    return-void
.end method
