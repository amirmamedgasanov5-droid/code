.class public Lcom/mta/tehreer/sfnt/ShapingResult;
.super Ljava/lang/Object;
.source "ShapingResult.java"

# interfaces
.implements Lcom/mta/tehreer/Disposable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/sfnt/ShapingResult$Finalizable;
    }
.end annotation


# instance fields
.field nativeResult:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 40
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method constructor <init>()V
    .locals 2

    .line 104
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 105
    invoke-static {}, Lcom/mta/tehreer/sfnt/ShapingResult;->nCreate()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    return-void
.end method

.method constructor <init>(Lcom/mta/tehreer/sfnt/ShapingResult;)V
    .locals 2

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 109
    iget-wide v0, p1, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    iput-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    return-void
.end method

.method public static finalizable(Lcom/mta/tehreer/sfnt/ShapingResult;)Lcom/mta/tehreer/sfnt/ShapingResult;
    .locals 2

    .line 77
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/mta/tehreer/sfnt/ShapingResult;

    if-ne v0, v1, :cond_0

    .line 78
    new-instance v0, Lcom/mta/tehreer/sfnt/ShapingResult$Finalizable;

    invoke-direct {v0, p0}, Lcom/mta/tehreer/sfnt/ShapingResult$Finalizable;-><init>(Lcom/mta/tehreer/sfnt/ShapingResult;)V

    return-object v0

    .line 81
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/mta/tehreer/sfnt/ShapingResult$Finalizable;

    if-ne v0, v1, :cond_1

    return-object p0

    .line 82
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "The object of a subclass is not supported"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private getCharCount()I
    .locals 2

    .line 143
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetCharCount(J)I

    move-result v0

    return v0
.end method

.method public static isFinalizable(Lcom/mta/tehreer/sfnt/ShapingResult;)Z
    .locals 1

    .line 96
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-class v0, Lcom/mta/tehreer/sfnt/ShapingResult$Finalizable;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static native nCreate()J
.end method

.method private static native nDispose(J)V
.end method

