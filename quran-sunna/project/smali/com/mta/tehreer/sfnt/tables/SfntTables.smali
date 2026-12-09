.class Lcom/mta/tehreer/sfnt/tables/SfntTables;
.super Ljava/lang/Object;
.source "SfntTables.java"


# static fields
.field static final TABLE_HEAD:I = 0x0

.field static final TABLE_HHEA:I = 0x3

.field static final TABLE_MAXP:I = 0x1

.field static final TABLE_OS_2:I = 0x2

.field static final TABLE_POST:I = 0x5


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 26
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 24
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static native getGlyphName(Lcom/mta/tehreer/graphics/Typeface;I)Ljava/lang/String;
.end method

.method static native getNameCharset(II)Ljava/lang/String;
.end method

.method static native getNameCount(Lcom/mta/tehreer/graphics/Typeface;)I
.end method

.method static native getNameLocale(II)[Ljava/lang/String;
.end method

.method static native getNameRecord(Lcom/mta/tehreer/graphics/Typeface;I)Lcom/mta/tehreer/sfnt/tables/NameTable$Record;
.end method

.method static native getTablePointer(Lcom/mta/tehreer/graphics/Typeface;I)J
.end method
