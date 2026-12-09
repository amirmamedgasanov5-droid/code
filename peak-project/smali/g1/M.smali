.class public final Lg1/M;
.super Ljava/lang/Object;
.source "SourceFile"


# instance fields
.field public final a:Lg1/I;

.field public b:Z

.field public c:Z

.field public d:Lg1/E;

.field public e:Z

.field public f:Z

.field public g:Z

.field public h:I

.field public i:I

.field public j:Z

.field public k:Z

.field public l:I

.field public m:Z

.field public n:Z

.field public o:I

.field public final p:Lg1/a0;

.field public q:Lg1/W;


# direct methods
.method public constructor <init>(Lg1/I;)V
    .locals 0

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg1/M;->a:Lg1/I;

    sget-object p1, Lg1/E;->M:Lg1/E;

    iput-object p1, p0, Lg1/M;->d:Lg1/E;

    new-instance p1, Lg1/a0;

    invoke-direct {p1, p0}, Lg1/a0;-><init>(Lg1/M;)V

    iput-object p1, p0, Lg1/M;->p:Lg1/a0;

    return-void
.end method


# virtual methods
.method public final a()Lg1/j0;
    .locals 1

    iget-object v0, p0, Lg1/M;->a:Lg1/I;

    iget-object v0, v0, Lg1/I;->m0:Lg1/f0;

    iget-object v0, v0, Lg1/f0;->d:Lg1/j0;

    return-object v0
.end method

.method public final b()V
    .locals 4

    iget-object v0, p0, Lg1/M;->a:Lg1/I;

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    iget-object v0, v0, Lg1/M;->d:Lg1/E;

    sget-object v1, Lg1/E;->K:Lg1/E;

    sget-object v2, Lg1/E;->L:Lg1/E;

    const/4 v3, 0x1

    if-eq v0, v1, :cond_0

    if-ne v0, v2, :cond_2

    :cond_0
    iget-object v1, p0, Lg1/M;->p:Lg1/a0;

    iget-boolean v1, v1, Lg1/a0;->j0:Z

    if-eqz v1, :cond_1

    invoke-virtual {p0, v3}, Lg1/M;->g(Z)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0, v3}, Lg1/M;->f(Z)V

    :cond_2
    :goto_0
    if-ne v0, v2, :cond_4

    iget-object v0, p0, Lg1/M;->q:Lg1/W;

    if-eqz v0, :cond_3

    iget-boolean v0, v0, Lg1/W;->d0:Z

    if-ne v0, v3, :cond_3

    invoke-virtual {p0, v3}, Lg1/M;->i(Z)V

    goto :goto_1

    :cond_3
    invoke-virtual {p0, v3}, Lg1/M;->h(Z)V

    :cond_4
    :goto_1
    return-void
.end method

.method public final c(J)V
    .locals 5

    iget-object v0, p0, Lg1/M;->q:Lg1/W;

    if-eqz v0, :cond_2

    sget-object v1, Lg1/E;->J:Lg1/E;

    iget-object v2, v0, Lg1/W;->N:Lg1/M;

    iput-object v1, v2, Lg1/M;->d:Lg1/E;

    const/4 v1, 0x0

    iput-boolean v1, v2, Lg1/M;->e:Z

    iget-object v1, v2, Lg1/M;->a:Lg1/I;

    invoke-static {v1}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v3

    check-cast v3, Lh1/v;

    invoke-virtual {v3}, Lh1/v;->getSnapshotObserver()Lg1/u0;

    move-result-object v3

    new-instance v4, Lg1/U;

    invoke-direct {v4, v0, p1, p2}, Lg1/U;-><init>(Lg1/W;J)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p1, v1, Lg1/I;->O:Lg1/I;

    if-eqz p1, :cond_0

    iget-object p1, v3, Lg1/u0;->b:Lg1/e;

    invoke-virtual {v3, v1, p1, v4}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    goto :goto_0

    :cond_0
    iget-object p1, v3, Lg1/u0;->c:Lg1/e;

    invoke-virtual {v3, v1, p1, v4}, Lg1/u0;->a(Lg1/t0;LK4/c;LK4/a;)V

    :goto_0
    const/4 p1, 0x1

    iput-boolean p1, v2, Lg1/M;->f:Z

    iput-boolean p1, v2, Lg1/M;->g:Z

    invoke-static {v1}, Lg1/f;->s(Lg1/I;)Z

    move-result p2

    iget-object v0, v2, Lg1/M;->p:Lg1/a0;

    if-eqz p2, :cond_1

    iput-boolean p1, v0, Lg1/a0;->e0:Z

    iput-boolean p1, v0, Lg1/a0;->f0:Z

    goto :goto_1

    :cond_1
    iput-boolean p1, v0, Lg1/a0;->d0:Z

    :goto_1
    sget-object p1, Lg1/E;->M:Lg1/E;

    iput-object p1, v2, Lg1/M;->d:Lg1/E;

    :cond_2
    return-void
