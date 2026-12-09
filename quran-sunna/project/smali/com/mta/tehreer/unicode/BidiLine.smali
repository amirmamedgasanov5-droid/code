.class public Lcom/mta/tehreer/unicode/BidiLine;
.super Ljava/lang/Object;
.source "BidiLine.java"

# interfaces
.implements Lcom/mta/tehreer/Disposable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/unicode/BidiLine$MirrorIterable;,
        Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;,
        Lcom/mta/tehreer/unicode/BidiLine$RunList;,
        Lcom/mta/tehreer/unicode/BidiLine$Finalizable;
    }
.end annotation


# instance fields
.field nativeBuffer:J

.field nativeLine:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 41
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method constructor <init>(JJ)V
    .locals 0

    .line 105
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 106
    invoke-static {p1, p2}, Lcom/mta/tehreer/unicode/BidiBuffer;->retain(J)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/mta/tehreer/unicode/BidiLine;->nativeBuffer:J

    .line 107
    iput-wide p3, p0, Lcom/mta/tehreer/unicode/BidiLine;->nativeLine:J

    return-void
.end method

.method constructor <init>(Lcom/mta/tehreer/unicode/BidiLine;)V
    .locals 2

    .line 110
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 111
    iget-wide v0, p1, Lcom/mta/tehreer/unicode/BidiLine;->nativeBuffer:J

    iput-wide v0, p0, Lcom/mta/tehreer/unicode/BidiLine;->nativeBuffer:J

    .line 112
    iget-wide v0, p1, Lcom/mta/tehreer/unicode/BidiLine;->nativeLine:J

    iput-wide v0, p0, Lcom/mta/tehreer/unicode/BidiLine;->nativeLine:J

    return-void
.end method

.method static synthetic access$200(J)I
    .locals 0

    .line 39
    invoke-static {p0, p1}, Lcom/mta/tehreer/unicode/BidiLine;->nGetRunCount(J)I

    move-result p0

    return p0
.end method

.method static synthetic access$300(JI)Lcom/mta/tehreer/unicode/BidiRun;
    .locals 0

    .line 39
    invoke-static {p0, p1, p2}, Lcom/mta/tehreer/unicode/BidiLine;->nGetVisualRun(JI)Lcom/mta/tehreer/unicode/BidiRun;

    move-result-object p0

    return-object p0
.end method

.method public static finalizable(Lcom/mta/tehreer/unicode/BidiLine;)Lcom/mta/tehreer/unicode/BidiLine;
    .locals 2

    .line 79
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/mta/tehreer/unicode/BidiLine;

    if-ne v0, v1, :cond_0

    .line 80
    new-instance v0, Lcom/mta/tehreer/unicode/BidiLine$Finalizable;

    invoke-direct {v0, p0}, Lcom/mta/tehreer/unicode/BidiLine$Finalizable;-><init>(Lcom/mta/tehreer/unicode/BidiLine;)V

    return-object v0

    .line 83
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/mta/tehreer/unicode/BidiLine$Finalizable;

    if-ne v0, v1, :cond_1

    return-object p0

    .line 84
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "The object of a subclass is not supported"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static isFinalizable(Lcom/mta/tehreer/unicode/BidiLine;)Z
    .locals 1

    .line 99
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-class v0, Lcom/mta/tehreer/unicode/BidiLine$Finalizable;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static native nDispose(J)V
.end method

.method private static native nGetCharEnd(J)I
.end method

.method private static native nGetCharStart(J)I
.end method

.method private static native nGetRunCount(J)I
.end method

.method private static native nGetVisualRun(JI)Lcom/mta/tehreer/unicode/BidiRun;
.end method


# virtual methods
.method public dispose()V
    .locals 2

    .line 160
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiLine;->nativeLine:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/unicode/BidiLine;->nDispose(J)V

    .line 161
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiLine;->nativeBuffer:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/unicode/BidiBuffer;->release(J)V

    return-void
.end method

.method public getCharEnd()I
    .locals 2

    .line 130
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiLine;->nativeLine:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/unicode/BidiLine;->nGetCharEnd(J)I

    move-result v0

    return v0
.end method

.method public getCharStart()I
    .locals 2

    .line 121
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiLine;->nativeLine:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/unicode/BidiLine;->nGetCharStart(J)I

    move-result v0

    return v0
.end method

.method public getMirroringPairs()Ljava/lang/Iterable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lcom/mta/tehreer/unicode/BidiPair;",
            ">;"
        }
    .end annotation

    .line 155
    new-instance v0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterable;-><init>(Lcom/mta/tehreer/unicode/BidiLine;Lcom/mta/tehreer/unicode/BidiLine$1;)V

    return-object v0
.end method

.method public getVisualRuns()Ljava/util/List;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lcom/mta/tehreer/unicode/BidiRun;",
            ">;"
        }
    .end annotation

    .line 142
    new-instance v0, Lcom/mta/tehreer/unicode/BidiLine$RunList;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mta/tehreer/unicode/BidiLine$RunList;-><init>(Lcom/mta/tehreer/unicode/BidiLine;Lcom/mta/tehreer/unicode/BidiLine$1;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 166
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BidiLine{charStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiLine;->getCharStart()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", charEnd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 167
    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiLine;->getCharEnd()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", visualRuns="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 168
    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiLine;->getVisualRuns()Ljava/util/List;

    move-result-object v1

    invoke-static {v1}, Lcom/mta/tehreer/internal/Description;->forIterable(Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", mirroringPairs="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 169
    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiLine;->getMirroringPairs()Ljava/lang/Iterable;

    move-result-object v1

    invoke-static {v1}, Lcom/mta/tehreer/internal/Description;->forIterable(Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
