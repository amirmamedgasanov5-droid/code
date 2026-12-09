.class public LF0/d;
.super LF0/h;
.source "SourceFile"


# static fields
.field public static final n:[I


# instance fields
.field public final e:LK4/c;

.field public final f:LK4/c;

.field public g:I

.field public h:LO/M;

.field public i:Ljava/util/ArrayList;

.field public j:LF0/n;

.field public k:[I

.field public l:I

.field public m:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    const/4 v0, 0x0

    new-array v0, v0, [I

    sput-object v0, LF0/d;->n:[I

    return-void
.end method

.method public constructor <init>(JLF0/n;LK4/c;LK4/c;)V
    .locals 0

    invoke-direct {p0, p1, p2, p3}, LF0/h;-><init>(JLF0/n;)V

    iput-object p4, p0, LF0/d;->e:LK4/c;

    iput-object p5, p0, LF0/d;->f:LK4/c;

    sget-object p1, LF0/n;->M:LF0/n;

    iput-object p1, p0, LF0/d;->j:LF0/n;

    sget-object p1, LF0/d;->n:[I

    iput-object p1, p0, LF0/d;->k:[I

    const/4 p1, 0x1

    iput p1, p0, LF0/d;->l:I

    return-void
.end method


# virtual methods
.method public final A(J)V
    .locals 2

    sget-object v0, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, LF0/d;->j:LF0/n;

    invoke-virtual {v1, p1, p2}, LF0/n;->h(J)LF0/n;

    move-result-object p1

    iput-object p1, p0, LF0/d;->j:LF0/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    return-void

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public B(LO/M;)V
    .locals 0

    iput-object p1, p0, LF0/d;->h:LO/M;

    return-void
.end method

.method public C(LK4/c;LK4/c;)LF0/d;
    .locals 11

    iget-boolean v0, p0, LF0/h;->c:Z

    if-eqz v0, :cond_0

    const-string v0, "Cannot use a disposed snapshot"

    invoke-static {v0}, Lv0/m0;->a(Ljava/lang/String;)V

    :cond_0
    iget-boolean v0, p0, LF0/d;->m:Z

    if-eqz v0, :cond_2

    iget v0, p0, LF0/h;->d:I

    if-ltz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "Unsupported operation on a disposed or applied snapshot"

    invoke-static {v0}, Lv0/m0;->b(Ljava/lang/String;)V

    :cond_2
    :goto_0
    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, LF0/d;->A(J)V

    sget-object v0, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    sget-wide v2, LF0/q;->e:J

    const/4 v1, 0x1

    int-to-long v8, v1

    add-long v4, v2, v8

    sput-wide v4, LF0/q;->e:J

    sget-object v4, LF0/q;->d:LF0/n;

    invoke-virtual {v4, v2, v3}, LF0/n;->h(J)LF0/n;

    move-result-object v4

    sput-object v4, LF0/q;->d:LF0/n;

    invoke-virtual {p0}, LF0/h;->d()LF0/n;

    move-result-object v4

    invoke-virtual {v4, v2, v3}, LF0/n;->h(J)LF0/n;

    move-result-object v5

    invoke-virtual {p0, v5}, LF0/h;->r(LF0/n;)V

    new-instance v10, LF0/e;

    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v5

    add-long/2addr v5, v8

    invoke-static {v4, v5, v6, v2, v3}, LF0/q;->e(LF0/n;JJ)LF0/n;

    move-result-object v4

    invoke-virtual {p0}, LF0/d;->y()LK4/c;

    move-result-object v5

    invoke-static {p1, v5, v1}, LF0/q;->l(LK4/c;LK4/c;Z)LK4/c;

    move-result-object v5

    invoke-virtual {p0}, LF0/d;->i()LK4/c;

    move-result-object p1

    invoke-static {p2, p1}, LF0/q;->b(LK4/c;LK4/c;)LK4/c;

    move-result-object v6

    move-object v1, v10

    move-object v7, p0

    invoke-direct/range {v1 .. v7}, LF0/e;-><init>(JLF0/n;LK4/c;LK4/c;LF0/d;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v0

    iget-boolean p1, p0, LF0/d;->m:Z

    if-nez p1, :cond_3

    iget-boolean p1, p0, LF0/h;->c:Z

    if-nez p1, :cond_3

    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide p1

    monitor-enter v0

    :try_start_1
    sget-wide v1, LF0/q;->e:J

    add-long v3, v1, v8

    sput-wide v3, LF0/q;->e:J

    invoke-virtual {p0, v1, v2}, LF0/h;->s(J)V

    sget-object v1, LF0/q;->d:LF0/n;

    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v2

    invoke-virtual {v1, v2, v3}, LF0/n;->h(J)LF0/n;

    move-result-object v1

    sput-object v1, LF0/q;->d:LF0/n;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v0

    invoke-virtual {p0}, LF0/h;->d()LF0/n;

    move-result-object v0

    add-long/2addr p1, v8

    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v1

    invoke-static {v0, p1, p2, v1, v2}, LF0/q;->e(LF0/n;JJ)LF0/n;

    move-result-object p1

    invoke-virtual {p0, p1}, LF0/h;->r(LF0/n;)V

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v0

    throw p1

    :cond_3
    :goto_1
    return-object v10

    :catchall_1
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public final b()V
    .locals 3

    sget-object v0, LF0/q;->d:LF0/n;

    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, LF0/n;->c(J)LF0/n;

    move-result-object v0

    iget-object v1, p0, LF0/d;->j:LF0/n;

    invoke-virtual {v0, v1}, LF0/n;->b(LF0/n;)LF0/n;

    move-result-object v0

    sput-object v0, LF0/q;->d:LF0/n;

    return-void
.end method

.method public c()V
    .locals 2

    iget-boolean v0, p0, LF0/h;->c:Z

    if-nez v0, :cond_0

    const/4 v0, 0x1

    iput-boolean v0, p0, LF0/h;->c:Z

    sget-object v0, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    invoke-virtual {p0}, LF0/h;->o()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v0

    invoke-virtual {p0}, LF0/d;->l()V

    goto :goto_0

    :catchall_0
    move-exception v1

    monitor-exit v0

    throw v1

    :cond_0
    :goto_0
    return-void
.end method

.method public bridge synthetic e()LK4/c;
    .locals 1

    invoke-virtual {p0}, LF0/d;->y()LK4/c;

    move-result-object v0

    return-object v0
.end method

.method public f()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public h()I
    .locals 1

    iget v0, p0, LF0/d;->g:I

    return v0
.end method

.method public i()LK4/c;
    .locals 1

    iget-object v0, p0, LF0/d;->f:LK4/c;

    return-object v0
.end method

.method public k()V
    .locals 1

    iget v0, p0, LF0/d;->l:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, LF0/d;->l:I

    return-void
.end method

.method public l()V
    .locals 17

    move-object/from16 v0, p0

    iget v1, v0, LF0/d;->l:I

    if-lez v1, :cond_0

    goto :goto_0

    :cond_0
    const-string v1, "no pending nested snapshots"

    invoke-static {v1}, Lv0/m0;->a(Ljava/lang/String;)V

    :goto_0
    iget v1, v0, LF0/d;->l:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, LF0/d;->l:I

    if-nez v1, :cond_8

    iget-boolean v1, v0, LF0/d;->m:Z

    if-nez v1, :cond_8

    invoke-virtual/range {p0 .. p0}, LF0/d;->x()LO/M;

    move-result-object v1

    if-eqz v1, :cond_7

    iget-boolean v2, v0, LF0/d;->m:Z

    if-eqz v2, :cond_1

    const-string v2, "Unsupported operation on a snapshot that has been applied"

    invoke-static {v2}, Lv0/m0;->b(Ljava/lang/String;)V

    :cond_1
    const/4 v2, 0x0

    invoke-virtual {v0, v2}, LF0/d;->B(LO/M;)V

    invoke-virtual/range {p0 .. p0}, LF0/h;->g()J

    move-result-wide v2

    iget-object v4, v1, LO/M;->b:[Ljava/lang/Object;

    iget-object v1, v1, LO/M;->a:[J

    array-length v5, v1

    add-int/lit8 v5, v5, -0x2

    if-ltz v5, :cond_7

    const/4 v7, 0x0

    :goto_1
    aget-wide v8, v1, v7

    not-long v10, v8

    const/4 v12, 0x7

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_6

    sub-int v10, v7, v5

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    const/4 v12, 0x0

    :goto_2
    if-ge v12, v10, :cond_5

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_4

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    aget-object v13, v4, v13

    check-cast v13, LF0/D;

    invoke-interface {v13}, LF0/D;->c()LF0/F;

    move-result-object v13

    :goto_3
    if-eqz v13, :cond_4

    iget-wide v14, v13, LF0/F;->a:J

    cmp-long v16, v14, v2

    if-eqz v16, :cond_2

    iget-object v6, v0, LF0/d;->j:LF0/n;

    invoke-static {v14, v15}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v14

    invoke-static {v6, v14}, Ly4/l;->o(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    :cond_2
    sget-object v6, LF0/q;->a:LE0/g;

    const-wide/16 v14, 0x0

    iput-wide v14, v13, LF0/F;->a:J

    :cond_3
    iget-object v13, v13, LF0/F;->b:LF0/F;

    goto :goto_3

    :cond_4
    shr-long/2addr v8, v11

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_5
    if-ne v10, v11, :cond_7

    :cond_6
    if-eq v7, v5, :cond_7

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_7
    invoke-virtual/range {p0 .. p0}, LF0/h;->a()V

    :cond_8
    return-void
.end method

.method public m()V
    .locals 1

    iget-boolean v0, p0, LF0/d;->m:Z

    if-nez v0, :cond_1

    iget-boolean v0, p0, LF0/h;->c:Z

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, LF0/d;->v()V

    :cond_1
    :goto_0
    return-void
.end method

.method public n(LF0/D;)V
    .locals 1

    invoke-virtual {p0}, LF0/d;->x()LO/M;

    move-result-object v0

    if-nez v0, :cond_0

    sget-object v0, LO/U;->a:LO/M;

    new-instance v0, LO/M;

    invoke-direct {v0}, LO/M;-><init>()V

    invoke-virtual {p0, v0}, LF0/d;->B(LO/M;)V

    :cond_0
    invoke-virtual {v0, p1}, LO/M;->a(Ljava/lang/Object;)Z

    return-void
.end method

.method public final p()V
    .locals 3

    iget-object v0, p0, LF0/d;->k:[I

    array-length v0, v0

    const/4 v1, 0x0

    :goto_0
    if-ge v1, v0, :cond_0

    iget-object v2, p0, LF0/d;->k:[I

    aget v2, v2, v1

    invoke-static {v2}, LF0/q;->u(I)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, LF0/h;->o()V

    return-void
.end method

.method public t(I)V
    .locals 0

    iput p1, p0, LF0/d;->g:I

    return-void
.end method

.method public u(LK4/c;)LF0/h;
    .locals 12

    iget-boolean v0, p0, LF0/h;->c:Z

    if-eqz v0, :cond_0

    const-string v0, "Cannot use a disposed snapshot"

    invoke-static {v0}, Lv0/m0;->a(Ljava/lang/String;)V

    :cond_0
    iget-boolean v0, p0, LF0/d;->m:Z

    if-eqz v0, :cond_2

    iget v0, p0, LF0/h;->d:I

    if-ltz v0, :cond_1

    goto :goto_0

    :cond_1
    const-string v0, "Unsupported operation on a disposed or applied snapshot"

    invoke-static {v0}, Lv0/m0;->b(Ljava/lang/String;)V

    :cond_2
    :goto_0
    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v0

    instance-of v2, p0, LF0/c;

    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v2

    invoke-virtual {p0, v2, v3}, LF0/d;->A(J)V

    sget-object v2, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    sget-wide v4, LF0/q;->e:J

    const/4 v3, 0x1

    int-to-long v9, v3

    add-long v6, v4, v9

    sput-wide v6, LF0/q;->e:J

    sget-object v6, LF0/q;->d:LF0/n;

    invoke-virtual {v6, v4, v5}, LF0/n;->h(J)LF0/n;

    move-result-object v6

    sput-object v6, LF0/q;->d:LF0/n;

    new-instance v11, LF0/f;

    invoke-virtual {p0}, LF0/h;->d()LF0/n;

    move-result-object v6

    add-long/2addr v0, v9

    invoke-static {v6, v0, v1, v4, v5}, LF0/q;->e(LF0/n;JJ)LF0/n;

    move-result-object v6

    invoke-virtual {p0}, LF0/d;->y()LK4/c;

    move-result-object v0

    invoke-static {p1, v0, v3}, LF0/q;->l(LK4/c;LK4/c;Z)LK4/c;

    move-result-object v7

    move-object v3, v11

    move-object v8, p0

    invoke-direct/range {v3 .. v8}, LF0/f;-><init>(JLF0/n;LK4/c;LF0/h;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v2

    iget-boolean p1, p0, LF0/d;->m:Z

    if-nez p1, :cond_3

    iget-boolean p1, p0, LF0/h;->c:Z

    if-nez p1, :cond_3

    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v0

    monitor-enter v2

    :try_start_1
    sget-wide v3, LF0/q;->e:J

    add-long v5, v3, v9

    sput-wide v5, LF0/q;->e:J

    invoke-virtual {p0, v3, v4}, LF0/h;->s(J)V

    sget-object p1, LF0/q;->d:LF0/n;

    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v3

    invoke-virtual {p1, v3, v4}, LF0/n;->h(J)LF0/n;

    move-result-object p1

    sput-object p1, LF0/q;->d:LF0/n;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    monitor-exit v2

    invoke-virtual {p0}, LF0/h;->d()LF0/n;

    move-result-object p1

    add-long/2addr v0, v9

    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v2

    invoke-static {p1, v0, v1, v2, v3}, LF0/q;->e(LF0/n;JJ)LF0/n;

    move-result-object p1

    invoke-virtual {p0, p1}, LF0/h;->r(LF0/n;)V

    goto :goto_1

    :catchall_0
    move-exception p1

    monitor-exit v2

    throw p1

    :cond_3
    :goto_1
    return-object v11

    :catchall_1
    move-exception p1

    monitor-exit v2

    throw p1
.end method

.method public final v()V
    .locals 9

    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, LF0/d;->A(J)V

    iget-boolean v0, p0, LF0/d;->m:Z

    if-nez v0, :cond_0

    iget-boolean v0, p0, LF0/h;->c:Z

    if-nez v0, :cond_0

    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v0

    sget-object v2, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_0
    sget-wide v3, LF0/q;->e:J

    const/4 v5, 0x1

    int-to-long v5, v5

    add-long v7, v3, v5

    sput-wide v7, LF0/q;->e:J

    invoke-virtual {p0, v3, v4}, LF0/h;->s(J)V

    sget-object v3, LF0/q;->d:LF0/n;

    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v7

    invoke-virtual {v3, v7, v8}, LF0/n;->h(J)LF0/n;

    move-result-object v3

    sput-object v3, LF0/q;->d:LF0/n;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v2

    invoke-virtual {p0}, LF0/h;->d()LF0/n;

    move-result-object v2

    add-long/2addr v0, v5

    invoke-virtual {p0}, LF0/h;->g()J

    move-result-wide v3

    invoke-static {v2, v0, v1, v3, v4}, LF0/q;->e(LF0/n;JJ)LF0/n;

    move-result-object v0

    invoke-virtual {p0, v0}, LF0/h;->r(LF0/n;)V

    goto :goto_0

    :catchall_0
    move-exception v0

    monitor-exit v2

    throw v0

    :cond_0
    :goto_0
    return-void
.end method

.method public w()LF0/w;
    .locals 22

    move-object/from16 v7, p0

    invoke-virtual/range {p0 .. p0}, LF0/d;->x()LO/M;

    move-result-object v0

    const/4 v8, 0x0

    if-eqz v0, :cond_0

    sget-object v1, LF0/q;->j:LF0/c;

    iget-wide v1, v1, LF0/h;->b:J

    sget-object v3, LF0/q;->d:LF0/n;

    invoke-virtual {v3, v1, v2}, LF0/n;->c(J)LF0/n;

    move-result-object v3

    invoke-static {v1, v2, v7, v3}, LF0/q;->c(JLF0/d;LF0/n;)Ljava/util/HashMap;

    move-result-object v1

    move-object v5, v1

    goto :goto_0

    :cond_0
    move-object v5, v8

    :goto_0
    sget-object v1, Ly4/s;->I:Ly4/s;

    sget-object v9, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v9

    :try_start_0
    invoke-static/range {p0 .. p0}, LF0/q;->d(LF0/h;)V

    if-eqz v0, :cond_3

    iget v2, v0, LO/M;->d:I

    if-nez v2, :cond_1

    goto :goto_1

    :cond_1
    sget-object v10, LF0/q;->j:LF0/c;

    sget-wide v2, LF0/q;->e:J

    sget-object v1, LF0/q;->d:LF0/n;

    iget-wide v11, v10, LF0/h;->b:J

    invoke-virtual {v1, v11, v12}, LF0/n;->c(J)LF0/n;

    move-result-object v6

    move-object/from16 v1, p0

    move-object v4, v0

    invoke-virtual/range {v1 .. v6}, LF0/d;->z(JLO/M;Ljava/util/HashMap;LF0/n;)LF0/w;

    move-result-object v1

    sget-object v2, LF0/k;->b:LF0/k;

    invoke-virtual {v1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    if-nez v2, :cond_2

    monitor-exit v9

    return-object v1

    :cond_2
    :try_start_1
    invoke-virtual/range {p0 .. p0}, LF0/d;->b()V

    iget-object v1, v10, LF0/d;->h:LO/M;

    sget-object v2, LF0/q;->a:LE0/g;

    invoke-static {v10, v2}, LF0/q;->v(LF0/c;LK4/c;)Ljava/lang/Object;

    invoke-virtual {v7, v8}, LF0/d;->B(LO/M;)V

    iput-object v8, v10, LF0/d;->h:LO/M;

    sget-object v2, LF0/q;->h:Ljava/lang/Object;

    goto :goto_2

    :catchall_0
    move-exception v0

    goto/16 :goto_d

    :cond_3
    :goto_1
    invoke-virtual/range {p0 .. p0}, LF0/d;->b()V

    sget-object v2, LF0/q;->j:LF0/c;

    iget-object v3, v2, LF0/d;->h:LO/M;

    sget-object v4, LF0/q;->a:LE0/g;

    invoke-static {v2, v4}, LF0/q;->v(LF0/c;LK4/c;)Ljava/lang/Object;

    if-eqz v3, :cond_4

    invoke-virtual {v3}, LO/M;->h()Z

    move-result v2

    if-eqz v2, :cond_4

    sget-object v1, LF0/q;->h:Ljava/lang/Object;
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object v2, v1

    move-object v1, v3

    goto :goto_2

    :cond_4
    move-object v2, v1

    move-object v1, v8

    :goto_2
    monitor-exit v9

    const/4 v3, 0x1

    iput-boolean v3, v7, LF0/d;->m:Z

    if-eqz v1, :cond_5

    new-instance v4, Lx0/e;

    invoke-direct {v4, v1}, Lx0/e;-><init>(LO/M;)V

    invoke-virtual {v1}, LO/M;->g()Z

    move-result v5

    if-nez v5, :cond_5

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_3
    if-ge v6, v5, :cond_5

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LK4/e;

    invoke-interface {v9, v4, v7}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_3

    :cond_5
    if-eqz v0, :cond_6

    invoke-virtual {v0}, LO/M;->h()Z

    move-result v4

    if-eqz v4, :cond_6

    new-instance v4, Lx0/e;

    invoke-direct {v4, v0}, Lx0/e;-><init>(LO/M;)V

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v5

    const/4 v6, 0x0

    :goto_4
    if-ge v6, v5, :cond_6

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, LK4/e;

    invoke-interface {v9, v4, v7}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v6, v6, 0x1

    goto :goto_4

    :cond_6
    sget-object v2, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v2

    :try_start_2
    invoke-virtual/range {p0 .. p0}, LF0/d;->p()V

    invoke-static {}, LF0/q;->g()V

    const/4 v6, 0x7

    const-wide v11, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    const/16 v13, 0x8

    if-eqz v1, :cond_a

    iget-object v14, v1, LO/M;->b:[Ljava/lang/Object;

    iget-object v1, v1, LO/M;->a:[J

    array-length v15, v1

    add-int/lit8 v15, v15, -0x2

    if-ltz v15, :cond_a

    const/4 v3, 0x0

    :goto_5
    aget-wide v4, v1, v3

    not-long v8, v4

    shl-long/2addr v8, v6

    and-long/2addr v8, v4

    and-long/2addr v8, v11

    cmp-long v8, v8, v11

    if-eqz v8, :cond_9

    sub-int v8, v3, v15

    not-int v8, v8

    ushr-int/lit8 v8, v8, 0x1f

    rsub-int/lit8 v8, v8, 0x8

    const/4 v9, 0x0

    :goto_6
    if-ge v9, v8, :cond_8

    const-wide/16 v18, 0xff

    and-long v20, v4, v18

    const-wide/16 v16, 0x80

    cmp-long v10, v20, v16

    if-gez v10, :cond_7

    shl-int/lit8 v10, v3, 0x3

    add-int/2addr v10, v9

    aget-object v10, v14, v10

    check-cast v10, LF0/D;

    invoke-static {v10}, LF0/q;->q(LF0/D;)V

    goto :goto_7

    :catchall_1
    move-exception v0

    goto/16 :goto_c

    :cond_7
    :goto_7
    shr-long/2addr v4, v13

    add-int/lit8 v9, v9, 0x1

    goto :goto_6

    :cond_8
    if-ne v8, v13, :cond_a

    :cond_9
    if-eq v3, v15, :cond_a

    add-int/lit8 v3, v3, 0x1

    const/4 v8, 0x0

    goto :goto_5

    :cond_a
    if-eqz v0, :cond_e

    iget-object v1, v0, LO/M;->b:[Ljava/lang/Object;

    iget-object v0, v0, LO/M;->a:[J

    array-length v3, v0

    add-int/lit8 v3, v3, -0x2

    if-ltz v3, :cond_e

    const/4 v4, 0x0

    :goto_8
    aget-wide v8, v0, v4

    not-long v14, v8

    shl-long/2addr v14, v6

    and-long/2addr v14, v8

    and-long/2addr v14, v11

    cmp-long v5, v14, v11

    if-eqz v5, :cond_d

    sub-int v5, v4, v3

    not-int v5, v5

    ushr-int/lit8 v5, v5, 0x1f

    rsub-int/lit8 v5, v5, 0x8

    const/4 v10, 0x0

    :goto_9
    if-ge v10, v5, :cond_c

    const-wide/16 v14, 0xff

    and-long v18, v8, v14

    const-wide/16 v16, 0x80

    cmp-long v18, v18, v16

    if-gez v18, :cond_b

    shl-int/lit8 v18, v4, 0x3

    add-int v18, v18, v10

    aget-object v18, v1, v18

    check-cast v18, LF0/D;

    invoke-static/range {v18 .. v18}, LF0/q;->q(LF0/D;)V

    :cond_b
    shr-long/2addr v8, v13

    add-int/lit8 v10, v10, 0x1

    goto :goto_9

    :cond_c
    const-wide/16 v14, 0xff

    const-wide/16 v16, 0x80

    if-ne v5, v13, :cond_e

    goto :goto_a

    :cond_d
    const-wide/16 v14, 0xff

    const-wide/16 v16, 0x80

    :goto_a
    if-eq v4, v3, :cond_e

    add-int/lit8 v4, v4, 0x1

    goto :goto_8

    :cond_e
    iget-object v0, v7, LF0/d;->i:Ljava/util/ArrayList;

    if-eqz v0, :cond_f

    invoke-interface {v0}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v1, :cond_f

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, LF0/D;

    invoke-static {v4}, LF0/q;->q(LF0/D;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_f
    const/4 v0, 0x0

    iput-object v0, v7, LF0/d;->i:Ljava/util/ArrayList;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    monitor-exit v2

    sget-object v0, LF0/k;->b:LF0/k;

    return-object v0

    :goto_c
    monitor-exit v2

    throw v0

    :goto_d
    monitor-exit v9

    throw v0
.end method

.method public x()LO/M;
    .locals 1

    iget-object v0, p0, LF0/d;->h:LO/M;

    return-object v0
.end method

.method public y()LK4/c;
    .locals 1

    iget-object v0, p0, LF0/d;->e:LK4/c;

    return-object v0
.end method

.method public final z(JLO/M;Ljava/util/HashMap;LF0/n;)LF0/w;
    .locals 23

    move-object/from16 v1, p0

    move-wide/from16 v2, p1

    move-object/from16 v0, p3

    move-object/from16 v4, p4

    invoke-virtual/range {p0 .. p0}, LF0/h;->d()LF0/n;

    move-result-object v5

    invoke-virtual/range {p0 .. p0}, LF0/h;->g()J

    move-result-wide v6

    invoke-virtual {v5, v6, v7}, LF0/n;->h(J)LF0/n;

    move-result-object v5

    iget-object v6, v1, LF0/d;->j:LF0/n;

    invoke-virtual {v5, v6}, LF0/n;->g(LF0/n;)LF0/n;

    move-result-object v5

    iget-object v6, v0, LO/M;->b:[Ljava/lang/Object;

    iget-object v7, v0, LO/M;->a:[J

    array-length v8, v7

    add-int/lit8 v8, v8, -0x2

    if-ltz v8, :cond_11

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_0
    aget-wide v14, v7, v11

    not-long v9, v14

    const/16 v16, 0x7

    shl-long v9, v9, v16

    and-long/2addr v9, v14

    const-wide v16, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long v9, v9, v16

    cmp-long v9, v9, v16

    if-eqz v9, :cond_f

    sub-int v9, v11, v8

    not-int v9, v9

    ushr-int/lit8 v9, v9, 0x1f

    const/16 v10, 0x8

    rsub-int/lit8 v9, v9, 0x8

    const/4 v10, 0x0

    :goto_1
    if-ge v10, v9, :cond_e

    const-wide/16 v17, 0xff

    and-long v17, v14, v17

    const-wide/16 v19, 0x80

    cmp-long v17, v17, v19

    if-gez v17, :cond_c

    shl-int/lit8 v17, v11, 0x3

    add-int v17, v17, v10

    aget-object v17, v6, v17

    move-object/from16 v18, v6

    move-object/from16 v6, v17

    check-cast v6, LF0/D;

    move-object/from16 v17, v7

    invoke-interface {v6}, LF0/D;->c()LF0/F;

    move-result-object v7

    move-object/from16 v0, p5

    move/from16 v19, v8

    invoke-static {v7, v2, v3, v0}, LF0/q;->s(LF0/F;JLF0/n;)LF0/F;

    move-result-object v8

    if-nez v8, :cond_0

    :goto_2
    move v3, v9

    move/from16 v20, v10

    move-wide/from16 v21, v14

    goto :goto_3

    :cond_0
    invoke-virtual/range {p0 .. p0}, LF0/h;->g()J

    move-result-wide v2

    invoke-static {v7, v2, v3, v5}, LF0/q;->s(LF0/F;JLF0/n;)LF0/F;

    move-result-object v2

    if-nez v2, :cond_1

    goto :goto_2

    :cond_1
    move v3, v9

    move/from16 v20, v10

    iget-wide v9, v2, LF0/F;->a:J

    const/4 v0, 0x1

    move-wide/from16 v21, v14

    int-to-long v14, v0

    cmp-long v0, v9, v14

    if-nez v0, :cond_2

    :goto_3
    goto/16 :goto_6

    :cond_2
    invoke-virtual {v8, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual/range {p0 .. p0}, LF0/h;->g()J

    move-result-wide v9

    invoke-virtual/range {p0 .. p0}, LF0/h;->d()LF0/n;

    move-result-object v0

    invoke-static {v7, v9, v10, v0}, LF0/q;->s(LF0/F;JLF0/n;)LF0/F;

    move-result-object v0

    if-eqz v0, :cond_b

    if-eqz v4, :cond_3

    invoke-interface {v4, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, LF0/F;

    if-nez v7, :cond_4

    :cond_3
    invoke-interface {v6, v2, v8, v0}, LF0/D;->e(LF0/F;LF0/F;LF0/F;)LF0/F;

    move-result-object v7

    :cond_4
    if-nez v7, :cond_5

    new-instance v0, LF0/j;

    invoke-direct {v0, v1}, LF0/j;-><init>(LF0/d;)V

    return-object v0

    :cond_5
    invoke-virtual {v7, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_d

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    if-nez v12, :cond_6

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    :cond_6
    invoke-virtual/range {p0 .. p0}, LF0/h;->g()J

    move-result-wide v9

    invoke-virtual {v8, v9, v10}, LF0/F;->b(J)LF0/F;

    move-result-object v0

    new-instance v2, Lx4/f;

    invoke-direct {v2, v6, v0}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v12, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    if-nez v13, :cond_7

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    :cond_7
    invoke-interface {v13, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_8
    if-nez v12, :cond_9

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    :cond_9
    invoke-virtual {v7, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    new-instance v0, Lx4/f;

    invoke-direct {v0, v6, v7}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_4

    :cond_a
    invoke-virtual/range {p0 .. p0}, LF0/h;->g()J

    move-result-wide v7

    invoke-virtual {v2, v7, v8}, LF0/F;->b(J)LF0/F;

    move-result-object v0

    new-instance v2, Lx4/f;

    invoke-direct {v2, v6, v0}, Lx4/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v0, v2

    :goto_4
    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_b
    invoke-static {}, LF0/q;->r()V

    const/4 v0, 0x0

    throw v0

    :goto_5
    const/16 v2, 0x8

    goto :goto_7

    :cond_c
    move-object/from16 v18, v6

    move-object/from16 v17, v7

    move/from16 v19, v8

    move v3, v9

    move/from16 v20, v10

    move-wide/from16 v21, v14

    :cond_d
    :goto_6
    const/4 v0, 0x0

    goto :goto_5

    :goto_7
    shr-long v14, v21, v2

    add-int/lit8 v10, v20, 0x1

    move-object/from16 v0, p3

    move v9, v3

    move-object/from16 v7, v17

    move-object/from16 v6, v18

    move/from16 v8, v19

    move-wide/from16 v2, p1

    goto/16 :goto_1

    :cond_e
    move-object/from16 v18, v6

    move-object/from16 v17, v7

    move/from16 v19, v8

    move v3, v9

    const/4 v0, 0x0

    const/16 v2, 0x8

    if-ne v3, v2, :cond_12

    move/from16 v8, v19

    goto :goto_8

    :cond_f
    move-object/from16 v18, v6

    move-object/from16 v17, v7

    const/4 v0, 0x0

    :goto_8
    if-eq v11, v8, :cond_10

    add-int/lit8 v11, v11, 0x1

    move-wide/from16 v2, p1

    move-object/from16 v0, p3

    move-object/from16 v7, v17

    move-object/from16 v6, v18

    goto/16 :goto_0

    :cond_10
    move-object v9, v12

    goto :goto_9

    :cond_11
    const/4 v0, 0x0

    move-object v9, v0

    move-object v13, v9

    :goto_9
    move-object v12, v9

    :cond_12
    if-eqz v12, :cond_13

    invoke-virtual/range {p0 .. p0}, LF0/d;->v()V

    invoke-interface {v12}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v2, 0x0

    :goto_a
    if-ge v2, v0, :cond_13

    invoke-interface {v12, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lx4/f;

    iget-object v4, v3, Lx4/f;->I:Ljava/lang/Object;

    check-cast v4, LF0/D;

    iget-object v3, v3, Lx4/f;->J:Ljava/lang/Object;

    check-cast v3, LF0/F;

    move-wide/from16 v5, p1

    iput-wide v5, v3, LF0/F;->a:J

    sget-object v7, LF0/q;->c:Ljava/lang/Object;

    monitor-enter v7

    :try_start_0
    invoke-interface {v4}, LF0/D;->c()LF0/F;

    move-result-object v8

    iput-object v8, v3, LF0/F;->b:LF0/F;

    invoke-interface {v4, v3}, LF0/D;->b(LF0/F;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v7

    add-int/lit8 v2, v2, 0x1

    goto :goto_a

    :catchall_0
    move-exception v0

    monitor-exit v7

    throw v0

    :cond_13
    if-eqz v13, :cond_16

    invoke-interface {v13}, Ljava/util/Collection;->size()I

    move-result v0

    const/4 v10, 0x0

    :goto_b
    if-ge v10, v0, :cond_14

    invoke-interface {v13, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LF0/D;

    move-object/from16 v3, p3

    invoke-virtual {v3, v2}, LO/M;->l(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_b

    :cond_14
    iget-object v0, v1, LF0/d;->i:Ljava/util/ArrayList;

    if-nez v0, :cond_15

    goto :goto_c

    :cond_15
    invoke-static {v0, v13}, Ly4/l;->E(Ljava/util/Collection;Ljava/util/List;)Ljava/util/ArrayList;

    move-result-object v13

    :goto_c
    iput-object v13, v1, LF0/d;->i:Ljava/util/ArrayList;

    :cond_16
    sget-object v0, LF0/k;->b:LF0/k;

    return-object v0
.end method
