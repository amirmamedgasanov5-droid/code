.class public final Lcom/mta/tehreer/sfnt/tables/HheaTable;
.super Ljava/lang/Object;
.source "HheaTable.java"


# static fields
.field private static final ADVANCE_WIDTH_MAX:I = 0xa

.field private static final ASCENDER:I = 0x4

.field private static final CARET_OFFSET:I = 0x16

.field private static final CARET_SLOPE_RISE:I = 0x12

.field private static final CARET_SLOPE_RUN:I = 0x14

.field private static final DESCENDER:I = 0x6

.field private static final LINE_GAP:I = 0x8

.field private static final METRIC_DATA_FORMAT:I = 0x20

.field private static final MIN_LEFT_SIDE_BEARING:I = 0xc

.field private static final MIN_RIGHT_SIDE_BEARING:I = 0xe

.field private static final NUMBER_OF_H_METRICS:I = 0x22

.field private static final VERSION:I = 0x0

.field private static final X_MAX_EXTENT:I = 0x10


# instance fields
.field private final table:Lcom/mta/tehreer/internal/sfnt/SfntTable;


# direct methods
.method public constructor <init>(Lcom/mta/tehreer/graphics/Typeface;)V
    .locals 5

    .line 77
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    const/4 v0, 0x3

    .line 81
    invoke-static {p1, v0}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getTablePointer(Lcom/mta/tehreer/graphics/Typeface;I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 86
    new-instance v2, Lcom/mta/tehreer/internal/sfnt/StructTable;

    invoke-direct {v2, p1, v0, v1}, Lcom/mta/tehreer/internal/sfnt/StructTable;-><init>(Ljava/lang/Object;J)V

    iput-object v2, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    return-void

    .line 83
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "The typeface does not contain `hhea\' table"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 79
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Typeface is null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private constructor <init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;)V
    .locals 0

    .line 89
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 90
    iput-object p1, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    return-void
.end method

.method public static from(Lcom/mta/tehreer/graphics/Typeface;)Lcom/mta/tehreer/sfnt/tables/HheaTable;
    .locals 5

    .line 58
    invoke-static {p0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    const/4 v0, 0x3

    .line 60
    invoke-static {p0, v0}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getTablePointer(Lcom/mta/tehreer/graphics/Typeface;I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 62
    new-instance v2, Lcom/mta/tehreer/sfnt/tables/HheaTable;

    new-instance v3, Lcom/mta/tehreer/internal/sfnt/StructTable;

    invoke-direct {v3, p0, v0, v1}, Lcom/mta/tehreer/internal/sfnt/StructTable;-><init>(Ljava/lang/Object;J)V

    invoke-direct {v2, v3}, Lcom/mta/tehreer/sfnt/tables/HheaTable;-><init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;)V

    return-object v2

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public advanceWidthMax()I
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xa

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public ascender()S
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x4

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public caretOffset()S
    .locals 2

    .line 134
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x16

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public caretSlopeRise()S
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x12

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public caretSlopeRun()S
    .locals 2

    .line 130
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x14

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public descender()S
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x6

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public lineGap()S
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x8

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public metricDataFormat()S
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x20

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public minLeftSideBearing()S
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xc

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public minRightSideBearing()S
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xe

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public numberOfHMetrics()I
    .locals 2

    .line 142
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x22

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public version()I
    .locals 2

    .line 94
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt32(I)I

    move-result v0

    return v0
.end method

.method public xMaxExtent()S
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HheaTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x10

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method
