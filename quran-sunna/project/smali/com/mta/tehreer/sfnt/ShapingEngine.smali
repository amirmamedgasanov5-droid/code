.class public Lcom/mta/tehreer/sfnt/ShapingEngine;
.super Ljava/lang/Object;
.source "ShapingEngine.java"

# interfaces
.implements Lcom/mta/tehreer/Disposable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/sfnt/ShapingEngine$Base;,
        Lcom/mta/tehreer/sfnt/ShapingEngine$Finalizable;
    }
.end annotation


# instance fields
.field private final base:Lcom/mta/tehreer/sfnt/ShapingEngine$Base;

.field nativeEngine:J


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 38
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 119
    new-instance v0, Lcom/mta/tehreer/sfnt/ShapingEngine$Base;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingEngine$Base;-><init>(Lcom/mta/tehreer/sfnt/ShapingEngine$1;)V

    iput-object v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->base:Lcom/mta/tehreer/sfnt/ShapingEngine$Base;

    .line 120
    invoke-static {}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nCreate()J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    return-void
.end method

.method constructor <init>(Lcom/mta/tehreer/sfnt/ShapingEngine;)V
    .locals 2

    .line 123
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 124
    iget-object v0, p1, Lcom/mta/tehreer/sfnt/ShapingEngine;->base:Lcom/mta/tehreer/sfnt/ShapingEngine$Base;

    iput-object v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->base:Lcom/mta/tehreer/sfnt/ShapingEngine$Base;

    .line 125
    iget-wide v0, p1, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    iput-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    return-void
.end method

.method public static finalizable(Lcom/mta/tehreer/sfnt/ShapingEngine;)Lcom/mta/tehreer/sfnt/ShapingEngine;
    .locals 2

    .line 75
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/mta/tehreer/sfnt/ShapingEngine;

    if-ne v0, v1, :cond_0

    .line 76
    new-instance v0, Lcom/mta/tehreer/sfnt/ShapingEngine$Finalizable;

    invoke-direct {v0, p0}, Lcom/mta/tehreer/sfnt/ShapingEngine$Finalizable;-><init>(Lcom/mta/tehreer/sfnt/ShapingEngine;)V

    return-object v0

    .line 79
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/mta/tehreer/sfnt/ShapingEngine$Finalizable;

    if-ne v0, v1, :cond_1

    return-object p0

    .line 80
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "The object of a subclass is not supported"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static getScriptDirection(I)Lcom/mta/tehreer/sfnt/WritingDirection;
    .locals 0

    .line 104
    invoke-static {p0}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nGetScriptDefaultDirection(I)I

    move-result p0

    invoke-static {p0}, Lcom/mta/tehreer/sfnt/WritingDirection;->valueOf(I)Lcom/mta/tehreer/sfnt/WritingDirection;

    move-result-object p0

    return-object p0
.end method

.method public static isFinalizable(Lcom/mta/tehreer/sfnt/ShapingEngine;)Z
    .locals 1

    .line 94
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-class v0, Lcom/mta/tehreer/sfnt/ShapingEngine$Finalizable;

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

.method private static native nGetLanguageTag(J)I
.end method

.method private static native nGetScriptDefaultDirection(I)I
.end method

.method private static native nGetScriptTag(J)I
.end method

.method private static native nGetShapingOrder(J)I
.end method

.method private static native nGetTypeSize(J)F
.end method

.method private static native nGetWritingDirection(J)I
.end method

.method private static native nSetLanguageTag(JI)V
.end method

