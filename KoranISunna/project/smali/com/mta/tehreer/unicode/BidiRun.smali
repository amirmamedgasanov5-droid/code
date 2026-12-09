.class public Lcom/mta/tehreer/unicode/BidiRun;
.super Ljava/lang/Object;
.source "BidiRun.java"


# instance fields
.field public charEnd:I

.field public charStart:I

.field public embeddingLevel:B


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 56
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public constructor <init>(IIB)V
    .locals 0

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 48
    iput p1, p0, Lcom/mta/tehreer/unicode/BidiRun;->charStart:I

    .line 49
    iput p2, p0, Lcom/mta/tehreer/unicode/BidiRun;->charEnd:I

    .line 50
    iput-byte p3, p0, Lcom/mta/tehreer/unicode/BidiRun;->embeddingLevel:B

    return-void
.end method


# virtual methods
.method public equals(Ljava/lang/Object;)Z
    .locals 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_0

    return v0

    :cond_0
    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 73
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_1

    goto :goto_1

    .line 77
    :cond_1
    check-cast p1, Lcom/mta/tehreer/unicode/BidiRun;

    .line 78
    iget v2, p0, Lcom/mta/tehreer/unicode/BidiRun;->charStart:I

    iget v3, p1, Lcom/mta/tehreer/unicode/BidiRun;->charStart:I

    if-ne v2, v3, :cond_2

    iget v2, p0, Lcom/mta/tehreer/unicode/BidiRun;->charEnd:I

    iget v3, p1, Lcom/mta/tehreer/unicode/BidiRun;->charEnd:I

    if-ne v2, v3, :cond_2

    iget-byte v2, p0, Lcom/mta/tehreer/unicode/BidiRun;->embeddingLevel:B

    iget-byte p1, p1, Lcom/mta/tehreer/unicode/BidiRun;->embeddingLevel:B

    if-ne v2, p1, :cond_2

    goto :goto_0

    :cond_2
    const/4 v0, 0x0

    :goto_0
    return v0

    :cond_3
    :goto_1
    return v1
.end method

.method public hashCode()I
    .locals 2

    .line 85
    iget v0, p0, Lcom/mta/tehreer/unicode/BidiRun;->charStart:I

    mul-int/lit8 v0, v0, 0x1f

    .line 86
    iget v1, p0, Lcom/mta/tehreer/unicode/BidiRun;->charEnd:I

    add-int/2addr v0, v1

    mul-int/lit8 v0, v0, 0x1f

    .line 87
    iget-byte v1, p0, Lcom/mta/tehreer/unicode/BidiRun;->embeddingLevel:B

    add-int/2addr v0, v1

    return v0
.end method

.method public isRightToLeft()Z
    .locals 2

    .line 65
    iget-byte v0, p0, Lcom/mta/tehreer/unicode/BidiRun;->embeddingLevel:B

    const/4 v1, 0x1

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public toString()Ljava/lang/String;
    .locals 2

    .line 94
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "BidiRun{charStart="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/unicode/BidiRun;->charStart:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", charEnd="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lcom/mta/tehreer/unicode/BidiRun;->charEnd:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", embeddingLevel="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-byte v1, p0, Lcom/mta/tehreer/unicode/BidiRun;->embeddingLevel:B

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x7d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
