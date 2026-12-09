.class public final LT/N;
.super Lg1/n;
.source "SourceFile"

# interfaces
.implements Lg1/B0;
.implements Lg1/q;
.implements Lg1/l;
.implements Lg1/n0;
.implements Lg1/G0;


# static fields
.field public static final e0:LT/r0;


# instance fields
.field public Y:LW/i;

.field public final Z:LK4/c;

.field public a0:LW/d;

.field public b0:Lb0/J;

.field public c0:Lg1/j0;

.field public final d0:LM0/v;


# direct methods
.method static constructor <clinit>()V
    .locals 1

    new-instance v0, LT/r0;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, LT/N;->e0:LT/r0;

    return-void
.end method

.method public constructor <init>(LW/i;ILK4/c;)V
    .locals 7

    invoke-direct {p0}, Lg1/n;-><init>()V

    iput-object p1, p0, LT/N;->Y:LW/i;

    iput-object p3, p0, LT/N;->Z:LK4/c;

    new-instance p1, LT/L;

    const-string v6, "onFocusStateChange(Landroidx/compose/ui/focus/FocusState;Landroidx/compose/ui/focus/FocusState;)V"

    const/4 v2, 0x0

    const/4 v1, 0x2

    const-class v3, LT/N;

    const-string v5, "onFocusStateChange"

    move-object v0, p1

    move-object v4, p0

    invoke-direct/range {v0 .. v6}, Lkotlin/jvm/internal/h;-><init>(IILjava/lang/Class;Ljava/lang/Object;Ljava/lang/String;Ljava/lang/String;)V

    new-instance p3, LM0/v;

    const/4 v0, 0x4

    invoke-direct {p3, p2, p1, v0}, LM0/v;-><init>(ILK4/e;I)V

    invoke-virtual {p0, p3}, Lg1/n;->k1(Lg1/m;)Lg1/m;

    iput-object p3, p0, LT/N;->d0:LM0/v;

    return-void
.end method


# virtual methods
.method public final C0(Lg1/j0;)V
    .locals 1

    iput-object p1, p0, LT/N;->c0:Lg1/j0;

    iget-object v0, p0, LT/N;->d0:LM0/v;

    invoke-virtual {v0}, LM0/v;->m1()LM0/u;

    move-result-object v0

    invoke-virtual {v0}, LM0/u;->a()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    invoke-virtual {p1}, Lg1/j0;->t1()LH0/p;

    move-result-object p1

    iget-boolean p1, p1, LH0/p;->V:Z

    if-eqz p1, :cond_1

    iget-object p1, p0, LT/N;->c0:Lg1/j0;

    if-eqz p1, :cond_2

    invoke-virtual {p1}, Lg1/j0;->t1()LH0/p;

    move-result-object p1

    iget-boolean p1, p1, LH0/p;->V:Z

    if-eqz p1, :cond_2

    invoke-virtual {p0}, LT/N;->o1()LT/O;

    move-result-object p1

    if-eqz p1, :cond_2

    iget-object v0, p0, LT/N;->c0:Lg1/j0;

    invoke-virtual {p1, v0}, LT/O;->k1(Le1/v;)V

    goto :goto_0

    :cond_1
    invoke-virtual {p0}, LT/N;->o1()LT/O;

    move-result-object p1

    if-eqz p1, :cond_2

    const/4 v0, 0x0

    invoke-virtual {p1, v0}, LT/O;->k1(Le1/v;)V

    :cond_2
    :goto_0
    return-void
.end method

.method public final O(Lo1/j;)V
    .locals 10

    iget-object v0, p0, LT/N;->d0:LM0/v;

    invoke-virtual {v0}, LM0/v;->m1()LM0/u;

    move-result-object v0

    invoke-virtual {v0}, LM0/u;->a()Z

    move-result v0

    sget-object v1, Lo1/v;->a:[LQ4/h;

    sget-object v1, Lo1/t;->k:Lo1/w;

    sget-object v2, Lo1/v;->a:[LQ4/h;

    const/4 v3, 0x4

    aget-object v2, v2, v3

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    invoke-virtual {v1, p1, v0}, Lo1/w;->a(Lo1/j;Ljava/lang/Object;)V

    new-instance v0, LM0/g;

    const-class v5, LT/N;

    const-string v6, "requestFocus"

    const/4 v3, 0x0

    const-string v7, "requestFocus()Z"

    const/4 v8, 0x0

    const/4 v9, 0x1

    move-object v2, v0

    move-object v4, p0

    invoke-direct/range {v2 .. v9}, LM0/g;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;II)V

    sget-object v1, Lo1/i;->v:Lo1/w;

    new-instance v2, Lo1/a;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v0}, Lo1/a;-><init>(Ljava/lang/String;Lx4/c;)V

    invoke-virtual {p1, v1, v2}, Lo1/j;->g(Lo1/w;Ljava/lang/Object;)V

    return-void