.method private static native nSetOpenTypeFeatures(J[I[S)V
.end method

.method private static native nSetScriptTag(JI)V
.end method

.method private static native nSetShapingOrder(JI)V
.end method

.method private static native nSetTypeSize(JF)V
.end method

.method private static native nSetTypeface(JLcom/mta/tehreer/graphics/Typeface;)V
.end method

.method private static native nSetWritingDirection(JI)V
.end method

.method private static native nShapeText(JJLjava/lang/String;II)V
.end method


# virtual methods
.method public dispose()V
    .locals 2

    .line 335
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nDispose(J)V

    return-void
.end method

.method public getLanguageTag()I
    .locals 2

    .line 195
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nGetLanguageTag(J)I

    move-result v0

    return v0
.end method

.method public getOpenTypeFeatures()Ljava/util/Set;
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/mta/tehreer/sfnt/OpenTypeFeature;",
            ">;"
        }
    .end annotation

    .line 216
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->base:Lcom/mta/tehreer/sfnt/ShapingEngine$Base;

    iget-object v0, v0, Lcom/mta/tehreer/sfnt/ShapingEngine$Base;->features:Ljava/util/Set;

    invoke-static {v0}, Ljava/util/Collections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v0

    return-object v0
.end method

.method public getScriptTag()I
    .locals 2

    .line 173
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nGetScriptTag(J)I

    move-result v0

    return v0
.end method

.method public getShapingOrder()Lcom/mta/tehreer/sfnt/ShapingOrder;
    .locals 2

    .line 281
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nGetShapingOrder(J)I

    move-result v0

    invoke-static {v0}, Lcom/mta/tehreer/sfnt/ShapingOrder;->valueOf(I)Lcom/mta/tehreer/sfnt/ShapingOrder;

    move-result-object v0

    return-object v0
.end method

.method public getTypeSize()F
    .locals 2

    .line 153
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nGetTypeSize(J)F

    move-result v0

    return v0
.end method

.method public getTypeface()Lcom/mta/tehreer/graphics/Typeface;
    .locals 1

    .line 134
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->base:Lcom/mta/tehreer/sfnt/ShapingEngine$Base;

    iget-object v0, v0, Lcom/mta/tehreer/sfnt/ShapingEngine$Base;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    return-object v0
.end method

.method public getWritingDirection()Lcom/mta/tehreer/sfnt/WritingDirection;
    .locals 2

    .line 256
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nGetWritingDirection(J)I

    move-result v0

    invoke-static {v0}, Lcom/mta/tehreer/sfnt/WritingDirection;->valueOf(I)Lcom/mta/tehreer/sfnt/WritingDirection;

    move-result-object v0

    return-object v0
.end method

.method public setLanguageTag(I)V
    .locals 2

    .line 207
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nSetLanguageTag(JI)V

    return-void
.end method

.method public setOpenTypeFeatures(Ljava/util/Set;)V
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Set<",
            "Lcom/mta/tehreer/sfnt/OpenTypeFeature;",
            ">;)V"
        }
    .end annotation

    .line 230
    invoke-static {p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;)V

    .line 232
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->base:Lcom/mta/tehreer/sfnt/ShapingEngine$Base;

    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1, p1}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Lcom/mta/tehreer/sfnt/ShapingEngine$Base;->features:Ljava/util/Set;

    .line 234
    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v0

    .line 235
    new-array v1, v0, [I

    .line 236
    new-array v0, v0, [S

    .line 239
    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    :goto_0
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mta/tehreer/sfnt/OpenTypeFeature;

    .line 240
    invoke-virtual {v3}, Lcom/mta/tehreer/sfnt/OpenTypeFeature;->tag()I

    move-result v4

    aput v4, v1, v2

    .line 241
    invoke-virtual {v3}, Lcom/mta/tehreer/sfnt/OpenTypeFeature;->value()I

    move-result v3

    int-to-short v3, v3

    aput-short v3, v0, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 246
    :cond_0
    iget-wide v2, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    invoke-static {v2, v3, v1, v0}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nSetOpenTypeFeatures(J[I[S)V

    return-void
.end method

.method public setScriptTag(I)V
    .locals 2

    .line 185
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nSetScriptTag(JI)V

    return-void
.end method

.method public setShapingOrder(Lcom/mta/tehreer/sfnt/ShapingOrder;)V
    .locals 2

    .line 296
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    iget p1, p1, Lcom/mta/tehreer/sfnt/ShapingOrder;->value:I

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nSetShapingOrder(JI)V

    return-void
.end method

.method public setTypeSize(F)V
    .locals 2

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "The value of font size is negative"

    .line 162
    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 163
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nSetTypeSize(JF)V

    return-void
.end method

.method public setTypeface(Lcom/mta/tehreer/graphics/Typeface;)V
    .locals 2

    .line 143
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->base:Lcom/mta/tehreer/sfnt/ShapingEngine$Base;

    iput-object p1, v0, Lcom/mta/tehreer/sfnt/ShapingEngine$Base;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    .line 144
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nSetTypeface(JLcom/mta/tehreer/graphics/Typeface;)V

    return-void
.end method

.method public setWritingDirection(Lcom/mta/tehreer/sfnt/WritingDirection;)V
    .locals 2

    .line 271
    iget-wide v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    iget p1, p1, Lcom/mta/tehreer/sfnt/WritingDirection;->value:I

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nSetWritingDirection(JI)V

    return-void
.end method

.method public shapeText(Ljava/lang/String;II)Lcom/mta/tehreer/sfnt/ShapingResult;
    .locals 8

    .line 319
    iget-object v0, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->base:Lcom/mta/tehreer/sfnt/ShapingEngine$Base;

    iget-object v0, v0, Lcom/mta/tehreer/sfnt/ShapingEngine$Base;->typeface:Lcom/mta/tehreer/graphics/Typeface;

    if-eqz v0, :cond_3

    const-string v0, "text"

    .line 322
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p2, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 323
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "From Index: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 324
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v2

    if-gt p3, v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "To Index: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", Text Length: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    if-lt p3, p2, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    .line 325
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad Range: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x29

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 327
    new-instance v0, Lcom/mta/tehreer/sfnt/ShapingResult;

    invoke-direct {v0}, Lcom/mta/tehreer/sfnt/ShapingResult;-><init>()V

    .line 328
    iget-wide v1, p0, Lcom/mta/tehreer/sfnt/ShapingEngine;->nativeEngine:J

    iget-wide v3, v0, Lcom/mta/tehreer/sfnt/ShapingResult;->nativeResult:J

    move-object v5, p1

    move v6, p2

    move v7, p3

    invoke-static/range {v1 .. v7}, Lcom/mta/tehreer/sfnt/ShapingEngine;->nShapeText(JJLjava/lang/String;II)V

    return-object v0

    .line 320
    :cond_3
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Typeface has not been set"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 340
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "ShapingEngine{typeface="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingEngine;->getTypeface()Lcom/mta/tehreer/graphics/Typeface;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mta/tehreer/graphics/Typeface;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", typeSize="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 341
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingEngine;->getTypeSize()F

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", scriptTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 342
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingEngine;->getScriptTag()I

    move-result v1

    invoke-static {v1}, Lcom/mta/tehreer/sfnt/SfntTag;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", languageTag="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 343
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingEngine;->getLanguageTag()I

    move-result v1

    invoke-static {v1}, Lcom/mta/tehreer/sfnt/SfntTag;->toString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", openTypeFeatures="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 344
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingEngine;->getOpenTypeFeatures()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", writingDirection="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 345
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingEngine;->getWritingDirection()Lcom/mta/tehreer/sfnt/WritingDirection;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mta/tehreer/sfnt/WritingDirection;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", shapingOrder="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 346
    invoke-virtual {p0}, Lcom/mta/tehreer/sfnt/ShapingEngine;->getShapingOrder()Lcom/mta/tehreer/sfnt/ShapingOrder;

    move-result-object v1

    invoke-virtual {v1}, Lcom/mta/tehreer/sfnt/ShapingOrder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