.method private static native nGetCaretEdges(J[Z[F)V
.end method

.method private static native nGetCharCount(J)I
.end method

.method private static native nGetCharEnd(J)I
.end method

.method private static native nGetCharStart(J)I
.end method

.method private static native nGetClusterMapPtr(J)J
.end method

.method private static native nGetGlyphAdvancesPtr(J)J
.end method

.method private static native nGetGlyphCount(J)I
.end method

.method private static native nGetGlyphIdsPtr(J)J
.end method

.method private static native nGetGlyphOffsetsPtr(J)J
.end method

.method private static native nGetSizeByEm(J)F
.end method

.method private static native nIsBackward(J)Z
.end method


# virtual methods
.method public dispose()V
    .locals 2

    .line 258
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->nDispose(J)V

    return-void
.end method

.method public getCaretEdges()Lcom/mta/tehreer/collections/FloatList;
    .locals 1

    const/4 v0, 0x0

    .line 233
    invoke-virtual {p0, v0}, Lcom/mta/tehreer/sfnt/ShapingResult;->getCaretEdges([Z)Lcom/mta/tehreer/collections/FloatList;

    move-result-object v0

    return-object v0
.end method

.method public getCaretEdges([Z)Lcom/mta/tehreer/collections/FloatList;
    .locals 3

    .line 243
    invoke-direct {p0}, Lcom/mta/tehreer/sfnt/ShapingResult;->getCharCount()I

    move-result v0

    if-eqz p1, :cond_1

    .line 245
    array-length v1, p1

    if-lt v1, v0, :cond_0

    goto :goto_0

    .line 246
    :cond_0
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "The length of caret stops array must be at least the represented character count"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1
    :goto_0
    add-int/lit8 v0, v0, 0x1

    .line 250
    new-array v0, v0, [F

    .line 251
    iget-wide v1, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    invoke-static {v1, v2, p1, v0}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetCaretEdges(J[Z[F)V

    .line 253
    invoke-static {v0}, Lcom/mta/tehreer/collections/FloatList;->of([F)Lcom/mta/tehreer/collections/FloatList;

    move-result-object p1

    return-object p1
.end method

.method public getCharEnd()I
    .locals 2

    .line 139
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetCharEnd(J)I

    move-result v0

    return v0
.end method

.method public getCharStart()I
    .locals 2

    .line 129
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetCharStart(J)I

    move-result v0

    return v0
.end method

.method public getClusterMap()Lcom/mta/tehreer/collections/IntList;
    .locals 5

    .line 222
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetClusterMapPtr(J)J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-eqz v4, :cond_0

    .line 223
    iget-wide v2, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    invoke-static {v2, v3}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetCharCount(J)I

    move-result v2

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 224
    :goto_0
    new-instance v3, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;

    invoke-direct {v3, p0, v0, v1, v2}, Lcom/mta/tehreer/internal/collections/UIntPtrBufferIntList;-><init>(Ljava/lang/Object;JI)V

    return-object v3
.end method

.method public getGlyphAdvances()Lcom/mta/tehreer/collections/FloatList;
    .locals 7

    .line 193
    new-instance v6, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;

    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    .line 194
    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetGlyphAdvancesPtr(J)J

    move-result-wide v2

    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    .line 195
    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetGlyphCount(J)I

    move-result v4

    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    .line 196
    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetSizeByEm(J)F

    move-result v5

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/mta/tehreer/internal/collections/Int32BufferFloatList;-><init>(Ljava/lang/Object;JIF)V

    return-object v6
.end method

.method public getGlyphCount()I
    .locals 2

    .line 152
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetGlyphCount(J)I

    move-result v0

    return v0
.end method

.method public getGlyphIds()Lcom/mta/tehreer/collections/IntList;
    .locals 5

    .line 164
    new-instance v0, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;

    iget-wide v1, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    .line 165
    invoke-static {v1, v2}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetGlyphIdsPtr(J)J

    move-result-wide v1

    iget-wide v3, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    .line 166
    invoke-static {v3, v4}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetGlyphCount(J)I

    move-result v3

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/mta/tehreer/internal/collections/UInt16BufferIntList;-><init>(Ljava/lang/Object;JI)V

    return-object v0
.end method

.method public getGlyphOffsets()Lcom/mta/tehreer/collections/PointList;
    .locals 7

    .line 178
    new-instance v6, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;

    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    .line 179
    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetGlyphOffsetsPtr(J)J

    move-result-wide v2

    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    .line 180
    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetGlyphCount(J)I

    move-result v4

    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    .line 181
    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->nGetSizeByEm(J)F

    move-result v5

    move-object v0, v6

    move-object v1, p0

    invoke-direct/range {v0 .. v5}, Lcom/mta/tehreer/internal/collections/Int32BufferPointList;-><init>(Ljava/lang/Object;JIF)V

    return-object v6
.end method

.method public isBackward()Z
    .locals 2

    .line 119
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingResult;->nIsBackward(J)Z

    move-result v0

    return v0
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 263
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ShapingResult{isBackward="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingResult;->isBackward()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->toString(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", charStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 264
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingResult;->getCharStart()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", charEnd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 265
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingResult;->getCharEnd()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", glyphCount="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 266
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingResult;->getGlyphCount()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", glyphIds="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 267
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingResult;->getGlyphIds()Lcom/mta/tehreer/collections/IntList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mta/tehreer/collections/IntList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", glyphOffsets="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 268
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingResult;->getGlyphOffsets()Lcom/mta/tehreer/collections/PointList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mta/tehreer/collections/PointList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", glyphAdvances="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 269
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingResult;->getGlyphAdvances()Lcom/mta/tehreer/collections/FloatList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mta/tehreer/collections/FloatList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", clusterMap="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 270
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingResult;->getClusterMap()Lcom/mta/tehreer/collections/IntList;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mta/tehreer/collections/IntList;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
