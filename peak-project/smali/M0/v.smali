.class public final LM0/v;
.super LH0/p;
.source "SourceFile"

# interfaces
.implements Lg1/l;
.implements Lg1/n0;
.implements Lf1/d;
.implements Lg1/m;


# instance fields
.field public final W:LK4/e;

.field public final X:LK4/c;

.field public Y:Z

.field public Z:Z

.field public final a0:I


# direct methods
.method public constructor <init>(ILK4/e;I)V
    .locals 1

    and-int/lit8 v0, p3, 0x1

    if-eqz v0, :cond_0

    const/4 p1, 0x1

    :cond_0
    and-int/lit8 p3, p3, 0x2

    const/4 v0, 0x0

    if-eqz p3, :cond_1

    move-object p2, v0

    :cond_1
    invoke-direct {p0}, LH0/p;-><init>()V

    iput-object p2, p0, LM0/v;->W:LK4/e;

    iput-object v0, p0, LM0/v;->X:LK4/c;

    iput p1, p0, LM0/v;->a0:I

    return-void
.end method

.method public static synthetic p1(LM0/v;)Z
    .locals 1

    const/4 v0, 0x7

    invoke-virtual {p0, v0}, LM0/v;->o1(I)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public final V0()V
    .locals 0

    invoke-virtual {p0}, LM0/v;->n1()V

    return-void
.end method

.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final d1()V
    .locals 4

    invoke-virtual {p0}, LM0/v;->m1()LM0/u;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_1
    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    check-cast v0, LM0/m;

    const/4 v2, 0x0

    const/16 v3, 0x8

    invoke-virtual {v0, v3, v1, v2}, LM0/m;->b(IZZ)Z

    iget-object v0, v0, LM0/m;->d:LM0/h;

    invoke-virtual {v0}, LM0/h;->a()V

    :cond_2
    :goto_0
    return-void
.end method

.method public final e1()V
    .locals 3

    invoke-virtual {p0}, LM0/v;->m1()LM0/u;

    move-result-object v0

    invoke-virtual {v0}, LM0/u;->a()Z

    move-result v0

    if-eqz v0, :cond_0

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    check-cast v0, LM0/m;

    const/4 v1, 0x1

    const/16 v2, 0x8

    invoke-virtual {v0, v2, v1, v1}, LM0/m;->b(IZZ)Z

    :cond_0
    return-void
.end method

