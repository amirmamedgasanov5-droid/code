.class public final LF0/I;
.super LF0/d;
.source "SourceFile"


# instance fields
.field public final o:LF0/d;

.field public final p:Z

.field public final q:Z

.field public r:LK4/c;

.field public s:LK4/c;

.field public final t:J


# direct methods
.method public constructor <init>(LF0/d;LK4/c;LK4/c;ZZ)V
    .locals 7

    sget-object v0, LF0/q;->a:LE0/g;

    sget-object v4, LF0/n;->M:LF0/n;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, LF0/d;->y()LK4/c;

    move-result-object v0

    if-nez v0, :cond_1

    :cond_0
    sget-object v0, LF0/q;->j:LF0/c;

    iget-object v0, v0, LF0/d;->e:LK4/c;

    :cond_1
    invoke-static {p2, v0, p4}, LF0/q;->l(LK4/c;LK4/c;Z)LK4/c;

    move-result-object v5

    if-eqz p1, :cond_2

    invoke-virtual {p1}, LF0/d;->i()LK4/c;

    move-result-object p2

    if-nez p2, :cond_3

    :cond_2
    sget-object p2, LF0/q;->j:LF0/c;

    iget-object p2, p2, LF0/d;->f:LK4/c;

    :cond_3
    invoke-static {p3, p2}, LF0/q;->b(LK4/c;LK4/c;)LK4/c;

    move-result-object v6

    const-wide/16 v2, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, LF0/d;-><init>(JLF0/n;LK4/c;LK4/c;)V

    iput-object p1, p0, LF0/I;->o:LF0/d;

    iput-boolean p4, p0, LF0/I;->p:Z

    iput-boolean p5, p0, LF0/I;->q:Z

    iget-object p1, p0, LF0/d;->e:LK4/c;

    iput-object p1, p0, LF0/I;->r:LK4/c;

    iget-object p1, p0, LF0/d;->f:LK4/c;

    iput-object p1, p0, LF0/I;->s:LK4/c;

    invoke-static {}, LD0/m;->b()J

    move-result-wide p1

    iput-wide p1, p0, LF0/I;->t:J

    return-void
.end method


# virtual methods
.method public final B(LO/M;)V
    .locals 0

    invoke-static {}, LF0/w;->h()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final C(LK4/c;LK4/c;)LF0/d;
    .locals 8

    iget-object v0, p0, LF0/I;->r:LK4/c;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, LF0/q;->l(LK4/c;LK4/c;Z)LK4/c;

    move-result-object v4

    iget-object p1, p0, LF0/I;->s:LK4/c;

    invoke-static {p2, p1}, LF0/q;->b(LK4/c;LK4/c;)LK4/c;

    move-result-object v5

    iget-boolean p1, p0, LF0/I;->p:Z

    if-nez p1, :cond_0

    invoke-virtual {p0}, LF0/I;->D()LF0/d;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2, v5}, LF0/d;->C(LK4/c;LK4/c;)LF0/d;

    move-result-object v3

    new-instance p1, LF0/I;

    const/4 v6, 0x0

    const/4 v7, 0x1

    move-object v2, p1

    invoke-direct/range {v2 .. v7}, LF0/I;-><init>(LF0/d;LK4/c;LK4/c;ZZ)V

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, LF0/I;->D()LF0/d;

    move-result-object p1

    invoke-virtual {p1, v4, v5}, LF0/d;->C(LK4/c;LK4/c;)LF0/d;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public final D()LF0/d;
    .locals 1

    iget-object v0, p0, LF0/I;->o:LF0/d;

    if-nez v0, :cond_0

    sget-object v0, LF0/q;->j:LF0/c;

    :cond_0
    return-object v0
.end method

.method public final c()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, LF0/h;->c:Z

    iget-boolean v0, p0, LF0/I;->q:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, LF0/I;->o:LF0/d;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LF0/d;->c()V

    :cond_0
    return-void
.end method

