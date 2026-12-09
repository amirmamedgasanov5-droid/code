.class public Lcom/mta/tehreer/unicode/BidiAlgorithm;
.super Ljava/lang/Object;
.source "BidiAlgorithm.java"

# interfaces
.implements Lcom/mta/tehreer/Disposable;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/unicode/BidiAlgorithm$Finalizable;
    }
.end annotation


# static fields
.field public static final MAX_LEVEL:B = 0x7dt


# instance fields
.field nativeAlgorithm:J

.field nativeBuffer:J

.field private final text:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 41
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method constructor <init>(Lcom/mta/tehreer/unicode/BidiAlgorithm;)V
    .locals 2

    .line 127
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 128
    iget-wide v0, p1, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeBuffer:J

    iput-wide v0, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeBuffer:J

    .line 129
    iget-wide v0, p1, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeAlgorithm:J

    iput-wide v0, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeAlgorithm:J

    .line 130
    iget-object p1, p1, Lcom/mta/tehreer/unicode/BidiAlgorithm;->text:Ljava/lang/String;

    iput-object p1, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->text:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 2

    .line 118
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "text"

    .line 119
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 120
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-lez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    const-string v1, "Text is empty"

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 122
    invoke-static {p1}, Lcom/mta/tehreer/unicode/BidiBuffer;->create(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeBuffer:J

    .line 123
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeBuffer:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nCreate(J)J

    move-result-wide v0

    iput-wide v0, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeAlgorithm:J

    .line 124
    iput-object p1, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->text:Ljava/lang/String;

    return-void
.end method

.method private checkSubRange(II)V
    .locals 5

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-ltz p1, :cond_0

    const/4 v2, 0x1

    goto :goto_0

    :cond_0
    const/4 v2, 0x0

    .line 134
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Char Start: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 135
    iget-object v2, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->text:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v2

    if-gt p2, v2, :cond_1

    const/4 v2, 0x1

    goto :goto_1

    :cond_1
    const/4 v2, 0x0

    :goto_1
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Char End: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ", Text Length: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->text:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    if-le p2, p1, :cond_2

    goto :goto_2

    :cond_2
    const/4 v0, 0x0

    .line 136
    :goto_2
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Bad Range: ["

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ", "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 p1, 0x29

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    return-void
.end method

.method public static finalizable(Lcom/mta/tehreer/unicode/BidiAlgorithm;)Lcom/mta/tehreer/unicode/BidiAlgorithm;
    .locals 2

    .line 84
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/mta/tehreer/unicode/BidiAlgorithm;

    if-ne v0, v1, :cond_0

    .line 85
    new-instance v0, Lcom/mta/tehreer/unicode/BidiAlgorithm$Finalizable;

    invoke-direct {v0, p0}, Lcom/mta/tehreer/unicode/BidiAlgorithm$Finalizable;-><init>(Lcom/mta/tehreer/unicode/BidiAlgorithm;)V

    return-object v0

    .line 88
    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    const-class v1, Lcom/mta/tehreer/unicode/BidiAlgorithm$Finalizable;

    if-ne v0, v1, :cond_1

    return-object p0

    .line 89
    :cond_1
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "The object of a subclass is not supported"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static isFinalizable(Lcom/mta/tehreer/unicode/BidiAlgorithm;)Z
    .locals 1

    .line 104
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    const-class v0, Lcom/mta/tehreer/unicode/BidiAlgorithm$Finalizable;

    if-ne p0, v0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method

.method private static native nCreate(J)J
.end method

.method private static native nCreateParagraph(JIII)J
.end method

.method private static native nDispose(J)V
.end method

.method private static native nGetCharBidiClassesPtr(J)J
.end method

.method private static native nGetParagraphBoundary(JII)I
.end method


# virtual methods
.method public createParagraph(IIB)Lcom/mta/tehreer/unicode/BidiParagraph;
    .locals 5

    .line 226
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/unicode/BidiAlgorithm;->checkSubRange(II)V

    if-ltz p3, :cond_0

    const/16 v0, 0x7d

    if-gt p3, v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    .line 227
    :goto_0
    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "Base Level: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 229
    new-instance v0, Lcom/mta/tehreer/unicode/BidiParagraph;

    iget-wide v1, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeBuffer:J

    iget-wide v3, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeAlgorithm:J

    .line 230
    invoke-static {v3, v4, p1, p2, p3}, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nCreateParagraph(JIII)J

    move-result-wide p1

    invoke-direct {v0, v1, v2, p1, p2}, Lcom/mta/tehreer/unicode/BidiParagraph;-><init>(JJ)V

    return-object v0
.end method

.method public createParagraph(IILcom/mta/tehreer/unicode/BaseDirection;)Lcom/mta/tehreer/unicode/BidiParagraph;
    .locals 5

    .line 194
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/unicode/BidiAlgorithm;->checkSubRange(II)V

    .line 196
    new-instance v0, Lcom/mta/tehreer/unicode/BidiParagraph;

    iget-wide v1, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeBuffer:J

    iget-wide v3, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeAlgorithm:J

    iget p3, p3, Lcom/mta/tehreer/unicode/BaseDirection;->value:I

    .line 197
    invoke-static {v3, v4, p1, p2, p3}, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nCreateParagraph(JIII)J

    move-result-wide p1

    invoke-direct {v0, v1, v2, p1, p2}, Lcom/mta/tehreer/unicode/BidiParagraph;-><init>(JJ)V

    return-object v0
.end method

.method public dispose()V
    .locals 2

    .line 236
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeAlgorithm:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nDispose(J)V

    .line 237
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeBuffer:J

    invoke-static {v0, v1}, Lcom/mta/tehreer/unicode/BidiBuffer;->release(J)V

    return-void
.end method

.method public getCharBidiClasses()Lcom/mta/tehreer/collections/IntList;
    .locals 4

    .line 146
    new-instance v0, Lcom/mta/tehreer/internal/collections/UInt8BufferIntList;

    iget-wide v1, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeAlgorithm:J

    .line 147
    invoke-static {v1, v2}, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nGetCharBidiClassesPtr(J)J

    move-result-wide v1

    iget-object v3, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->text:Ljava/lang/String;

    .line 148
    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v3

    invoke-direct {v0, p0, v1, v2, v3}, Lcom/mta/tehreer/internal/collections/UInt8BufferIntList;-><init>(Ljava/lang/Object;JI)V

    return-object v0
.end method

.method public getParagraphBoundary(II)I
    .locals 2

    .line 169
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/unicode/BidiAlgorithm;->checkSubRange(II)V

    .line 171
    iget-wide v0, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nativeAlgorithm:J

    invoke-static {v0, v1, p1, p2}, Lcom/mta/tehreer/unicode/BidiAlgorithm;->nGetParagraphBoundary(JII)I

    move-result p1

    return p1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 242
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BidiAlgorithm{text="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lcom/mta/tehreer/unicode/BidiAlgorithm;->text:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", charBidiClasses="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 243
    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiAlgorithm;->getCharBidiClasses()Lcom/mta/tehreer/collections/IntList;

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
