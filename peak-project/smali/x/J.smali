.class public final Lx/J;
.super Lx/X;
.source "SourceFile"


# static fields
.field public static final s:Lx/H;

.field public static final t:LB/f;


# instance fields
.field public m:Lx/I;

.field public n:LB/f;

.field public o:Lz/W;

.field public p:Lx/S;

.field public q:LH/r;

.field public r:Lx/V;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, Lx/H;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lx/J;->s:Lx/H;

    invoke-static {}, LO3/m;->c()LB/f;

    move-result-object v0

    sput-object v0, Lx/J;->t:LB/f;

    return-void
.end method


# virtual methods
.method public final A(Lx/I;)V
    .locals 2

    invoke-static {}, LE3/h;->a()V

    const/4 v0, 0x0

    if-nez p1, :cond_0

    iput-object v0, p0, Lx/J;->m:Lx/I;

    const/4 p1, 0x2

    iput p1, p0, Lx/X;->c:I

    invoke-virtual {p0}, Lx/X;->m()V

    goto :goto_0

    :cond_0
    iput-object p1, p0, Lx/J;->m:Lx/I;

    sget-object p1, Lx/J;->t:LB/f;

    iput-object p1, p0, Lx/J;->n:LB/f;

    iget-object p1, p0, Lx/X;->g:Lz/f;

    if-eqz p1, :cond_1

    iget-object v0, p1, Lz/f;->a:Landroid/util/Size;

    :cond_1
    if-eqz v0, :cond_2

    invoke-virtual {p0}, Lx/X;->d()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lx/X;->f:Lz/g0;

    check-cast v0, Lz/Q;

    iget-object v1, p0, Lx/X;->g:Lz/f;

    invoke-virtual {p0, p1, v0, v1}, Lx/J;->z(Ljava/lang/String;Lz/Q;Lz/f;)Lz/W;

    move-result-object p1

    iput-object p1, p0, Lx/J;->o:Lz/W;

    invoke-virtual {p1}, Lz/W;->b()Lz/Z;

    move-result-object p1

    invoke-virtual {p0, p1}, Lx/X;->x(Lz/Z;)V

    invoke-virtual {p0}, Lx/X;->l()V

    :cond_2
    const/4 p1, 0x1

    iput p1, p0, Lx/X;->c:I

    invoke-virtual {p0}, Lx/X;->m()V

    :goto_0
    return-void
.end method

.method public final e(ZLz/j0;)Lz/g0;
    .locals 3

    sget-object v0, Lx/J;->s:Lx/H;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lx/H;->a:Lz/Q;

    invoke-interface {v0}, Lz/g0;->l()Lz/i0;

    move-result-object v1

    const/4 v2, 0x1

    invoke-interface {p2, v1, v2}, Lz/j0;->a(Lz/i0;I)Lz/A;

    move-result-object p2

    if-eqz p1, :cond_0

    invoke-static {p2, v0}, Lz/A;->y(Lz/A;Lz/A;)Lz/P;

    move-result-object p2

    :cond_0
    if-nez p2, :cond_1

    const/4 p1, 0x0

    goto :goto_0

    :cond_1
    invoke-virtual {p0, p2}, Lx/J;->i(Lz/A;)Lz/f0;

    move-result-object p1

    check-cast p1, Lp/a;

    new-instance p2, Lz/Q;

    iget-object p1, p1, Lp/a;->J:Lz/N;

    invoke-static {p1}, Lz/P;->e(Lz/A;)Lz/P;

    move-result-object p1

    invoke-direct {p2, p1}, Lz/Q;-><init>(Lz/P;)V

    move-object p1, p2

    :goto_0
    return-object p1
.end method

.method public final g(Lz/s;Z)I
    .locals 1

    invoke-interface {p1}, Lz/s;->e()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-super {p0, p1, p2}, Lx/X;->g(Lz/s;Z)I

    move-result p1

    return p1

    :cond_0
    const/4 p1, 0x0

    return p1
.end method

.method public final h()Ljava/util/HashSet;
    .locals 2

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    return-object v0
.end method

.method public final i(Lz/A;)Lz/f0;
    .locals 1

    new-instance v0, Lp/a;

    invoke-static {p1}, Lz/N;->m(Lz/A;)Lz/N;

    move-result-object p1

    invoke-direct {v0, p1}, Lp/a;-><init>(Lz/N;)V

    return-object v0
.end method

.method public final p(Lz/q;Lz/f0;)Lz/g0;
    .locals 2

    invoke-interface {p2}, Lx/t;->n()Lz/M;

    move-result-object p1

    sget-object v0, Lz/F;->m:Lz/c;

    const/16 v1, 0x22

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    check-cast p1, Lz/N;

    invoke-virtual {p1, v0, v1}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    invoke-interface {p2}, Lz/f0;->s()Lz/g0;

    move-result-object p1

    return-object p1
.end method

