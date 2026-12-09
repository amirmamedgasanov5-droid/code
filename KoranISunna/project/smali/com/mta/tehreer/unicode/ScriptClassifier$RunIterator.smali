.class Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;
.super Ljava/lang/Object;
.source "ScriptClassifier.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/unicode/ScriptClassifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RunIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/mta/tehreer/unicode/ScriptRun;",
        ">;"
    }
.end annotation


# instance fields
.field final end:I

.field index:I

.field final scripts:[B


# direct methods
.method constructor <init>([BII)V
    .locals 0

    .line 111
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 112
    iput-object p1, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->scripts:[B

    .line 113
    iput p3, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->end:I

    .line 114
    iput p2, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->index:I

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 2

    .line 119
    iget v0, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->index:I

    iget v1, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->end:I

    if-eq v0, v1, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()Lcom/mta/tehreer/unicode/ScriptRun;
    .locals 4

    .line 124
    iget v0, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->index:I

    iget v1, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->end:I

    if-eq v0, v1, :cond_2

    .line 128
    iget-object v1, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->scripts:[B

    aget-byte v1, v1, v0

    add-int/lit8 v2, v0, 0x1

    .line 131
    :goto_0
    iput v2, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->index:I

    iget v2, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->index:I

    iget v3, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->end:I

    if-ge v2, v3, :cond_1

    .line 132
    iget-object v3, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->scripts:[B

    aget-byte v3, v3, v2

    if-eq v3, v1, :cond_0

    goto :goto_1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 137
    :cond_1
    :goto_1
    new-instance v2, Lcom/mta/tehreer/unicode/ScriptRun;

    iget v3, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->index:I

    invoke-direct {v2, v0, v3, v1}, Lcom/mta/tehreer/unicode/ScriptRun;-><init>(III)V

    return-object v2

    .line 125
    :cond_2
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    goto :goto_3

    :goto_2
    throw v0

    :goto_3
    goto :goto_2
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 106
    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;->next()Lcom/mta/tehreer/unicode/ScriptRun;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 1

    .line 142
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
