.class public final Lc/l;
.super Lb/v;
.source "SourceFile"


# instance fields
.field public d:LU4/w;

.field public e:LK4/e;

.field public f:LT3/h;


# virtual methods
.method public final a()V
    .locals 2

    iget-object v0, p0, Lc/l;->f:LT3/h;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, LT3/h;->m()V

    :cond_0
    iget-object v0, p0, Lc/l;->f:LT3/h;

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v1, 0x0

    iput-boolean v1, v0, LT3/h;->J:Z

    :goto_0
    return-void
.end method

.method public final b()V
    .locals 5

    iget-object v0, p0, Lc/l;->f:LT3/h;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    iget-boolean v2, v0, LT3/h;->J:Z

    if-nez v2, :cond_0

    invoke-virtual {v0}, LT3/h;->m()V

    iput-object v1, p0, Lc/l;->f:LT3/h;

    :cond_0
    iget-object v0, p0, Lc/l;->f:LT3/h;

    const/4 v2, 0x0

    if-nez v0, :cond_1

    new-instance v0, LT3/h;

    iget-object v3, p0, Lc/l;->d:LU4/w;

    iget-object v4, p0, Lc/l;->e:LK4/e;

    invoke-direct {v0, v3, v2, v4, p0}, LT3/h;-><init>(LU4/w;ZLK4/e;Lc/l;)V

    iput-object v0, p0, Lc/l;->f:LT3/h;

    :cond_1
    iget-object v0, p0, Lc/l;->f:LT3/h;

    if-eqz v0, :cond_2

    iget-object v0, v0, LT3/h;->K:Ljava/lang/Object;

    check-cast v0, LW4/c;

    invoke-virtual {v0, v1, v2}, LW4/c;->h(Ljava/lang/Throwable;Z)Z

    :cond_2
    iget-object v0, p0, Lc/l;->f:LT3/h;

    if-nez v0, :cond_3

    goto :goto_0

    :cond_3
    iput-boolean v2, v0, LT3/h;->J:Z

    :goto_0
    return-void
.end method

.method public final c(Lb/b;)V
    .locals 1

    invoke-super {p0, p1}, Lb/v;->c(Lb/b;)V

    iget-object v0, p0, Lc/l;->f:LT3/h;

    if-eqz v0, :cond_0

    iget-object v0, v0, LT3/h;->K:Ljava/lang/Object;

    check-cast v0, LW4/c;

    invoke-interface {v0, p1}, LW4/q;->e(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-void
.end method

.method public final d(Lb/b;)V
    .locals 3

    invoke-super {p0, p1}, Lb/v;->d(Lb/b;)V

    iget-object p1, p0, Lc/l;->f:LT3/h;

    if-eqz p1, :cond_0

    invoke-virtual {p1}, LT3/h;->m()V

    :cond_0
    iget-boolean p1, p0, Lb/v;->a:Z

    if-eqz p1, :cond_1

    new-instance p1, LT3/h;

    iget-object v0, p0, Lc/l;->d:LU4/w;

    const/4 v1, 0x1

    iget-object v2, p0, Lc/l;->e:LK4/e;

    invoke-direct {p1, v0, v1, v2, p0}, LT3/h;-><init>(LU4/w;ZLK4/e;Lc/l;)V

    iput-object p1, p0, Lc/l;->f:LT3/h;

    :cond_1
    return-void
.end method
