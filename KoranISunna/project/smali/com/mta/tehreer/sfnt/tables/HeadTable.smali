.class public final Lcom/mta/tehreer/sfnt/tables/HeadTable;
.super Ljava/lang/Object;
.source "HeadTable.java"


# static fields
.field private static final CHECK_SUM_ADJUSTMENT:I = 0x8

.field private static final CREATED:I = 0x14

.field private static final FLAGS:I = 0x10

.field private static final FONT_DIRECTION_HINT:I = 0x30

.field private static final FONT_REVISION:I = 0x4

.field private static final GLYPH_DATA_FORMAT:I = 0x34

.field private static final INDEX_TO_LOC_FORMAT:I = 0x32

.field private static final LOWEST_REC_PPEM:I = 0x2e

.field private static final MAC_STYLE:I = 0x2c

.field private static final MAGIC_NUMBER:I = 0xc

.field private static final MODIFIED:I = 0x1c

.field private static final UNITS_PER_EM:I = 0x12

.field private static final VERSION:I = 0x0

.field private static final X_MAX:I = 0x28

.field private static final X_MIN:I = 0x24

.field private static final Y_MAX:I = 0x2a

.field private static final Y_MIN:I = 0x26


# instance fields
.field private final table:Lcom/mta/tehreer/internal/sfnt/SfntTable;


# direct methods
.method public constructor <init>(Lcom/mta/tehreer/graphics/Typeface;)V
    .locals 5

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    const/4 v0, 0x0

    .line 85
    invoke-static {p1, v0}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getTablePointer(Lcom/mta/tehreer/graphics/Typeface;I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 90
    new-instance v2, Lcom/mta/tehreer/internal/sfnt/StructTable;

    invoke-direct {v2, p1, v0, v1}, Lcom/mta/tehreer/internal/sfnt/StructTable;-><init>(Ljava/lang/Object;J)V

    iput-object v2, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    return-void

    .line 87
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "The typeface does not contain `head\' table"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 83
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Typeface is null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private constructor <init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;)V
    .locals 0

    .line 93
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 94
    iput-object p1, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    return-void
.end method

.method public static from(Lcom/mta/tehreer/graphics/Typeface;)Lcom/mta/tehreer/sfnt/tables/HeadTable;
    .locals 5

    .line 62
    invoke-static {p0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    const/4 v0, 0x0

    .line 64
    invoke-static {p0, v0}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getTablePointer(Lcom/mta/tehreer/graphics/Typeface;I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 66
    new-instance v2, Lcom/mta/tehreer/sfnt/tables/HeadTable;

    new-instance v3, Lcom/mta/tehreer/internal/sfnt/StructTable;

    invoke-direct {v3, p0, v0, v1}, Lcom/mta/tehreer/internal/sfnt/StructTable;-><init>(Ljava/lang/Object;J)V

    invoke-direct {v2, v3}, Lcom/mta/tehreer/sfnt/tables/HeadTable;-><init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;)V

    return-object v2

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public checkSumAdjustment()J
    .locals 2

    .line 106
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x8

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public created()J
    .locals 2

    .line 122
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x14

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt64(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public flags()I
    .locals 2

    .line 114
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x10

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public fontDirectionHint()S
    .locals 2

    .line 154
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x30

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public fontRevision()I
    .locals 2

    .line 102
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x4

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt32(I)I

    move-result v0

    return v0
.end method

.method public glyphDataFormat()S
    .locals 2

    .line 162
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x34

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public indexToLocFormat()S
    .locals 2

    .line 158
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x32

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public lowestRecPPEM()I
    .locals 2

    .line 150
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x2e

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public macStyle()I
    .locals 2

    .line 146
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x2c

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public magicNumber()J
    .locals 2

    .line 110
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xc

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public modified()J
    .locals 2

    .line 126
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x1c

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt64(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public unitsPerEm()I
    .locals 2

    .line 118
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x12

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public version()I
    .locals 2

    .line 98
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt32(I)I

    move-result v0

    return v0
.end method

.method public xMax()S
    .locals 2

    .line 138
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x28

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public xMin()S
    .locals 2

    .line 130
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x24

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public yMax()S
    .locals 2

    .line 142
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x2a

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public yMin()S
    .locals 2

    .line 134
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/HeadTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x26

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method
