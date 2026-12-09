.class public Lcom/mta/tehreer/unicode/BidiParagraph;
.super Ljava/lang/Object;
.source "BidiParagraph.java"

# interfaces
.implements Lcom/mta/tehreer/Disposable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/unicode/BidiParagraph$RunIterable;,
        Lcom/mta/tehreer/unicode/BidiParagraph$RunIterator;,
        Lcom/mta/tehreer/unicode/BidiParagraph$Finalizable;
    }
.end annotation


# instance fields
.field nativeBuffer:J

.field nativeParagraph:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 40
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method constructor <init>(JJ)V
    .locals 0

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    invoke-static {p1, p2}, Lcom/mta/tehreer/unicode/BidiBuffer;->retain(J)J

    move-result-wide p1

    iput-wide p1, p0, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeBuffer:J

    .line 106
    iput-wide p3, p0, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeParagraph:J

    return-void
.end method

.method constructor <init>(Lcom/mta/tehreer/unicode/BidiParagraph;)V
    .locals 2

    .line 109
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 110
    iget-wide v0, p1, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeBuffer:J

    iput-wide v0, p0, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeBuffer:J

    .line 111
    iget-wide v0, p1, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeParagraph:J

    iput-wide v0, p0, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeParagraph:J

    return-void
.end method

.method static synthetic access$100(JI)Lcom/mta/tehreer/unicode/BidiRun;
    .locals 0

    .line 38
    invoke-static {p0, p1, p2}, Lcom/mta/tehreer/unicode/BidiParagraph;->nGetOnwardRun(JI)Lcom/mta/tehreer/unicode/BidiRun;

    move-result-object p0

    return-object p0
.end method

.method private checkSubRange(II)V
    .locals 10

    .line 168
    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharStart()I

    move-result v0

    .line 169
    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharEnd()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt p1, v0, :cond_0

    const/4 v4, 0x1

    goto :goto_0

    :cond_0
    const/4 v4, 0x0

    .line 171
    :goto_0
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v6, "Char Start: "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, ", Paragraph Range: ["

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v7, ", "

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v8, 0x29

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    if-gt p2, v1, :cond_1

    const/4 v4, 0x1

    goto :goto_1

    :cond_1
    const/4 v4, 0x0

    .line 172
    :goto_1
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    const-string v9, "Char End: "

    invoke-virtual {v5, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    if-le p2, p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v2, 0x0

    .line 173
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "Bad Range: ["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v8}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    return-void
.end method

.method public static finalizable(Lcom/mta/tehreer/unicode/BidiParagraph;)Lcom/mta/tehreer/unicode/BidiParagraph;
    .locals 2

    .line 78
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/mta/tehreer/unicode/BidiParagraph;

    if-ne v0, v1, :cond_0

    .line 79
    new-instance v0, Lcom/mta/tehreer/unicode/BidiParagraph$Finalizable;

    invoke-direct {v0, p0}, Lcom/mta/tehreer/unicode/BidiParagraph$Finalizable;-><init>(Lcom/mta/tehreer/unicode/BidiParagraph;)V

    return-object v0

    .line 82
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/mta/tehreer/unicode/BidiParagraph$Finalizable;

    if-ne v0, v1, :cond_1

    return-object p0

    .line 83
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "The object of a subclass is not supported"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static isFinalizable(Lcom/mta/tehreer/unicode/BidiParagraph;)Z
    .locals 1

    .line 98
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-class v0, Lcom/mta/tehreer/unicode/BidiParagraph$Finalizable;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static native nCreateLine(JII)J
.end method

.method private static native nDispose(J)V
.end method

.method private static native nGetBaseLevel(J)B
.end method

.method private static native nGetCharCount(J)I
.end method

.method private static native nGetCharEnd(J)I
.end method

.method private static native nGetCharStart(J)I
.end method

.method private static native nGetLevelsPtr(J)J
.end method

.method private static native nGetOnwardRun(JI)Lcom/mta/tehreer/unicode/BidiRun;
.end method


# virtual methods
.method public createLine(II)Lcom/mta/tehreer/unicode/BidiLine;
    .locals 5

    .line 189
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/unicode/BidiParagraph;->checkSubRange(II)V

    .line 191
    new-instance v0, Lcom/mta/tehreer/unicode/BidiLine;

    iget-wide v1, p0, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeBuffer:J

    iget-wide v3, p0, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeParagraph:J

    .line 192
    invoke-static {v3, v4, p1, p2}, Lcom/mta/tehreer/unicode/BidiParagraph;->nCreateLine(JII)J

    move-result-wide p1

    invoke-direct {v0, v1, v2, p1, p2}, Lcom/mta/tehreer/unicode/BidiLine;-><init>(JJ)V

    return-object v0
.end method

.method public dispose()V
    .locals 2

    .line 197
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeParagraph:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/unicode/BidiParagraph;->nDispose(J)V

    .line 198
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeBuffer:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/unicode/BidiBuffer;->release(J)V

    return-void
.end method

.method public getBaseLevel()B
    .locals 2

    .line 138
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeParagraph:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/unicode/BidiParagraph;->nGetBaseLevel(J)B

    move-result v0

    return v0
.end method

.method public getCharEnd()I
    .locals 2

    .line 129
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeParagraph:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/unicode/BidiParagraph;->nGetCharEnd(J)I

    move-result v0

    return v0
.end method

.method public getCharLevels()Lcom/mta/tehreer/collections/ByteList;
    .locals 5

    .line 150
    new-instance v0, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;

    iget-wide v1, p0, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeParagraph:J

    .line 151
    invoke-static {v1, v2}, Lcom/mta/tehreer/unicode/BidiParagraph;->nGetLevelsPtr(J)J

    move-result-wide v1

    iget-wide v3, p0, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeParagraph:J

    .line 152
    invoke-static {v3, v4}, Lcom/mta/tehreer/unicode/BidiParagraph;->nGetCharCount(J)I

    move-result v3

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/mta/tehreer/internal/collections/Int8BufferByteList;-><init>(Ljava/lang/Object;JI)V

    return-object v0
.end method

.method public getCharStart()I
    .locals 2

    .line 120
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeParagraph:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/unicode/BidiParagraph;->nGetCharStart(J)I

    move-result v0

    return v0
.end method

.method public getLogicalRuns()Ljava/lang/Iterable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lcom/mta/tehreer/unicode/BidiRun;",
            ">;"
        }
    .end annotation

    .line 164
    new-instance v0, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterable;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterable;-><init>(Lcom/mta/tehreer/unicode/BidiParagraph;Lcom/mta/tehreer/unicode/BidiParagraph$1;)V

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 203
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BidiParagraph{charStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharStart()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", charEnd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 204
    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharEnd()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", baseLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 205
    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiParagraph;->getBaseLevel()B

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", charLevels="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 206
    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharLevels()Lcom/mta/tehreer/collections/ByteList;

    move-result-object v1

    invoke-static {v1}, Lcom/mta/tehreer/internal/Description;->forByteList(Lcom/mta/tehreer/collections/ByteList;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", logicalRuns="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 207
    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiParagraph;->getLogicalRuns()Ljava/lang/Iterable;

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
