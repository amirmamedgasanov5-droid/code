.class public Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;
.super Lcom/mta/tehreer/collections/IntList;
.source "UIntPtrBufferIntList.java"


# static fields
.field private static final UNSIGNED_MASK:J = 0x7fffffffL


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
    iput-object p1, p0, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;->owner:Ljava/lang/Object;

    .line 39
    iput-wide p2, p0, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;->pointer:J

    .line 40
    iput p4, p0, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;->size:I

    return-void
.end method


# virtual methods
.method public copyTo([II)V
    .locals 3

    .line 57
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 58
    iget v0, p0, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArrayBounds([III)V

    .line 60
    iget-wide v0, p0, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;->pointer:J

    iget v2, p0, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;->size:I

    invoke-static {v0, v1, p1, p2, v2}, Lcom/mta/tehreer/internal/Raw;->copyUIntPtrBuffer(J[III)V

    return-void
.end method

.method public get(I)I
    .locals 4

    .line 50
    iget v0, p0, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;->size:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkElementIndex(II)V

    .line 52
    iget-wide v0, p0, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;->pointer:J

    sget v2, Lcom/mta/tehreer/internal/Raw;->POINTER_SIZE:I

    mul-int p1, p1, v2

    int-to-long v2, p1

    add-long/2addr v0, v2

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/Raw;->getIntPtrValue(J)J

    move-result-wide v0

    const-wide/32 v2, 0x7fffffff

    and-long/2addr v0, v2

    long-to-int p1, v0

    return p1
.end method

.method public size()I
    .locals 1

    .line 45
    iget v0, p0, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;->size:I

    return v0
.end method

.method public subList(II)Lcom/mta/tehreer/collections/IntList;
    .locals 6

    .line 65
    iget v0, p0, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkIndexRange(III)V

    .line 67
    new-instance v0, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;

    iget-object v1, p0, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;->owner:Ljava/lang/Object;

    iget-wide v2, p0, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;->pointer:J

    sget v4, Lcom/mta/tehreer/internal/Raw;->POINTER_SIZE:I

    mul-int v4, v4, p1

    int-to-long v4, v4

    add-long/2addr v2, v4

    sub-int/2addr p2, p1

    invoke-direct {v0, v1, v2, v3, p2}, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;-><init>(Ljava/lang/Object;JI)V

    return-object v0
.end method
