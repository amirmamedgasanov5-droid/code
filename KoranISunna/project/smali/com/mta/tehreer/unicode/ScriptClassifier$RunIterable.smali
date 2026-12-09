.class Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterable;
.super Ljava/lang/Object;
.source "ScriptClassifier.java"

# interfaces
.implements Ljava/lang/Iterable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/unicode/ScriptClassifier;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0xa
    name = "RunIterable"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/lang/Iterable<",
        "Lcom/mta/tehreer/unicode/ScriptRun;",
        ">;"
    }
.end annotation


# instance fields
.field final end:I

.field final scripts:[B

.field final start:I


# direct methods
.method constructor <init>([BII)V
    .locals 0

    .line 151
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 152
    iput-object p1, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterable;->scripts:[B

    .line 153
    iput p2, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterable;->start:I

    .line 154
    iput p3, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterable;->end:I

    return-void
.end method


# virtual methods
.method public iterator()Ljava/util/Iterator;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Lcom/mta/tehreer/unicode/ScriptRun;",
            ">;"
        }
    .end annotation

    .line 159
    new-instance v0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;

    iget-object v1, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterable;->scripts:[B

    iget v2, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterable;->start:I

    iget v3, p0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterable;->end:I

    invoke-direct {v0, v1, v2, v3}, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;-><init>([BII)V

    return-object v0
.end method
