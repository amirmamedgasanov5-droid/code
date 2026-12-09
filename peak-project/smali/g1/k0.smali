.class public abstract Lg1/k0;
.super Ljava/lang/Object;
.source "SourceFile"


# static fields
.field public static final a:LO/D;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    sget-object v0, LO/P;->a:LO/D;

    new-instance v0, LO/D;

    invoke-direct {v0}, LO/D;-><init>()V

    sput-object v0, Lg1/k0;->a:LO/D;

    return-void
.end method

.method public static final a(LH0/p;II)V
    .locals 2

    instance-of v0, p0, Lg1/n;

    if-eqz v0, :cond_0

    move-object v0, p0

    check-cast v0, Lg1/n;

    iget v1, v0, Lg1/n;->W:I

    and-int/2addr v1, p1

    invoke-static {p0, v1, p2}, Lg1/k0;->b(LH0/p;II)V

    iget p0, v0, Lg1/n;->W:I

    not-int p0, p0

    and-int/2addr p0, p1

    iget-object p1, v0, Lg1/n;->X:LH0/p;

    :goto_0
    if-eqz p1, :cond_1

    invoke-static {p1, p0, p2}, Lg1/k0;->a(LH0/p;II)V

    iget-object p1, p1, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_0
    iget v0, p0, LH0/p;->K:I

    and-int/2addr p1, v0

    invoke-static {p0, p1, p2}, Lg1/k0;->b(LH0/p;II)V

    :cond_1
    return-void
.end method

