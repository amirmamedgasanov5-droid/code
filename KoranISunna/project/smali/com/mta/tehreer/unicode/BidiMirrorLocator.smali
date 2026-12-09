.class Lcom/mta/tehreer/unicode/BidiMirrorLocator;
.super Ljava/lang/Object;
.source "BidiMirrorLocator.java"

# interfaces
.implements Lcom/mta/tehreer/Disposable;


# instance fields
.field nativeBuffer:J

.field nativeMirrorLocator:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 26
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    invoke-direct {p0}, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->nCreate()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->nativeMirrorLocator:J

    return-void
.end method

.method private native nCreate()J
.end method

.method private native nDispose(J)V
.end method

.method private native nGetNextPair(J)Lcom/mta/tehreer/unicode/BidiPair;
.end method

.method private native nLoadLine(JJJ)V
.end method


# virtual methods
.method public dispose()V
    .locals 2

    .line 47
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->nativeMirrorLocator:J

    invoke-direct {p0, v0, v1}, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->nDispose(J)V

    return-void
.end method

.method public loadLine(Lcom/mta/tehreer/unicode/BidiLine;)V
    .locals 9

    .line 37
    iget-wide v0, p1, Lcom/mta/tehreer/unicode/BidiLine;->nativeBuffer:J

    iput-wide v0, p0, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->nativeBuffer:J

    .line 38
    iget-wide v3, p0, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->nativeMirrorLocator:J

    iget-wide v5, p1, Lcom/mta/tehreer/unicode/BidiLine;->nativeLine:J

    iget-wide v7, p0, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->nativeBuffer:J

    move-object v2, p0

    invoke-direct/range {v2 .. v8}, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->nLoadLine(JJJ)V

    return-void
.end method

.method public nextPair()Lcom/mta/tehreer/unicode/BidiPair;
    .locals 2

    .line 42
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->nativeMirrorLocator:J

    invoke-direct {p0, v0, v1}, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->nGetNextPair(J)Lcom/mta/tehreer/unicode/BidiPair;

    move-result-object v0

    return-object v0
.end method
