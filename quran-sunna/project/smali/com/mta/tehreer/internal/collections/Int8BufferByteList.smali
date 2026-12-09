.class public Lcom/mta/tehreer/internal/collections/Int8BufferByteList;
.super Lcom/mta/tehreer/collections/ByteList;
.source "Int8BufferByteList.java"


# instance fields
.field private final owner:Ljava/lang/Object;

.field private final pointer:J

.field private final size:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;JI)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/mta/tehreer/collections/ByteList;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;->owner:Ljava/lang/Object;

    .line 37
    iput-wide p2, p0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;->pointer:J

    .line 38
    iput p4, p0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;->size:I

    return-void
.end method


# virtual methods
.method public copyTo([BI)V
    .locals 3

    .line 55
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 56
    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArrayBounds([BII)V

    .line 58
    iget-wide v0, p0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;->pointer:J

    iget v2, p0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;->size:I

    invoke-static {v0, v1, p1, p2, v2}, Lcom/mta/tehreer/internal/Raw;->copyInt8Buffer(J[BII)V

    return-void
.end method

.method public get(I)B
    .locals 4

    .line 48
    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;->size:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkElementIndex(II)V

    .line 50
    iget-wide v0, p0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;->pointer:J

    mul-int/lit8 p1, p1, 0x1

    int-to-long v2, p1

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/Raw;->getInt8Value(J)B

    move-result p1

    return p1
.end method

.method public size()I
    .locals 1

    .line 43
    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;->size:I

    return v0
.end method

.method public subList(II)Lcom/mta/tehreer/collections/ByteList;
    .locals 6

    .line 63
    iget v0, p0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkIndexRange(III)V

    .line 65
    new-instance v0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;

    iget-object v1, p0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;->owner:Ljava/lang/Object;

    iget-wide v2, p0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;->pointer:J

    mul-int/lit8 v4, p1, 0x1

    int-to-long v4, v4

    add-long/2addr v2, v4

    sub-int/2addr p2, p1

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;-><init>(Ljava/lang/Object;JI)V

    return-object v0
.end method
