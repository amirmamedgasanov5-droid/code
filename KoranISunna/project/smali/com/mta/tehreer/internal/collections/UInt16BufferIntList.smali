.class public Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;
.super Lcom/mta/tehreer/collections/IntList;
.source "UInt16BufferIntList.java"


# static fields
.field private static final UNSIGNED_MASK:I = 0xffff


# instance fields
.field private final owner:Ljava/lang/Object;

.field private final pointer:J

.field private final size:I


# direct methods
.method public constructor <init>(Ljava/lang/Object;JI)V
    .locals 0

    .line 37
    invoke-direct {p0}, Lcom/mta/tehreer/collections/IntList;-><init>()V

    .line 38
    iput-object p1, p0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;->owner:Ljava/lang/Object;

    .line 39
    iput-wide p2, p0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;->pointer:J

    .line 40
    iput p4, p0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;->size:I

    return-void
.end method


# virtual methods
.method public copyTo([II)V
    .locals 3

    .line 57
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 58
    iget v0, p0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArrayBounds([III)V

    .line 60
    iget-wide v0, p0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;->pointer:J

    iget v2, p0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;->size:I

    invoke-static {v0, v1, p1, p2, v2}, Lcom/mta/tehreer/internal/Raw;->copyUInt16Buffer(J[III)V

    return-void
.end method

.method public get(I)I
    .locals 4

    .line 50
    iget v0, p0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;->size:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkElementIndex(II)V

    .line 52
    iget-wide v0, p0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;->pointer:J

    mul-int/lit8 p1, p1, 0x2

    int-to-long v2, p1

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/Raw;->getInt16Value(J)S

    move-result p1

    const v0, 0xffff

    and-int/2addr p1, v0

    return p1
.end method

.method public size()I
    .locals 1

    .line 45
    iget v0, p0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;->size:I

    return v0
.end method

.method public subList(II)Lcom/mta/tehreer/collections/IntList;
    .locals 6

    .line 65
    iget v0, p0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkIndexRange(III)V

    .line 67
    new-instance v0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;

    iget-object v1, p0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;->owner:Ljava/lang/Object;

    iget-wide v2, p0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;->pointer:J

    mul-int/lit8 v4, p1, 0x2

    int-to-long v4, v4

    add-long/2addr v2, v4

    sub-int/2addr p2, p1

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;-><init>(Ljava/lang/Object;JI)V

    return-object v0
.end method
