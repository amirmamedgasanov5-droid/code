.class public Lcom/mta/tehreer/internal/sfnt/SubTable;
.super Lcom/mta/tehreer/internal/sfnt/AbstractSfntTable;
.source "SubTable.java"


# instance fields
.field private final globalOffset:I

.field private final table:Lcom/mta/tehreer/internal/sfnt/SfntTable;


# direct methods
.method public constructor <init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;I)V
    .locals 0

    .line 25
    invoke-direct {p0}, Lcom/mta/tehreer/internal/sfnt/AbstractSfntTable;-><init>()V

    .line 26
    iput-object p1, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    .line 27
    iput p2, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->globalOffset:I

    return-void
.end method


# virtual methods
.method public readBytes(II)[B
    .locals 2

    .line 32
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    iget v1, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->globalOffset:I

    add-int/2addr v1, p1

    invoke-interface {v0, v1, p2}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readBytes(II)[B

    move-result-object p1

    return-object p1
.end method

.method public readInt16(I)S
    .locals 2

    .line 37
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    iget v1, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->globalOffset:I

    add-int/2addr v1, p1

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result p1

    return p1
.end method

.method public readInt32(I)I
    .locals 2

    .line 42
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    iget v1, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->globalOffset:I

    add-int/2addr v1, p1

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt32(I)I

    move-result p1

    return p1
.end method

.method public readInt64(I)J
    .locals 2

    .line 57
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    iget v1, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->globalOffset:I

    add-int/2addr v1, p1

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt64(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public readUInt16(I)I
    .locals 2

    .line 47
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    iget v1, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->globalOffset:I

    add-int/2addr v1, p1

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result p1

    return p1
.end method

.method public readUInt32(I)J
    .locals 2

    .line 52
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    iget v1, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->globalOffset:I

    add-int/2addr v1, p1

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public subTable(I)Lcom/mta/tehreer/internal/sfnt/SfntTable;
    .locals 3

    .line 62
    new-instance v0, Lcom/mta/tehreer/internal/sfnt/SubTable;

    iget-object v1, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    iget v2, p0, Lcom/mta/tehreer/internal/sfnt/SubTable;->globalOffset:I

    add-int/2addr v2, p1

    invoke-direct {v0, v1, v2}, Lcom/mta/tehreer/internal/sfnt/SubTable;-><init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;I)V

    return-object v0
.end method
