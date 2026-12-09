.class public Lcom/mta/tehreer/internal/collections/JByteArrayList;
.super Lcom/mta/tehreer/collections/ByteList;
.source "JByteArrayList.java"


# instance fields
.field private final array:[B

.field private final offset:I

.field private final size:I


# direct methods
.method public constructor <init>([BII)V
    .locals 0

    .line 31
    invoke-direct {p0}, Lcom/mta/tehreer/collections/ByteList;-><init>()V

    .line 32
    iput-object p1, p0, Lcom/mta/tehreer/internal/collections/JByteArrayList;->array:[B

    .line 33
    iput p2, p0, Lcom/mta/tehreer/internal/collections/JByteArrayList;->offset:I

    .line 34
    iput p3, p0, Lcom/mta/tehreer/internal/collections/JByteArrayList;->size:I

    return-void
.end method


# virtual methods
.method public copyTo([BI)V
    .locals 3

    .line 51
    iget-object v0, p0, Lcom/mta/tehreer/internal/collections/JByteArrayList;->array:[B

    iget v1, p0, Lcom/mta/tehreer/internal/collections/JByteArrayList;->offset:I

    iget v2, p0, Lcom/mta/tehreer/internal/collections/JByteArrayList;->size:I

    invoke-static {v0, v1, p1, p2, v2}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    return-void
.end method

.method public get(I)B
    .locals 2

    .line 44
    iget v0, p0, Lcom/mta/tehreer/internal/collections/JByteArrayList;->size:I

    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkElementIndex(II)V

    .line 46
    iget-object v0, p0, Lcom/mta/tehreer/internal/collections/JByteArrayList;->array:[B

    iget v1, p0, Lcom/mta/tehreer/internal/collections/JByteArrayList;->offset:I

    add-int/2addr p1, v1

    aget-byte p1, v0, p1

    return p1
.end method

.method public size()I
    .locals 1

    .line 39
    iget v0, p0, Lcom/mta/tehreer/internal/collections/JByteArrayList;->size:I

    return v0
.end method

.method public subList(II)Lcom/mta/tehreer/collections/ByteList;
    .locals 3

    .line 56
    iget v0, p0, Lcom/mta/tehreer/internal/collections/JByteArrayList;->size:I

    invoke-static {p1, p2, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkIndexRange(III)V

    .line 58
    new-instance v0, Lcom/mta/tehreer/internal/collections/JByteArrayList;

    iget-object v1, p0, Lcom/mta/tehreer/internal/collections/JByteArrayList;->array:[B

    iget v2, p0, Lcom/mta/tehreer/internal/collections/JByteArrayList;->offset:I

    add-int/2addr v2, p1

    sub-int/2addr p2, p1

    invoke-direct {v0, v1, v2, p2}, Lcom/mta/tehreer/internal/collections/JByteArrayList;-><init>([BII)V

    return-object v0
.end method