.method public final k1(LM0/u;LM0/u;)V
    .locals 11

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    check-cast v0, LM0/m;

    iget-object v1, v0, LM0/m;->h:LM0/v;

    invoke-virtual {p1, p2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_0

    iget-object v2, p0, LM0/v;->W:LK4/e;

    if-eqz v2, :cond_0

    invoke-interface {v2, p1, p2}, LK4/e;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    iget-object p1, p0, LH0/p;->I:LH0/p;

    iget-boolean v2, p1, LH0/p;->V:Z

    if-nez v2, :cond_1

    const-string v2, "visitAncestors called on an unattached node"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_1
    iget-object v2, p0, LH0/p;->I:LH0/p;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v3

    :goto_0
    if-eqz v3, :cond_e

    iget-object v4, v3, Lg1/I;->m0:Lg1/f0;

    iget-object v4, v4, Lg1/f0;->f:LH0/p;

    iget v4, v4, LH0/p;->L:I

    and-int/lit16 v4, v4, 0x1400

    const/4 v5, 0x0

    if-eqz v4, :cond_c

    :goto_1
    if-eqz v2, :cond_c

    iget v4, v2, LH0/p;->K:I

    and-int/lit16 v6, v4, 0x1400

    if-eqz v6, :cond_b

    if-eq v2, p1, :cond_2

    and-int/lit16 v6, v4, 0x400

    if-eqz v6, :cond_2

    goto/16 :goto_6

    :cond_2
    and-int/lit16 v4, v4, 0x1000

    if-eqz v4, :cond_b

    move-object v4, v2

    move-object v6, v5

    :goto_2
    if-eqz v4, :cond_b

    instance-of v7, v4, LM0/e;

    if-eqz v7, :cond_4

    check-cast v4, LM0/e;

    iget-object v7, v0, LM0/m;->h:LM0/v;

    if-eq v1, v7, :cond_3

    goto :goto_5

    :cond_3
    invoke-interface {v4, p2}, LM0/e;->W0(LM0/u;)V

    goto :goto_5

    :cond_4
    iget v7, v4, LH0/p;->K:I

    and-int/lit16 v7, v7, 0x1000

    if-eqz v7, :cond_a

    instance-of v7, v4, Lg1/n;

    if-eqz v7, :cond_a

    move-object v7, v4

    check-cast v7, Lg1/n;

    iget-object v7, v7, Lg1/n;->X:LH0/p;

    const/4 v8, 0x0

    :goto_3
    const/4 v9, 0x1

    if-eqz v7, :cond_9

    iget v10, v7, LH0/p;->K:I

    and-int/lit16 v10, v10, 0x1000

    if-eqz v10, :cond_8

    add-int/lit8 v8, v8, 0x1

    if-ne v8, v9, :cond_5

    move-object v4, v7

    goto :goto_4

    :cond_5
    if-nez v6, :cond_6

    new-instance v6, Lx0/b;

    const/16 v9, 0x10

    new-array v9, v9, [LH0/p;

    invoke-direct {v6, v9}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_6
    if-eqz v4, :cond_7

    invoke-virtual {v6, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v4, v5

    :cond_7
    invoke-virtual {v6, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_8
    :goto_4
    iget-object v7, v7, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_9
    if-ne v8, v9, :cond_a

    goto :goto_2

    :cond_a
    :goto_5
    invoke-static {v6}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v4

    goto :goto_2

    :cond_b
    iget-object v2, v2, LH0/p;->M:LH0/p;

    goto :goto_1

    :cond_c
    invoke-virtual {v3}, Lg1/I;->u()Lg1/I;

    move-result-object v3

    if-eqz v3, :cond_d

    iget-object v2, v3, Lg1/I;->m0:Lg1/f0;

    if-eqz v2, :cond_d

    iget-object v2, v2, Lg1/f0;->e:Lg1/D0;

    goto/16 :goto_0

    :cond_d
    move-object v2, v5

    goto/16 :goto_0

    :cond_e
    :goto_6
    iget-object p1, p0, LM0/v;->X:LK4/c;

    if-eqz p1, :cond_f

    invoke-interface {p1, p0}, LK4/c;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_f
    return-void
.end method

.method public final l1()LM0/p;
    .locals 12

    new-instance v0, LM0/p;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/4 v1, 0x1

    iput-boolean v1, v0, LM0/p;->a:Z

    sget-object v2, LM0/r;->b:LM0/r;

    iput-object v2, v0, LM0/p;->b:LM0/r;

    iput-object v2, v0, LM0/p;->c:LM0/r;

    iput-object v2, v0, LM0/p;->d:LM0/r;

    iput-object v2, v0, LM0/p;->e:LM0/r;

    iput-object v2, v0, LM0/p;->f:LM0/r;

    iput-object v2, v0, LM0/p;->g:LM0/r;

    iput-object v2, v0, LM0/p;->h:LM0/r;

    iput-object v2, v0, LM0/p;->i:LM0/r;

    sget-object v2, LM0/o;->J:LM0/o;

    iput-object v2, v0, LM0/p;->j:Lkotlin/jvm/internal/l;

    sget-object v2, LM0/o;->K:LM0/o;

    iput-object v2, v0, LM0/p;->k:Lkotlin/jvm/internal/l;

    iget v2, p0, LM0/v;->a0:I

    const/4 v3, 0x0

    if-ne v2, v1, :cond_0

    move v4, v1

    goto :goto_0

    :cond_0
    move v4, v3

    :goto_0
    if-eqz v4, :cond_1

    move v2, v1

    goto :goto_2

    :cond_1
    if-nez v2, :cond_3

    sget-object v2, Lh1/n0;->m:Lv0/U0;

    invoke-static {p0, v2}, Lg1/f;->i(Lg1/l;Lv0/o0;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX0/b;

    check-cast v2, LX0/c;

    iget-object v2, v2, LX0/c;->a:Lv0/g0;

    invoke-virtual {v2}, Lv0/g0;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, LX0/a;

    iget v2, v2, LX0/a;->a:I

    if-ne v2, v1, :cond_2

    move v2, v1

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    xor-int/2addr v2, v1

    goto :goto_2

    :cond_3
    const/4 v4, 0x2

    if-ne v2, v4, :cond_11

    move v2, v3

    :goto_2
    iput-boolean v2, v0, LM0/p;->a:Z

    iget-object v2, p0, LH0/p;->I:LH0/p;

    iget-boolean v4, v2, LH0/p;->V:Z

    if-nez v4, :cond_4

    const-string v4, "visitAncestors called on an unattached node"

    invoke-static {v4}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_4
    iget-object v4, p0, LH0/p;->I:LH0/p;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v5

    :goto_3
    if-eqz v5, :cond_10

    iget-object v6, v5, Lg1/I;->m0:Lg1/f0;

    iget-object v6, v6, Lg1/f0;->f:LH0/p;

    iget v6, v6, LH0/p;->L:I

    and-int/lit16 v6, v6, 0xc00

    const/4 v7, 0x0

    if-eqz v6, :cond_e

    :goto_4
    if-eqz v4, :cond_e

    iget v6, v4, LH0/p;->K:I

    and-int/lit16 v8, v6, 0xc00

    if-eqz v8, :cond_d

    if-eq v4, v2, :cond_5

    and-int/lit16 v8, v6, 0x400

    if-eqz v8, :cond_5

    goto/16 :goto_9

    :cond_5
    and-int/lit16 v6, v6, 0x800

    if-eqz v6, :cond_d

    move-object v6, v4

    move-object v8, v7

    :goto_5
    if-eqz v6, :cond_d

    instance-of v9, v6, LM0/q;

    if-eqz v9, :cond_6

    check-cast v6, LM0/q;

    invoke-interface {v6, v0}, LM0/q;->y(LM0/n;)V

    goto :goto_8

    :cond_6
    iget v9, v6, LH0/p;->K:I

    and-int/lit16 v9, v9, 0x800

    if-eqz v9, :cond_c

    instance-of v9, v6, Lg1/n;

    if-eqz v9, :cond_c

    move-object v9, v6

    check-cast v9, Lg1/n;

    iget-object v9, v9, Lg1/n;->X:LH0/p;

    move v10, v3

    :goto_6
    if-eqz v9, :cond_b

    iget v11, v9, LH0/p;->K:I

    and-int/lit16 v11, v11, 0x800

    if-eqz v11, :cond_a

    add-int/lit8 v10, v10, 0x1

    if-ne v10, v1, :cond_7

    move-object v6, v9

    goto :goto_7

    :cond_7
    if-nez v8, :cond_8

    new-instance v8, Lx0/b;

    const/16 v11, 0x10

    new-array v11, v11, [LH0/p;

    invoke-direct {v8, v11}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_8
    if-eqz v6, :cond_9

    invoke-virtual {v8, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v6, v7

    :cond_9
    invoke-virtual {v8, v9}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_a
    :goto_7
    iget-object v9, v9, LH0/p;->N:LH0/p;

    goto :goto_6

    :cond_b
    if-ne v10, v1, :cond_c

    goto :goto_5

    :cond_c
    :goto_8
    invoke-static {v8}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v6

    goto :goto_5

    :cond_d
    iget-object v4, v4, LH0/p;->M:LH0/p;

    goto :goto_4

    :cond_e
    invoke-virtual {v5}, Lg1/I;->u()Lg1/I;

    move-result-object v5

    if-eqz v5, :cond_f

    iget-object v4, v5, Lg1/I;->m0:Lg1/f0;

    if-eqz v4, :cond_f

    iget-object v4, v4, Lg1/f0;->e:Lg1/D0;

    goto :goto_3

    :cond_f
    move-object v4, v7

    goto :goto_3

    :cond_10
    :goto_9
    return-object v0

    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Unknown Focusability"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final m1()LM0/u;
    .locals 10

    iget-boolean v0, p0, LH0/p;->V:Z

    sget-object v1, LM0/u;->L:LM0/u;

    if-nez v0, :cond_0

    return-object v1

    :cond_0
    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    check-cast v0, LM0/m;

    iget-object v2, v0, LM0/m;->h:LM0/v;

    if-nez v2, :cond_1

    return-object v1

    :cond_1
    if-ne p0, v2, :cond_2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, LM0/u;->I:LM0/u;

    goto/16 :goto_5

    :cond_2
    iget-boolean v0, v2, LH0/p;->V:Z

    if-eqz v0, :cond_e

    iget-object v0, v2, LH0/p;->I:LH0/p;

    iget-boolean v0, v0, LH0/p;->V:Z

    if-nez v0, :cond_3

    const-string v0, "visitAncestors called on an unattached node"

    invoke-static {v0}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_3
    iget-object v0, v2, LH0/p;->I:LH0/p;

    iget-object v0, v0, LH0/p;->M:LH0/p;

    invoke-static {v2}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v2

    :goto_0
    if-eqz v2, :cond_e

    iget-object v3, v2, Lg1/I;->m0:Lg1/f0;

    iget-object v3, v3, Lg1/f0;->f:LH0/p;

    iget v3, v3, LH0/p;->L:I

    and-int/lit16 v3, v3, 0x400

    const/4 v4, 0x0

    if-eqz v3, :cond_c

    :goto_1
    if-eqz v0, :cond_c

    iget v3, v0, LH0/p;->K:I

    and-int/lit16 v3, v3, 0x400

    if-eqz v3, :cond_b

    move-object v3, v0

    move-object v5, v4

    :goto_2
    if-eqz v3, :cond_b

    instance-of v6, v3, LM0/v;

    if-eqz v6, :cond_4

    check-cast v3, LM0/v;

    if-ne p0, v3, :cond_a

    sget-object v0, LM0/u;->J:LM0/u;

    return-object v0

    :cond_4
    iget v6, v3, LH0/p;->K:I

    and-int/lit16 v6, v6, 0x400

    if-eqz v6, :cond_a

    instance-of v6, v3, Lg1/n;

    if-eqz v6, :cond_a

    move-object v6, v3

    check-cast v6, Lg1/n;

    iget-object v6, v6, Lg1/n;->X:LH0/p;

    const/4 v7, 0x0

    :goto_3
    const/4 v8, 0x1

    if-eqz v6, :cond_9

    iget v9, v6, LH0/p;->K:I

    and-int/lit16 v9, v9, 0x400

    if-eqz v9, :cond_8

    add-int/lit8 v7, v7, 0x1

    if-ne v7, v8, :cond_5

    move-object v3, v6

    goto :goto_4

    :cond_5
    if-nez v5, :cond_6

    new-instance v5, Lx0/b;

    const/16 v8, 0x10

    new-array v8, v8, [LH0/p;

    invoke-direct {v5, v8}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_6
    if-eqz v3, :cond_7

    invoke-virtual {v5, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v3, v4

    :cond_7
    invoke-virtual {v5, v6}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_8
    :goto_4
    iget-object v6, v6, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_9
    if-ne v7, v8, :cond_a

    goto :goto_2

    :cond_a
    invoke-static {v5}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v3

    goto :goto_2

    :cond_b
    iget-object v0, v0, LH0/p;->M:LH0/p;

    goto :goto_1

    :cond_c
    invoke-virtual {v2}, Lg1/I;->u()Lg1/I;

    move-result-object v2

    if-eqz v2, :cond_d

    iget-object v0, v2, Lg1/I;->m0:Lg1/f0;

    if-eqz v0, :cond_d

    iget-object v0, v0, Lg1/f0;->e:Lg1/D0;

    goto :goto_0

    :cond_d
    move-object v0, v4

    goto :goto_0

    :cond_e
    :goto_5
    return-object v1
.end method

.method public final n1()V
    .locals 4

    invoke-virtual {p0}, LM0/v;->m1()LM0/u;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_1

    if-eq v0, v1, :cond_2

    const/4 v2, 0x2

    if-eq v0, v2, :cond_1

    const/4 v1, 0x3

    if-ne v0, v1, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, LD2/c;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_1
    new-instance v0, Lkotlin/jvm/internal/u;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v2, LL0/c;

    const/4 v3, 0x1

    invoke-direct {v2, v0, v3, p0}, LL0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {p0, v2}, Lg1/f;->t(LH0/p;LK4/a;)V

    iget-object v0, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    if-eqz v0, :cond_3

    check-cast v0, LM0/n;

    invoke-interface {v0}, LM0/n;->b()Z

    move-result v0

    if-nez v0, :cond_2

    invoke-static {p0}, Lg1/f;->z(Lg1/m;)Lg1/s0;

    move-result-object v0

    check-cast v0, Lh1/v;

    invoke-virtual {v0}, Lh1/v;->getFocusOwner()LM0/j;

    move-result-object v0

    check-cast v0, LM0/m;

    const/16 v2, 0x8

    invoke-virtual {v0, v2, v1, v1}, LM0/m;->b(IZZ)Z

    :cond_2
    :goto_0
    return-void

    :cond_3
    const-string v0, "focusProperties"

    invoke-static {v0}, Lkotlin/jvm/internal/k;->l(Ljava/lang/String;)V

    const/4 v0, 0x0

    throw v0
.end method

.method public final o1(I)Z
    .locals 3

    const-string v0, "FocusTransactions:requestFocus"

    invoke-static {v0}, Landroid/os/Trace;->beginSection(Ljava/lang/String;)V

    :try_start_0
    invoke-virtual {p0}, LM0/v;->l1()LM0/p;

    move-result-object v0

    iget-boolean v0, v0, LM0/p;->a:Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    invoke-static {}, Landroid/os/Trace;->endSection()V

    return v1

    :cond_0
    :try_start_1
    invoke-static {p0, p1}, LM0/f;->v(LM0/v;I)LM0/b;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    if-eqz p1, :cond_3

    const/4 v0, 0x1

    if-eq p1, v0, :cond_4

    const/4 v2, 0x2

    if-eq p1, v2, :cond_2

    const/4 v0, 0x3

    if-ne p1, v0, :cond_1

    goto :goto_0

    :cond_1
    new-instance p1, LD2/c;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :catchall_0
    move-exception p1

    goto :goto_1

    :cond_2
    move v1, v0

    goto :goto_0

    :cond_3
    invoke-static {p0}, LM0/f;->w(LM0/v;)Z

    move-result v1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    :cond_4
    :goto_0
    invoke-static {}, Landroid/os/Trace;->endSection()V

    return v1

    :goto_1
    invoke-static {}, Landroid/os/Trace;->endSection()V

    throw p1
.end method
