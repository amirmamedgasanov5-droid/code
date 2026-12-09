.class public final Lcom/mta/tehreer/sfnt/tables/PostTable;
.super Ljava/lang/Object;
.source "PostTable.java"


# static fields
.field private static final IS_FIXED_PITCH:I = 0xc

.field private static final ITALIC_ANGLE:I = 0x4

.field private static final MAX_MEM_TYPE_1:I = 0x1c

.field private static final MAX_MEM_TYPE_42:I = 0x14

.field private static final MIN_MEM_TYPE_1:I = 0x18

.field private static final MIN_MEM_TYPE_42:I = 0x10

.field private static final UNDERLINE_POSITION:I = 0x8

.field private static final UNDERLINE_THICKNESS:I = 0xa

.field private static final VERSION:I


# instance fields
.field private final table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

.field private final typeface:Lcom/mta/tehreer/graphics/Typeface;


# direct methods
.method public constructor <init>(Lcom/mta/tehreer/graphics/Typeface;)V
    .locals 5

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    const/4 v0, 0x5

    .line 78
    invoke-static {p1, v0}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getTablePointer(Lcom/mta/tehreer/graphics/Typeface;I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 83
    iput-object p1, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    .line 84
    new-instance v2, Lcom/mta/tehreer/internal/sfnt/StructTable;

    invoke-direct {v2, p1, v0, v1}, Lcom/mta/tehreer/internal/sfnt/StructTable;-><init>(Ljava/lang/Object;J)V

    iput-object v2, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    return-void

    .line 80
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "The typeface does not contain `post\' table"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 76
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Typeface is null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private constructor <init>(Lcom/mta/tehreer/graphics/Typeface;Lcom/mta/tehreer/internal/sfnt/SfntTable;)V
    .locals 0

    .line 87
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 88
    iput-object p1, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    .line 89
    iput-object p2, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    return-void
.end method

.method public static from(Lcom/mta/tehreer/graphics/Typeface;)Lcom/mta/tehreer/sfnt/tables/PostTable;
    .locals 5

    .line 55
    invoke-static {p0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    const/4 v0, 0x5

    .line 57
    invoke-static {p0, v0}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getTablePointer(Lcom/mta/tehreer/graphics/Typeface;I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 59
    new-instance v2, Lcom/mta/tehreer/sfnt/tables/PostTable;

    new-instance v3, Lcom/mta/tehreer/internal/sfnt/StructTable;

    invoke-direct {v3, p0, v0, v1}, Lcom/mta/tehreer/internal/sfnt/StructTable;-><init>(Ljava/lang/Object;J)V

    invoke-direct {v2, p0, v3}, Lcom/mta/tehreer/sfnt/tables/PostTable;-><init>(Lcom/mta/tehreer/graphics/Typeface;Lcom/mta/tehreer/internal/sfnt/SfntTable;)V

    return-object v2

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public glyphNameAt(I)Ljava/lang/String;
    .locals 3

    if-ltz p1, :cond_0

    .line 133
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/tables/PostTable;->numberOfGlyphs()I

    move-result v0

    if-ge p1, v0, :cond_0

    .line 137
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    invoke-static {v0, p1}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getGlyphName(Lcom/mta/tehreer/graphics/Typeface;I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 134
    :cond_0
    new-instance v0, Ljava/lang/IndexOutOfBoundsException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Index: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IndexOutOfBoundsException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public isFixedPitch()J
    .locals 2

    .line 109
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xc

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public italicAngle()I
    .locals 2

    .line 97
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x4

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt32(I)I

    move-result v0

    return v0
.end method

.method public maxMemType1()J
    .locals 2

    .line 125
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x1c

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public maxMemType42()J
    .locals 2

    .line 117
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x14

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public minMemType1()J
    .locals 2

    .line 121
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x18

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public minMemType42()J
    .locals 2

    .line 113
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x10

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public numberOfGlyphs()I
    .locals 1

    .line 129
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    invoke-virtual {v0}, Lcom/mta/tehreer/graphics/Typeface;->getGlyphCount()I

    move-result v0

    return v0
.end method

.method public underlinePosition()S
    .locals 2

    .line 101
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x8

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public underlineThickness()S
    .locals 2

    .line 105
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xa

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public version()I
    .locals 2

    .line 93
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/PostTable;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt32(I)I

    move-result v0

    return v0
.end method
