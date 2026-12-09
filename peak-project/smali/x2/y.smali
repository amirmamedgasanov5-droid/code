.class public final Lx2/y;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Ljava/util/Iterator;
.implements LL4/a;


# instance fields
.field public I:I

.field public J:Z

.field public final synthetic K:Lx2/z;


# direct methods
.method public constructor <init>(Lx2/z;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx2/y;->K:Lx2/z;

    const/4 p1, -0x1

    iput p1, p0, Lx2/y;->I:I

    return-void
.end method


# virtual methods
.method public final hasNext()Z
    .locals 3

    iget v0, p0, Lx2/y;->I:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iget-object v2, p0, Lx2/y;->K:Lx2/z;

    iget-object v2, v2, Lx2/z;->R:LO/W;

    invoke-virtual {v2}, LO/W;->f()I

    move-result v2

    if-ge v0, v2, :cond_0

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    :goto_0
    return v1
.end method

.method public final next()Ljava/lang/Object;
    .locals 3

    invoke-virtual {p0}, Lx2/y;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, Lx2/y;->J:Z

    iget-object v1, p0, Lx2/y;->K:Lx2/z;

    iget-object v1, v1, Lx2/z;->R:LO/W;

    iget v2, p0, Lx2/y;->I:I

    add-int/2addr v2, v0

    iput v2, p0, Lx2/y;->I:I

    invoke-virtual {v1, v2}, LO/W;->g(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lx2/w;

    return-object v0

    :cond_0
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final remove()V
    .locals 5

    iget-boolean v0, p0, Lx2/y;->J:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lx2/y;->K:Lx2/z;

    iget-object v0, v0, Lx2/z;->R:LO/W;

    iget v1, p0, Lx2/y;->I:I

    invoke-virtual {v0, v1}, LO/W;->g(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lx2/w;

    const/4 v2, 0x0

    iput-object v2, v1, Lx2/w;->J:Lx2/z;

    iget v1, p0, Lx2/y;->I:I

    iget-object v2, v0, LO/W;->K:[Ljava/lang/Object;

    aget-object v3, v2, v1

    sget-object v4, LO/t;->c:Ljava/lang/Object;

    if-eq v3, v4, :cond_0

    aput-object v4, v2, v1

    const/4 v2, 0x1

    iput-boolean v2, v0, LO/W;->I:Z

    :cond_0
    add-int/lit8 v1, v1, -0x1

    iput v1, p0, Lx2/y;->I:I

    const/4 v0, 0x0

    iput-boolean v0, p0, Lx2/y;->J:Z

    return-void

    :cond_1
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "You must call next() before you can remove an element"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
