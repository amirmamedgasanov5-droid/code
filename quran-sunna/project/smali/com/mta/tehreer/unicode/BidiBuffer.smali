.class Lcom/mta/tehreer/unicode/BidiBuffer;
.super Ljava/lang/Object;
.source "BidiBuffer.java"


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 24
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 31
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static native create(Ljava/lang/String;)J
.end method

.method public static native release(J)V
.end method

.method public static native retain(J)J
.end method
