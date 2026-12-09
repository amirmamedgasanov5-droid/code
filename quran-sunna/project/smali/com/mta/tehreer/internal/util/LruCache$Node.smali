.class Lcom/mta/tehreer/internal/util/LruCache$Node;
.super Ljava/lang/Object;
.source "LruCache.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/internal/util/LruCache;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "Node"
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
.field public final key:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TK;"
        }
    .end annotation
.end field

.field public next:Lcom/mta/tehreer/internal/util/LruCache$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mta/tehreer/internal/util/LruCache$Node<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field public previous:Lcom/mta/tehreer/internal/util/LruCache$Node;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mta/tehreer/internal/util/LruCache$Node<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field public final segment:Lcom/mta/tehreer/internal/util/LruCache$Segment;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/mta/tehreer/internal/util/LruCache$Segment<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field public value:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TV;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lcom/mta/tehreer/internal/util/LruCache$Segment;Ljava/lang/Object;Ljava/lang/Object;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/mta/tehreer/internal/util/LruCache$Segment<",
            "TK;TV;>;TK;TV;)V"
        }
    .end annotation

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 34
    iput-object p1, p0, Lcom/mta/tehreer/internal/util/LruCache$Node;->segment:Lcom/mta/tehreer/internal/util/LruCache$Segment;

    .line 35
    iput-object p2, p0, Lcom/mta/tehreer/internal/util/LruCache$Node;->key:Ljava/lang/Object;

    .line 36
    iput-object p3, p0, Lcom/mta/tehreer/internal/util/LruCache$Node;->value:Ljava/lang/Object;

    return-void
.end method
