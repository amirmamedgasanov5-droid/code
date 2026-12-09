.class public final Lcom/mta/tehreer/sfnt/tables/OS2Table;
.super Ljava/lang/Object;
.source "OS2Table.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/sfnt/tables/OS2Table$OS2StructTable;
    }
.end annotation


# static fields
.field private static final ACH_VEND_ID:I = 0x3a

.field private static final FS_SELECTION:I = 0x3e

.field private static final FS_TYPE:I = 0x8

.field private static final PANOSE:I = 0x20

.field private static final PANOSE_LENGTH:I = 0xa

.field private static final SX_HEIGHT:I = 0x56

.field private static final S_CAP_HEIGHT:I = 0x58

.field private static final S_FAMILY_CLASS:I = 0x1e

.field private static final S_TYPO_ASCENDER:I = 0x44

.field private static final S_TYPO_DESCENDER:I = 0x46

.field private static final S_TYPO_LINE_GAP:I = 0x48

.field private static final UL_CODE_PAGE_RANGE_1:I = 0x4e

.field private static final UL_CODE_PAGE_RANGE_2:I = 0x52

.field private static final UL_UNICODE_RANGE_1:I = 0x2a

.field private static final UL_UNICODE_RANGE_2:I = 0x2e

.field private static final UL_UNICODE_RANGE_3:I = 0x32

.field private static final UL_UNICODE_RANGE_4:I = 0x36

.field private static final US_BREAK_CHAR:I = 0x5c

.field private static final US_DEFAULT_CHAR:I = 0x5a

.field private static final US_FIRST_CHAR_INDEX:I = 0x40

.field private static final US_LAST_CHAR_INDEX:I = 0x42

.field private static final US_LOWER_OPTICAL_POINT_SIZE:I = 0x60

.field private static final US_MAX_CONTEXT:I = 0x5e

.field private static final US_UPPER_OPTICAL_POINT_SIZE:I = 0x62

.field private static final US_WEIGHT_CLASS:I = 0x4

.field private static final US_WIDTH_CLASS:I = 0x6

.field private static final US_WIN_ASCENT:I = 0x4a

.field private static final US_WIN_DESCENT:I = 0x4c

.field private static final VERSION:I = 0x0

.field private static final X_AVG_CHAR_WIDTH:I = 0x2

.field private static final Y_STRIKEOUT_POSITION:I = 0x1c

.field private static final Y_STRIKEOUT_SIZE:I = 0x1a

.field private static final Y_SUBSCRIPT_X_OFFSET:I = 0xe

.field private static final Y_SUBSCRIPT_X_SIZE:I = 0xa

.field private static final Y_SUBSCRIPT_Y_OFFSET:I = 0x10

.field private static final Y_SUBSCRIPT_Y_SIZE:I = 0xc

.field private static final Y_SUPERSCRIPT_X_OFFSET:I = 0x16

.field private static final Y_SUPERSCRIPT_X_SIZE:I = 0x12

.field private static final Y_SUPERSCRIPT_Y_OFFSET:I = 0x18

.field private static final Y_SUPERSCRIPT_Y_SIZE:I = 0x14


# instance fields
.field private final table:Lcom/mta/tehreer/internal/sfnt/SfntTable;


# direct methods
.method public constructor <init>(Lcom/mta/tehreer/graphics/Typeface;)V
    .locals 5

    .line 122
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    if-eqz p1, :cond_1

    const/4 v0, 0x2

    .line 126
    invoke-static {p1, v0}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getTablePointer(Lcom/mta/tehreer/graphics/Typeface;I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 131
    new-instance v2, Lcom/mta/tehreer/sfnt/tables/OS2Table$OS2StructTable;

    invoke-direct {v2, p1, v0, v1}, Lcom/mta/tehreer/sfnt/tables/OS2Table$OS2StructTable;-><init>(Ljava/lang/Object;J)V

    iput-object v2, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    return-void

    .line 128
    :cond_0
    new-instance p1, Ljava/lang/RuntimeException;

    const-string v0, "The typeface does not contain `OS/2\' table"

    invoke-direct {p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;)V

    throw p1

    .line 124
    :cond_1
    new-instance p1, Ljava/lang/NullPointerException;

    const-string v0, "Typeface is null"

    invoke-direct {p1, v0}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private constructor <init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;)V
    .locals 0

    .line 134
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 135
    iput-object p1, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    return-void
.end method