.end method

.method public final Q()Ljava/lang/Object;
    .locals 1

    sget-object v0, LT/N;->e0:LT/r0;

    return-object v0
.end method

.method public final V0()V
    .locals 3

    new-instance v0, Lkotlin/jvm/internal/u;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v1, LG0/c;

    const/4 v2, 0x7

    invoke-direct {v1, v0, v2, p0}, LG0/c;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-static {p0, v1}, Lg1/f;->t(LH0/p;LK4/a;)V

    iget-object v0, v0, Lkotlin/jvm/internal/u;->I:Ljava/lang/Object;

    check-cast v0, Lb0/J;

    iget-object v1, p0, LT/N;->d0:LM0/v;

    invoke-virtual {v1}, LM0/v;->m1()LM0/u;

    move-result-object v1

    invoke-virtual {v1}, LM0/u;->a()Z

    move-result v1

    if-eqz v1, :cond_2

    iget-object v1, p0, LT/N;->b0:Lb0/J;

    if-eqz v1, :cond_0

    invoke-virtual {v1}, Lb0/J;->b()V

    :cond_0
    if-eqz v0, :cond_1

    invoke-virtual {v0}, Lb0/J;->a()Lb0/J;

    goto :goto_0

    :cond_1
    const/4 v0, 0x0

    :goto_0
    iput-object v0, p0, LT/N;->b0:Lb0/J;

    :cond_2
    return-void
.end method

.method public final Z0()Z
    .locals 1

    const/4 v0, 0x0

    return v0
.end method

.method public final e1()V
    .locals 1

    iget-object v0, p0, LT/N;->b0:Lb0/J;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Lb0/J;->b()V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, LT/N;->b0:Lb0/J;

    return-void
.end method

.method public final n1(LW/i;LW/h;)V
    .locals 4

    iget-boolean v0, p0, LH0/p;->V:Z

    if-eqz v0, :cond_1

    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object v0

    check-cast v0, LZ4/d;

    sget-object v1, LU4/t;->J:LU4/t;

    iget-object v0, v0, LZ4/d;->I:LB4/i;

    invoke-interface {v0, v1}, LB4/i;->r(LB4/h;)LB4/g;

    move-result-object v0

    check-cast v0, LU4/Y;

    const/4 v1, 0x0

    if-eqz v0, :cond_0

    new-instance v2, LL2/n;

    const/16 v3, 0xc

    invoke-direct {v2, p1, v3, p2}, LL2/n;-><init>(Ljava/lang/Object;ILjava/lang/Object;)V

    invoke-interface {v0, v2}, LU4/Y;->p(LK4/c;)LU4/G;

    move-result-object v0

    goto :goto_0

    :cond_0
    move-object v0, v1

    :goto_0
    invoke-virtual {p0}, LH0/p;->Y0()LU4/w;

    move-result-object v2

    new-instance v3, LT/K;

    invoke-direct {v3, p1, p2, v0, v1}, LT/K;-><init>(LW/i;LW/h;LU4/G;LB4/d;)V

    const/4 p1, 0x3

    invoke-static {v2, v1, v1, v3, p1}, LU4/y;->r(LU4/w;LB4/a;LU4/x;LK4/e;I)LU4/o0;

    goto :goto_1

    :cond_1
    invoke-virtual {p1, p2}, LW/i;->b(LW/h;)V

    :goto_1
    return-void
.end method

