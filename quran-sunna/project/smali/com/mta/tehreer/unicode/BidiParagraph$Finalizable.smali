.class final Lcom/mta/tehreer/unicode/BidiParagraph$Finalizable;
.super Lcom/mta/tehreer/unicode/BidiParagraph;
.source "BidiParagraph.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/unicode/BidiParagraph;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Finalizable"
.end annotation


# direct methods
.method constructor <init>(Lcom/mta/tehreer/unicode/BidiParagraph;)V
    .locals 0

    .line 45
    invoke-direct {p0, p1}, Lcom/mta/tehreer/unicode/BidiParagraph;-><init>(Lcom/mta/tehreer/unicode/BidiParagraph;)V

    return-void
.end method


# virtual methods
.method public dispose()V
    .locals 2

    .line 50
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "Attempt to dispose a finalizable object"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 56
    :try_start_0
    invoke-super {p0}, Lcom/mta/tehreer/unicode/BidiParagraph;->dispose()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 58
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_0
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 59
    throw v0
.end method
