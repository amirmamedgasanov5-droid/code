.class public Lcom/mta/tehreer/internal/layout/ParagraphCollection;
.super Ljava/util/ArrayList;
.source "ParagraphCollection.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/mta/tehreer/internal/layout/ParagraphCollection$RunConsumer;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/ArrayList<",
        "Lcom/mta/tehreer/unicode/BidiParagraph;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 28
    invoke-direct {p0}, Ljava/util/ArrayList;-><init>()V

    return-void
.end method


# virtual methods
.method public binarySearch(I)I
    .locals 5

    .line 31
    invoke-virtual {p0}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    :goto_0
    if-gt v1, v0, :cond_2

    add-int v2, v1, v0

    ushr-int/lit8 v2, v2, 0x1

    .line 35
    invoke-virtual {p0, v2}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/mta/tehreer/unicode/BidiParagraph;

    .line 37
    invoke-virtual {v3}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharEnd()I

    move-result v4

    if-lt p1, v4, :cond_0

    add-int/lit8 v2, v2, 0x1

    move v1, v2

    goto :goto_0

    .line 39
    :cond_0
    invoke-virtual {v3}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharStart()I

    move-result v0

    if-ge p1, v0, :cond_1

    add-int/lit8 v2, v2, -0x1

    move v0, v2

    goto :goto_0

    :cond_1
    return v2

    :cond_2
    add-int/lit8 v1, v1, 0x1

    neg-int p1, v1

    return p1
.end method

.method public charLevel(I)B
    .locals 0

    .line 50
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->binarySearch(I)I

    move-result p1

    .line 51
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/mta/tehreer/unicode/BidiParagraph;

    .line 53
    invoke-virtual {p1}, Lcom/mta/tehreer/unicode/BidiParagraph;->getBaseLevel()B

    move-result p1

    return p1
.end method

.method protected finalize()V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 87
    :try_start_0
    invoke-virtual {p0}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    .line 89
    invoke-virtual {p0, v1}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/mta/tehreer/unicode/BidiParagraph;

    .line 90
    invoke-virtual {v2}, Lcom/mta/tehreer/unicode/BidiParagraph;->dispose()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 93
    :cond_0
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_0
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 94
    goto :goto_2

    :goto_1
    throw v0

    :goto_2
    goto :goto_1
.end method

.method public forEachLineRun(IILcom/mta/tehreer/internal/layout/ParagraphCollection$RunConsumer;)V
    .locals 7

    .line 61
    invoke-virtual {p0, p1}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->binarySearch(I)I

    move-result v0

    .line 66
    :cond_0
    invoke-virtual {p0, v0}, Lcom/mta/tehreer/internal/layout/ParagraphCollection;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/mta/tehreer/unicode/BidiParagraph;

    .line 67
    invoke-virtual {v1}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharStart()I

    move-result v2

    invoke-static {v2, p1}, Ljava/lang/Math;->max(II)I

    move-result v2

    .line 68
    invoke-virtual {v1}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharEnd()I

    move-result v3

    invoke-static {v3, p2}, Ljava/lang/Math;->min(II)I

    move-result v3

    .line 70
    invoke-virtual {v1, v2, v3}, Lcom/mta/tehreer/unicode/BidiParagraph;->createLine(II)Lcom/mta/tehreer/unicode/BidiLine;

    move-result-object v1

    .line 71
    invoke-virtual {v1}, Lcom/mta/tehreer/unicode/BidiLine;->getVisualRuns()Ljava/util/List;

    move-result-object v2

    .line 73
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_0
    if-ge v5, v4, :cond_1

    .line 75
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcom/mta/tehreer/unicode/BidiRun;

    invoke-interface {p3, v6}, Lcom/mta/tehreer/internal/layout/ParagraphCollection$RunConsumer;->accept(Lcom/mta/tehreer/unicode/BidiRun;)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 78
    :cond_1
    invoke-virtual {v1}, Lcom/mta/tehreer/unicode/BidiLine;->dispose()V

    add-int/lit8 v0, v0, 0x1

    if-ne v3, p2, :cond_0

    return-void
.end method
