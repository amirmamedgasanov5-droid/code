.class public final LF0/g;
.super LF0/h;
.source "SourceFile"


# instance fields
.field public final e:LK4/c;

.field public f:I


# direct methods
.method public constructor <init>(JLF0/n;LK4/c;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, LF0/h;-><init>(JLF0/n;)V

    iput-object p4, p0, LF0/g;->e:LK4/c;

    const/4 p1, 0x1

    iput p1, p0, LF0/g;->f:I

    return-void
.end method


# virtual methods
.method public final c()V
    .locals 2

    iget-boolean v0, p0, LF0/h;->c:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, LF0/g;->l()V

    const/4 v0, 0x1

    iput-boolean v0, p0, LF0/h;->c:Z

    sget-object v0, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, LF0/h;->o()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    :cond_0
    :goto_0
    return-void
.end method

.method public final e()LK4/c;
    .locals 1

    iget-object v0, p0, LF0/g;->e:LK4/c;

    return-object v0
.end method

.method public final f()Z
    .locals 1

    const/4 v0, 0x1

    return v0
.end method

.method public final i()LK4/c;
    .locals 1

    const/4 v0, 0x0

    return-object v0
.end method

.method public final k()V
    .locals 1

    iget v0, p0, LF0/g;->f:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, LF0/g;->f:I

    return-void
.end method

.method public final l()V
    .locals 1

    iget v0, p0, LF0/g;->f:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, LF0/g;->f:I

    if-nez v0, :cond_0

    invoke-virtual {p0}, LF0/h;->a()V

    :cond_0
    return-void
.end method

.method public final m()V
    .locals 0

    return-void
.end method

.method public final n(LF0/D;)V
    .locals 1

    sget-object p1, LF0/q;->a:LE0/g;

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Cannot modify a state object in a read-only snapshot"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final u(LK4/c;)LF0/h;
    .locals 7

    invoke-static {p0}, LF0/q;->d(LF0/h;)V

    new-instance v6, LF0/f;

    iget-wide v1, p0, LF0/h;->b:J

    iget-object v3, p0, LF0/h;->a:LF0/n;

    const/4 v0, 0x1

    iget-object v4, p0, LF0/g;->e:LK4/c;

    invoke-static {p1, v4, v0}, LF0/q;->l(LK4/c;LK4/c;Z)LK4/c;

    move-result-object v4

    move-object v0, v6

    move-object v5, p0

    invoke-direct/range {v0 .. v5}, LF0/f;-><init>(JLF0/n;LK4/c;LF0/h;)V

    return-object v6
.end method
