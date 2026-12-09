.class public final La1/H;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements La1/u;
.implements LD1/c;
.implements Lg1/x0;


# instance fields
.field public W:Ljava/lang/Object;

.field public X:Ljava/lang/Object;

.field public Y:[Ljava/lang/Object;

.field public Z:Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

.field public a0:LU4/o0;

.field public b0:La1/j;

.field public final c0:Lx0/b;

.field public final d0:Lx0/b;

.field public final e0:Lx0/b;

.field public f0:La1/j;

.field public g0:J


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;[Ljava/lang/Object;Landroidx/compose/ui/input/pointer/PointerInputEventHandler;)V
    .locals 0

    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p1, p0, La1/H;->W:Ljava/lang/Object;

    iput-object p2, p0, La1/H;->X:Ljava/lang/Object;

    iput-object p3, p0, La1/H;->Y:[Ljava/lang/Object;

    iput-object p4, p0, La1/H;->Z:Landroidx/compose/ui/input/pointer/PointerInputEventHandler;

    sget-object p1, La1/B;->a:La1/j;

    iput-object p1, p0, La1/H;->b0:La1/j;

    new-instance p1, Lx0/b;

    const/16 p2, 0x10

    new-array p3, p2, [La1/F;

    invoke-direct {p1, p3}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, La1/H;->c0:Lx0/b;

    iput-object p1, p0, La1/H;->d0:Lx0/b;

    new-instance p1, Lx0/b;

    new-array p2, p2, [La1/F;

    invoke-direct {p1, p2}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iput-object p1, p0, La1/H;->e0:Lx0/b;

    const-wide/16 p1, 0x0

    iput-wide p1, p0, La1/H;->g0:J

    return-void
.end method


# virtual methods
.method public final L()F
    .locals 1

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->f0:LD1/c;

    invoke-interface {v0}, LD1/c;->L()F

    move-result v0

    return v0
.end method

.method public final P0(La1/j;La1/k;J)V
    .locals 3

    iput-wide p3, p0, La1/H;->g0:J

    sget-object p3, La1/k;->I:La1/k;

    if-ne p2, p3, :cond_0

    iput-object p1, p0, La1/H;->b0:La1/j;

    :cond_0
    iget-object p3, p0, La1/H;->a0:LU4/o0;

    const/4 p4, 0x0

    if-nez p3, :cond_1

    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object p3

    sget-object v0, LU4/x;->L:LU4/x;

    new-instance v1, La1/G;

    invoke-direct {v1, p0, p4}, La1/G;-><init>(La1/H;LB4/d;)V

    const/4 v2, 0x1

    invoke-static {p3, p4, v0, v1, v2}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    move-result-object p3

    iput-object p3, p0, La1/H;->a0:LU4/o0;

    :cond_1
    invoke-virtual {p0, p1, p2}, La1/H;->l1(La1/j;La1/k;)V

    iget-object p2, p1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p3

    const/4 v0, 0x0

    :goto_0
    if-ge v0, p3, :cond_3

    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La1/r;

    invoke-static {v1}, La1/q;->c(La1/r;)Z

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_3
    move-object p1, p4

    :goto_1
    iput-object p1, p0, La1/H;->f0:La1/j;

    return-void
.end method

.method public final c()V
    .locals 0

    invoke-virtual {p0}, La1/H;->m1()V

    return-void
.end method

.method public final d1()V
    .locals 0

    invoke-virtual {p0}, La1/H;->m1()V

    return-void
.end method

.method public final j()F
    .locals 1

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget-object v0, v0, Lg1/I;->f0:LD1/c;

    invoke-interface {v0}, LD1/c;->j()F

    move-result v0

    return v0
.end method

.method public final k1(LK4/e;LB4/d;)Ljava/lang/Object;
    .locals 3

    new-instance v0, LU4/g;

    invoke-static {p2}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object p2

    const/4 v1, 0x1

    invoke-direct {v0, v1, p2}, LU4/g;-><init>(ILB4/d;)V

    invoke-virtual {v0}, LU4/g;->p()V

    new-instance p2, La1/F;

    invoke-direct {p2, p0, v0}, La1/F;-><init>(La1/H;LU4/g;)V

    iget-object v1, p0, La1/H;->d0:Lx0/b;

    monitor-enter v1

    :try_start_0
    iget-object v2, p0, La1/H;->c0:Lx0/b;

    invoke-virtual {v2, p2}, Lx0/b;->b(Ljava/lang/Object;)V

    new-instance v2, LB4/k;

    invoke-static {p2, p2, p1}, LO3/v;->a(LB4/d;LB4/d;LK4/e;)LB4/d;

    move-result-object p1

    invoke-static {p1}, LO3/v;->b(LB4/d;)LB4/d;

    move-result-object p1

    invoke-direct {v2, p1}, LB4/k;-><init>(LB4/d;)V

    sget-object p1, Lx4/n;->a:Lx4/n;

    invoke-virtual {v2, p1}, LB4/k;->y(Ljava/lang/Object;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    monitor-exit v1

    new-instance p1, LG1/e;

    const/16 v1, 0xe

    invoke-direct {p1, v1, p2}, LG1/e;-><init>(ILjava/lang/Object;)V

    invoke-virtual {v0, p1}, LU4/g;->s(LK4/c;)V

    invoke-virtual {v0}, LU4/g;->o()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :catchall_0
    move-exception p1

    monitor-exit v1

    throw p1
.end method

.method public final l1(La1/j;La1/k;)V
    .locals 6

    iget-object v0, p0, La1/H;->d0:Lx0/b;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, La1/H;->e0:Lx0/b;

    iget-object v2, p0, La1/H;->c0:Lx0/b;

    iget v3, v1, Lx0/b;->K:I

    invoke-virtual {v1, v3, v2}, Lx0/b;->d(ILx0/b;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    monitor-exit v0

    :try_start_1
    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_3

    const/4 v2, 0x1

    if-eq v0, v2, :cond_1

    const/4 v2, 0x2

    if-ne v0, v2, :cond_0

    goto :goto_1

    :cond_0
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_3

    :cond_1
    iget-object v0, p0, La1/H;->e0:Lx0/b;

    iget v3, v0, Lx0/b;->K:I

    sub-int/2addr v3, v2

    iget-object v0, v0, Lx0/b;->I:[Ljava/lang/Object;

    array-length v2, v0

    if-ge v3, v2, :cond_5

    :goto_0
    if-ltz v3, :cond_5

    aget-object v2, v0, v3

    check-cast v2, La1/F;

    iget-object v4, v2, La1/F;->L:La1/k;

    if-ne p2, v4, :cond_2

    iget-object v4, v2, La1/F;->K:LU4/g;

    if-eqz v4, :cond_2

    iput-object v1, v2, La1/F;->K:LU4/g;

    invoke-virtual {v4, p1}, LU4/g;->y(Ljava/lang/Object;)V

    :cond_2
    add-int/lit8 v3, v3, -0x1

    goto :goto_0

    :cond_3
    :goto_1
    iget-object v0, p0, La1/H;->e0:Lx0/b;

    iget-object v2, v0, Lx0/b;->I:[Ljava/lang/Object;

    iget v0, v0, Lx0/b;->K:I

    const/4 v3, 0x0

    :goto_2
    if-ge v3, v0, :cond_5

    aget-object v4, v2, v3

    check-cast v4, La1/F;

    iget-object v5, v4, La1/F;->L:La1/k;

    if-ne p2, v5, :cond_4

    iget-object v5, v4, La1/F;->K:LU4/g;

    if-eqz v5, :cond_4

    iput-object v1, v4, La1/F;->K:LU4/g;

    invoke-virtual {v5, p1}, LU4/g;->y(Ljava/lang/Object;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    add-int/lit8 v3, v3, 0x1

    goto :goto_2

    :cond_5
    iget-object p1, p0, La1/H;->e0:Lx0/b;

    invoke-virtual {p1}, Lx0/b;->h()V

    return-void

    :goto_3
    iget-object p2, p0, La1/H;->e0:Lx0/b;

    invoke-virtual {p2}, Lx0/b;->h()V

    throw p1

    :catchall_1
    move-exception p1

    monitor-exit v0

    throw p1
.end method

.method public final m1()V
    .locals 4

    iget-object v0, p0, La1/H;->a0:LU4/o0;

    if-eqz v0, :cond_0

    new-instance v1, LH0/r;

    const-string v2, "Pointer input was reset"

    const/4 v3, 0x2

    invoke-direct {v1, v3, v2}, LD0/l;-><init>(ILjava/lang/String;)V

    invoke-virtual {v0, v1}, LU4/h0;->D(Ljava/util/concurrent/CancellationException;)V

    const/4 v0, 0x0

    iput-object v0, p0, La1/H;->a0:LU4/o0;

    :cond_0
    return-void
.end method

.method public final n0()V
    .locals 0

    invoke-virtual {p0}, La1/H;->m1()V

    return-void
.end method

.method public final v0()V
    .locals 24

    move-object/from16 v0, p0

    iget-object v1, v0, La1/H;->f0:La1/j;

    if-nez v1, :cond_0

    return-void

    :cond_0
    iget-object v1, v1, La1/j;->a:Ljava/lang/Object;

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v2

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_3

    invoke-interface {v1, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La1/r;

    iget-boolean v5, v5, La1/r;->d:Z

    if-eqz v5, :cond_2

    new-instance v2, Ljava/util/ArrayList;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result v4

    :goto_1
    if-ge v3, v4, :cond_1

    invoke-interface {v1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, La1/r;

    iget-wide v7, v5, La1/r;->a:J

    new-instance v6, La1/r;

    iget-boolean v9, v5, La1/r;->d:Z

    move/from16 v19, v9

    move/from16 v20, v9

    iget v9, v5, La1/r;->i:I

    move/from16 v21, v9

    iget-wide v9, v5, La1/r;->b:J

    move-wide v15, v9

    iget-wide v13, v5, La1/r;->c:J

    move-wide v11, v13

    move-wide/from16 v17, v13

    const/4 v13, 0x0

    iget v14, v5, La1/r;->e:F

    const-wide/16 v22, 0x0

    move-object v5, v6

    invoke-direct/range {v6 .. v23}, La1/r;-><init>(JJJZFJJZZIJ)V

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_1
    new-instance v1, La1/j;

    const/4 v3, 0x0

    invoke-direct {v1, v2, v3}, La1/j;-><init>(Ljava/util/List;LT3/h;)V

    iput-object v1, v0, La1/H;->b0:La1/j;

    sget-object v2, La1/k;->I:La1/k;

    invoke-virtual {v0, v1, v2}, La1/H;->l1(La1/j;La1/k;)V

    sget-object v2, La1/k;->J:La1/k;

    invoke-virtual {v0, v1, v2}, La1/H;->l1(La1/j;La1/k;)V

    sget-object v2, La1/k;->K:La1/k;

    invoke-virtual {v0, v1, v2}, La1/H;->l1(La1/j;La1/k;)V

    iput-object v3, v0, La1/H;->f0:La1/j;

    return-void

    :cond_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_3
    return-void
.end method
