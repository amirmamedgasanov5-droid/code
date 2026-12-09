.class public Lcom/mta/tehreer/unicode/CodePoint;
.super Ljava/lang/Object;
.source "CodePoint.java"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 26
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 29
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static getBidiClass(I)I
    .locals 0

    .line 39
    invoke-static {p0}, Lcom/mta/tehreer/unicode/Unicode;->getCodePointBidiClass(I)I

    move-result p0

    return p0
.end method

.method public static getGeneralCategory(I)I
    .locals 0

    .line 49
    invoke-static {p0}, Lcom/mta/tehreer/unicode/Unicode;->getCodePointGeneralCategory(I)I

    move-result p0

    return p0
.end method

.method public static getMirror(I)I
    .locals 0

    .line 70
    invoke-static {p0}, Lcom/mta/tehreer/unicode/Unicode;->getCodePointMirror(I)I

    move-result p0

    return p0
.end method

.method public static getScript(I)I
    .locals 0

    .line 59
    invoke-static {p0}, Lcom/mta/tehreer/unicode/Unicode;->getCodePointScript(I)I

    move-result p0

    return p0
.end method