.method public final o1()LT/O;
    .locals 11

    iget-boolean v0, p0, LH0/p;->V:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_c

    sget-object v0, LT/O;->X:LT/r0;

    iget-object v2, p0, LH0/p;->I:LH0/p;

    iget-boolean v2, v2, LH0/p;->V:Z

    if-nez v2, :cond_0

    const-string v2, "visitAncestors called on an unattached node"

    invoke-static {v2}, Ld1/a;->b(Ljava/lang/String;)V

    :cond_0
    iget-object v2, p0, LH0/p;->I:LH0/p;

    iget-object v2, v2, LH0/p;->M:LH0/p;

    invoke-static {p0}, Lg1/f;->y(Lg1/m;)Lg1/I;

    move-result-object v3

    :goto_0
    if-eqz v3, :cond_b

    iget-object v4, v3, Lg1/I;->m0:Lg1/f0;

    iget-object v4, v4, Lg1/f0;->f:LH0/p;

    iget v4, v4, LH0/p;->L:I

    const/high16 v5, 0x40000

    and-int/2addr v4, v5

    if-eqz v4, :cond_9

    :goto_1
    if-eqz v2, :cond_9

    iget v4, v2, LH0/p;->K:I

    and-int/2addr v4, v5

    if-eqz v4, :cond_8

    move-object v6, v1

    move-object v4, v2

    :goto_2
    if-eqz v4, :cond_8

    instance-of v7, v4, Lg1/G0;

    if-eqz v7, :cond_1

    check-cast v4, Lg1/G0;

    invoke-interface {v4}, Lg1/G0;->Q()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_7

    goto :goto_5

    :cond_1
    iget v7, v4, LH0/p;->K:I

    and-int/2addr v7, v5

    if-eqz v7, :cond_7

    instance-of v7, v4, Lg1/n;

    if-eqz v7, :cond_7

    move-object v7, v4

    check-cast v7, Lg1/n;

    iget-object v7, v7, Lg1/n;->X:LH0/p;

    const/4 v8, 0x0

    :goto_3
    const/4 v9, 0x1

    if-eqz v7, :cond_6

    iget v10, v7, LH0/p;->K:I

    and-int/2addr v10, v5

    if-eqz v10, :cond_5

    add-int/lit8 v8, v8, 0x1

    if-ne v8, v9, :cond_2

    move-object v4, v7

    goto :goto_4

    :cond_2
    if-nez v6, :cond_3

    new-instance v6, Lx0/b;

    const/16 v9, 0x10

    new-array v9, v9, [LH0/p;

    invoke-direct {v6, v9}, Lx0/b;-><init>([Ljava/lang/Object;)V

    :cond_3
    if-eqz v4, :cond_4

    invoke-virtual {v6, v4}, Lx0/b;->b(Ljava/lang/Object;)V

    move-object v4, v1

    :cond_4
    invoke-virtual {v6, v7}, Lx0/b;->b(Ljava/lang/Object;)V

    :cond_5
    :goto_4
    iget-object v7, v7, LH0/p;->N:LH0/p;

    goto :goto_3

    :cond_6
    if-ne v8, v9, :cond_7

    goto :goto_2

    :cond_7
    invoke-static {v6}, Lg1/f;->f(Lx0/b;)LH0/p;

    move-result-object v4

    goto :goto_2

    :cond_8
    iget-object v2, v2, LH0/p;->M:LH0/p;

    goto :goto_1

    :cond_9
    invoke-virtual {v3}, Lg1/I;->u()Lg1/I;

    move-result-object v3

    if-eqz v3, :cond_a

    iget-object v2, v3, Lg1/I;->m0:Lg1/f0;

    if-eqz v2, :cond_a

    iget-object v2, v2, Lg1/f0;->e:Lg1/D0;

    goto :goto_0

    :cond_a
    move-object v2, v1

    goto :goto_0

    :cond_b
    move-object v4, v1

    :goto_5
    instance-of v0, v4, LT/O;

    if-eqz v0, :cond_c

    move-object v1, v4

    check-cast v1, LT/O;

    :cond_c
    return-object v1
.end method

.method public final p1(LW/i;)V
    .locals 3

    iget-object v0, p0, LT/N;->Y:LW/i;

    invoke-static {v0, p1}, Lkotlin/jvm/internal/k;->b(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, LT/N;->Y:LW/i;

    if-eqz v0, :cond_0

    iget-object v1, p0, LT/N;->a0:LW/d;

    if-eqz v1, :cond_0

    new-instance v2, LW/e;

    invoke-direct {v2, v1}, LW/e;-><init>(LW/d;)V

    invoke-virtual {v0, v2}, LW/i;->b(LW/h;)V

    :cond_0
    const/4 v0, 0x0

    iput-object v0, p0, LT/N;->a0:LW/d;

    iput-object p1, p0, LT/N;->Y:LW/i;

    :cond_1
    return-void
.end method
