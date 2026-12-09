.class public Lcom/mta/tehreer/internal/collections/JByteArrayIntList;
.super Lcom/mta/tehreer/collections/IntList;
.source "JByteArrayIntList.java"


# instance fields
.field private final array:[B

.field private final offset:I

.field private final size:I


# direct methods
.method public constructor <init>([BII)V
    .locals 0

    .line 32
    invoke-direct {p0}, Lcom/mta/tehreer/collections/IntList;-><init>()V

    .line 33
    iput-object p1, p0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;->array:[B

    .line 34
    iput p2, p0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;->offset:I

    .line 35
    iput p3, p0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;->size:I

    return-void
.end method


# virtual methods
.method public copyTo([II)V
    .locals 4

    .line 52
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 54
    :goto_0
    iget v1, p0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;->size:I

    if-ge v0, v1, :cond_0

    add-int v1, p2, v0

    .line 55
    iget-object v2, p0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;->array:[B

    iget v3, p0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;->offset:I

    add-int/2addr v3, v0

    aget-byte v2, v2, v3

    aput v2, p1, v1

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method public get(I)I
    .locals 2

    .line 45
    iget v0, p0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;->size:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkElementIndex(II)V

    .line 47
    iget-object v0, p0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;->array:[B

    iget v1, p0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;->offset:I

    add-int/2addr p1, v1

    aget-byte p1, v0, p1

    return p1
.end method

.method public size()I
    .locals 1

    .line 40
    iget v0, p0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;->size:I

    return v0
.end method

.method public subList(II)Lcom/mta/tehreer/collections/IntList;
    .locals 3

    .line 61
    iget v0, p0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkIndexRange(III)V

    .line 63
    new-instance v0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;

    iget-object v1, p0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;->array:[B

    iget v2, p0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;->offset:I

    add-int/2addr v2, p1

    sub-int/2addr p2, p1

    invoke-direct {v0, v1, v2, p2}, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;-><init>([BII)V

    return-object v0
.end method
