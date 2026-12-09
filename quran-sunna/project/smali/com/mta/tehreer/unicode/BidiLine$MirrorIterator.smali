.class Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;
.super Ljava/lang/Object;
.source "BidiLine.java"

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/mta/tehreer/unicode/BidiLine;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x2
    name = "MirrorIterator"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "Lcom/mta/tehreer/unicode/BidiPair;",
        ">;"
    }
.end annotation


# instance fields
.field locator:Lcom/mta/tehreer/unicode/BidiMirrorLocator;

.field pair:Lcom/mta/tehreer/unicode/BidiPair;

.field final synthetic this$0:Lcom/mta/tehreer/unicode/BidiLine;


# direct methods
.method constructor <init>(Lcom/mta/tehreer/unicode/BidiLine;)V
    .locals 1

    .line 201
    iput-object p1, p0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;->this$0:Lcom/mta/tehreer/unicode/BidiLine;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 202
    new-instance v0, Lcom/mta/tehreer/unicode/BidiMirrorLocator;

    invoke-direct {v0}, Lcom/mta/tehreer/unicode/BidiMirrorLocator;-><init>()V

    iput-object v0, p0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;->locator:Lcom/mta/tehreer/unicode/BidiMirrorLocator;

    .line 203
    iget-object v0, p0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;->locator:Lcom/mta/tehreer/unicode/BidiMirrorLocator;

    invoke-virtual {v0, p1}, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->loadLine(Lcom/mta/tehreer/unicode/BidiLine;)V

    .line 205
    iget-object p1, p0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;->locator:Lcom/mta/tehreer/unicode/BidiMirrorLocator;

    invoke-virtual {p1}, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->nextPair()Lcom/mta/tehreer/unicode/BidiPair;

    move-result-object p1

    iput-object p1, p0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;->pair:Lcom/mta/tehreer/unicode/BidiPair;

    return-void
.end method


# virtual methods
.method protected finalize()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Throwable;
        }
    .end annotation

    .line 232
    :try_start_0
    iget-object v0, p0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;->locator:Lcom/mta/tehreer/unicode/BidiMirrorLocator;

    invoke-virtual {v0}, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->dispose()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 234
    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    return-void

    :catchall_0
    move-exception v0

    invoke-super {p0}, Ljava/lang/Object;->finalize()V

    .line 235
    throw v0
.end method

.method public hasNext()Z
    .locals 1

    .line 210
    iget-object v0, p0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;->pair:Lcom/mta/tehreer/unicode/BidiPair;

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method

.method public next()Lcom/mta/tehreer/unicode/BidiPair;
    .locals 2

    .line 215
    iget-object v0, p0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;->pair:Lcom/mta/tehreer/unicode/BidiPair;

    if-eqz v0, :cond_0

    .line 219
    iget-object v1, p0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;->locator:Lcom/mta/tehreer/unicode/BidiMirrorLocator;

    invoke-virtual {v1}, Lcom/mta/tehreer/unicode/BidiMirrorLocator;->nextPair()Lcom/mta/tehreer/unicode/BidiPair;

    move-result-object v1

    iput-object v1, p0, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;->pair:Lcom/mta/tehreer/unicode/BidiPair;

    return-object v0

    .line 217
    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public bridge synthetic next()Ljava/lang/Object;
    .locals 1

    .line 197
    invoke-virtual {p0}, Lcom/mta/tehreer/unicode/BidiLine$MirrorIterator;->next()Lcom/mta/tehreer/unicode/BidiPair;

    move-result-object v0

    return-object v0
.end method

.method public remove()V
    .locals 1

    .line 226
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
