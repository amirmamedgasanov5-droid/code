.class public Lcom/mta/tehreer/internal/Description;
.super Ljava/lang/Object;
.source "Description.java"


# static fields
.field private static final NULL:Ljava/lang/String; = "null"


# instance fields
.field private begun:Z

.field private final builder:Ljava/lang/StringBuilder;


# direct methods
.method private constructor <init>()V
    .locals 1

    .line 125
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 122
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/internal/Description;->builder:Ljava/lang/StringBuilder;

    const/4 v0, 0x0

    .line 123
    iput-boolean v0, p0, Lcom/mta/tehreer/internal/Description;->begun:Z

    return-void
.end method

.method private append(Ljava/lang/String;)V
    .locals 2

    .line 134
    iget-boolean v0, p0, Lcom/mta/tehreer/internal/Description;->begun:Z

    if-nez v0, :cond_0

    .line 135
    iget-object v0, p0, Lcom/mta/tehreer/internal/Description;->builder:Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 137
    :cond_0
    iget-object v0, p0, Lcom/mta/tehreer/internal/Description;->builder:Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 p1, 0x0

    .line 138
    iput-boolean p1, p0, Lcom/mta/tehreer/internal/Description;->begun:Z

    return-void
.end method

.method private begin()V
    .locals 2

    .line 129
    iget-object v0, p0, Lcom/mta/tehreer/internal/Description;->builder:Ljava/lang/StringBuilder;

    const-string v1, "["

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/4 v0, 0x1

    .line 130
    iput-boolean v0, p0, Lcom/mta/tehreer/internal/Description;->begun:Z

    return-void
.end method

.method private end()V
    .locals 2

    .line 142
    iget-object v0, p0, Lcom/mta/tehreer/internal/Description;->builder:Ljava/lang/StringBuilder;

    const-string v1, "]"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    return-void
.end method

.method public static forByteArray([B)Ljava/lang/String;
    .locals 3

    .line 34
    new-instance v0, Lcom/mta/tehreer/internal/collections/JByteArrayList;

    array-length v1, p0

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2, v1}, Lcom/mta/tehreer/internal/collections/JByteArrayList;-><init>([BII)V

    invoke-static {v0}, Lcom/mta/tehreer/internal/Description;->forByteList(Lcom/mta/tehreer/collections/ByteList;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static forByteList(Lcom/mta/tehreer/collections/ByteList;)Ljava/lang/String;
    .locals 4

    if-eqz p0, :cond_1

    .line 39
    new-instance v0, Lcom/mta/tehreer/internal/Description;

    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;-><init>()V

    .line 40
    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;->begin()V

    .line 41
    invoke-virtual {p0}, Lcom/mta/tehreer/collections/ByteList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 43
    invoke-virtual {p0, v2}, Lcom/mta/tehreer/collections/ByteList;->get(I)B

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/mta/tehreer/internal/Description;->append(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 45
    :cond_0
    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;->end()V

    .line 47
    invoke-virtual {v0}, Lcom/mta/tehreer/internal/Description;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "null"

    return-object p0
.end method

.method public static forFloatList(Lcom/mta/tehreer/collections/FloatList;)Ljava/lang/String;
    .locals 4

    if-eqz p0, :cond_1

    .line 71
    new-instance v0, Lcom/mta/tehreer/internal/Description;

    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;-><init>()V

    .line 72
    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;->begin()V

    .line 73
    invoke-virtual {p0}, Lcom/mta/tehreer/collections/FloatList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 75
    invoke-virtual {p0, v2}, Lcom/mta/tehreer/collections/FloatList;->get(I)F

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/mta/tehreer/internal/Description;->append(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 77
    :cond_0
    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;->end()V

    .line 79
    invoke-virtual {v0}, Lcom/mta/tehreer/internal/Description;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "null"

    return-object p0
.end method

.method public static forIntList(Lcom/mta/tehreer/collections/IntList;)Ljava/lang/String;
    .locals 4

    if-eqz p0, :cond_1

    .line 55
    new-instance v0, Lcom/mta/tehreer/internal/Description;

    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;-><init>()V

    .line 56
    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;->begin()V

    .line 57
    invoke-virtual {p0}, Lcom/mta/tehreer/collections/IntList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 59
    invoke-virtual {p0, v2}, Lcom/mta/tehreer/collections/IntList;->get(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/mta/tehreer/internal/Description;->append(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 61
    :cond_0
    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;->end()V

    .line 63
    invoke-virtual {v0}, Lcom/mta/tehreer/internal/Description;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "null"

    return-object p0
.end method

.method public static forIterable(Ljava/lang/Iterable;)Ljava/lang/String;
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Iterable<",
            "TT;>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 119
    invoke-interface {p0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-static {p0}, Lcom/mta/tehreer/internal/Description;->forIterator(Ljava/util/Iterator;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static forIterator(Ljava/util/Iterator;)Ljava/lang/String;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Iterator<",
            "TT;>;)",
            "Ljava/lang/String;"
        }
    .end annotation

    if-eqz p0, :cond_1

    .line 104
    new-instance v0, Lcom/mta/tehreer/internal/Description;

    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;-><init>()V

    .line 105
    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;->begin()V

    .line 106
    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    .line 107
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    .line 108
    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lcom/mta/tehreer/internal/Description;->append(Ljava/lang/String;)V

    goto :goto_0

    .line 110
    :cond_0
    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;->end()V

    .line 112
    invoke-virtual {v0}, Lcom/mta/tehreer/internal/Description;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "null"

    return-object p0
.end method

.method public static forPointList(Lcom/mta/tehreer/collections/PointList;)Ljava/lang/String;
    .locals 4

    if-eqz p0, :cond_1

    .line 87
    new-instance v0, Lcom/mta/tehreer/internal/Description;

    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;-><init>()V

    .line 88
    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;->begin()V

    .line 89
    invoke-virtual {p0}, Lcom/mta/tehreer/collections/PointList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_0
    if-ge v2, v1, :cond_0

    .line 91
    invoke-virtual {p0, v2}, Lcom/mta/tehreer/collections/PointList;->getX(I)F

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/mta/tehreer/internal/Description;->append(Ljava/lang/String;)V

    .line 92
    invoke-virtual {p0, v2}, Lcom/mta/tehreer/collections/PointList;->getY(I)F

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(F)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3}, Lcom/mta/tehreer/internal/Description;->append(Ljava/lang/String;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 94
    :cond_0
    invoke-direct {v0}, Lcom/mta/tehreer/internal/Description;->end()V

    .line 96
    invoke-virtual {v0}, Lcom/mta/tehreer/internal/Description;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1
    const-string p0, "null"

    return-object p0
.end method


# virtual methods
.method public toString()Ljava/lang/String;
    .locals 1

    .line 147
    iget-object v0, p0, Lcom/mta/tehreer/internal/Description;->builder:Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