.end method

.method public final d(I)V
    .locals 3

    iget v0, p0, Lg1/M;->l:I

    iput p1, p0, Lg1/M;->l:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-nez p1, :cond_1

    move v1, v2

    :cond_1
    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_4

    if-nez p1, :cond_3

    iget p1, v0, Lg1/M;->l:I

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Lg1/M;->d(I)V

    goto :goto_2

    :cond_3
    iget p1, v0, Lg1/M;->l:I

    add-int/2addr p1, v2

    invoke-virtual {v0, p1}, Lg1/M;->d(I)V

    :cond_4
    :goto_2
    return-void
.end method

.method public final e(I)V
    .locals 3

    iget v0, p0, Lg1/M;->o:I

    iput p1, p0, Lg1/M;->o:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-nez v0, :cond_0

    move v0, v2

    goto :goto_0

    :cond_0
    move v0, v1

    :goto_0
    if-nez p1, :cond_1

    move v1, v2

    :cond_1
    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lg1/M;->a:Lg1/I;

    invoke-virtual {v0}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, v0, Lg1/I;->n0:Lg1/M;

    goto :goto_1

    :cond_2
    const/4 v0, 0x0

    :goto_1
    if-eqz v0, :cond_4

    if-nez p1, :cond_3

    iget p1, v0, Lg1/M;->o:I

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {v0, p1}, Lg1/M;->e(I)V

    goto :goto_2

    :cond_3
    iget p1, v0, Lg1/M;->o:I

    add-int/2addr p1, v2

    invoke-virtual {v0, p1}, Lg1/M;->e(I)V

    :cond_4
    :goto_2
    return-void
.end method