.method public static from(Lcom/mta/tehreer/graphics/Typeface;)Lcom/mta/tehreer/sfnt/tables/OS2Table;
    .locals 5

    .line 103
    invoke-static {p0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    const/4 v0, 0x2

    .line 105
    invoke-static {p0, v0}, Lcom/mta/tehreer/sfnt/tables/SfntTables;->getTablePointer(Lcom/mta/tehreer/graphics/Typeface;I)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 107
    new-instance v2, Lcom/mta/tehreer/sfnt/tables/OS2Table;

    new-instance v3, Lcom/mta/tehreer/sfnt/tables/OS2Table$OS2StructTable;

    invoke-direct {v3, p0, v0, v1}, Lcom/mta/tehreer/sfnt/tables/OS2Table$OS2StructTable;-><init>(Ljava/lang/Object;J)V

    invoke-direct {v2, v3}, Lcom/mta/tehreer/sfnt/tables/OS2Table;-><init>(Lcom/mta/tehreer/internal/sfnt/SfntTable;)V

    return-object v2

    :cond_0
    const/4 p0, 0x0

    return-object p0
.end method


# virtual methods
.method public achVendID()I
    .locals 2

    .line 223
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x3a

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt32(I)I

    move-result v0

    return v0
.end method

.method public fsSelection()I
    .locals 2

    .line 227
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x3e

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public fsType()I
    .locals 2

    .line 155
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x8

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public panose()[B
    .locals 3

    .line 203
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x20

    const/16 v2, 0xa

    invoke-interface {v0, v1, v2}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readBytes(II)[B

    move-result-object v0

    return-object v0
.end method

.method public sCapHeight()S
    .locals 2

    .line 271
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x58

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public sFamilyClass()S
    .locals 2

    .line 199
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x1e

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public sTypoAscender()S
    .locals 2

    .line 239
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x44

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public sTypoDescender()S
    .locals 2

    .line 243
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x46

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public sTypoLineGap()S
    .locals 2

    .line 247
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x48

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public sxHeight()S
    .locals 2

    .line 267
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x56

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public ulCodePageRange1()J
    .locals 2

    .line 259
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x4e

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public ulCodePageRange2()J
    .locals 2

    .line 263
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x52

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public ulUnicodeRange1()J
    .locals 2

    .line 207
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x2a

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public ulUnicodeRange2()J
    .locals 2

    .line 211
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x2e

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public ulUnicodeRange3()J
    .locals 2

    .line 215
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x32

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public ulUnicodeRange4()J
    .locals 2

    .line 219
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x36

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt32(I)J

    move-result-wide v0

    return-wide v0
.end method

.method public usBreakChar()I
    .locals 2

    .line 279
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x5c

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public usDefaultChar()I
    .locals 2

    .line 275
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x5a

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public usFirstCharIndex()I
    .locals 2

    .line 231
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x40

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public usLastCharIndex()I
    .locals 2

    .line 235
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x42

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public usLowerOpticalPointSize()I
    .locals 2

    .line 287
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x60

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public usMaxContext()I
    .locals 2

    .line 283
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x5e

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public usUpperOpticalPointSize()I
    .locals 2

    .line 291
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x62

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public usWeightClass()I
    .locals 2

    .line 147
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x4

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public usWidthClass()I
    .locals 2

    .line 151
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x6

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public usWinAscent()I
    .locals 2

    .line 251
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x4a

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public usWinDescent()I
    .locals 2

    .line 255
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x4c

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public version()I
    .locals 2

    .line 139
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readUInt16(I)I

    move-result v0

    return v0
.end method

.method public xAvgCharWidth()S
    .locals 2

    .line 143
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/4 v1, 0x2

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public yStrikeoutPosition()S
    .locals 2

    .line 195
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x1c

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public yStrikeoutSize()S
    .locals 2

    .line 191
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x1a

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public ySubscriptXOffset()S
    .locals 2

    .line 167
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xe

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public ySubscriptXSize()S
    .locals 2

    .line 159
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xa

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public ySubscriptYOffset()S
    .locals 2

    .line 171
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x10

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public ySubscriptYSize()S
    .locals 2

    .line 163
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0xc

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public ySuperscriptXOffset()S
    .locals 2

    .line 183
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x16

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public ySuperscriptXSize()S
    .locals 2

    .line 175
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x12

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public ySuperscriptYOffset()S
    .locals 2

    .line 187
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x18

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method

.method public ySuperscriptYSize()S
    .locals 2

    .line 179
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/tables/OS2Table;->table:Lcom/mta/tehreer/internal/sfnt/SfntTable;

    const/16 v1, 0x14

    invoke-interface {v0, v1}, Lcom/mta/tehreer/internal/sfnt/SfntTable;->readInt16(I)S

    move-result v0

    return v0
.end method
