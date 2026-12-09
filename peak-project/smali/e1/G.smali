.class public final Le1/G;
.super Ljava/lang/Object;
.source "SourceFile"

# interfaces
.implements Le1/f0;


# instance fields
.field public final a:LO/z;

.field public final synthetic b:Le1/H;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Le1/H;Ljava/lang/Object;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le1/G;->b:Le1/H;

    iput-object p2, p0, Le1/G;->c:Ljava/lang/Object;

    sget-object p1, LO/o;->a:[I

    new-instance p1, LO/z;

    invoke-direct {p1}, LO/z;-><init>()V

    iput-object p1, p0, Le1/G;->a:LO/z;

    return-void
.end method


# virtual methods
.method public final a()V
    .locals 6

    iget-object v0, p0, Le1/G;->c:Ljava/lang/Object;

    iget-object v1, p0, Le1/G;->b:Le1/H;

    invoke-virtual {v1}, Le1/H;->d()V

    iget-object v2, v1, Le1/H;->R:LO/L;

    invoke-virtual {v2, v0}, LO/L;->k(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg1/I;

    if-eqz v0, :cond_3

    iget v2, v1, Le1/H;->W:I

    if-lez v2, :cond_0

    goto :goto_0

    :cond_0
    const-string v2, "No pre-composed items to dispose"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_0
    iget-object v2, v1, Le1/H;->I:Lg1/I;

    invoke-virtual {v2}, Lg1/I;->o()Ljava/util/List;

    move-result-object v3

    check-cast v3, LO/F;

    iget-object v3, v3, LO/F;->J:Ljava/lang/Object;

    check-cast v3, Lx0/b;

    invoke-virtual {v3, v0}, Lx0/b;->j(Ljava/lang/Object;)I

    move-result v3

    invoke-virtual {v2}, Lg1/I;->o()Ljava/util/List;

    move-result-object v4

    check-cast v4, LO/F;

    iget-object v4, v4, LO/F;->J:Ljava/lang/Object;

    check-cast v4, Lx0/b;

    iget v4, v4, Lx0/b;->K:I

    iget v5, v1, Le1/H;->W:I

    sub-int/2addr v4, v5

    if-lt v3, v4, :cond_1

    goto :goto_1

    :cond_1
    const-string v4, "Item is not in pre-composed item range"

    invoke-static {v4}, Ld1/a;->b(Ljava/lang/String;)V

    :goto_1
    iget v4, v1, Le1/H;->V:I

    const/4 v5, 0x1

    add-int/2addr v4, v5

    iput v4, v1, Le1/H;->V:I

    iget v4, v1, Le1/H;->W:I

    add-int/lit8 v4, v4, -0x1

    iput v4, v1, Le1/H;->W:I

    iget-object v4, v1, Le1/H;->N:LO/L;

    invoke-virtual {v4, v0}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le1/A;

    if-eqz v0, :cond_2

    invoke-static {v0}, Le1/H;->a(Le1/A;)V

    :cond_2
    invoke-virtual {v2}, Lg1/I;->o()Ljava/util/List;

    move-result-object v0

    check-cast v0, LO/F;

    iget-object v0, v0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v0, v0, Lx0/b;->K:I

    iget v4, v1, Le1/H;->W:I

    sub-int/2addr v0, v4

    iget v4, v1, Le1/H;->V:I

    sub-int/2addr v0, v4

    iput-boolean v5, v2, Lg1/I;->X:Z

    invoke-virtual {v2, v3, v0, v5}, Lg1/I;->L(III)V

    const/4 v3, 0x0

    iput-boolean v3, v2, Lg1/I;->X:Z

    invoke-virtual {v1, v0}, Le1/H;->b(I)V

    :cond_3
    return-void
.end method

.method public final b(LE0/e;)V
    .locals 12

    iget-object v0, p0, Le1/G;->b:Le1/H;

    iget-object v0, v0, Le1/H;->R:LO/L;

    iget-object v1, p0, Le1/G;->c:Ljava/lang/Object;

    invoke-virtual {v0, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg1/I;

    if-eqz v0, :cond_e

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    if-eqz v0, :cond_e

    iget-object v0, v0, Lg1/f0;->f:LH0/p;

    if-eqz v0, :cond_e

    iget-object v1, v0, LH0/p;->I:LH0/p;

    iget-boolean v1, v1, LH0/p;->V:Z

    if-nez v1, :cond_0

    const-string v1, "visitSubtreeIf called on an unattached node"

    invoke-static {v1}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    new-instance v1, Lx0/b;

    const/16 v2, 0x10

    new-array v3, v2, [LH0/p;

    invoke-direct {v1, v3}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object v0, v0, LH0/p;->I:LH0/p;

    iget-object v3, v0, LH0/p;->N:LH0/p;

    if-nez v3, :cond_1

    invoke-static {v1, v0}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_0

    :cond_1
    invoke-virtual {v1, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_2
    :goto_0
    iget v0, v1, Lx0/b;->K:I

    if-eqz v0, :cond_e

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {v1, v0}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, LH0/p;

    iget v3, v0, LH0/p;->L:I

    const/high16 v4, 0x40000

    and-int/2addr v3, v4

    if-eqz v3, :cond_d

    move-object v3, v0

    :goto_1
    if-eqz v3, :cond_d

    iget v5, v3, LH0/p;->K:I

    and-int/2addr v5, v4

    if-eqz v5, :cond_c

    const/4 v5, 0x0

    move-object v6, v3

    move-object v7, v5

    :goto_2
    if-eqz v6, :cond_c

    instance-of v8, v6, Lg1/G0;

    if-eqz v8, :cond_5

    check-cast v6, Lg1/G0;

    invoke-interface {v6}, Lg1/G0;->Q()Ljava/lang/Object;

    move-result-object v8

    const-string v9, "androidx.compose.foundation.lazy.layout.TraversablePrefetchStateNode"

    invoke-virtual {v9, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v8

    sget-object v9, Lg1/F0;->J:Lg1/F0;

    if-eqz v8, :cond_3

    invoke-virtual {p1, v6}, LE0/e;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-object v6, v9

    goto :goto_3

    :cond_3
    sget-object v6, Lg1/F0;->I:Lg1/F0;

    :goto_3
    sget-object v8, Lg1/F0;->K:Lg1/F0;

    if-ne v6, v8, :cond_4

    goto :goto_7

    :cond_4
    if-eq v6, v9, :cond_2

    goto :goto_6

    :cond_5
    iget v8, v6, LH0/p;->K:I

    and-int/2addr v8, v4

    if-eqz v8, :cond_b

    instance-of v8, v6, Lg1/n;

    if-eqz v8, :cond_b

    move-object v8, v6

    check-cast v8, Lg1/n;

    iget-object v8, v8, Lg1/n;->X:LH0/p;

    const/4 v9, 0x0

    :goto_4
    const/4 v10, 0x1

    if-eqz v8, :cond_a

    iget v11, v8, LH0/p;->K:I

    and-int/2addr v11, v4

    if-eqz v11, :cond_9

    add-int/lit8 v9, v9, 0x1

    if-ne v9, v10, :cond_6

    move-object v6, v8

    goto :goto_5

    :cond_6
    if-nez v7, :cond_7

    new-instance v7, Lx0/b;

    new-array v10, v2, [LH0/p;

    invoke-direct {v7, v10}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_7
    if-eqz v6, :cond_8

    invoke-virtual {v7, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v6, v5

    :cond_8
    invoke-virtual {v7, v8}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_9
    :goto_5
    iget-object v8, v8, LH0/p;->N:LH0/p;

    goto :goto_4

    :cond_a
    if-ne v9, v10, :cond_b

    goto :goto_2

    :cond_b
    :goto_6
    invoke-static {v7}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v6

    goto :goto_2

    :cond_c
    iget-object v3, v3, LH0/p;->N:LH0/p;

    goto :goto_1

    :cond_d
    invoke-static {v1, v0}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto/16 :goto_0

    :cond_e
    :goto_7
    return-void
.end method

.method public final c(I)J
    .locals 6

    iget-object v0, p0, Le1/G;->b:Le1/H;

    iget-object v0, v0, Le1/H;->R:LO/L;

    iget-object v1, p0, Le1/G;->c:Ljava/lang/Object;

    invoke-virtual {v0, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg1/I;

    if-eqz v0, :cond_2

    invoke-virtual {v0}, Lg1/I;->H()Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lg1/I;->n()Ljava/util/List;

    move-result-object v1

    check-cast v1, LO/F;

    iget-object v1, v1, LO/F;->J:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    iget v1, v1, Lx0/b;->K:I

    if-ltz p1, :cond_0

    if-lt p1, v1, :cond_1

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Index ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ") is out of bound of [0, "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ld1/a;->d(Ljava/lang/String;)V

    :cond_1
    iget-object v1, p0, Le1/G;->a:LO/z;

    invoke-virtual {v1, p1}, LO/z;->b(I)Z

    move-result v1

    if-eqz v1, :cond_2

    invoke-virtual {v0}, Lg1/I;->n()Ljava/util/List;

    move-result-object v1

    check-cast v1, LO/F;

    invoke-virtual {v1, p1}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg1/I;

    iget-object v1, v1, Lg1/I;->n0:Lg1/M;

    iget-object v1, v1, Lg1/M;->p:Lg1/a0;

    iget v1, v1, Le1/X;->I:I

    invoke-virtual {v0}, Lg1/I;->n()Ljava/util/List;

    move-result-object v0

    check-cast v0, LO/F;

    invoke-virtual {v0, p1}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lg1/I;

    iget-object p1, p1, Lg1/I;->n0:Lg1/M;

    iget-object p1, p1, Lg1/M;->p:Lg1/a0;

    iget p1, p1, Le1/X;->J:I

    int-to-long v0, v1

    const/16 v2, 0x20

    shl-long/2addr v0, v2

    int-to-long v2, p1

    const-wide v4, 0xffffffffL

    and-long/2addr v2, v4

    or-long/2addr v0, v2

    return-wide v0

    :cond_2
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final d(IJ)V
    .locals 5

    iget-object v0, p0, Le1/G;->b:Le1/H;

    iget-object v1, v0, Le1/H;->R:LO/L;

    iget-object v2, p0, Le1/G;->c:Ljava/lang/Object;

    invoke-virtual {v1, v2}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg1/I;

    if-eqz v1, :cond_3

    invoke-virtual {v1}, Lg1/I;->H()Z

    move-result v2

    if-eqz v2, :cond_3

    invoke-virtual {v1}, Lg1/I;->n()Ljava/util/List;

    move-result-object v2

    check-cast v2, LO/F;

    iget-object v2, v2, LO/F;->J:Ljava/lang/Object;

    check-cast v2, Lx0/b;

    iget v2, v2, Lx0/b;->K:I

    if-ltz p1, :cond_0

    if-lt p1, v2, :cond_1

    :cond_0
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Index ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, ") is out of bound of [0, "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const/16 v2, 0x29

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ld1/a;->d(Ljava/lang/String;)V

    :cond_1
    invoke-virtual {v1}, Lg1/I;->I()Z

    move-result v2

    if-eqz v2, :cond_2

    const-string v2, "Pre-measure called on node that is not placed"

    invoke-static {v2}, Ld1/a;->a(Ljava/lang/String;)V

    :cond_2
    const/4 v2, 0x1

    iget-object v0, v0, Le1/H;->I:Lg1/I;

    iput-boolean v2, v0, Lg1/I;->X:Z

    invoke-static {v1}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v2

    invoke-virtual {v1}, Lg1/I;->n()Ljava/util/List;

    move-result-object v1

    check-cast v1, LO/F;

    invoke-virtual {v1, p1}, LO/F;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lg1/I;

    check-cast v2, Lh1/v;

    invoke-virtual {v2, v1, p2, p3}, Lh1/v;->t(Lg1/I;J)V

    const/4 p2, 0x0

    iput-boolean p2, v0, Lg1/I;->X:Z

    iget-object p2, p0, Le1/G;->a:LO/z;

    invoke-virtual {p2, p1}, LO/z;->a(I)Z

    :cond_3
    return-void
.end method

.method public final e()I
    .locals 2

    iget-object v0, p0, Le1/G;->b:Le1/H;

    iget-object v0, v0, Le1/H;->R:LO/L;

    iget-object v1, p0, Le1/G;->c:Ljava/lang/Object;

    invoke-virtual {v0, v1}, LO/L;->g(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lg1/I;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lg1/I;->n()Ljava/util/List;

    move-result-object v0

    check-cast v0, LO/F;

    iget-object v0, v0, LO/F;->J:Ljava/lang/Object;

    check-cast v0, Lx0/b;

    iget v0, v0, Lx0/b;->K:I

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    :goto_0
    return v0
.end method
