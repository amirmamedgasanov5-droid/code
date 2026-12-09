.class public Lcom/mta/tehreer/internal/sfnt/DataTable;
.super Lcom/mta/tehreer/internal/sfnt/AbstractSfntTable;
.source "DataTable.java"


# instance fields
.field private final data:[B


# direct methods
.method public constructor <init>([B)V
    .locals 0

    .line 24
    invoke-direct {p0}, Lcom/mta/tehreer/internal/sfnt/AbstractSfntTable;-><init>()V

    .line 25
    iput-object p1, p0, Lcom/mta/tehreer/internal/sfnt/DataTable;->data:[B

    return-void
.end method


# virtual methods
.method public readBytes(II)[B
    .locals 3

    .line 30
    new-array v0, p2, [B

    .line 31
    iget-object v1, p0, Lcom/mta/tehreer/internal/sfnt/DataTable;->data:[B

    const/4 v2, 0x0

    invoke-static {v1, p1, v0, v2, p2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-object v0
.end method

.method public readInt16(I)S
    .locals 2

    .line 38
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/DataTable;->data:[B

    add-int/lit8 v1, p1, 0x0

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x0

    or-int/2addr p1, v1

    int-to-short p1, p1

    return p1
.end method

.method public readInt32(I)I
    .locals 3

    .line 50
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/DataTable;->data:[B

    add-int/lit8 v1, p1, 0x0

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    add-int/lit8 v2, p1, 0x2

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    add-int/lit8 p1, p1, 0x3

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x0

    or-int/2addr p1, v1

    return p1
.end method

.method public readInt64(I)J
    .locals 4

    add-int/lit8 v0, p1, 0x0

    .line 66
    invoke-virtual {p0, v0}, Lcom/mta/tehreer/internal/sfnt/DataTable;->readUInt32(I)J

    move-result-wide v0

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    add-int/lit8 p1, p1, 0x4

    .line 67
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/sfnt/DataTable;->readUInt32(I)J

    move-result-wide v2

    const/4 p1, 0x0

    shl-long/2addr v2, p1

    or-long/2addr v0, v2

    return-wide v0
.end method

.method public readUInt16(I)I
    .locals 2

    .line 44
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/DataTable;->data:[B

    add-int/lit8 v1, p1, 0x0

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x8

    add-int/lit8 p1, p1, 0x1

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x0

    or-int/2addr p1, v1

    const v0, 0xffff

    and-int/2addr p1, v0

    return p1
.end method

.method public readUInt32(I)J
    .locals 4

    .line 58
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/DataTable;->data:[B

    add-int/lit8 v1, p1, 0x0

    aget-byte v1, v0, v1

    and-int/lit16 v1, v1, 0xff

    shl-int/lit8 v1, v1, 0x18

    add-int/lit8 v2, p1, 0x1

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x10

    or-int/2addr v1, v2

    add-int/lit8 v2, p1, 0x2

    aget-byte v2, v0, v2

    and-int/lit16 v2, v2, 0xff

    shl-int/lit8 v2, v2, 0x8

    or-int/2addr v1, v2

    add-int/lit8 p1, p1, 0x3

    aget-byte p1, v0, p1

    and-int/lit16 p1, p1, 0xff

    shl-int/lit8 p1, p1, 0x0

    or-int/2addr p1, v1

    int-to-long v0, p1

    const-wide v2, 0xffffffffL

    and-long/2addr v0, v2

    return-wide v0
.end method
