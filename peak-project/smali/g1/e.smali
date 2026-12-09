.class public final Lg1/e;
.super Lkotlin/jvm/internal/l;
.source "SourceFile"

# interfaces
.implements LK4/c;


# static fields
.field public static final J:Lg1/e;

.field public static final K:Lg1/e;

.field public static final L:Lg1/e;

.field public static final M:Lg1/e;

.field public static final N:Lg1/e;

.field public static final O:Lg1/e;

.field public static final P:Lg1/e;

.field public static final Q:Lg1/e;

.field public static final R:Lg1/e;

.field public static final S:Lg1/e;

.field public static final T:Lg1/e;

.field public static final U:Lg1/e;

.field public static final V:Lg1/e;


# instance fields
.field public final synthetic I:I


# direct methods
.method static synthetic constructor <clinit>()V
    .locals 3

    new-instance v0, Lg1/e;

    const/4 v1, 0x1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lg1/e;-><init>(II)V

    sput-object v0, Lg1/e;->J:Lg1/e;

    new-instance v0, Lg1/e;

    const/4 v1, 0x1

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lg1/e;-><init>(II)V

    sput-object v0, Lg1/e;->K:Lg1/e;

    new-instance v0, Lg1/e;

    const/4 v1, 0x1

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lg1/e;-><init>(II)V

    sput-object v0, Lg1/e;->L:Lg1/e;

    new-instance v0, Lg1/e;

    const/4 v1, 0x1

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lg1/e;-><init>(II)V

    sput-object v0, Lg1/e;->M:Lg1/e;

    new-instance v0, Lg1/e;

    const/4 v1, 0x1

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lg1/e;-><init>(II)V

    sput-object v0, Lg1/e;->N:Lg1/e;

    new-instance v0, Lg1/e;

    const/4 v1, 0x1

    const/4 v2, 0x5

    invoke-direct {v0, v1, v2}, Lg1/e;-><init>(II)V

    sput-object v0, Lg1/e;->O:Lg1/e;

    new-instance v0, Lg1/e;

    const/4 v1, 0x1

    const/4 v2, 0x6

    invoke-direct {v0, v1, v2}, Lg1/e;-><init>(II)V

    sput-object v0, Lg1/e;->P:Lg1/e;

    new-instance v0, Lg1/e;

    const/4 v1, 0x1

    const/4 v2, 0x7

    invoke-direct {v0, v1, v2}, Lg1/e;-><init>(II)V

    sput-object v0, Lg1/e;->Q:Lg1/e;

    new-instance v0, Lg1/e;

    const/4 v1, 0x1

    const/16 v2, 0x8

    invoke-direct {v0, v1, v2}, Lg1/e;-><init>(II)V

    sput-object v0, Lg1/e;->R:Lg1/e;

    new-instance v0, Lg1/e;

    const/4 v1, 0x1

    const/16 v2, 0x9

    invoke-direct {v0, v1, v2}, Lg1/e;-><init>(II)V

    sput-object v0, Lg1/e;->S:Lg1/e;

    new-instance v0, Lg1/e;

    const/4 v1, 0x1

    const/16 v2, 0xa

    invoke-direct {v0, v1, v2}, Lg1/e;-><init>(II)V

    sput-object v0, Lg1/e;->T:Lg1/e;

    new-instance v0, Lg1/e;

    const/4 v1, 0x1

    const/16 v2, 0xb

    invoke-direct {v0, v1, v2}, Lg1/e;-><init>(II)V

    sput-object v0, Lg1/e;->U:Lg1/e;

    new-instance v0, Lg1/e;

    const/4 v1, 0x1

    const/16 v2, 0xc

    invoke-direct {v0, v1, v2}, Lg1/e;-><init>(II)V

    sput-object v0, Lg1/e;->V:Lg1/e;

    return-void
.end method