.method public static final b(LH0/p;II)V
    .locals 8

    if-nez p2, :cond_0

    invoke-virtual {p0}, LH0/p;->Z0()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    and-int/lit8 v0, p1, 0x2

    const/4 v1, 0x2

    if-eqz v0, :cond_1

    instance-of v0, p0, Lg1/z;

    if-eqz v0, :cond_1

    move-object v0, p0

    check-cast v0, Lg1/z;

    invoke-static {v0}, Lg1/f;->n(Lg1/z;)V

    if-ne p2, v1, :cond_1

    invoke-static {p0, v1}, Lg1/f;->v(Lg1/m;I)Lg1/j0;

    move-result-object v0

    invoke-virtual {v0}, Lg1/j0;->F1()V

    :cond_1
    and-int/lit16 v0, p1, 0x80

    if-eqz v0, :cond_2

    instance-of v0, p0, Lg1/y;

    if-eqz v0, :cond_2

    if-eq p2, v1, :cond_2

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    invoke-virtual {v0}, Lg1/I;->D()V

    :cond_2
    and-int/lit16 v0, p1, 0x100

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz v0, :cond_7

    instance-of v0, p0, Lg1/q;

    if-eqz v0, :cond_7

    if-eq p2, v3, :cond_4

    if-eq p2, v1, :cond_3

    goto :goto_0

    :cond_3
    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget v4, v0, Lg1/I;->w0:I

    add-int/lit8 v4, v4, -0x1

    invoke-virtual {v0, v4}, Lg1/I;->c0(I)V

    goto :goto_0

    :cond_4
    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v0

    iget v4, v0, Lg1/I;->w0:I

    add-int/2addr v4, v3

    invoke-virtual {v0, v4}, Lg1/I;->c0(I)V

    :goto_0
    if-eq p2, v1, :cond_7

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p2

    iget v0, p2, Lg1/I;->w0:I

    if-eqz v0, :cond_7

    invoke-virtual {p2}, Lg1/I;->p()Z

    move-result v0

    if-nez v0, :cond_7

    invoke-virtual {p2}, Lg1/I;->q()Z

    move-result v0

    if-nez v0, :cond_7

    iget-boolean v0, p2, Lg1/I;->v0:Z

    if-eqz v0, :cond_5

    goto :goto_1

    :cond_5
    invoke-static {p2}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    iget-object v1, v0, Lh1/v;->z0:Lg1/Y;

    iget-object v1, v1, Lg1/Y;->e:Lo0/p;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v4, p2, Lg1/I;->w0:I

    if-lez v4, :cond_6

    iget-object v1, v1, Lo0/p;->J:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    invoke-virtual {v1, p2}, Lx0/b;->b(Ljava/lang/Object;)V

    iput-boolean v3, p2, Lg1/I;->v0:Z

    :cond_6
    invoke-virtual {v0, v2}, Lh1/v;->D(Lg1/I;)V

    :cond_7
    :goto_1
    and-int/lit8 p2, p1, 0x4

    if-eqz p2, :cond_8

    instance-of p2, p0, Lg1/p;

    if-eqz p2, :cond_8

    move-object p2, p0

    check-cast p2, Lg1/p;

    invoke-static {p2}, Lg1/f;->m(Lg1/p;)V

    :cond_8
    and-int/lit8 p2, p1, 0x8

    if-eqz p2, :cond_9

    instance-of p2, p0, Lg1/B0;

    if-eqz p2, :cond_9

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p2

    iput-boolean v3, p2, Lg1/I;->Y:Z

    :cond_9
    and-int/lit8 p2, p1, 0x40

    if-eqz p2, :cond_a

    instance-of p2, p0, Lg1/v0;

    if-eqz p2, :cond_a

    move-object p2, p0

    check-cast p2, Lg1/v0;

    invoke-static {p2}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object p2

    iget-object p2, p2, Lg1/I;->n0:Lg1/M;

    iget-object v0, p2, Lg1/M;->p:Lg1/a0;

    iput-boolean v3, v0, Lg1/a0;->Z:Z

    iget-object p2, p2, Lg1/M;->q:Lg1/W;

    if-eqz p2, :cond_a

    iput-boolean v3, p2, Lg1/W;->e0:Z

    :cond_a
    and-int/lit16 p2, p1, 0x800

    if-eqz p2, :cond_17

    instance-of p2, p0, LM0/q;

    if-eqz p2, :cond_17

    move-object p2, p0

    check-cast p2, LM0/q;

    sput-object v2, Lg1/g;->b:Ljava/lang/Boolean;

    sget-object v0, Lg1/g;->a:Lg1/g;

    invoke-interface {p2, v0}, LM0/q;->y(LM0/n;)V

    sget-object v0, Lg1/g;->b:Ljava/lang/Boolean;

    if-eqz v0, :cond_17

    check-cast p2, LH0/p;

    iget-object v0, p2, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_b

    const-string v0, "visitChildren called on an unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_b
    new-instance v0, Lx0/b;

    const/16 v1, 0x10

    new-array v4, v1, [LH0/p;

    invoke-direct {v0, v4}, Lx0/b;-><init>([Ljava/lang/Object;)V

    iget-object p2, p2, LH0/p;->I:LH0/p;

    iget-object v4, p2, LH0/p;->N:LH0/p;

    if-nez v4, :cond_c

    invoke-static {v0, p2}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_2

    :cond_c
    invoke-virtual {v0, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_d
    :goto_2
    iget p2, v0, Lx0/b;->K:I

    if-eqz p2, :cond_17

    add-int/lit8 p2, p2, -0x1

    invoke-virtual {v0, p2}, Lx0/b;->l(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, LH0/p;

    iget v4, p2, LH0/p;->L:I

    and-int/lit16 v4, v4, 0x400

    if-nez v4, :cond_e

    invoke-static {v0, p2}, Lg1/f;->b(Lx0/b;LH0/p;)V

    goto :goto_2

    :cond_e
    :goto_3
    if-eqz p2, :cond_d

    iget v4, p2, LH0/p;->K:I

    and-int/lit16 v4, v4, 0x400

    if-eqz v4, :cond_16

    move-object v4, v2

    :goto_4
    if-eqz p2, :cond_d

    instance-of v5, p2, LM0/v;

    if-eqz v5, :cond_f

    check-cast p2, LM0/v;

    invoke-static {p2}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v5

    check-cast v5, Lh1/v;

    invoke-virtual {v5}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v5

    check-cast v5, LM0/m;

    iget-object v5, v5, LM0/m;->d:LM0/h;

    iget-object v6, v5, LM0/h;->c:LO/M;

    invoke-virtual {v6, p2}, LO/M;->a(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_15

    invoke-virtual {v5}, LM0/h;->a()V

    goto :goto_7

    :cond_f
    iget v5, p2, LH0/p;->K:I

    and-int/lit16 v5, v5, 0x400

    if-eqz v5, :cond_15

    instance-of v5, p2, Lg1/n;

    if-eqz v5, :cond_15

    move-object v5, p2

    check-cast v5, Lg1/n;

    iget-object v5, v5, Lg1/n;->X:LH0/p;

    const/4 v6, 0x0

    :goto_5
    if-eqz v5, :cond_14

    iget v7, v5, LH0/p;->K:I

    and-int/lit16 v7, v7, 0x400

    if-eqz v7, :cond_13

    add-int/lit8 v6, v6, 0x1

    if-ne v6, v3, :cond_10

    move-object p2, v5

    goto :goto_6

    :cond_10
    if-nez v4, :cond_11

    new-instance v4, Lx0/b;

    new-array v7, v1, [LH0/p;

    invoke-direct {v4, v7}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_11
    if-eqz p2, :cond_12

    invoke-virtual {v4, p2}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object p2, v2

    :cond_12
    invoke-virtual {v4, v5}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_13
    :goto_6
    iget-object v5, v5, LH0/p;->N:LH0/p;

    goto :goto_5

    :cond_14
    if-ne v6, v3, :cond_15

    goto :goto_4

    :cond_15
    :goto_7
    invoke-static {v4}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object p2

    goto :goto_4

    :cond_16
    iget-object p2, p2, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_17
    and-int/lit16 p1, p1, 0x1000

    if-eqz p1, :cond_18

    instance-of p1, p0, LM0/e;

    if-eqz p1, :cond_18

    check-cast p0, LM0/e;

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object p1

    check-cast p1, Lh1/v;

    invoke-virtual {p1}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object p1

    check-cast p1, LM0/m;

    iget-object p1, p1, LM0/m;->d:LM0/h;

    iget-object p2, p1, LM0/h;->d:LO/M;

    invoke-virtual {p2, p0}, LO/M;->a(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_18

    invoke-virtual {p1}, LM0/h;->a()V

    :cond_18
    return-void
.end method

.method public static final c(LH0/p;)V
    .locals 2

    iget-boolean v0, p0, LH0/p;->V:Z

    if-nez v0, :cond_0

    const-string v0, "autoInvalidateUpdatedNode called on unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-static {p0, v0, v1}, Lg1/k0;->a(LH0/p;II)V

    return-void
.end method

.method public static final d(LH0/o;)I
    .locals 2

    instance-of v0, p0, Le1/x;

    if-eqz v0, :cond_0

    const/4 v0, 0x3

    goto :goto_0

    :cond_0
    const/4 v0, 0x1

    :goto_0
    instance-of v1, p0, LT/e0;

    if-eqz v1, :cond_1

    or-int/lit8 v0, v0, 0x4

    :cond_1
    instance-of v1, p0, Lo1/k;

    if-eqz v1, :cond_2

    or-int/lit8 v0, v0, 0x8

    :cond_2
    instance-of v1, p0, La1/x;

    if-eqz v1, :cond_3

    or-int/lit8 v0, v0, 0x10

    :cond_3
    instance-of v1, p0, LY/Q;

    if-nez v1, :cond_4

    instance-of v1, p0, LY/Q;

    if-eqz v1, :cond_5

    :cond_4
    or-int/lit8 v0, v0, 0x20

    :cond_5
    instance-of v1, p0, Lb0/e;

    if-eqz v1, :cond_6

    or-int/lit16 v0, v0, 0x100

    :cond_6
    instance-of v1, p0, LQ/m;

    if-eqz v1, :cond_7

    or-int/lit8 v0, v0, 0x40

    :cond_7
    instance-of p0, p0, Ll1/a;

    if-eqz p0, :cond_8

    const/high16 p0, 0x80000

    or-int/2addr v0, p0

    :cond_8
    return v0
.end method

.method public static final e(LH0/p;)I
    .locals 4

    iget v0, p0, LH0/p;->K:I

    if-eqz v0, :cond_0

    return v0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v0

    sget-object v1, Lg1/k0;->a:LO/D;

    invoke-virtual {v1, v0}, LO/D;->d(Ljava/lang/Object;)I

    move-result v2

    if-ltz v2, :cond_1

    iget-object p0, v1, LO/D;->c:[I

    aget p0, p0, v2

    goto/16 :goto_2

    :cond_1
    instance-of v2, p0, Lg1/z;

    if-eqz v2, :cond_2

    const/4 v2, 0x3

    goto :goto_0

    :cond_2
    const/4 v2, 0x1

    :goto_0
    instance-of v3, p0, Lg1/p;

    if-eqz v3, :cond_3

    or-int/lit8 v2, v2, 0x4

    :cond_3
    instance-of v3, p0, Lg1/B0;

    if-eqz v3, :cond_4

    or-int/lit8 v2, v2, 0x8

    :cond_4
    instance-of v3, p0, Lg1/x0;

    if-eqz v3, :cond_5

    or-int/lit8 v2, v2, 0x10

    :cond_5
    instance-of v3, p0, Lf1/d;

    if-eqz v3, :cond_6

    or-int/lit8 v2, v2, 0x20

    :cond_6
    instance-of v3, p0, Lg1/v0;

    if-eqz v3, :cond_7

    or-int/lit8 v2, v2, 0x40

    :cond_7
    instance-of v3, p0, Lg1/y;

    if-eqz v3, :cond_8

    or-int/lit16 v2, v2, 0x80

    :cond_8
    instance-of v3, p0, Lg1/q;

    if-eqz v3, :cond_9

    or-int/lit16 v2, v2, 0x100

    :cond_9
    instance-of v3, p0, LM0/v;

    if-eqz v3, :cond_a

    or-int/lit16 v2, v2, 0x400

    :cond_a
    instance-of v3, p0, LM0/q;

    if-eqz v3, :cond_b

    or-int/lit16 v2, v2, 0x800

    :cond_b
    instance-of v3, p0, LM0/e;

    if-eqz v3, :cond_c

    or-int/lit16 v2, v2, 0x1000

    :cond_c
    instance-of v3, p0, LY0/d;

    if-eqz v3, :cond_d

    or-int/lit16 v2, v2, 0x2000

    :cond_d
    instance-of v3, p0, Lc1/a;

    if-eqz v3, :cond_e

    or-int/lit16 v2, v2, 0x4000

    :cond_e
    instance-of v3, p0, Lg1/l;

    if-eqz v3, :cond_f

    const v3, 0x8000

    or-int/2addr v2, v3

    :cond_f
    instance-of v3, p0, Lg1/G0;

    if-eqz v3, :cond_10

    const/high16 v3, 0x40000

    or-int/2addr v2, v3

    :cond_10
    instance-of p0, p0, Ll1/a;

    if-eqz p0, :cond_11

    const/high16 p0, 0x80000

    or-int/2addr p0, v2

    goto :goto_1

    :cond_11
    move p0, v2

    :goto_1
    invoke-virtual {v1, p0, v0}, LO/D;->h(ILjava/lang/Object;)V

    :goto_2
    return p0
.end method

.method public static final f(LH0/p;)I
    .locals 2

    instance-of v0, p0, Lg1/n;

    if-eqz v0, :cond_0

    check-cast p0, Lg1/n;

    iget v0, p0, Lg1/n;->W:I

    iget-object p0, p0, Lg1/n;->X:LH0/p;

    :goto_0
    if-eqz p0, :cond_1

    invoke-static {p0}, Lg1/k0;->f(LH0/p;)I

    move-result v1

    or-int/2addr v0, v1

    iget-object p0, p0, LH0/p;->N:LH0/p;

    goto :goto_0

    :cond_0
    invoke-static {p0}, Lg1/k0;->e(LH0/p;)I

    move-result v0

    :cond_1
    return v0
.end method

.method public static final g(I)Z
    .locals 0

    and-int/lit16 p0, p0, 0x80

    if-eqz p0, :cond_0

    const/4 p0, 0x1

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    :goto_0
    return p0
.end method