.method public final d()LF0/n;
    .locals 1

    invoke-virtual {p0}, LF0/I;->D()LF0/d;

    move-result-object v0

    invoke-virtual {v0}, LF0/h;->d()LF0/n;

    move-result-object v0

    return-object v0
.end method

.method public final e()LK4/c;
    .locals 1

    iget-object v0, p0, LF0/I;->r:LK4/c;

    return-object v0
.end method

.method public final f()Z
    .locals 1

    invoke-virtual {p0}, LF0/I;->D()LF0/d;

    move-result-object v0

    invoke-virtual {v0}, LF0/d;->f()Z

    move-result v0

    return v0
.end method

.method public final g()J
    .locals 2

    invoke-virtual {p0}, LF0/I;->D()LF0/d;

    move-result-object v0

    invoke-virtual {v0}, LF0/h;->g()J

    move-result-wide v0

    return-wide v0
.end method

.method public final h()I
    .locals 1

    invoke-virtual {p0}, LF0/I;->D()LF0/d;

    move-result-object v0

    invoke-virtual {v0}, LF0/d;->h()I

    move-result v0

    return v0
.end method

.method public final i()LK4/c;
    .locals 1

    iget-object v0, p0, LF0/I;->s:LK4/c;

    return-object v0
.end method

.method public final k()V
    .locals 1

    invoke-static {}, LF0/w;->h()V

    const/4 v0, 0x0

    throw v0
.end method

.method public final l()V
    .locals 1

    invoke-static {}, LF0/w;->h()V

    const/4 v0, 0x0

    throw v0
.end method

.method public final m()V
    .locals 1

    invoke-virtual {p0}, LF0/I;->D()LF0/d;

    move-result-object v0

    invoke-virtual {v0}, LF0/d;->m()V

    return-void
.end method

.method public final n(LF0/D;)V
    .locals 1

    invoke-virtual {p0}, LF0/I;->D()LF0/d;

    move-result-object v0

    invoke-virtual {v0, p1}, LF0/d;->n(LF0/D;)V

    return-void
.end method

.method public final r(LF0/n;)V
    .locals 0

    invoke-static {}, LF0/w;->h()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final s(J)V
    .locals 0

    invoke-static {}, LF0/w;->h()V

    const/4 p1, 0x0

    throw p1
.end method

.method public final t(I)V
    .locals 1

    invoke-virtual {p0}, LF0/I;->D()LF0/d;

    move-result-object v0

    invoke-virtual {v0, p1}, LF0/d;->t(I)V

    return-void
.end method

.method public final u(LK4/c;)LF0/h;
    .locals 3

    iget-object v0, p0, LF0/I;->r:LK4/c;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, LF0/q;->l(LK4/c;LK4/c;Z)LK4/c;

    move-result-object p1

    iget-boolean v0, p0, LF0/I;->p:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, LF0/I;->D()LF0/d;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, LF0/d;->u(LK4/c;)LF0/h;

    move-result-object v0

    invoke-static {v0, p1, v1}, LF0/q;->h(LF0/h;LK4/c;Z)LF0/h;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, LF0/I;->D()LF0/d;

    move-result-object v0

    invoke-virtual {v0, p1}, LF0/d;->u(LK4/c;)LF0/h;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public final w()LF0/w;
    .locals 1

    invoke-virtual {p0}, LF0/I;->D()LF0/d;

    move-result-object v0

    invoke-virtual {v0}, LF0/d;->w()LF0/w;

    move-result-object v0

    return-object v0
.end method

.method public final x()LO/M;
    .locals 1

    invoke-virtual {p0}, LF0/I;->D()LF0/d;

    move-result-object v0

    invoke-virtual {v0}, LF0/d;->x()LO/M;

    move-result-object v0

    return-object v0
.end method

.method public final y()LK4/c;
    .locals 1

    iget-object v0, p0, LF0/I;->r:LK4/c;

    return-object v0
.end method