.method public synthetic constructor <init>(II)V
    .locals 0

    iput p2, p0, Lg1/e;->I:I

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/l;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lg1/e;->I:I

    packed-switch v2, :pswitch_data_0

    check-cast v1, Lg1/I;

    invoke-virtual {v1}, Lg1/I;->H()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-virtual {v1}, Lg1/I;->F()V

    :cond_0
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_0
    check-cast v1, Lg1/I;

    invoke-virtual {v1}, Lg1/I;->H()Z

    move-result v2

    if-eqz v2, :cond_1

    const/4 v2, 0x0

    const/4 v3, 0x7

    invoke-static {v1, v2, v3}, Lg1/I;->X(Lg1/I;ZI)V

    :cond_1
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_1
    check-cast v1, Lg1/I;

    invoke-virtual {v1}, Lg1/I;->H()Z

    move-result v2

    if-eqz v2, :cond_2

    const/4 v2, 0x0

    const/4 v3, 0x7

    invoke-static {v1, v2, v3}, Lg1/I;->V(Lg1/I;ZI)V

    :cond_2
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_2
    check-cast v1, Lg1/I;

    invoke-virtual {v1}, Lg1/I;->H()Z

    move-result v2

    if-eqz v2, :cond_3

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lg1/I;->U(Z)V

    :cond_3
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_3
    check-cast v1, Lg1/I;

    invoke-virtual {v1}, Lg1/I;->H()Z

    move-result v2

    if-eqz v2, :cond_4

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lg1/I;->U(Z)V

    :cond_4
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_4
    check-cast v1, Lg1/I;

    invoke-virtual {v1}, Lg1/I;->H()Z

    move-result v2

    if-eqz v2, :cond_5

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lg1/I;->W(Z)V

    :cond_5
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_5
    check-cast v1, Lg1/I;

    invoke-virtual {v1}, Lg1/I;->H()Z

    move-result v2

    if-eqz v2, :cond_6

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lg1/I;->W(Z)V

    :cond_6
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_6
    const-string v2, "null cannot be cast to non-null type androidx.compose.ui.node.OwnerScope"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/k;->e(Ljava/lang/Object;Ljava/lang/String;)V

    check-cast v1, Lg1/t0;

    invoke-interface {v1}, Lg1/t0;->r0()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_7
    check-cast v1, Lg1/o0;

    invoke-virtual {v1}, Lg1/o0;->r0()Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v1, v1, Lg1/o0;->I:Lg1/n0;

    invoke-interface {v1}, Lg1/n0;->V0()V

    :cond_7
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_8
    check-cast v1, Lg1/j0;

    invoke-virtual {v1}, Lg1/j0;->r0()Z

    move-result v2

    if-eqz v2, :cond_d

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lg1/j0;->S1(Z)Z

    move-result v3

    if-eqz v3, :cond_d

    iget-object v3, v1, Lg1/j0;->W:Lg1/I;

    iget-object v4, v3, Lg1/I;->n0:Lg1/M;

    iget v5, v4, Lg1/M;->l:I

    const/4 v6, 0x0

    if-lez v5, :cond_a

    iget-boolean v5, v4, Lg1/M;->k:Z

    if-nez v5, :cond_8

    iget-boolean v5, v4, Lg1/M;->j:Z

    if-eqz v5, :cond_9

    :cond_8
    invoke-virtual {v3, v6}, Lg1/I;->W(Z)V

    :cond_9
    iget-object v4, v4, Lg1/M;->p:Lg1/a0;

    invoke-virtual {v4}, Lg1/a0;->V0()V

    :cond_a
    invoke-virtual {v3}, Lg1/I;->N()V

    invoke-static {v3}, Lg1/L;->a(Lg1/I;)Lg1/s0;

    move-result-object v4

    check-cast v4, Lh1/v;

    invoke-virtual {v4}, Lh1/v;->getRectManager()Lp1/a;

    move-result-object v5

    iget-object v7, v3, Lg1/I;->m0:Lg1/f0;

    iget-object v7, v7, Lg1/f0;->d:Lg1/j0;

    if-ne v1, v7, :cond_b

    invoke-virtual {v5, v3, v6}, Lp1/a;->g(Lg1/I;Z)V

    invoke-virtual {v5, v3}, Lp1/a;->e(Lg1/I;)V

    goto :goto_0

    :cond_b
    invoke-virtual {v5, v3}, Lp1/a;->f(Lg1/I;)V

    :goto_0
    iget v1, v3, Lg1/I;->w0:I

    if-lez v1, :cond_d

    iget-object v1, v4, Lh1/v;->z0:Lg1/Y;

    iget-object v1, v1, Lg1/Y;->e:Lo0/p;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v5, v3, Lg1/I;->w0:I

    if-lez v5, :cond_c

    iget-object v1, v1, Lo0/p;->J:Ljava/lang/Object;

    check-cast v1, Lx0/b;

    invoke-virtual {v1, v3}, Lx0/b;->b(Ljava/lang/Object;)V

    iput-boolean v2, v3, Lg1/I;->v0:Z

    :cond_c
    const/4 v1, 0x0

    invoke-virtual {v4, v1}, Lh1/v;->D(Lg1/I;)V

    :cond_d
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_9
    check-cast v1, Lg1/j0;

    iget-object v1, v1, Lg1/j0;->q0:Lg1/r0;

    if-eqz v1, :cond_e

    invoke-interface {v1}, Lg1/r0;->invalidate()V

    :cond_e
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_a
    move-object v3, v1

    check-cast v3, Lg1/w0;

    invoke-virtual {v3}, Lg1/w0;->r0()Z

    move-result v1

    if-eqz v1, :cond_15

    iget-object v1, v3, Lg1/w0;->J:Lg1/Q;

    iget-boolean v2, v1, Lg1/Q;->S:Z

    if-eqz v2, :cond_f

    goto :goto_3

    :cond_f
    iget-object v2, v3, Lg1/w0;->I:Le1/M;

    invoke-interface {v2}, Le1/M;->e()LK4/c;

    move-result-object v8

    iget-object v2, v1, Lg1/Q;->V:LO/L;

    if-nez v8, :cond_14

    if-eqz v2, :cond_15

    iget-object v3, v2, LO/L;->c:[Ljava/lang/Object;

    iget-object v4, v2, LO/L;->a:[J

    array-length v5, v4

    add-int/lit8 v5, v5, -0x2

    if-ltz v5, :cond_13

    const/4 v6, 0x0

    move v7, v6

    :goto_1
    aget-wide v8, v4, v7

    not-long v10, v8

    const/4 v12, 0x7

    shl-long/2addr v10, v12

    and-long/2addr v10, v8

    const-wide v12, -0x7f7f7f7f7f7f7f80L    # -2.937446524422997E-306

    and-long/2addr v10, v12

    cmp-long v10, v10, v12

    if-eqz v10, :cond_12

    sub-int v10, v7, v5

    not-int v10, v10

    ushr-int/lit8 v10, v10, 0x1f

    const/16 v11, 0x8

    rsub-int/lit8 v10, v10, 0x8

    move v12, v6

    :goto_2
    if-ge v12, v10, :cond_11

    const-wide/16 v13, 0xff

    and-long/2addr v13, v8

    const-wide/16 v15, 0x80

    cmp-long v13, v13, v15

    if-gez v13, :cond_10

    shl-int/lit8 v13, v7, 0x3

    add-int/2addr v13, v12

    aget-object v13, v3, v13

    check-cast v13, LO/M;

    invoke-virtual {v1, v13}, Lg1/Q;->g1(LO/M;)V

    :cond_10
    shr-long/2addr v8, v11

    add-int/lit8 v12, v12, 0x1

    goto :goto_2

    :cond_11
    if-ne v10, v11, :cond_13

    :cond_12
    if-eq v7, v5, :cond_13

    add-int/lit8 v7, v7, 0x1

    goto :goto_1

    :cond_13
    invoke-virtual {v2}, LO/L;->a()V

    goto :goto_3

    :cond_14
    const-wide/16 v6, 0x0

    const-wide v4, 0x7fffffff7fffffffL

    move-object v2, v1

    invoke-virtual/range {v2 .. v7}, Lg1/Q;->T0(Lg1/w0;JJ)V

    iput-object v8, v1, Lg1/Q;->O:LK4/c;

    :cond_15
    :goto_3
    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_b
    check-cast v1, Lg1/c;

    invoke-virtual {v1}, Lg1/c;->m1()V

    sget-object v1, Lx4/n;->a:Lx4/n;

    return-object v1

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
