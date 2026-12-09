.class public Lcom/mta/tehreer/unicode/ScriptClassifier;
.super Ljava/lang/Object;
.source "ScriptClassifier.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterable;,
        Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterator;
    }
.end annotation


# instance fields
.field private final scripts:[B

.field private final text:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 0

    .line 37
    invoke-static {}, Lcom/mta/tehreer/internal/JniBridge;->loadLibrary()V

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;)V
    .locals 1

    .line 48
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "text"

    .line 49
    invoke-static {p1, v0}, Lcom/mta/tehreer/internal/util/Preconditions;->checkNotNull(Ljava/lang/Object;Ljava/lang/String;)V

    .line 51
    iput-object p1, p0, Lcom/mta/tehreer/unicode/ScriptClassifier;->text:Ljava/lang/String;

    .line 52
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    new-array v0, v0, [B

    iput-object v0, p0, Lcom/mta/tehreer/unicode/ScriptClassifier;->scripts:[B

    .line 54
    iget-object v0, p0, Lcom/mta/tehreer/unicode/ScriptClassifier;->scripts:[B

    invoke-static {p1, v0}, Lcom/mta/tehreer/unicode/ScriptClassifier;->nClassify(Ljava/lang/String;[B)V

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

    .line 86
    :goto_0
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "Char Start: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lcom/mta/tehreer/internal/util/Preconditions;->checkArgument(ZLjava/lang/String;)V

    .line 87
    iget-object v2, p0, Lcom/mta/tehreer/unicode/ScriptClassifier;->text:Ljava/lang/String;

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

    iget-object v4, p0, Lcom/mta/tehreer/unicode/ScriptClassifier;->text:Ljava/lang/String;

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

    .line 88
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

.method private static native nClassify(Ljava/lang/String;[B)V
.end method


# virtual methods
.method public getCharScripts()Lcom/mta/tehreer/collections/IntList;
    .locals 4

    .line 73
    new-instance v0, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;

    iget-object v1, p0, Lcom/mta/tehreer/unicode/ScriptClassifier;->scripts:[B

    array-length v2, v1

    const/4 v3, 0x0

    invoke-direct {v0, v1, v3, v2}, Lcom/mta/tehreer/internal/collections/JByteArrayIntList;-><init>([BII)V

    return-object v0
.end method

.method public getScriptRuns()Ljava/lang/Iterable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/lang/Iterable<",
            "Lcom/mta/tehreer/unicode/ScriptRun;",
            ">;"
        }
    .end annotation

    .line 82
    iget-object v0, p0, Lcom/mta/tehreer/unicode/ScriptClassifier;->scripts:[B

    array-length v0, v0

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0}, Lcom/mta/tehreer/unicode/ScriptClassifier;->getScriptRuns(II)Ljava/lang/Iterable;

    move-result-object v0

    return-object v0
.end method

.method public getScriptRuns(II)Ljava/lang/Iterable;
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/lang/Iterable<",
            "Lcom/mta/tehreer/unicode/ScriptRun;",
            ">;"
        }
    .end annotation

    .line 99
    invoke-direct {p0, p1, p2}, Lcom/mta/tehreer/unicode/ScriptClassifier;->checkSubRange(II)V

    .line 101
    new-instance v0, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterable;

    iget-object v1, p0, Lcom/mta/tehreer/unicode/ScriptClassifier;->scripts:[B

    invoke-direct {v0, v1, p1, p2}, Lcom/mta/tehreer/unicode/ScriptClassifier$RunIterable;-><init>([BII)V

    return-object v0
.end method

.method public getText()Ljava/lang/String;
    .locals 1

    .line 63
    iget-object v0, p0, Lcom/mta/tehreer/unicode/ScriptClassifier;->text:Ljava/lang/String;

    return-object v0
.end method
