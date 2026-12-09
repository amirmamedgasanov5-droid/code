.class Lcom/mta/tehreer/unicode/Unicode;
.super Ljava/lang/Object;
.source "Unicode.java"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 24
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 35
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static native getCodePointBidiClass(I)I
.end method

.method static native getCodePointGeneralCategory(I)I
.end method

.method static native getCodePointMirror(I)I
.end method

.method static native getCodePointScript(I)I
.end method

.method static native getScriptOpenTypeTag(I)I
.end method
