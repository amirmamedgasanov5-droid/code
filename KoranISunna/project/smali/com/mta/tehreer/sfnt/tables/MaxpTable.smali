.class public final Lcom/mta/tehreer/sfnt/tables/MaxpTable;
.super Ljava/lang/Object;
.source "MaxpTable.java"


# static fields
.field private static final MAX_COMPONENT_DEPTH:I = 0x1e

.field private static final MAX_COMPONENT_ELEMENTS:I = 0x1c

.field private static final MAX_COMPOSITE_CONTOURS:I = 0xc

.field private static final MAX_COMPOSITE_POINTS:I = 0xa

.field private static final MAX_CONTOURS:I = 0x8

.field private static final MAX_FUNCTION_DEFS:I = 0x14

.field private static final MAX_INSTRUCTION_DEFS:I = 0x16

.field private static final MAX_POINTS:I = 0x6

.field private static final MAX_SIZE_OF_INSTRUCTIONS:I = 0x1a

.field private static final MAX_STACK_ELEMENTS:I = 0x18

.field private static final MAX_STORAGE:I = 0x12

.field private static final MAX_TWILIGHT_POINTS:I = 0x10

.field private static final MAX_ZONES:I = 0xe

.field private static final NUM_GLYPHS:I = 0x4

.field private static final VERSION:I


# instance fields
.field private final table:Lcom/mta/tehreer/internal/sfnt/SfntTable;


# direct methods
.method public constructor <init>(Lcom/mta/tehreer/graphics/Typeface;)V
    .locals 5

    .line 79
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    const/4 v0, 0x1

    .line 83
    invoke-static {p1, v0}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getTablePointer(Lcom/mta/tehreer/graphics/Typeface;I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 88
    new-instance v2, Lcom/mta/tehreer/internal/sfnt/StructTable;

    invoke-direct {v2, p1, v0, v1}, Lcom/mta/tehreer/internal/sfnt/StructTable;-><init>(Ljava/lang/Object;J)V

    iput-object v2, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    return-void

    .line 85
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "The typeface does not contain `maxp\' table"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 81
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Typeface is null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private constructor <init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;)V
    .locals 0

    .line 91
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 92
    iput-object p1, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    return-void
.end method

.method public static from(Lcom/mta/tehreer/graphics/Typeface;)Lcom/mta/tehreer/sfnt/tables/MaxpTable;
    .locals 5

    .line 60
    invoke-static {p0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    const/4 v0, 0x1

    .line 62
    invoke-static {p0, v0}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getTablePointer(Lcom/mta/tehreer/graphics/Typeface;I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 64
    new-instance v2, Lcom/mta/tehreer/sfnt/tables/MaxpTable;

    new-instance v3, Lcom/mta/tehreer/internal/sfnt/StructTable;

    invoke-direct {v3, p0, v0, v1}, Lcom/mta/tehreer/internal/sfnt/StructTable;-><init>(Ljava/lang/Object;J)V

    invoke-direct {v2, v3}, Lcom/mta/tehreer/sfnt/tables/MaxpTable;-><init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;)V

    return-object v2

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public maxComponentDepth()I
    .locals 2

    .line 152
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x1e

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public maxComponentElements()I
    .locals 2

    .line 148
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x1c

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public maxCompositeContours()I
    .locals 2

    .line 116
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xc

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public maxCompositePoints()I
    .locals 2

    .line 112
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xa

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public maxContours()I
    .locals 2

    .line 108
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x8

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public maxFunctionDefs()I
    .locals 2

    .line 132
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x14

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public maxInstructionDefs()I
    .locals 2

    .line 136
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x16

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public maxPoints()I
    .locals 2

    .line 104
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x6

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public maxSizeOfInstructions()I
    .locals 2

    .line 144
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x1a

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public maxStackElements()I
    .locals 2

    .line 140
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x18

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public maxStorage()I
    .locals 2

    .line 128
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x12

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public maxTwilightPoints()I
    .locals 2

    .line 124
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x10

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public maxZones()I
    .locals 2

    .line 120
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xe

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public numGlyphs()I
    .locals 2

    .line 100
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x4

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public version()I
    .locals 2

    .line 96
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/MaxpTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt32(I)I

    move-result v0

    return v0
.end method
