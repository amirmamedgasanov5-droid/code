.class public final LF0/J;
.super LF0/h;
.source "SourceFile"


# instance fields
.field public final e:LF0/h;

.field public final f:Z

.field public final g:Z

.field public h:LK4/c;

.field public final i:J


# direct methods
.method public constructor <init>(LF0/h;LK4/c;ZZ)V
    .locals 3

    sget-object v0, LF0/q;->a:LE0/g;

    sget-object v0, LF0/n;->M:LF0/n;

    const-wide/16 v1, 0x0

    invoke-direct {p0, v1, v2, v0}, LF0/h;-><init>(JLF0/n;)V

    iput-object p1, p0, LF0/J;->e:LF0/h;

    iput-boolean p3, p0, LF0/J;->f:Z

    iput-boolean p4, p0, LF0/J;->g:Z

    if-eqz p1, :cond_0

    invoke-virtual {p1}, LF0/h;->e()LK4/c;

    move-result-object p1

    if-nez p1, :cond_1

    :cond_0
    sget-object p1, LF0/q;->j:LF0/c;

    iget-object p1, p1, LF0/d;->e:LK4/c;

    :cond_1
    invoke-static {p2, p1, p3}, LF0/q;->l(LK4/c;LK4/c;Z)LK4/c;

    move-result-object p1

    iput-object p1, p0, LF0/J;->h:LK4/c;

    invoke-static {}, LD0/m;->b()J

    move-result-wide p1

    iput-wide p1, p0, LF0/J;->i:J

    return-void
.end method


# virtual methods
.method public final c()V
    .locals 1

    const/4 v0, 0x1

    iput-boolean v0, p0, LF0/h;->c:Z

    iget-boolean v0, p0, LF0/J;->g:Z

    if-eqz v0, :cond_0

    iget-object v0, p0, LF0/J;->e:LF0/h;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LF0/h;->c()V

    :cond_0
    return-void
.end method

.method public final d()LF0/n;
    .locals 1

    invoke-virtual {p0}, LF0/J;->v()LF0/h;

    move-result-object v0

    invoke-virtual {v0}, LF0/h;->d()LF0/n;

    move-result-object v0

    return-object v0
.end method

.method public final e()LK4/c;
    .locals 1

    iget-object v0, p0, LF0/J;->h:LK4/c;

    return-object v0
.end method

.method public final f()Z
    .locals 1

    invoke-virtual {p0}, LF0/J;->v()LF0/h;

    move-result-object v0

    invoke-virtual {v0}, LF0/h;->f()Z

    move-result v0

    return v0
.end method

.method public final g()J
    .locals 2

    invoke-virtual {p0}, LF0/J;->v()LF0/h;

    move-result-object v0

    invoke-virtual {v0}, LF0/h;->g()J

    move-result-wide v0

    return-wide v0
.end method

.method public final i()LK4/c;
    .locals 1

    const/4 v0, 0x0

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

    invoke-virtual {p0}, LF0/J;->v()LF0/h;

    move-result-object v0

    invoke-virtual {v0}, LF0/h;->m()V

    return-void
.end method

.method public final n(LF0/D;)V
    .locals 1

    invoke-virtual {p0}, LF0/J;->v()LF0/h;

    move-result-object v0

    invoke-virtual {v0, p1}, LF0/h;->n(LF0/D;)V

    return-void
.end method

.method public final u(LK4/c;)LF0/h;
    .locals 3

    iget-object v0, p0, LF0/J;->h:LK4/c;

    const/4 v1, 0x1

    invoke-static {p1, v0, v1}, LF0/q;->l(LK4/c;LK4/c;Z)LK4/c;

    move-result-object p1

    iget-boolean v0, p0, LF0/J;->f:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, LF0/J;->v()LF0/h;

    move-result-object v0

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, LF0/h;->u(LK4/c;)LF0/h;

    move-result-object v0

    invoke-static {v0, p1, v1}, LF0/q;->h(LF0/h;LK4/c;Z)LF0/h;

    move-result-object p1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, LF0/J;->v()LF0/h;

    move-result-object v0

    invoke-virtual {v0, p1}, LF0/h;->u(LK4/c;)LF0/h;

    move-result-object p1

    :goto_0
    return-object p1
.end method

.method public final v()LF0/h;
    .locals 1

    iget-object v0, p0, LF0/J;->e:LF0/h;

    if-nez v0, :cond_0

    sget-object v0, LF0/q;->j:LF0/c;

    :cond_0
    return-object v0
.end method
