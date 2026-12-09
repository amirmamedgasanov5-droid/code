.class Lcom/mta/tehreer/unicode/BidiParagraph$RunIterator;
.super Ljava/lang/Object;
.source "BidiParagraph.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/unicode/BidiParagraph;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "RunIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/mta/tehreer/unicode/BidiRun;",
        ">;"
    }
.end annotation


# instance fields
.field run:Lcom/mta/tehreer/unicode/BidiRun;

.field final synthetic this$0:Lcom/mta/tehreer/unicode/BidiParagraph;


# direct methods
.method constructor <init>(Lcom/mta/tehreer/unicode/BidiParagraph;)V
    .locals 2

    .line 226
    iput-object p1, p0, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterator;->this$0:Lcom/mta/tehreer/unicode/BidiParagraph;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 227
    iget-wide v0, p1, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeParagraph:J

    invoke-virtual {p1}, Lcom/mta/tehreer/unicode/BidiParagraph;->getCharStart()I

    move-result p1

    invoke-static {v0, v1, p1}, Lcom/mta/tehreer/unicode/BidiParagraph;->access$100(JI)Lcom/mta/tehreer/unicode/BidiRun;

    move-result-object p1

    iput-object p1, p0, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterator;->run:Lcom/mta/tehreer/unicode/BidiRun;

    return-void
.end method


# virtual methods
.method public hasNext()Z
    .locals 1

    .line 232
    iget-object v0, p0, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterator;->run:Lcom/mta/tehreer/unicode/BidiRun;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()Lcom/mta/tehreer/unicode/BidiRun;
    .locals 4

    .line 237
    iget-object v0, p0, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterator;->run:Lcom/mta/tehreer/unicode/BidiRun;

    if-eqz v0, :cond_0

    .line 241
    iget-object v1, p0, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterator;->this$0:Lcom/mta/tehreer/unicode/BidiParagraph;

    iget-wide v1, v1, Lcom/mta/tehreer/unicode/BidiParagraph;->nativeParagraph:J

    iget v3, v0, Lcom/mta/tehreer/unicode/BidiRun;->charEnd:I

    invoke-static {v1, v2, v3}, Lcom/mta/tehreer/unicode/BidiParagraph;->access$100(JI)Lcom/mta/tehreer/unicode/BidiRun;

    move-result-object v1

    iput-object v1, p0, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterator;->run:Lcom/mta/tehreer/unicode/BidiRun;

    return-object v0

    .line 239
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 223
    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiParagraph$RunIterator;->next()Lcom/mta/tehreer/unicode/BidiRun;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 1

    .line 248
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
