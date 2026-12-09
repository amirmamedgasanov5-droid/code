.class public Lcom/mta/tehreer/internal/sfnt/StructTable;
.super Lcom/mta/tehreer/internal/sfnt/AbstractSfntTable;
.source "StructTable.java"


# instance fields
.field protected final pointer:J

.field private final source:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Ljava/lang/Object;J)V
    .locals 0

    .line 35
    invoke-direct {p0}, Lcom/mta/tehreer/internal/sfnt/AbstractSfntTable;-><init>()V

    .line 36
    iput-object p1, p0, Lcom/mta/tehreer/internal/sfnt/StructTable;->source:Ljava/lang/Object;

    .line 37
    iput-wide p2, p0, Lcom/mta/tehreer/internal/sfnt/StructTable;->pointer:J

    return-void
.end method


# virtual methods
.method protected pointerOf(I)J
    .locals 4

    .line 41
    iget-wide v0, p0, Lcom/mta/tehreer/internal/sfnt/StructTable;->pointer:J

    int-to-long v2, p1

    add-long/2addr v0, v2

    return-wide v0
.end method

.method public readBytes(II)[B
    .locals 3

    .line 46
    new-array v0, p2, [B

    .line 47
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/sfnt/StructTable;->pointerOf(I)J

    move-result-wide v1

    const/4 p1, 0x0

    invoke-static {v1, v2, v0, p1, p2}, Lcom/mta/tehreer/internal/Raw;->copyInt8Buffer(J[BII)V

    return-object v0
.end method

.method public readInt16(I)S
    .locals 2

    .line 54
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/sfnt/StructTable;->pointerOf(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/Raw;->getInt16Value(J)S

    move-result p1

    return p1
.end method

.method public readInt32(I)I
    .locals 2

    .line 64
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/sfnt/StructTable;->pointerOf(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/Raw;->getInt32Value(J)I

    move-result p1

    return p1
.end method

.method public readInt64(I)J
    .locals 6

    .line 74
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/sfnt/StructTable;->pointerOf(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/Raw;->getInt32Value(J)I

    move-result v0

    int-to-long v0, v0

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    const/16 v4, 0x20

    shl-long/2addr v0, v4

    .line 75
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/sfnt/StructTable;->pointerOf(I)J

    move-result-wide v4

    invoke-static {v4, v5}, Lcom/mta/tehreer/internal/Raw;->getInt32Value(J)I

    move-result p1

    int-to-long v4, p1

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0
.end method

.method public readUInt16(I)I
    .locals 2

    .line 59
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/sfnt/StructTable;->pointerOf(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/Raw;->getInt16Value(J)S

    move-result p1

    const v0, 0xffff

    and-int/2addr p1, v0

    return p1
.end method

.method public readUInt32(I)J
    .locals 4

    .line 69
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/sfnt/StructTable;->pointerOf(I)J

    move-result-wide v0

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/Raw;->getInt32Value(J)I

    move-result p1

    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method