.method public final f(Z)V
    .locals 1

    iget-boolean v0, p0, Lg1/M;->k:Z

    if-eq v0, p1, :cond_1

    iput-boolean p1, p0, Lg1/M;->k:Z

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lg1/M;->j:Z

    if-nez v0, :cond_0

    iget p1, p0, Lg1/M;->l:I

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lg1/M;->d(I)V

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    iget-boolean p1, p0, Lg1/M;->j:Z

    if-nez p1, :cond_1

    iget p1, p0, Lg1/M;->l:I

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lg1/M;->d(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final g(Z)V
    .locals 1

    iget-boolean v0, p0, Lg1/M;->j:Z

    if-eq v0, p1, :cond_1

    iput-boolean p1, p0, Lg1/M;->j:Z

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lg1/M;->k:Z

    if-nez v0, :cond_0

    iget p1, p0, Lg1/M;->l:I

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lg1/M;->d(I)V

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    iget-boolean p1, p0, Lg1/M;->k:Z

    if-nez p1, :cond_1

    iget p1, p0, Lg1/M;->l:I

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lg1/M;->d(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final h(Z)V
    .locals 1

    iget-boolean v0, p0, Lg1/M;->n:Z

    if-eq v0, p1, :cond_1

    iput-boolean p1, p0, Lg1/M;->n:Z

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lg1/M;->m:Z

    if-nez v0, :cond_0

    iget p1, p0, Lg1/M;->o:I

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lg1/M;->e(I)V

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    iget-boolean p1, p0, Lg1/M;->m:Z

    if-nez p1, :cond_1

    iget p1, p0, Lg1/M;->o:I

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lg1/M;->e(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final i(Z)V
    .locals 1

    iget-boolean v0, p0, Lg1/M;->m:Z

    if-eq v0, p1, :cond_1

    iput-boolean p1, p0, Lg1/M;->m:Z

    if-eqz p1, :cond_0

    iget-boolean v0, p0, Lg1/M;->n:Z

    if-nez v0, :cond_0

    iget p1, p0, Lg1/M;->o:I

    add-int/lit8 p1, p1, 0x1

    invoke-virtual {p0, p1}, Lg1/M;->e(I)V

    goto :goto_0

    :cond_0
    if-nez p1, :cond_1

    iget-boolean p1, p0, Lg1/M;->n:Z

    if-nez p1, :cond_1

    iget p1, p0, Lg1/M;->o:I

    add-int/lit8 p1, p1, -0x1

    invoke-virtual {p0, p1}, Lg1/M;->e(I)V

    :cond_1
    :goto_0
    return-void
.end method

.method public final j()V
    .locals 6

    iget-object v0, p0, Lg1/M;->p:Lg1/a0;

    iget-object v1, v0, Lg1/a0;->a0:Ljava/lang/Object;

    const/4 v2, 0x7

    const/4 v3, 0x0

    iget-object v4, p0, Lg1/M;->a:Lg1/I;

    iget-object v5, v0, Lg1/a0;->N:Lg1/M;

    if-nez v1, :cond_0

    invoke-virtual {v5}, Lg1/M;->a()Lg1/j0;

    move-result-object v1

    invoke-virtual {v1}, Lg1/j0;->U()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_0

    goto :goto_0

    :cond_0
    iget-boolean v1, v0, Lg1/a0;->Z:Z

    if-nez v1, :cond_1

    goto :goto_0

    :cond_1
    iput-boolean v3, v0, Lg1/a0;->Z:Z

    invoke-virtual {v5}, Lg1/M;->a()Lg1/j0;

    move-result-object v1

    invoke-virtual {v1}, Lg1/j0;->U()Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lg1/a0;->a0:Ljava/lang/Object;

    invoke-virtual {v4}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_2

    invoke-static {v0, v3, v2}, Lg1/I;->X(Lg1/I;ZI)V

    :cond_2
    :goto_0
    iget-object v0, p0, Lg1/M;->q:Lg1/W;

    if-eqz v0, :cond_6

    iget-object v1, v0, Lg1/W;->f0:Ljava/lang/Object;

    iget-object v5, v0, Lg1/W;->N:Lg1/M;

    if-nez v1, :cond_3

    invoke-virtual {v5}, Lg1/M;->a()Lg1/j0;

    move-result-object v1

    invoke-virtual {v1}, Lg1/j0;->r1()Lg1/S;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v1, v1, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v1}, Lg1/j0;->U()Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_3

    goto :goto_1

    :cond_3
    iget-boolean v1, v0, Lg1/W;->e0:Z

    if-nez v1, :cond_4

    goto :goto_1

    :cond_4
    iput-boolean v3, v0, Lg1/W;->e0:Z

    invoke-virtual {v5}, Lg1/M;->a()Lg1/j0;

    move-result-object v1

    invoke-virtual {v1}, Lg1/j0;->r1()Lg1/S;

    move-result-object v1

    invoke-static {v1}, Lkotlin/jvm/internal/k;->d(Ljava/lang/Object;)V

    iget-object v1, v1, Lg1/S;->W:Lg1/j0;

    invoke-virtual {v1}, Lg1/j0;->U()Ljava/lang/Object;

    move-result-object v1

    iput-object v1, v0, Lg1/W;->f0:Ljava/lang/Object;

    invoke-static {v4}, Lg1/f;->s(Lg1/I;)Z

    move-result v0

    if-eqz v0, :cond_5

    invoke-virtual {v4}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-static {v0, v3, v2}, Lg1/I;->X(Lg1/I;ZI)V

    goto :goto_1

    :cond_5
    invoke-virtual {v4}, Lg1/I;->u()Lg1/I;

    move-result-object v0

    if-eqz v0, :cond_6

    invoke-static {v0, v3, v2}, Lg1/I;->V(Lg1/I;ZI)V

    :cond_6
    :goto_1
    return-void
.end method