.method public final s(Lp/b;)Lz/f;
    .locals 1

    iget-object v0, p0, Lx/J;->o:Lz/W;

    invoke-virtual {v0, p1}, Lz/W;->a(Lp/b;)V

    iget-object v0, p0, Lx/J;->o:Lz/W;

    invoke-virtual {v0}, Lz/W;->b()Lz/Z;

    move-result-object v0

    invoke-virtual {p0, v0}, Lx/X;->x(Lz/Z;)V

    iget-object v0, p0, Lx/X;->g:Lz/f;

    invoke-virtual {v0}, Lz/f;->a()LI0/a;

    move-result-object v0

    iput-object p1, v0, LI0/a;->L:Ljava/lang/Object;

    invoke-virtual {v0}, LI0/a;->e()Lz/f;

    move-result-object p1

    return-object p1
.end method

.method public final t(Lz/f;)Lz/f;
    .locals 2

    invoke-virtual {p0}, Lx/X;->d()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lx/X;->f:Lz/g0;

    check-cast v1, Lz/Q;

    invoke-virtual {p0, v0, v1, p1}, Lx/J;->z(Ljava/lang/String;Lz/Q;Lz/f;)Lz/W;

    move-result-object v0

    iput-object v0, p0, Lx/J;->o:Lz/W;

    invoke-virtual {v0}, Lz/W;->b()Lz/Z;

    move-result-object v0

    invoke-virtual {p0, v0}, Lx/X;->x(Lz/Z;)V

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .locals 2

    invoke-virtual {p0}, Lx/X;->f()Ljava/lang/String;

    move-result-object v0

    const-string v1, "Preview:"

    invoke-virtual {v1, v0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final u()V
    .locals 0

    invoke-virtual {p0}, Lx/J;->y()V

    return-void
.end method

.method public final v(Landroid/graphics/Rect;)V
    .locals 4

    iput-object p1, p0, Lx/X;->i:Landroid/graphics/Rect;

    invoke-virtual {p0}, Lx/X;->b()Lz/s;

    move-result-object p1

    iget-object v0, p0, Lx/J;->q:LH/r;

    if-eqz p1, :cond_0

    if-eqz v0, :cond_0

    invoke-virtual {p0, p1}, Lx/X;->j(Lz/s;)Z

    move-result v1

    invoke-virtual {p0, p1, v1}, Lx/J;->g(Lz/s;Z)I

    move-result p1

    iget-object v1, p0, Lx/X;->f:Lz/g0;

    check-cast v1, Lz/G;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    sget-object v3, Lz/G;->q:Lz/c;

    invoke-interface {v1, v3, v2}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    invoke-virtual {v0, p1, v1}, LH/r;->f(II)V

    :cond_0
    return-void
.end method

.method public final y()V
    .locals 3

    iget-object v0, p0, Lx/J;->p:Lx/S;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lz/D;->a()V

    iput-object v1, p0, Lx/J;->p:Lx/S;

    :cond_0
    iget-object v0, p0, Lx/J;->q:LH/r;

    if-eqz v0, :cond_1

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {v0}, LH/r;->c()V

    const/4 v2, 0x1

    iput-boolean v2, v0, LH/r;->n:Z

    iput-object v1, p0, Lx/J;->q:LH/r;

    :cond_1
    iput-object v1, p0, Lx/J;->r:Lx/V;

    return-void
.end method

.method public final z(Ljava/lang/String;Lz/Q;Lz/f;)Lz/W;
    .locals 18

    move-object/from16 v6, p0

    move-object/from16 v4, p3

    invoke-static {}, LE3/h;->a()V

    invoke-virtual/range {p0 .. p0}, Lx/X;->b()Lz/s;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual/range {p0 .. p0}, Lx/J;->y()V

    iget-object v1, v6, Lx/J;->q:LH/r;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-nez v1, :cond_0

    move v1, v2

    goto :goto_0

    :cond_0
    move v1, v3

    :goto_0
    const/4 v5, 0x0

    invoke-static {v5, v1}, LO3/S3;->e(Ljava/lang/String;Z)V

    new-instance v1, LH/r;

    iget-object v11, v6, Lx/X;->j:Landroid/graphics/Matrix;

    invoke-interface {v0}, Lz/s;->e()Z

    move-result v12

    iget-object v7, v4, Lz/f;->a:Landroid/util/Size;

    iget-object v8, v6, Lx/X;->i:Landroid/graphics/Rect;

    if-eqz v8, :cond_1

    move-object v13, v8

    goto :goto_1

    :cond_1
    if-eqz v7, :cond_2

    new-instance v5, Landroid/graphics/Rect;

    invoke-virtual {v7}, Landroid/util/Size;->getWidth()I

    move-result v8

    invoke-virtual {v7}, Landroid/util/Size;->getHeight()I

    move-result v7

    invoke-direct {v5, v3, v3, v8, v7}, Landroid/graphics/Rect;-><init>(IIII)V

    :cond_2
    move-object v13, v5

    :goto_1
    invoke-static {v13}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v6, v0}, Lx/X;->j(Lz/s;)Z

    move-result v5

    invoke-virtual {v6, v0, v5}, Lx/J;->g(Lz/s;Z)I

    move-result v14

    iget-object v5, v6, Lx/X;->f:Lz/g0;

    check-cast v5, Lz/G;

    const/16 v17, -0x1

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    sget-object v15, Lz/G;->q:Lz/c;

    invoke-interface {v5, v15, v7}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-interface {v0}, Lz/s;->e()Z

    move-result v7

    if-eqz v7, :cond_3

    invoke-virtual {v6, v0}, Lx/X;->j(Lz/s;)Z

    move-result v7

    if-eqz v7, :cond_3

    move/from16 v16, v2

    goto :goto_2

    :cond_3
    move/from16 v16, v3

    :goto_2
    const/4 v8, 0x1

    const/16 v9, 0x22

    move-object v7, v1

    move-object/from16 v10, p3

    move-object v2, v15

    move v15, v5

    invoke-direct/range {v7 .. v16}, LH/r;-><init>(IILz/f;Landroid/graphics/Matrix;ZLandroid/graphics/Rect;IIZ)V

    iput-object v1, v6, Lx/J;->q:LH/r;

    new-instance v3, Lw1/w;

    const/4 v5, 0x1

    invoke-direct {v3, v5, v6}, Lw1/w;-><init>(ILjava/lang/Object;)V

    invoke-static {}, LE3/h;->a()V

    invoke-virtual {v1}, LH/r;->a()V

    iget-object v1, v1, LH/r;->m:Ljava/util/HashSet;

    invoke-virtual {v1, v3}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v1, v6, Lx/J;->q:LH/r;

    invoke-virtual {v1, v0}, LH/r;->b(Lz/s;)Lx/V;

    move-result-object v0

    iput-object v0, v6, Lx/J;->r:Lx/V;

    iget-object v0, v0, Lx/V;->i:Lx/S;

    iput-object v0, v6, Lx/J;->p:Lx/S;

    iget-object v0, v6, Lx/J;->m:Lx/I;

    if-eqz v0, :cond_5

    invoke-virtual/range {p0 .. p0}, Lx/X;->b()Lz/s;

    move-result-object v0

    iget-object v1, v6, Lx/J;->q:LH/r;

    if-eqz v0, :cond_4

    if-eqz v1, :cond_4

    invoke-virtual {v6, v0}, Lx/X;->j(Lz/s;)Z

    move-result v3

    invoke-virtual {v6, v0, v3}, Lx/J;->g(Lz/s;Z)I

    move-result v0

    iget-object v3, v6, Lx/X;->f:Lz/g0;

    check-cast v3, Lz/G;

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v3, v2, v5}, Lz/T;->g(Lz/c;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    invoke-virtual {v1, v0, v2}, LH/r;->f(II)V

    :cond_4
    iget-object v0, v6, Lx/J;->m:Lx/I;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v6, Lx/J;->r:Lx/V;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v6, Lx/J;->n:LB/f;

    new-instance v3, LH/e;

    const/16 v5, 0x18

    invoke-direct {v3, v0, v5, v1}, LH/e;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-virtual {v2, v3}, LB/f;->execute(Ljava/lang/Runnable;)V

    :cond_5
    iget-object v0, v4, Lz/f;->a:Landroid/util/Size;

    move-object/from16 v3, p2

    invoke-static {v3, v0}, Lz/W;->c(Lz/g0;Landroid/util/Size;)Lz/W;

    move-result-object v7

    iget-object v0, v7, Lz/V;->b:Lz/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lz/x;->k:Lz/c;

    iget-object v2, v0, Lz/w;->b:Lz/N;

    iget-object v5, v4, Lz/f;->c:Landroid/util/Range;

    invoke-virtual {v2, v1, v5}, Lz/N;->n(Lz/c;Ljava/lang/Object;)V

    iget-object v1, v4, Lz/f;->d:Lp/b;

    if-eqz v1, :cond_6

    invoke-virtual {v0, v1}, Lz/w;->c(Lz/A;)V

    :cond_6
    iget-object v1, v6, Lx/J;->m:Lx/I;

    if-eqz v1, :cond_8

    iget-object v1, v6, Lx/J;->p:Lx/S;

    invoke-static {v1}, Lz/e;->a(Lz/D;)LI0/a;

    move-result-object v2

    iget-object v5, v4, Lz/f;->b:Lx/s;

    if-eqz v5, :cond_7

    iput-object v5, v2, LI0/a;->L:Ljava/lang/Object;

    invoke-virtual {v2}, LI0/a;->d()Lz/e;

    move-result-object v2

    iget-object v5, v7, Lz/V;->a:Ljava/util/LinkedHashSet;

    invoke-interface {v5, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, v0, Lz/w;->a:Ljava/util/HashSet;

    invoke-virtual {v0, v1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_3

    :cond_7
    new-instance v0, Ljava/lang/NullPointerException;

    const-string v1, "Null dynamicRange"

    invoke-direct {v0, v1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_8
    :goto_3
    new-instance v8, LJ/a;

    const/4 v5, 0x2

    move-object v0, v8

    move-object/from16 v1, p0

    move-object/from16 v2, p1

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    invoke-direct/range {v0 .. v5}, LJ/a;-><init>(Lx/X;Ljava/lang/String;Lz/g0;Lz/f;I)V

    iget-object v0, v7, Lz/V;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v7
.end method
