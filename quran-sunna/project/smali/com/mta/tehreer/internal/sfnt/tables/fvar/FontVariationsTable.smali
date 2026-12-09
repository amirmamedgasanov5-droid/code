.class public final Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;
.super Ljava/lang/Object;
.source "FontVariationsTable.java"


# static fields
.field private static final AXES_ARRAY_OFFSET:I = 0x4

.field private static final AXIS_COUNT:I = 0x8

.field private static final AXIS_SIZE:I = 0xa

.field private static final INSTANCE_COUNT:I = 0xc

.field private static final INSTANCE_SIZE:I = 0xe

.field private static final MAJOR_VERSION:I = 0x0

.field private static final MINOR_VERSION:I = 0x2


# instance fields
.field private final data:Lcom/mta/tehreer/internal/sfnt/SfntTable;


# direct methods
.method constructor <init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;)V
    .locals 0

    .line 51
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 52
    iput-object p1, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    return-void
.end method

.method public static from(Lcom/mta/tehreer/graphics/Typeface;)Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;
    .locals 2

    .line 41
    invoke-static {p0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    const-string v0, "fvar"

    .line 43
    invoke-static {v0}, Lcom/mta/tehreer/sfnt/SfntTag;->make(Ljava/lang/String;)I

    move-result v0

    invoke-virtual {p0, v0}, Lcom/mta/tehreer/graphics/Typeface;->getTableData(I)[B

    move-result-object p0

    if-eqz p0, :cond_0

    .line 45
    new-instance v0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;

    new-instance v1, Lcom/mta/tehreer/internal/sfnt/DataTable;

    invoke-direct {v1, p0}, Lcom/mta/tehreer/internal/sfnt/DataTable;-><init>([B)V

    invoke-direct {v0, v1}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;-><init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;)V

    return-object v0

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public axesArrayOffset()I
    .locals 2

    .line 64
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x4

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public axisCount()I
    .locals 2

    .line 68
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x8

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public axisRecords()[Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;
    .locals 8

    .line 84
    invoke-virtual {p0}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->axesArrayOffset()I

    move-result v0

    .line 85
    invoke-virtual {p0}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->axisCount()I

    move-result v1

    .line 86
    invoke-virtual {p0}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->axisSize()I

    move-result v2

    .line 87
    new-array v3, v1, [Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;

    const/4 v4, 0x0

    :goto_0
    if-ge v4, v1, :cond_0

    .line 90
    new-instance v5, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;

    iget-object v6, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    mul-int v7, v4, v2

    add-int/2addr v7, v0

    invoke-interface {v6, v7}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->subTable(I)Lcom/mta/tehreer/internal/sfnt/SfntTable;

    move-result-object v6

    invoke-direct {v5, v6}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/VariationAxisRecord;-><init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;)V

    aput-object v5, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_0
    return-object v3
.end method

.method public axisSize()I
    .locals 2

    .line 72
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xa

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public instanceCount()I
    .locals 2

    .line 76
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xc

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public instanceRecords()[Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;
    .locals 9

    .line 97
    invoke-virtual {p0}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->axesArrayOffset()I

    move-result v0

    .line 98
    invoke-virtual {p0}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->axisCount()I

    move-result v1

    .line 99
    invoke-virtual {p0}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->axisSize()I

    move-result v2

    mul-int v2, v2, v1

    add-int/2addr v0, v2

    .line 101
    invoke-virtual {p0}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->instanceCount()I

    move-result v2

    .line 102
    invoke-virtual {p0}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->instanceSize()I

    move-result v3

    .line 103
    new-array v4, v2, [Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v2, :cond_0

    .line 106
    new-instance v6, Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;

    iget-object v7, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    mul-int v8, v5, v3

    add-int/2addr v8, v0

    invoke-interface {v7, v8}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->subTable(I)Lcom/mta/tehreer/internal/sfnt/SfntTable;

    move-result-object v7

    invoke-direct {v6, v7, v1, v3}, Lcom/mta/tehreer/internal/sfnt/tables/fvar/InstanceRecord;-><init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;II)V

    aput-object v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_0
    return-object v4
.end method

.method public instanceSize()I
    .locals 2

    .line 80
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xe

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public majorVersion()I
    .locals 2

    .line 56
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public minorVersion()I
    .locals 2

    .line 60
    iget-object v0, p0, Lcom/mta/tehreer/internal/sfnt/tables/fvar/FontVariationsTable;->data:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method
