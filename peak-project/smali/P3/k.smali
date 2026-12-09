.class public final LP3/k;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;


# instance fields
.field public I:I

.field public J:I

.field public K:I

.field public final synthetic L:LP3/o;

.field public final synthetic M:I

.field public final synthetic N:LP3/o;


# direct methods
.method public constructor <init>(LP3/o;I)V
    .locals 0

    iput p2, p0, LP3/k;->M:I

    iput-object p1, p0, LP3/k;->N:LP3/o;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, LP3/k;->L:LP3/o;

    iget p2, p1, LP3/o;->M:I

    iput p2, p0, LP3/k;->I:I

    invoke-virtual {p1}, LP3/o;->isEmpty()Z

    move-result p1

    const/4 p2, -0x1

    if-eqz p1, :cond_0

    move p1, p2

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    :goto_0
    iput p1, p0, LP3/k;->J:I

    iput p2, p0, LP3/k;->K:I

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .locals 1

    iget v0, p0, LP3/k;->J:I

    if-ltz v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .locals 4

    iget-object v0, p0, LP3/k;->N:LP3/o;

    iget-object v1, p0, LP3/k;->L:LP3/o;

    iget v2, v1, LP3/o;->M:I

    iget v3, p0, LP3/k;->I:I

    if-ne v2, v3, :cond_2

    invoke-virtual {p0}, LP3/k;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    iget v2, p0, LP3/k;->J:I

    iput v2, p0, LP3/k;->K:I

    iget v3, p0, LP3/k;->M:I

    packed-switch v3, :pswitch_data_0

    sget-object v3, LP3/o;->R:Ljava/lang/Object;

    invoke-virtual {v0}, LP3/o;->c()[Ljava/lang/Object;

    move-result-object v0

    aget-object v0, v0, v2

    goto :goto_0

    :pswitch_0
    new-instance v3, LP3/m;

    invoke-direct {v3, v0, v2}, LP3/m;-><init>(LP3/o;I)V

    move-object v0, v3

    goto :goto_0

    :pswitch_1
    sget-object v3, LP3/o;->R:Ljava/lang/Object;

    invoke-virtual {v0}, LP3/o;->b()[Ljava/lang/Object;

    move-result-object v0

    aget-object v0, v0, v2

    :goto_0
    iget v2, p0, LP3/k;->J:I

    add-int/lit8 v2, v2, 0x1

    iget v1, v1, LP3/o;->N:I

    if-ge v2, v1, :cond_0

    goto :goto_1

    :cond_0
    const/4 v2, -0x1

    :goto_1
    iput v2, p0, LP3/k;->J:I

    return-object v0

    :cond_1
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_2
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method public final remove()V
    .locals 4

    iget-object v0, p0, LP3/k;->L:LP3/o;

    iget v1, v0, LP3/o;->M:I

    iget v2, p0, LP3/k;->I:I

    if-ne v1, v2, :cond_2

    iget v1, p0, LP3/k;->K:I

    if-ltz v1, :cond_0

    const/4 v3, 0x1

    goto :goto_0

    :cond_0
    const/4 v3, 0x0

    :goto_0
    if-eqz v3, :cond_1

    add-int/lit8 v2, v2, 0x20

    iput v2, p0, LP3/k;->I:I

    invoke-virtual {v0}, LP3/o;->b()[Ljava/lang/Object;

    move-result-object v2

    aget-object v1, v2, v1

    invoke-virtual {v0, v1}, LP3/o;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget v0, p0, LP3/k;->J:I

    const/4 v1, -0x1

    add-int/2addr v0, v1

    iput v0, p0, LP3/k;->J:I

    iput v1, p0, LP3/k;->K:I

    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no calls to next() since the last call to remove()"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method
